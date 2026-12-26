//! Scripts. A script is a stack of frames and one thing it waits for; nothing else remembers where it is.
use crate::{Fault, Game, LOOK, USE, state::*, time, walk::Spot};
use ami_contract::{
    scene::{Event, Thing, ThingKind},
    story::{EXIT, Ex, NO, NONE, ONCE, Op, STAND, Story},
    word,
};

/// Statements in one go before a script counts as endless.
const STEPS: u16 = 20_000;
/// How often the hero sets out after somebody who does not stand still, and how often when scripts keep leading them away.
const AFTER: u8 = 4;
const TRIES: u8 = 20;
/// Of an expression.
pub(crate) const STACK: usize = 8;

/// Flags of statements.
const WAIT: u8 = 1;
const HOLD: u8 = 2;

/// Reads the bytes of a block one after another.
pub(crate) struct Code<'a> {
    pub b: &'a [u8],
    pub at: usize,
}

impl<'a> Code<'a> {
    pub fn new(story: Story<'a>, at: u16) -> Code<'a> {
        Code { b: story.0, at: at as usize }
    }
    pub fn byte(&mut self) -> u8 {
        self.at += 1;
        self.b[self.at - 1]
    }
    pub fn word(&mut self) -> u16 {
        self.at += 2;
        word(self.b, self.at - 2)
    }
    pub fn dots(&mut self) -> Spot {
        let x = self.word() as i16;
        Spot::dots(x, self.word() as i16)
    }
}

impl<'a> Game<'a> {
    // ---------- small helpers ----------

    pub(crate) fn id(&mut self) -> u32 {
        self.s.next += 1;
        self.s.next - 1
    }

    /// splitmix64
    fn dice(&mut self, sides: u8) -> u8 {
        self.s.random = self.s.random.wrapping_add(0x9e3779b97f4a7c15);
        let mut z = self.s.random;
        z = (z ^ (z >> 30)).wrapping_mul(0xbf58476d1ce4e5b9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94d049bb133111eb);
        ((z ^ (z >> 31)) % sides.max(1) as u64) as u8
    }

    /// `room`: whether the `enter` of a room asks. Leaves `code` behind the expression.
    pub(crate) fn eval(&self, room: bool, code: &mut Code) -> i32 {
        let s = &self.s;
        let mut stack = [0i32; STACK];
        let mut n = 0;
        loop {
            let v = match Ex::of(code.byte()) {
                None | Some(Ex::Over) => return stack[0],
                Some(Ex::Small) => code.byte() as i8 as i32,
                Some(Ex::Number) => (code.word() as i32) << 16 | code.word() as i32,
                Some(Ex::Var) => s.vars[code.byte() as usize],
                Some(Ex::Has) => s.holds(code.byte()) as i32,
                Some(Ex::StateOf) => s.states[code.byte() as usize] as i32,
                Some(Ex::In) => {
                    let who = code.byte();
                    (s.actors[who as usize].room == code.byte()) as i32
                }
                Some(Ex::Visited) => {
                    let r = code.byte();
                    // For the first `enter` itself this is the first visit.
                    (s.visited >> r & 1 != 0 && !(s.fresh == r && room)) as i32
                }
                Some(Ex::Not) => {
                    n -= 1;
                    (stack[n] == 0) as i32
                }
                Some(two) => {
                    n -= 2;
                    let (a, b) = (stack[n], stack[n + 1]);
                    match two {
                        Ex::And => (a != 0 && b != 0) as i32,
                        Ex::Or => (a != 0 || b != 0) as i32,
                        Ex::Same => (a == b) as i32,
                        Ex::Differs => (a != b) as i32,
                        Ex::Less => (a < b) as i32,
                        Ex::More => (a > b) as i32,
                        Ex::Plus => a.saturating_add(b),
                        _ => a.saturating_sub(b),
                    }
                }
            };
            stack[n] = v;
            n += 1;
        }
    }

    // ---------- threads ----------

    /// 0: there is no place left.
    pub(crate) fn spawn(&mut self, kind: Kind, name: u8, frame: Frame) -> u32 {
        let id = self.id();
        let Some(t) = self.s.threads.iter_mut().find(|t| t.id == 0) else {
            self.wrong(Fault::Full);
            return 0;
        };
        (t.id, t.kind, t.name, t.deep, t.wait, t.frames[0]) = (id, kind, name, 1, Wait::default(), frame);
        id
    }

