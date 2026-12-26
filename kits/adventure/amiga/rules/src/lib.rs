//! The rules of the game on the Amiga: the same story, clicks and chance give the same game as `adv-core` does on the PC, which is
//! described there (head of `crates/adv-core/src/lib.rs`) and is right wherever the two differ. The code goes the same way, under the
//! same names, with numbers for names, whole numbers for the rest and a fixed number of places for everything.
//!
//! `check/` has the test: it plays the same inputs on both and compares.
#![cfg_attr(not(test), no_std)]

mod fits;
mod input;
mod run;
mod state;
mod time;
mod walk;

pub use fits::fits;

use ami_contract::{
    scene::{ActorNow, Event, Facing, Saying, Scene, Thing, ThingKind},
    story::{EXIT, NO, NONE, Object, Story, Words},
};
use state::*;
use walk::Spot;

/// Bytes that a saved game takes at most.
pub const SAVED: usize = 4096;
/// Verbs with a meaning of their own. The packer checks that the first two of the story are these.
pub const LOOK: u8 = 0;
pub const USE: u8 = 1;
/// How many events wait to be taken. If they are not, the oldest are lost.
const EVENTS: usize = 32;
/// Size 1.
const FULL: i32 = 256;

#[cfg_attr(test, derive(Clone))]
pub struct Game<'a> {
    pub story: Story<'a>,
    pub words: Words<'a>,
    s: State,
    events: [Event; EVENTS],
    first: u8,
    waiting: u8,
    /// The cutscene that is being skipped: its script, and where it lies on its stack.
    skip: Option<(u32, u8)>,
    /// Something in the story could not be done, see [`Game::fault`].
    fault: u8,
    #[cfg(test)]
    said: Vec<(u8, u16)>,
}

/// What went wrong while running. It was left out or its script stopped, and the game goes on.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Fault {
    /// A script runs without end and never waits.
    Endless = 1,
    /// Blocks within blocks, or scripts beside each other, beyond the places there are; [`fits`] finds these beforehand.
    Full = 2,
    /// Somebody is sent to a thing in another room, or walks in none.
    Lost = 3,
}

