//! All that changes while a game runs, and how it is written down. The names are those of `adv-core/src/state.rs`; what is a list
//! of any length there has a fixed number of places here.
use crate::walk::{Spot, Way};
use ami_contract::{
    scene::{ITEMS, OBJECTS, Thing},
    story::{NO, NONE, STAND, Story},
};

/// How many actors, vars, `turns` and `any`, options, rooms and scripts a story may have.
pub const ACTORS: usize = 8;
pub const VARS: usize = 64;
pub const MEMORIES: usize = 128;
pub const OPTIONS: usize = 256;
pub const ROOMS: usize = 32;
/// Options in one talk.
pub const CHOICES: usize = ami_contract::scene::CHOICES;
/// Scripts that run at once, and blocks within blocks in each.
pub const THREADS: usize = 8;
pub const FRAMES: usize = 24;
/// Where the picture is all black.
pub const DARK: u16 = 1 << 14;

/// What a script has on its stack. The first word of each says what `at` is.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(u8)]
pub enum What {
    /// The place of the next statement; 0: the block is empty.
    #[default]
    Block = 0,
    /// A talk by its number.
    Talk = 1,
    /// What the player asked for, in [`State::act`].
    Act = 2,
    /// `put`: the place behind the number of that statement.
    Put = 3,
    /// Through an exit: the hero in the high half, the object in the low one.
    Out = 4,
    /// The hero is to be another actor.
    Lead = 5,
}

/// The first block of an answer, a script and so on: `return` leaves it.
pub const ROOT: u8 = 1;
/// A cutscene.
pub const CUT: u8 = 2;
/// Of a talk: its first block has run. Of `put` and its like: `leave` of the old room has.
pub const DONE: u8 = 4;

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Frame {
    pub what: What,
    pub flags: u8,
    pub at: u16,
}

impl Frame {
    pub fn new(what: What, flags: u8, at: u16) -> Frame {
        Frame { what, flags, at }
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(u8)]
pub enum Why {
    #[default]
    No = 0,
    /// `id`: ticks left
    Time = 1,
    Line = 2,
    Walk = 3,
    Clip = 4,
    Fade = 5,
    /// One of [`State::choice`].
    Choice = 6,
    /// Until the `enter` script of a new room lets go.
    Enter = 7,
    /// Until nobody else has a cutscene or a talk.
    Turn = 8,
    /// Until `who` is not needed for the words of a script that goes first.
    Voice = 9,
}

/// What a script waits for.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Wait {
    pub why: Why,
    pub who: u8,
    pub id: u32,
}