    /// Drops the frames from `len` on.
    fn shrink(&mut self, me: usize, len: usize) {
        let t = &mut self.s.threads[me];
        if (len as u8) < t.deep {
            t.deep = len as u8;
            if self.skip.is_some_and(|(id, at)| id == t.id && at as usize >= len) {
                self.skip = None;
            }
        }
    }

    /// Puts a frame on the stack. An empty block is over at once and needs none.
    pub(crate) fn push(&mut self, me: usize, frame: Frame) {
        if frame.what == What::Block && frame.at == 0 {
            return;
        }
        let t = &mut self.s.threads[me];
        if let Some(place) = t.frames.get_mut(t.deep as usize) {
            *place = frame;
            t.deep += 1;
        } else {
            self.wrong(Fault::Full);
            self.kill(me);
        }
    }

    fn inner(&mut self, me: usize, flags: u8, at: u16) {
        self.push(me, Frame::new(What::Block, flags, at));
    }

    fn wait(&mut self, me: usize, why: Why, who: u8, id: u32) {
        self.s.threads[me].wait = Wait::new(why, who, id);
    }

    /// Ends a script before its end, and undoes what only its rest would have undone.
    fn kill(&mut self, me: usize) {
        self.shrink(me, 0);
        let id = self.s.threads[me].id;
        self.s.hush(|p| p.by == id);
        for b in &mut self.s.actors {
            b.clip.take_if(|c| c.by == id);
        }
        if self.s.fade_by == id && self.s.fade_goal > 0 {
            (self.s.fade_goal, self.s.fade_rate, self.s.fade_by) = (0, DARK / 20 + 1, 0);
        }
        if self.s.look_by == id {
            self.s.look = None;
        }
        self.finished(me);
    }

    fn finished(&mut self, me: usize) {
        if self.s.threads[me].kind == Kind::Room {
            self.s.fresh = NO;
        }
    }

    /// Ends all scripts but `me` for which `which` is true.
    pub(crate) fn kill_where(&mut self, me: Option<usize>, which: impl Fn(&Thread) -> bool) {
        for i in 0..THREADS {
            if Some(i) != me && self.s.threads[i].id != 0 && which(&self.s.threads[i]) {
                self.kill(i);
                self.s.threads[i].id = 0;
            }
        }
    }

    /// Ends the player's action for the sake of script `me`, unless it is what `me` works for.
    fn kill_action(&mut self, me: usize) {
        let by = self.s.threads[me].id;
        // There is one action at most.
        let action = self.s.threads.iter().position(|t| t.id != 0 && t.id != by && t.kind == Kind::Player);
        let ended = action.filter(|&i| !self.serves(i, by)).map_or(0, |i| self.s.threads[i].id);
        if ended != 0 {
            self.kill_where(Some(me), |t| t.id == ended);
        }
        // What the player ordered is over, the walk too.
        self.s.actors[self.s.hero as usize].walk.take_if(|w| w.by == ended || w.by == 0);
    }

    /// Whether script `i` waits for the one with the number `id`: for the `enter` of a room it brought the hero to, or that `enter`
    /// for the next one.
    fn serves(&self, mut i: usize, id: u32) -> bool {
        while self.s.threads[i].wait.why == Why::Enter {
            let next = self.s.threads[i].wait.id;
            if next == id {
                return true;
            }
            let Some(n) = self.s.thread(next) else { return false };
            i = n;
        }
        false
    }

    pub(crate) fn locked(&self) -> bool {
        self.s.threads.iter().any(|t| t.id != 0 && t.holds())
    }

    /// The script that waits for the player to choose, and its talk.
    pub(crate) fn choosing(&self) -> Option<(usize, u8)> {
        let i = self.s.threads.iter().position(|t| t.id != 0 && t.wait.why == Why::Choice)?;
        self.s.threads[i].frames().last().map(|f| (i, f.at as u8))
    }

    /// Whether another script has the stage.
    fn barred(&self, me: usize) -> bool {
        let id = self.s.threads[me].id;
        (0..THREADS).any(|i| {
            let t = &self.s.threads[i];
            i != me && t.id != 0 && t.holds() && !self.serves(i, id)
        })
    }