impl<'a> Game<'a> {
    /// Nothing yet: `begin` or `load` comes next. The game has 2.5 KB and the stack of an Amiga 8, so it must stay in one place, a
    /// `static`, and is never given back by value.
    pub const fn empty() -> Game<'a> {
        Game {
            story: Story(&[]),
            words: Words(&[]),
            s: State::EMPTY,
            events: [Event::Ended; EVENTS],
            first: 0,
            waiting: 0,
            skip: None,
            fault: 0,
            #[cfg(test)]
            said: vec![],
        }
    }

    /// A new game. The same `seed` gives the same chances as on the PC.
    pub fn begin(&mut self, story: Story<'a>, words: Words<'a>, seed: u64) {
        self.clear(story, words);
        self.s.begin(&story, seed);
        self.spawn(Kind::Start, NO, Frame::new(What::Block, ROOT, story.start()));
        self.run();
    }

    fn clear(&mut self, story: Story<'a>, words: Words<'a>) {
        (self.story, self.words) = (story, words);
        self.s = State::EMPTY;
        (self.first, self.waiting, self.skip, self.fault) = (0, 0, None, 0);
    }

    /// What happened, the oldest first.
    pub fn event(&mut self) -> Option<Event> {
        if self.waiting == 0 {
            return None;
        }
        let e = self.events[self.first as usize];
        self.first = (self.first + 1) % EVENTS as u8;
        self.waiting -= 1;
        Some(e)
    }

    fn tell(&mut self, e: Event) {
        if self.waiting as usize == EVENTS {
            self.event();
        }
        self.events[(self.first + self.waiting) as usize % EVENTS] = e;
        self.waiting += 1;
    }

    /// The first thing that went wrong since the last call.
    pub fn fault(&mut self) -> Option<Fault> {
        match core::mem::take(&mut self.fault) {
            1 => Some(Fault::Endless),
            2 => Some(Fault::Full),
            3 => Some(Fault::Lost),
            _ => None,
        }
    }

    fn wrong(&mut self, f: Fault) {
        if self.fault == 0 {
            self.fault = f as u8;
        }
    }

    /// What there is to see now.
    pub fn scene(&self, out: &mut Scene) {
        let s = &self.s;
        (out.room, out.hero, out.ended) = (s.room, s.hero, s.ended);
        out.actors.clear();
        for (id, b) in s.actors.iter().enumerate().filter(|(_, b)| b.room == s.room && b.room != NO) {
            out.actors.push(ActorNow {
                id: id as u8,
                facing: Facing::of(b.facing),
                clip: b.shown,
                x: (b.at.x + 8) >> 4,
                y: (b.at.y + 8) >> 4,
                size: self.size_at(b.room, b.at.y) as u16,
                ticks: b.shown_time,
                stride: b.stride,
            });
        }
        if s.room != NO {
            let room = self.story.room(s.room);
            for i in room.first as usize..room.first as usize + room.objects as usize {
                out.states[i] = if s.hidden[i] { NO } else { s.states[i] };
            }
        }
        out.items.clear();
        s.items[..s.held as usize].iter().for_each(|i| _ = out.items.push(*i));
        out.saying.clear();
        for p in s.speech().iter().filter(|p| p.heard) {
            out.saying.push(Saying { who: p.who, text: p.text, part: p.part });
        }
        out.choices.clear();
        let talk = self.choosing();
        if let Some((_, talk)) = talk {
            s.choice[..s.choices as usize].iter().for_each(|i| _ = out.choices.push(self.story.choice(talk, *i).text));
        }
        out.locked = s.ended || (talk.is_none() && self.locked());
        out.look = s.look.map(|at| (at.x >> 4, at.y >> 4));
        out.fade = (s.fade >> 8) as u8;
    }

    /// How large an actor is at this height (in 1/16 dots) of a room.
    fn size_at(&self, room: u8, y: i16) -> i32 {
        let at = self.story.room(room).sizes as usize;
        let (n, list) = (self.story.0[at] as usize, &self.story.0[at + 1..]);
        let get = |i: usize| ami_contract::word(list, i * 2) as i16 as i32;
        let y = y as i32;
        for i in 0..n {
            let (y1, s1) = (get(i * 2) * 16, get(i * 2 + 1));
            if y1 >= y {
                if i == 0 {
                    return s1;
                }
                let (y0, s0) = (get(i * 2 - 2) * 16, get(i * 2 - 1));
                return if y1 > y0 { s0 + (s1 - s0) * (y - y0) / (y1 - y0) } else { s1 };
            }
        }
        if n == 0 { FULL } else { get(n * 2 - 1) }
    }

    /// The object, if it is here and to be seen.
    fn object_here(&self, nr: u8) -> Option<Object> {
        (self.is_in(nr, self.s.room) && !self.s.hidden[nr as usize]).then(|| self.story.object(nr))
    }

    fn is_in(&self, object: u8, room: u8) -> bool {
        room != NO && {
            let r = self.story.room(room);
            object >= r.first && object - r.first < r.objects
        }
    }

    /// Whether this thing is here: in the room shown or in the satchel.
    fn find(&self, thing: Thing) -> bool {
        match thing.kind() {
            ThingKind::Object => self.is_in(thing.nr(), self.s.room) && !self.s.hidden[thing.nr() as usize],
            ThingKind::Actor => self.s.room != NO && self.body(thing.nr()).is_some_and(|b| b.room == self.s.room),
            ThingKind::Item => self.s.holds(thing.nr()),
            ThingKind::None => false,
        }
    }

    fn body(&self, who: u8) -> Option<&Body> {
        self.s.actors.get(who as usize)
    }

    /// What lies under a dot of the room, as `adv_core::Game::hit`: of objects the smallest; an actor who stands in front of it goes
    /// first. The hero is never in the way.
    pub fn hit(&self, x: i16, y: i16) -> Thing {
        let mut found = Thing::NONE;
        if self.s.room == NO {
            return found;
        }
        let (room, mut size, mut foot) = (self.story.room(self.s.room), i32::MAX, i16::MIN);
        for nr in room.first..room.first + room.objects {
            if self.s.hidden[nr as usize] {
                continue;
            }
            let o = self.story.object(nr);
            let large = o.w as i32 * o.h as i32;
            if x >= o.x && x < o.x + o.w && y >= o.y && y < o.y + o.h && large < size {
                (found, size, foot) = (Thing::object(nr), large, (o.y + o.h) * 16);
            }
        }
        for nr in (0..self.story.actors()).filter(|nr| *nr != self.s.hero) {
            let at = self.s.actors[nr as usize].at.y;
            if at >= foot && self.covers(nr, x, y).is_some() {
                (found, foot) = (Thing::actor(nr), at);
            }
        }
        found
    }

    /// Whether the hero is seen there, for a player who has a verb or a thing in hand for them. `thing`: what `hit` found; small
    /// things keep going first, they are clicked through the hero.
    pub fn hit_hero(&self, x: i16, y: i16, thing: Thing) -> bool {
        let small = |size: i32| match thing.kind() {
            ThingKind::None => false,
            ThingKind::Object => {
                let o = self.story.object(thing.nr());
                (o.w as i32 * o.h as i32) < size
            }
            _ => true,
        };
        self.covers(self.s.hero, x, y).is_some_and(|size| !small(size))
    }

    /// How large the box of an actor is, when it covers a dot of the room shown.
    fn covers(&self, who: u8, x: i16, y: i16) -> Option<i32> {
        let b = self.body(who).filter(|b| b.room == self.s.room)?;
        let (a, size) = (self.story.actor(who), self.size_at(b.room, b.at.y));
        // In 1/16 dots.
        let (w, h) = (a.wide as i32 * size / 16, a.tall as i32 * size / 16);
        let (dx, dy) = Spot::dots(x, y).away(b.at);
        (dx.abs() * 2 <= w && dy <= 0 && -dy <= h).then_some((w >> 4) * (h >> 4))
    }

    /// The verb of a plain click, for the sentence. None: go there and through it.
    pub fn likely(&self, thing: Thing) -> Option<u8> {
        let own = match thing.kind() {
            ThingKind::Object => {
                let o = self.story.object(thing.nr());
                if o.flags & EXIT != 0 && !self.has_plain(o.answers, o.default_verb) {
                    return None;
                }
                o.default_verb
            }
            ThingKind::Actor => self.story.actor(thing.nr()).default_verb,
            ThingKind::Item => self.joining().unwrap_or(LOOK),
            ThingKind::None => return None,
        };
        Some(if own == NO { LOOK } else { own })
    }

    fn has_plain(&self, answers: u16, verb: u8) -> bool {
        verb != NO && self.look_up(answers, verb, Thing::NONE).is_some()
    }

    /// The first verb that puts two things together.
    pub fn joining(&self) -> Option<u8> {
        (0..self.story.verbs()).find(|v| self.story.verb(*v).1 != NONE)
    }

    /// Whether `Input::SkipScene` would do anything now.
    pub fn skippable(&self) -> bool {
        self.choosing().is_none() && self.s.threads.iter().any(|t| t.id != 0 && t.cut().is_some())
    }

    /// Whether the player should wait: the hero acts or walks, or there is a talk or a cutscene. Not while choosing.
    pub fn busy(&self) -> bool {
        let acting = || self.s.threads.iter().any(|t| t.id != 0 && (t.kind == Kind::Player || t.holds()));
        !self.s.ended && self.choosing().is_none() && (acting() || self.body(self.s.hero).is_some_and(|b| b.walk.is_some()))
    }

    /// Diagnostics, read-only (no behaviour): runs the serialiser `save` runs, into `to`, and reports what it saw, before it
    /// clamps anything: [held, choices, speaking, deepest thread, largest thread kind, largest wait why, largest frame what,
    /// bytes the game takes (counted past the end of `to` too), 1 when the game is kept]. The DOS player prints them when a save
    /// fails.
    pub fn save_report(&mut self, to: &mut [u8]) -> [u32; 9] {
        let (mut kind, mut why, mut what, mut deep) = (0u32, 0u32, 0u32, 0u32);
        for t in self.s.threads.iter().filter(|t| t.id != 0) {
            kind = kind.max(t.kind as u32);
            why = why.max(t.wait.why as u32);
            deep = deep.max(u32::from(t.deep));
            for f in &t.frames[..(t.deep as usize).min(t.frames.len())] {
                what = what.max(f.what as u32);
            }
        }
        let before = [u32::from(self.s.held), u32::from(self.s.choices), u32::from(self.s.speaking)];
        let mut tape = Tape::to(to);
        let good = self.s.all(&mut tape, &self.story);
        [before[0], before[1], before[2], deep, kind, why, what, tape.at as u32, u32::from(good)]
    }

    /// Writes the game down and tells how many bytes it took, up to [`SAVED`]. 0: `to` is too short.
    pub fn save(&mut self, to: &mut [u8]) -> usize {
        let mut tape = Tape::to(to);
        let good = self.s.all(&mut tape, &self.story);
        if good { tape.at } else { 0 }
    }

    /// Goes on from there. The first events are `Entered` with the room shown, and `Music` if there was any. `false`: damaged, and there
    /// is no game now. Whether it is of the same story is for `disk::open` to say.
    pub fn load(&mut self, story: Story<'a>, words: Words<'a>, from: &[u8]) -> bool {
        self.clear(story, words);
        let mut tape = Tape::from(from);
        let good = self.s.all(&mut tape, &story) && tape.at == from.len();
        let (room, music) = (self.s.room, self.s.music);
        if !good || self.s.hero >= story.actors() || (room >= story.rooms() && room != NO) {
            self.clear(story, words);
            return false;
        }
        if room != NO {
            self.tell(Event::Entered(room));
        }
        if music != NO {
            self.tell(Event::Music(Some(music)));
        }
        true
    }
}

#[cfg(test)]
#[path = "../check/same.rs"]
mod same;