impl Wait {
    pub fn new(why: Why, who: u8, id: u32) -> Wait {
        Wait { why, who, id }
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(u8)]
pub enum Kind {
    #[default]
    Start = 0,
    /// The player's last action. The next one ends it.
    Player = 1,
    /// `enter` of the room shown. Ends when the hero leaves.
    Room = 2,
    /// Begun with `start`.
    Side = 3,
}

#[derive(Clone, Copy, Debug)]
pub struct Thread {
    /// 0: this place is free. Else they run in the order of these numbers.
    pub id: u32,
    pub kind: Kind,
    /// The script begun with `start`, or [`NO`].
    pub name: u8,
    pub deep: u8,
    pub wait: Wait,
    pub frames: [Frame; FRAMES],
}

impl Thread {
    pub fn frames(&self) -> &[Frame] {
        &self.frames[..self.deep as usize]
    }
    /// Where its outermost cutscene lies on the stack.
    pub fn cut(&self) -> Option<u8> {
        self.frames().iter().position(|f| f.flags & CUT != 0).map(|i| i as u8)
    }
    /// In a cutscene, a talk or on the way out of a room: the player can not walk away.
    pub fn holds(&self) -> bool {
        self.frames().iter().any(|f| f.flags & (CUT | DONE) != 0 || f.what == What::Talk)
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Walk {
    pub id: u32,
    /// The script that ordered it, 0 for a click on the floor.
    pub by: u32,
    /// How to look at the end, or [`NO`].
    pub arrive: u8,
    pub way: Way,
    /// The straight piece one is on: where it began, what it adds, how long it is (as effort, 0: not begun) and how much of it
    /// is done, in 1/256.
    pub from: Spot,
    pub along: Spot,
    pub far: u16,
    pub gone: u32,
    /// How much a tick adds to the stride.
    pub pace: u16,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Clip {
    pub id: u32,
    pub by: u32,
    pub name: u8,
    pub hold: bool,
    pub time: u16,
    pub length: u16,
}

#[derive(Clone, Copy, Debug)]
pub struct Body {
    /// Or [`NO`].
    pub room: u8,
    pub facing: u8,
    pub at: Spot,
    pub walk: Option<Walk>,
    pub clip: Option<Clip>,
    pub shown: u8,
    pub shown_time: u16,
    pub stride: u32,
}

/// A line that is said. One actor has one at most.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Speech {
    pub id: u32,
    pub by: u32,
    pub who: u8,
    /// False: said in another room.
    pub heard: bool,
    pub part: u8,
    pub text: u16,
    /// Ticks until the next part.
    pub left: u16,
}

/// What the player asked for: walk there, then answer.
#[derive(Clone, Copy, Debug)]
pub struct Act {
    pub verb: u8,
    pub target: Thing,
    pub with: Thing,
    pub tries: u8,
    /// Where the last walk was to end, and where the target stood then.
    pub went: Option<(Spot, Spot)>,
}

#[cfg_attr(test, derive(Clone))]
pub struct State {
    pub hero: u8,
    pub room: u8,
    /// The room whose first `enter` still runs: not yet "visited".
    pub fresh: u8,
    pub ended: bool,
    pub actors: [Body; ACTORS],
    pub states: [u8; OBJECTS],
    pub hidden: [bool; OBJECTS],
    pub items: [u8; ITEMS],
    pub held: u8,
    pub vars: [i32; VARS],
    /// `turns`: how often it was asked. `any`: the last one and 1.
    pub memories: [u8; MEMORIES],
    /// A bit for each option that is gone, for each room one has been in.
    pub used: [u8; OPTIONS / 8],
    pub visited: u32,
    pub threads: [Thread; THREADS],
    pub act: Act,
    /// The options on offer.
    pub choice: [u8; CHOICES],
    pub choices: u8,
    pub speech: [Speech; ACTORS],
    pub speaking: u8,
    pub next: u32,
    pub random: u64,
    pub look: Option<Spot>,
    pub look_by: u32,
    pub fade: u16,
    pub fade_goal: u16,
    pub fade_rate: u16,
    pub fade_by: u32,
    pub music: u8,
}

impl State {
    pub const EMPTY: State = {
        const FREE: Thread = Thread {
            id: 0,
            kind: Kind::Start,
            name: NO,
            deep: 0,
            wait: Wait { why: Why::No, who: 0, id: 0 },
            frames: [Frame { what: What::Block, flags: 0, at: 0 }; FRAMES],
        };
        const AWAY: Body =
            Body { room: NO, facing: 0, at: Spot { x: 0, y: 0 }, walk: None, clip: None, shown: STAND, shown_time: 0, stride: 0 };
        const SILENT: Speech = Speech { id: 0, by: 0, who: 0, heard: false, part: 0, text: 0, left: 0 };
        State {
            hero: NO,
            room: NO,
            fresh: NO,
            ended: false,
            actors: [AWAY; ACTORS],
            states: [0; OBJECTS],
            hidden: [false; OBJECTS],
            items: [0; ITEMS],
            held: 0,
            vars: [0; VARS],
            memories: [0; MEMORIES],
            used: [0; OPTIONS / 8],
            visited: 0,
            threads: [FREE; THREADS],
            act: Act { verb: NO, target: Thing(NONE), with: Thing(NONE), tries: 0, went: None },
            choice: [0; CHOICES],
            choices: 0,
            speech: [SILENT; ACTORS],
            speaking: 0,
            next: 1,
            random: 0,
            look: None,
            look_by: 0,
            fade: 0,
            fade_goal: 0,
            fade_rate: 0,
            fade_by: 0,
            music: NO,
        }
    };

    /// What the story says about its beginning.
    pub fn begin(&mut self, story: &Story, seed: u64) {
        (self.hero, self.random) = (story.hero(), seed);
        for (nr, v) in self.vars.iter_mut().enumerate().take(story.vars() as usize) {
            *v = story.var(nr as u8);
        }
        for nr in 0..story.objects() {
            let o = story.object(nr);
            self.states[nr as usize] = o.state;
            self.hidden[nr as usize] = o.flags & ami_contract::story::HIDDEN != 0;
        }
    }
    pub fn speech(&self) -> &[Speech] {
        &self.speech[..self.speaking as usize]
    }
    /// Takes away the lines of which `gone` is true.
    pub fn hush(&mut self, gone: impl Fn(&Speech) -> bool) {
        let mut kept = 0;
        for i in 0..self.speaking as usize {
            if !gone(&self.speech[i]) {
                self.speech[kept] = self.speech[i];
                kept += 1;
            }
        }
        self.speaking = kept as u8;
    }
    pub fn holds(&self, item: u8) -> bool {
        self.items[..self.held as usize].contains(&item)
    }
    pub fn thread(&self, id: u32) -> Option<usize> {
        self.threads.iter().position(|t| t.id == id && id != 0)
    }

    /// Goes through everything that is saved, always in the same order: `tape` writes it down or reads it. False: it is damaged
    /// or does not fit.
    pub fn all(&mut self, tape: &mut Tape, story: &Story) -> bool {
        tape.byte(&mut self.hero);
        tape.byte(&mut self.room);
        tape.byte(&mut self.fresh);
        tape.yes(&mut self.ended);
        for b in &mut self.actors[..story.actors() as usize] {
            tape.byte(&mut b.room);
            tape.byte(&mut b.facing);
            tape.spot(&mut b.at);
            tape.byte(&mut b.shown);
            tape.half(&mut b.shown_time);
            tape.long(&mut b.stride);
            tape.maybe(&mut b.walk, |tape, w| {
                tape.long(&mut w.id);
                tape.long(&mut w.by);
                tape.byte(&mut w.arrive);
                tape.byte(&mut w.way.corner);
                tape.byte(&mut w.way.last);
                tape.maybe(&mut w.way.first, Tape::spot);
                tape.maybe(&mut w.way.end, Tape::spot);
                tape.maybe(&mut w.way.then, Tape::spot);
                tape.spot(&mut w.from);
                tape.spot(&mut w.along);
                tape.half(&mut w.far);
                tape.long(&mut w.gone);
                tape.half(&mut w.pace);
            });
            tape.maybe(&mut b.clip, |tape, c| {
                tape.long(&mut c.id);
                tape.long(&mut c.by);
                tape.byte(&mut c.name);
                tape.yes(&mut c.hold);
                tape.half(&mut c.time);
                tape.half(&mut c.length);
            });
        }
        for i in 0..story.objects() as usize {
            tape.byte(&mut self.states[i]);
            tape.yes(&mut self.hidden[i]);
        }
        tape.count(&mut self.held, ITEMS);
        self.items[..self.held as usize].iter_mut().for_each(|i| tape.byte(i));
        for v in &mut self.vars[..story.vars() as usize] {
            let mut n = *v as u32;
            tape.long(&mut n);
            *v = n as i32;
        }
        self.memories[..story.memories() as usize].iter_mut().for_each(|m| tape.byte(m));
        self.used[..(story.options() as usize).div_ceil(8)].iter_mut().for_each(|u| tape.byte(u));
        tape.long(&mut self.visited);
        for t in &mut self.threads {
            tape.long(&mut t.id);
            if t.id == 0 {
                continue;
            }
            let (mut kind, mut why) = (t.kind as u8, t.wait.why as u8);
            tape.count(&mut kind, 3);
            tape.count(&mut why, 9);
            // SAFETY: these numbers have no gap, and `count` keeps them in their bounds.
            (t.kind, t.wait.why) = unsafe { (core::mem::transmute::<u8, Kind>(kind), core::mem::transmute::<u8, Why>(why)) };
            tape.byte(&mut t.name);
            tape.byte(&mut t.wait.who);
            tape.long(&mut t.wait.id);
            tape.count(&mut t.deep, FRAMES);
            for f in &mut t.frames[..t.deep as usize] {
                let mut what = f.what as u8;
                tape.count(&mut what, 5);
                // SAFETY: as above.
                f.what = unsafe { core::mem::transmute::<u8, What>(what) };
                tape.byte(&mut f.flags);
                tape.half(&mut f.at);
            }
        }
        tape.byte(&mut self.act.verb);
        tape.half(&mut self.act.target.0);
        tape.half(&mut self.act.with.0);
        tape.byte(&mut self.act.tries);
        tape.maybe(&mut self.act.went, |tape, w| {
            tape.spot(&mut w.0);
            tape.spot(&mut w.1);
        });
        tape.count(&mut self.choices, CHOICES);
        self.choice[..self.choices as usize].iter_mut().for_each(|c| tape.byte(c));
        tape.count(&mut self.speaking, ACTORS);
        for p in &mut self.speech[..self.speaking as usize] {
            tape.long(&mut p.id);
            tape.long(&mut p.by);
            tape.byte(&mut p.who);
            tape.yes(&mut p.heard);
            tape.byte(&mut p.part);
            tape.half(&mut p.text);
            tape.half(&mut p.left);
        }
        tape.long(&mut self.next);
        let (mut high, mut low) = ((self.random >> 32) as u32, self.random as u32);
        tape.long(&mut high);
        tape.long(&mut low);
        self.random = (high as u64) << 32 | low as u64;
        tape.maybe(&mut self.look, Tape::spot);
        tape.long(&mut self.look_by);
        tape.half(&mut self.fade);
        tape.half(&mut self.fade_goal);
        tape.half(&mut self.fade_rate);
        tape.long(&mut self.fade_by);
        tape.byte(&mut self.music);
        tape.good
    }
}

/// Writes numbers down one after another, or reads them back.
pub struct Tape<'a> {
    pub at: usize,
    good: bool,
    bytes: Bytes<'a>,
}

enum Bytes<'a> {
    To(&'a mut [u8]),
    From(&'a [u8]),
}

impl<'a> Tape<'a> {
    pub fn to(b: &'a mut [u8]) -> Tape<'a> {
        Tape { at: 0, good: true, bytes: Bytes::To(b) }
    }
    pub fn from(b: &'a [u8]) -> Tape<'a> {
        Tape { at: 0, good: true, bytes: Bytes::From(b) }
    }
    pub fn byte(&mut self, v: &mut u8) {
        let done = match &mut self.bytes {
            Bytes::To(b) => b.get_mut(self.at).map(|b| *b = *v),
            Bytes::From(b) => b.get(self.at).map(|b| *v = *b),
        };
        self.good &= done.is_some();
        self.at += 1;
    }
    pub fn half(&mut self, v: &mut u16) {
        let mut b = v.to_be_bytes();
        b.iter_mut().for_each(|b| self.byte(b));
        *v = u16::from_be_bytes(b);
    }
    pub fn long(&mut self, v: &mut u32) {
        let mut b = v.to_be_bytes();
        b.iter_mut().for_each(|b| self.byte(b));
        *v = u32::from_be_bytes(b);
    }
    fn yes(&mut self, v: &mut bool) {
        let mut b = *v as u8;
        self.byte(&mut b);
        *v = b != 0;
    }
    /// A number that must not be more than `most`.
    fn count(&mut self, v: &mut u8, most: usize) {
        self.byte(v);
        if *v as usize > most {
            (*v, self.good) = (0, false);
        }
    }
    fn spot(&mut self, v: &mut Spot) {
        let (mut x, mut y) = (v.x as u16, v.y as u16);
        self.half(&mut x);
        self.half(&mut y);
        *v = Spot { x: x as i16, y: y as i16 };
    }
    fn maybe<T: Default>(&mut self, v: &mut Option<T>, rest: impl FnOnce(&mut Self, &mut T)) {
        let mut some = v.is_some();
        self.yes(&mut some);
        if !some {
            *v = None;
            return;
        }
        rest(self, v.get_or_insert_with(T::default));
    }
}