    /// Whether a script that runs by the way has to let another one speak first.
    fn hushed(&self, me: usize, who: u8) -> bool {
        let id = self.s.threads[me].id;
        self.s.speech().iter().any(|p| p.who == who && p.by != id)
            || (0..THREADS).any(|i| {
                let t = &self.s.threads[i];
                i != me
                    && t.id != 0
                    && (t.kind == Kind::Player || t.holds())
                    && !self.serves(i, id)
                    // The hero is wanted all the time, but for pauses: a cutscene may wait for just this script.
                    && ((who == self.s.hero && !matches!(t.wait.why, Why::Time | Why::Enter)) || self.ready(i))
            })
    }

    /// Whether the `enter` of a room, and of every room it leads on to, is done with the player.
    fn lets_go(&self, mut id: u32) -> bool {
        loop {
            let Some(i) = self.s.thread(id) else { return true };
            let t = &self.s.threads[i];
            match t.wait.why {
                _ if t.holds() => return false,
                Why::Line | Why::Turn | Why::Voice => return false,
                Why::Enter => id = t.wait.id,
                _ => return true,
            }
        }
    }

    fn ready(&self, i: usize) -> bool {
        let Wait { why, who, id } = self.s.threads[i].wait;
        let body = &self.s.actors[who as usize % ACTORS];
        match why {
            Why::No => true,
            Why::Time => id == 0,
            Why::Line => self.s.speech().iter().all(|p| p.id != id),
            Why::Walk => body.walk.as_ref().is_none_or(|w| w.id != id),
            Why::Clip => body.clip.as_ref().is_none_or(|c| c.id != id || c.time >= c.length),
            Why::Fade => self.s.fade == self.s.fade_goal,
            Why::Choice => false,
            Why::Enter => self.lets_go(id),
            Why::Turn => !self.barred(i),
            Why::Voice => !self.hushed(i, who),
        }
    }

    /// Runs every script until all of them wait.
    pub(crate) fn run(&mut self) {
        let mut budget = STEPS;
        loop {
            let (mut after, mut any) = (0, false);
            while let Some(me) = self.next_ready(after) {
                (after, any) = (self.s.threads[me].id, true);
                self.wait(me, Why::No, 0, 0);
                while self.s.threads[me].deep > 0 && self.s.threads[me].wait.why == Why::No && !self.s.ended {
                    if budget == 0 {
                        self.wrong(Fault::Endless);
                        self.kill(me);
                        break;
                    }
                    budget -= 1;
                    self.step(me);
                }
                if self.s.ended {
                    return self.pose();
                }
                if self.s.threads[me].deep == 0 {
                    self.finished(me);
                    self.s.threads[me].id = 0;
                }
                if budget == 0 {
                    return self.pose();
                }
            }
            if !any {
                return self.pose();
            }
        }
    }

    /// The one that can go on with the smallest number above `after`.
    fn next_ready(&self, after: u32) -> Option<usize> {
        let mut best: Option<usize> = None;
        for (i, t) in self.s.threads.iter().enumerate() {
            if t.id > after && best.is_none_or(|b| t.id < self.s.threads[b].id) && self.ready(i) {
                best = Some(i);
            }
        }
        best
    }

    fn step(&mut self, me: usize) {
        let t = &self.s.threads[me];
        let top = t.deep as usize - 1;
        let f = t.frames[top];
        match f.what {
            What::Block if f.at == 0 => self.shrink(me, top),
            What::Block => self.statement(me, top, f.at),
            What::Talk => {
                let talk = f.at as u8;
                let (open, first, count) = self.story.talk(talk);
                if f.flags & DONE == 0 {
                    self.s.threads[me].frames[top].flags |= DONE;
                    return self.inner(me, ROOT, open);
                }
                let room = t.kind == Kind::Room;
                let mut n = 0;
                for i in 0..count.min(CHOICES as u8) {
                    let o = self.story.choice(talk, i);
                    let nr = (first + i) as usize;
                    let gone = o.flags & ONCE != 0 && self.s.used[nr / 8] >> (nr % 8) & 1 != 0;
                    if !gone && (o.when == 0 || self.eval(room, &mut Code::new(self.story, o.when)) != 0) {
                        self.s.choice[n] = i;
                        n += 1;
                    }
                }
                if n == 0 {
                    self.shrink(me, top)
                } else {
                    self.s.choices = n as u8;
                    self.wait(me, Why::Choice, 0, 0)
                }
            }
            What::Act => {
                let Act { verb, target, with, .. } = self.s.act;
                // It may have gone away while the hero was on the way.
                let here = self.find(target) && (with == Thing::NONE || self.find(with));
                let there = match target.kind() {
                    _ if !here => None,
                    ThingKind::Item => Some(true),
                    _ => self.approach(me, target),
                };
                if there == Some(false) {
                    return;
                }
                self.shrink(me, top);
                if there.is_some()
                    && let Some(f) = self.answer(verb, target, with)
                {
                    self.push(me, f);
                }
            }
            What::Put | What::Out | What::Lead => self.moves(me, top, f),
        }
    }

    /// Changes an actor's room, or makes them the hero.
    fn moves(&mut self, me: usize, top: usize, f: Frame) {
        let (who, to) = match f.what {
            What::Put => {
                let mut c = Code::new(self.story, f.at);
                let (who, room, facing) = (c.byte(), c.byte(), c.byte());
                (who, Some((room, c.dots(), facing)))
            }
            What::Out => {
                let o = self.story.object(f.at as u8);
                ((f.at >> 8) as u8, Some((o.to, Spot::dots(o.at.0, o.at.1), o.to_facing)))
            }
            _ => (f.at as u8, None),
        };
        let room = to.map_or(self.s.actors[who as usize].room, |t| t.0);
        let goes = (to.is_none() || who == self.s.hero) && room != NO && room != self.s.room;
        if goes && !self.s.threads[me].holds() && self.barred(me) {
            // Whoever has the stage would lose it with the room.
            return self.wait(me, Why::Turn, 0, 0);
        }
        if goes && f.flags & DONE == 0 {
            self.s.threads[me].frames[top].flags |= DONE;
            if self.s.room != NO {
                let leave = self.story.room(self.s.room).leave;
                return self.inner(me, ROOT, leave);
            }
        }
        self.shrink(me, top);
        match to {
            None => self.s.hero = who,
            Some((room, at, facing)) => {
                let b = &mut self.s.actors[who as usize];
                (b.room, b.at, b.facing, b.walk, b.clip) = (room, at, facing, None, None);
            }
        }
        if goes {
            self.enter(me, room);
        }
    }

    fn enter(&mut self, me: usize, room: u8) {
        self.kill_where(Some(me), |t| t.kind == Kind::Room);
        let t = &mut self.s.threads[me];
        if t.kind == Kind::Room {
            t.kind = Kind::Side;
        }
        self.kill_action(me);
        self.s.fresh = if self.s.visited >> room & 1 == 0 { room } else { NO };
        self.s.visited |= 1 << room;
        self.s.room = room;
        self.s.look = None;
        self.tell(Event::Entered(room));
        let id = self.spawn(Kind::Room, NO, Frame::new(What::Block, ROOT, self.story.room(room).enter));
        self.wait(me, Why::Enter, 0, id);
    }

    /// Brings the hero to what the player clicked. `Some(true)`: there. `Some(false)`: on the way. `None`: given up.
    fn approach(&mut self, me: usize, target: Thing) -> Option<bool> {
        let hero = self.s.hero;
        let body = self.s.actors[hero as usize];
        let there = if target.kind() == ThingKind::Actor { self.s.actors[target.nr() as usize].at } else { Spot::default() };
        if let Some((end, then)) = self.s.act.went {
            if body.at == end && (then == there || self.s.act.tries >= AFTER) {
                self.turn_to(hero, target);
                return Some(true);
            }
            if self.s.act.tries >= TRIES {
                return None;
            }
            // Another script leads the hero somewhere or has them do something: that first.
            self.s.act.tries += 1;
            if let Some(w) = &body.walk {
                self.wait(me, Why::Walk, hero, w.id);
                return Some(false);
            } else if let Some(c) = body.clip.as_ref().filter(|c| c.time < c.length) {
                self.wait(me, Why::Clip, hero, c.id);
                return Some(false);
            }
        }
        let Some((spot, facing, exact)) = self.beside(hero, target) else { return Some(true) };
        let by = self.s.threads[me].id;
        let Some(id) = self.walk_to(hero, spot, facing, exact, by) else { return Some(true) };
        let end = self.s.actors[hero as usize].walk.as_ref().and_then(|w| w.way.goal());
        self.s.act.went = end.map(|e| (e, there));
        self.wait(me, Why::Walk, hero, id);
        Some(false)
    }

    /// Turns an actor towards another one; who walks looks where they go.
    fn turn_to(&mut self, who: u8, other: Thing) {
        if other.kind() == ThingKind::Actor && other.nr() != who {
            let at = self.s.actors[other.nr() as usize].at;
            let b = &mut self.s.actors[who as usize];
            b.facing = time::toward(b.at, at).unwrap_or(b.facing);
        }
    }

    /// Does the statement at this place.
    fn statement(&mut self, me: usize, top: usize, at: u16) {
        let mut c = Code::new(self.story, at);
        let Some(op) = Op::of(c.byte()) else { return self.shrink(me, top) };
        // Where to go on is written down before anything is done: that may put frames above this one, or take it away.
        macro_rules! after {
            () => {
                self.s.threads[me].frames[top].at = c.at as u16
            };
        }
        let id = self.s.threads[me].id;
        let room = self.s.threads[me].kind == Kind::Room;
        match op {
            Op::Over => self.shrink(me, top),
            Op::Say => {
                let (who, text) = (c.byte(), c.word());
                let t = &self.s.threads[me];
                if t.kind != Kind::Player && !t.holds() && self.hushed(me, who) {
                    return self.wait(me, Why::Voice, who, 0);
                }
                after!();
                self.say(me, who, text)
            }
            Op::Walk | Op::WalkNear => {
                let (who, flags) = (c.byte(), c.byte());
                let to = if op == Op::Walk { Some((c.dots(), NO, true)) } else { self.beside(who, Thing(c.word())) };
                after!();
                match to {
                    Some((spot, facing, exact)) if self.s.actors[who as usize].room != NO => {
                        if let Some(id) = self.walk_to(who, spot, facing, exact, id)
                            && flags & WAIT != 0
                        {
                            self.wait(me, Why::Walk, who, id);
                        }
                    }
                    _ => self.wrong(Fault::Lost),
                }
            }
            Op::Face => {
                let (who, to) = (c.byte(), c.byte());
                after!();
                let b = &mut self.s.actors[who as usize];
                match &mut b.walk {
                    Some(w) => w.arrive = to,
                    None => b.facing = to,
                }
            }
            Op::Play => {
                let (who, clip, flags) = (c.byte(), c.byte(), c.byte());
                after!();
                let nr = self.id();
                let length = word(self.story.0, self.story.actor(who).clips as usize + clip as usize * 2);
                let b = &mut self.s.actors[who as usize];
                (b.walk, b.shown_time) = (None, 0);
                // "stand" is what an actor does anyway: it ends a held clip.
                b.clip = (clip != STAND).then_some(Clip { id: nr, by: id, name: clip, hold: flags & HOLD != 0, time: 0, length });
                if flags & WAIT != 0 && clip != STAND {
                    self.wait(me, Why::Clip, who, nr);
                }
            }
            Op::Get => {
                let item = c.byte();
                after!();
                let s = &mut self.s;
                if !s.holds(item) && (s.held as usize) < s.items.len() {
                    s.items[s.held as usize] = item;
                    s.held += 1;
                    self.tell(Event::Got(item));
                }
            }
            Op::Lose => {
                let item = c.byte();
                after!();
                let s = &mut self.s;
                if let Some(i) = s.items[..s.held as usize].iter().position(|n| *n == item) {
                    s.items.copy_within(i + 1..s.held as usize, i);
                    s.held -= 1;
                    self.tell(Event::Lost(item));
                }
            }
            Op::Set => {
                let var = c.byte();
                let v = self.eval(room, &mut c);
                after!();
                self.s.vars[var as usize] = v;
            }
            Op::If => {
                let (then, other) = (c.word(), c.word());
                let yes = self.eval(room, &mut c) != 0;
                after!();
                self.inner(me, 0, if yes { then } else { other });
            }
            Op::While => {
                let body = c.word();
                if self.eval(room, &mut c) != 0 {
                    self.inner(me, 0, body);
                } else {
                    after!();
                }
            }
            Op::Turns | Op::Any => {
                let (memory, count, blocks) = (c.byte() as usize, c.byte(), c.at);
                c.at += count as usize * 2;
                after!();
                let past = self.s.memories[memory];
                let which = if op == Op::Turns {
                    past.min(count - 1)
                } else {
                    // `past` is the last one and 1. That one is left out.
                    let last = past != 0 && past <= count && count > 1;
                    let which = self.dice(count - last as u8);
                    which + (last && which >= past - 1) as u8
                };
                self.s.memories[memory] = which + 1;
                self.inner(me, 0, word(self.story.0, blocks + which as usize * 2));
            }
            Op::Put => {
                let from = c.at;
                c.at += 7;
                after!();
                self.push(me, Frame::new(What::Put, 0, from as u16));
            }
            Op::Remove => {
                let who = c.byte();
                after!();
                let b = &mut self.s.actors[who as usize];
                (b.room, b.walk, b.clip) = (NO, None, None);
            }
            Op::Hero => {
                let who = c.byte();
                after!();
                self.push(me, Frame::new(What::Lead, 0, who as u16));
            }
            Op::State => {
                let (object, to) = (c.byte(), c.byte());
                after!();
                self.s.states[object as usize] = to;
            }
            Op::Show | Op::Hide => {
                let object = c.byte();
                after!();
                self.s.hidden[object as usize] = op == Op::Hide;
            }
            Op::Wait => {
                // Even `wait 0` lets a little time pass, so that a loop with it is no endless one.
                let ticks = c.word().max(1);
                after!();
                self.wait(me, Why::Time, 0, ticks as u32);
            }
            Op::Cutscene => {
                let body = c.word();
                if !self.s.threads[me].holds() && self.barred(me) {
                    return self.wait(me, Why::Turn, 0, 0);
                }
                after!();
                self.kill_action(me);
                self.inner(me, CUT, body);
            }
            Op::Start => {
                let name = c.byte();
                after!();
                if !self.s.threads.iter().any(|t| t.id != 0 && t.name == name) {
                    self.spawn(Kind::Side, name, Frame::new(What::Block, ROOT, self.story.script(name)));
                }
            }
            Op::Stop => {
                let name = c.byte();
                after!();
                self.kill_where(Some(me), |t| t.name == name);
                if self.s.threads[me].name == name {
                    self.kill(me);
                }
            }
            Op::Call => {
                let name = c.byte();
                after!();
                self.inner(me, ROOT, self.story.script(name));
            }
            Op::Talk => {
                let talk = c.byte();
                if !self.s.threads[me].holds() && self.barred(me) {
                    return self.wait(me, Why::Turn, 0, 0);
                }
                after!();
                self.end_talk(me);
                self.kill_action(me);
                self.push(me, Frame::new(What::Talk, 0, talk as u16));
            }
            Op::EndTalk => {
                after!();
                self.end_talk(me);
            }
            Op::Sound => {
                let nr = c.byte();
                after!();
                if self.skip.is_none() {
                    self.tell(Event::Sound(nr));
                }
            }
            Op::Music => {
                let nr = c.byte();
                after!();
                if self.s.music != nr {
                    self.s.music = nr;
                    self.tell(Event::Music((nr != NO).then_some(nr)));
                }
            }
            Op::Look => {
                let x = c.word() as i16;
                let y = c.word() as i16;
                after!();
                (self.s.look, self.s.look_by) = ((x != i16::MIN).then(|| Spot::dots(x, y)), id);
            }
            Op::Fade => {
                let (out, ticks) = (c.byte() != 0, c.word());
                after!();
                let s = &mut self.s;
                (s.fade_goal, s.fade_by) = (if out { DARK } else { 0 }, id);
                if ticks == 0 {
                    s.fade = s.fade_goal;
                } else {
                    // Out of black, also when nothing made it black before.
                    if !out && s.fade == 0 {
                        s.fade = DARK;
                    }
                    s.fade_rate = DARK.div_ceil(ticks);
                }
                self.wait(me, Why::Fade, 0, 0);
            }
            Op::Return => {
                let start = self.s.threads[me].frames().iter().rposition(|f| f.flags & ROOT != 0 && f.what == What::Block);
                self.shrink(me, start.unwrap_or(0));
            }
            Op::End => {
                self.shrink(me, 0);
                let s = &mut self.s;
                s.threads.iter_mut().for_each(|t| t.id = 0);
                s.speaking = 0;
                s.actors.iter_mut().for_each(|b| b.walk = None);
                s.fade_goal = s.fade;
                s.ended = true;
                self.skip = None;
                self.tell(Event::Ended);
            }
        }
    }

    /// Takes the talk that goes on from the stack, with all above it.
    fn end_talk(&mut self, me: usize) {
        if let Some(old) = self.s.threads[me].frames().iter().rposition(|f| f.what == What::Talk) {
            self.shrink(me, old);
        }
    }

    /// What a script says by the way in another room is not heard in this one.
    pub(crate) fn heard(&self, t: &Thread, who: u8) -> bool {
        let room = self.s.actors[who as usize].room;
        !(room != NO && room != self.s.room && t.kind == Kind::Side && !t.holds())
    }

    pub(crate) fn say(&mut self, me: usize, who: u8, text: u16) {
        let heard = self.heard(&self.s.threads[me], who);
        let id = self.id();
        self.s.hush(|p| p.who == who);
        let left = self.part_ticks(text, 0).unwrap_or(1);
        let s = &mut self.s;
        s.speech[s.speaking as usize] = Speech { id, by: s.threads[me].id, who, heard, part: 0, text, left };
        s.speaking += 1;
        #[cfg(test)]
        if heard && self.skip.is_none() {
            self.said.push((who, text));
        }
        self.wait(me, Why::Line, 0, id);
    }

    // ---------- what the player asked for ----------

    /// The block that answers this verb, with this thing or with none.
    pub(crate) fn look_up(&self, answers: u16, verb: u8, with: Thing) -> Option<u16> {
        self.story.answers(answers).find(|a| a.verb == verb && a.with == with).map(|a| a.body)
    }

    /// Where the answers of a thing lie, and the verb of a plain click on it.
    fn answers(&self, thing: Thing) -> (u16, u8) {
        match thing.kind() {
            ThingKind::Object => {
                let o = self.story.object(thing.nr());
                (o.answers, o.default_verb)
            }
            ThingKind::Actor => {
                let a = self.story.actor(thing.nr());
                (a.answers, a.default_verb)
            }
            _ => (self.story.item(thing.nr()).1, NO),
        }
    }

    /// What happens now that the hero stands there. `None`: nothing at all.
    fn answer(&mut self, verb: u8, target: Thing, with: Thing) -> Option<Frame> {
        let (answers, default) = self.answers(target);
        let pair = with != Thing::NONE;
        let exact = |v: u8| self.look_up(answers, v, with).or_else(|| self.look_up(self.answers(with).0, v, target));

        if !pair && target.kind() == ThingKind::Object && self.object_here(target.nr()).is_some_and(|o| o.flags & EXIT != 0) {
            // A plain click goes through, unless the default verb was given an answer, as for a locked door.
            let stays = if verb == NO { self.has_plain(answers, default) } else { verb != USE || self.has_plain(answers, verb) };
            if !stays {
                return Some(Frame::new(What::Out, 0, (self.s.hero as u16) << 8 | target.nr() as u16));
            }
        }

        let verb = match verb {
            NO if pair => {
                let mut pairs = (0..self.story.verbs()).filter(|v| self.story.verb(*v).1 != NONE);
                pairs.find(|v| exact(*v).is_some()).or(self.joining()).unwrap_or(LOOK)
            }
            NO if default == NO => LOOK,
            NO => default,
            v => v,
        };
        // What the verb alone does says nothing about the item: the herring must not ring the bell.
        let own = if pair { exact(verb) } else { self.look_up(answers, verb, Thing::NONE) };
        let at = own.or_else(|| {
            let last = self.story.verb(verb).2;
            if last == 0 {
                return None;
            }
            let mut c = Code::new(self.story, last);
            let (memory, count) = (c.byte() as usize, c.byte());
            if count == 0 {
                return None;
            }
            let turn = self.s.memories[memory] % count;
            self.s.memories[memory] = turn + 1;
            Some(word(self.story.0, c.at + turn as usize * 2))
        })?;
        Some(Frame::new(What::Block, ROOT, at))
    }
}
