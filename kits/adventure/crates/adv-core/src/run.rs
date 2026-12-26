//! Time, orders and scripts. A script is a stack of frames and one thing it waits for; nothing else remembers where it is.
use crate::state::*;
use crate::walk::Floor;
use crate::*;

/// How near one stands to another actor: pixels at scale 1, metres.
const BESIDE: (f32, f32) = (36.0, 0.9);
/// For actors without a speed.
const SPEED: f32 = 60.0;
/// How often the hero sets out after somebody who does not stand still, and how often when scripts keep leading them away.
const AFTER: u8 = 4;
const TRIES: u8 = 20;

pub(crate) enum Found {
    Object,
    Actor,
    Item,
}

pub fn truth(v: &Value) -> bool {
    match v {
        Value::Flag(b) => *b,
        Value::Number(n) => *n != 0,
        Value::Text(t) => !t.is_empty(),
    }
}

fn number(v: &Value) -> i32 {
    if let Value::Number(n) = v { *n } else { truth(v) as i32 }
}

fn text(v: &Value) -> String {
    match v {
        Value::Flag(b) => if *b { "yes" } else { "no" }.into(),
        Value::Number(n) => n.to_string(),
        Value::Text(t) => t.clone(),
    }
}

/// How many units of speed the way from a to b takes.
fn effort(kind: RoomKind, a: Spot, b: Spot) -> f32 {
    let deep = if kind == RoomKind::Flat { DEPTH } else { 1.0 };
    (a.x - b.x).hypot((a.y - b.y) / deep)
}

fn dist(a: Spot, b: Spot) -> f32 {
    (a.x - b.x).hypot(a.y - b.y)
}

/// The way one looks from a to b.
fn toward(a: Spot, b: Spot) -> Option<Facing> {
    let (x, y) = (b.x - a.x, b.y - a.y);
    Some(match () {
        _ if x == 0.0 && y == 0.0 => return None,
        _ if x.abs() >= y.abs() => {
            if x < 0.0 {
                Facing::Left
            } else {
                Facing::Right
            }
        }
        _ => {
            if y < 0.0 {
                Facing::Back
            } else {
                Facing::Front
            }
        }
    })
}

impl Game {
    // ---------- small helpers ----------

    fn id(&mut self) -> u64 {
        self.s.next += 1;
        self.s.next - 1
    }

    /// splitmix64
    fn dice(&mut self, sides: usize) -> usize {
        self.s.random = self.s.random.wrapping_add(0x9e3779b97f4a7c15);
        let mut z = self.s.random;
        z = (z ^ (z >> 30)).wrapping_mul(0xbf58476d1ce4e5b9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94d049bb133111eb);
        ((z ^ (z >> 31)) % sides.max(1) as u64) as usize
    }

    fn fault(&mut self, th: &Thread, what: String) {
        let text = match th.root() {
            Some(root) => format!("{}: {what}", root.describe(&self.story)),
            None => what,
        };
        if self.faults.len() < 100 && !self.faults.contains(&text) {
            self.faults.push(text);
        }
    }

    pub(crate) fn thing(&self, room: &str, object: &str) -> Thing {
        self.s.objects.get(&format!("{room}/{object}")).cloned().unwrap_or_else(|| {
            let o = self.story.rooms.get(room).and_then(|r| r.objects.get(object));
            o.map_or(Thing { state: String::new(), hidden: true }, |o| Thing { state: o.state.clone(), hidden: o.hidden })
        })
    }

    /// The room of an object: the one the script belongs to, the one shown, or any other.
    fn room_of(&self, hint: Option<&Name>, object: &str) -> Option<Name> {
        let has = |r: &&Name| self.story.rooms.get(*r).is_some_and(|r| r.objects.contains_key(object));
        hint.into_iter().chain([&self.s.room]).chain(self.story.rooms.keys()).find(has).cloned()
    }

    fn change(&mut self, th: &Thread, object: &str, f: impl FnOnce(&mut Thing)) {
        match self.room_of(th.room(), object) {
            Some(room) => {
                let mut thing = self.thing(&room, object);
                f(&mut thing);
                self.s.objects.insert(format!("{room}/{object}"), thing);
            }
            None => self.fault(th, format!("no room has an object \"{object}\"")),
        }
    }

    /// `th`: the script that asks.
    pub(crate) fn eval(&self, th: Option<&Thread>, e: &Expr) -> Value {
        let s = &self.s;
        Value::Flag(match e {
            Expr::Is(v) => return v.clone(),
            Expr::Var(n) => return s.vars.get(n).cloned().unwrap_or(Value::Flag(false)),
            Expr::StateOf(o) => {
                return Value::Text(self.room_of(th.and_then(Thread::room), o).map_or(String::new(), |r| self.thing(&r, o).state));
            }
            Expr::Has(i) => s.items.contains(i),
            Expr::In { who, room } => s.actors.get(who).is_some_and(|b| b.room.as_ref() == Some(room)),
            // For the first `enter` itself this is the first visit.
            Expr::Visited(r) => s.visited.contains(r) && !(s.fresh.as_ref() == Some(r) && th.is_some_and(|t| t.kind == Kind::Room)),
            Expr::Not(e) => !truth(&self.eval(th, e)),
            Expr::Two { a, op: Op::And, b } => truth(&self.eval(th, a)) && truth(&self.eval(th, b)),
            Expr::Two { a, op: Op::Or, b } => truth(&self.eval(th, a)) || truth(&self.eval(th, b)),
            Expr::Two { a, op, b } => {
                let (a, b) = (self.eval(th, a), self.eval(th, b));
                let words = matches!((&a, &b), (Value::Text(_), _) | (_, Value::Text(_)));
                let same = if words { a == b } else { number(&a) == number(&b) };
                match op {
                    Op::Same => same,
                    Op::Differs => !same,
                    Op::Less => number(&a) < number(&b),
                    Op::More => number(&a) > number(&b),
                    Op::Plus if words => return Value::Text(text(&a) + &text(&b)),
                    Op::Plus => return Value::Number(number(&a).saturating_add(number(&b))),
                    Op::Minus => return Value::Number(number(&a).saturating_sub(number(&b))),
                    Op::And | Op::Or => unreachable!(),
                }
            }
        })
    }

    // ---------- threads ----------

    pub(crate) fn spawn(&mut self, kind: Kind, name: Option<Name>, frame: Frame) -> u64 {
        let id = self.id();
        self.s.threads.push(Thread { id, kind, name, frames: vec![frame], wait: Wait::No });
        id
    }

    fn take(&mut self, id: u64) -> Option<Thread> {
        let i = self.s.threads.iter().position(|t| t.id == id)?;
        Some(self.s.threads.remove(i))
    }

    fn give_back(&mut self, th: Thread) {
        let i = self.s.threads.partition_point(|t| t.id < th.id);
        self.s.threads.insert(i, th);
    }

    /// Drops the frames from `len` on.
    fn shrink(&mut self, th: &mut Thread, len: usize) {
        for f in th.frames.drain(len.min(th.frames.len())..) {
            if let Frame::Block { cut: Some(c), .. } = f
                && self.skip == Some(c)
            {
                self.skip = None;
            }
        }
    }

    /// Ends a script before its end, and undoes what only its rest would have undone.
    fn kill(&mut self, th: &mut Thread) {
        self.shrink(th, 0);
        self.s.speech.retain(|p| p.by != th.id);
        for b in self.s.actors.values_mut() {
            b.clip.take_if(|c| c.by == th.id);
        }
        if self.s.fade.by == th.id && self.s.fade.goal > 0.0 {
            self.s.fade = Fade { goal: 0.0, rate: 2.5, by: 0, ..self.s.fade };
        }
        if self.s.look_by == th.id {
            self.s.look = None;
        }
        self.finished(th);
    }

    fn finished(&mut self, th: &Thread) {
        if th.kind == Kind::Room {
            self.s.fresh = None;
        }
    }

    fn kill_where(&mut self, which: impl Fn(&Thread) -> bool) {
        while let Some(id) = self.s.threads.iter().find(|t| which(t)).map(|t| t.id) {
            if let Some(mut th) = self.take(id) {
                self.kill(&mut th);
            }
        }
    }

    /// Ends the player's action for the sake of script `by`, unless it is what `by` works for.
    fn kill_action(&mut self, by: u64) {
        let mut ended = vec![0];
        ended.extend(self.s.threads.iter().filter(|t| t.kind == Kind::Player && t.id != by && !self.serves(t, by)).map(|t| t.id));
        self.kill_where(|t| ended.contains(&t.id));
        // What the player ordered is over, the walk too.
        let hero = self.s.hero.clone();
        if let Some(b) = self.s.actors.get_mut(&hero) {
            b.walk.take_if(|w| ended.contains(&w.by));
        }
    }

    /// Whether `t` waits for script `me`: for the `enter` of a room it brought the hero to, or that `enter` for the next one.
    fn serves<'a>(&'a self, mut t: &'a Thread, me: u64) -> bool {
        while let Wait::Enter(id) = t.wait {
            if id == me {
                return true;
            }
            let Some(next) = self.s.threads.iter().find(|t| t.id == id) else { return false };
            t = next;
        }
        false
    }

    pub(crate) fn locked(&self) -> bool {
        self.s.threads.iter().any(|t| t.holds())
    }

    /// How long a clip lasts for this actor in the room they are in.
    fn clip_length(&self, who: &str, clip: &str) -> f32 {
        let room = self.s.actors.get(who).and_then(|b| b.room.as_ref()).and_then(|r| self.story.rooms.get(r));
        let kind = room.map_or(RoomKind::Flat, |r| r.kind);
        let told = self.clips.get(who).and_then(|k| k[kind as usize].get(clip)).copied();
        told.filter(|t| t.is_finite() && *t > 0.0).unwrap_or_else(|| clip_seconds(clip))
    }

    /// Whether another script has the stage.
    fn barred(&self, me: u64) -> bool {
        self.s.threads.iter().any(|t| t.id != me && t.holds() && !self.serves(t, me))
    }

    /// Whether a script that runs by the way has to let another one speak first: the words of one actor would wipe each other out.
    fn hushed(&self, me: u64, who: &str) -> bool {
        let mut first = self.s.threads.iter().filter(|t| t.id != me && (t.kind == Kind::Player || t.holds()) && !self.serves(t, me));
        // The hero is wanted all the time, but for pauses: a cutscene may wait for just this script.
        let wanted = |t: &Thread| who == self.s.hero && !matches!(t.wait, Wait::Time(_) | Wait::Enter(_));
        self.s.speech.iter().any(|p| p.who == who && p.by != me) || first.any(|t| wanted(t) || self.ready(t))
    }

    /// Whether the `enter` of a room, and of every room it leads on to, is done with the player.
    fn lets_go(&self, id: u64) -> bool {
        let Some(t) = self.s.threads.iter().find(|t| t.id == id) else { return true };
        match t.wait {
            _ if t.holds() => false,
            Wait::Line(_) | Wait::Turn | Wait::Voice(_) => false,
            Wait::Enter(next) => self.lets_go(next),
            _ => true,
        }
    }

    fn ready(&self, th: &Thread) -> bool {
        let body = |n: &Name| self.s.actors.get(n);
        match &th.wait {
            Wait::No => true,
            Wait::Time(left) => *left <= 0.0,
            Wait::Line(id) => self.s.speech.iter().all(|p| p.id != *id),
            Wait::Walk(who, id) => body(who).and_then(|b| b.walk.as_ref()).is_none_or(|w| w.id != *id),
            Wait::Clip(who, id) => {
                body(who).and_then(|b| b.clip.as_ref()).is_none_or(|c| c.id != *id || c.time >= self.clip_length(who, &c.name))
            }
            Wait::Fade => self.s.fade.now == self.s.fade.goal,
            Wait::Choice(_) => false,
            Wait::Enter(id) => self.lets_go(*id),
            Wait::Turn => !self.barred(th.id),
            Wait::Voice(who) => !self.hushed(th.id, who),
        }
    }

    /// Runs every script until all of them wait.
    pub(crate) fn run(&mut self) {
        let mut budget = STEPS;
        loop {
            let (mut after, mut any) = (0, false);
            while let Some(id) = self.s.threads.iter().find(|t| t.id > after && self.ready(t)).map(|t| t.id) {
                let Some(mut th) = self.take(id) else { break };
                (after, any) = (id, true);
                th.wait = Wait::No;
                while !th.frames.is_empty() && th.wait == Wait::No && !self.s.ended {
                    if budget == 0 {
                        self.fault(&th, format!("{STEPS} steps without waiting, so it was stopped; a loop here needs a `wait`"));
                        self.kill(&mut th);
                        break;
                    }
                    budget -= 1;
                    self.step(&mut th);
                }
                if self.s.ended {
                    return self.pose();
                }
                if th.frames.is_empty() {
                    self.finished(&th)
                } else {
                    self.give_back(th)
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

    fn step(&mut self, th: &mut Thread) {
        let story = self.story.clone();
        let top = th.frames.len() - 1;
        match &mut th.frames[top] {
            Frame::Block { root, path, at, .. } => {
                let block = path.iter().try_fold(root.block(&story), |b, &(i, k)| Some(inner(b?.get(i)?, k)));
                match block.flatten().and_then(|b| b.get(*at)) {
                    Some(stmt) => {
                        let i = *at;
                        *at += 1;
                        self.statement(th, i, stmt);
                    }
                    None => self.shrink(th, top),
                }
            }
            Frame::Talk { talk, opened } => {
                let name = talk.clone();
                if !std::mem::replace(opened, true) {
                    th.frames.push(root_frame(Root::Open(name)));
                    return;
                }
                let options = story.talks.get(&name).map_or(&[][..], |t| &t.options);
                let open = |(i, o): &(usize, &Choice)| {
                    !(o.once && self.s.used.contains(&once(&name, *i, o))) && o.when.as_ref().is_none_or(|w| truth(&self.eval(Some(th), w)))
                };
                let list: Vec<usize> = options.iter().enumerate().filter(open).map(|(i, _)| i).collect();
                if list.is_empty() { self.shrink(th, top) } else { th.wait = Wait::Choice(list) }
            }
            Frame::Act { verb, target, with, .. } => {
                let (verb, target, with) = (verb.clone(), target.clone(), with.clone());
                match self.find(&target).filter(|_| with.as_ref().is_none_or(|w| self.find(w).is_some())) {
                    Some(Found::Item) => {}
                    Some(_) => match self.approach(th, &target) {
                        Some(true) => {}
                        Some(false) => return,
                        None => return self.shrink(th, top),
                    },
                    // It went away while the hero was on the way.
                    None => return self.shrink(th, top),
                }
                self.shrink(th, top);
                th.frames.extend(self.answer(verb, &target, with));
            }
            Frame::Move { who, to, .. } => {
                let who = who.clone();
                let to = to.clone();
                let room = to.as_ref().map(|t| t.room.clone()).or_else(|| self.s.actors.get(&who)?.room.clone());
                let leads = to.is_none() || who == self.s.hero;
                let goes = leads && room.as_ref().is_some_and(|r| *r != self.s.room);
                if goes && !th.holds() && self.barred(th.id) {
                    // Whoever has the stage would lose it with the room.
                    th.wait = Wait::Turn;
                    return;
                }
                let Some(Frame::Move { left, .. }) = th.frames.last_mut() else { return };
                if goes && !std::mem::replace(left, true) && !self.s.room.is_empty() {
                    th.frames.push(root_frame(Root::Leave(self.s.room.clone())));
                    return;
                }
                self.shrink(th, top);
                if to.is_none() {
                    self.s.hero = who.clone();
                }
                if let (Some(t), Some(b)) = (to, self.s.actors.get_mut(&who)) {
                    (b.room, b.at, b.facing, b.walk, b.clip) = (Some(t.room), t.at, t.facing, None, None);
                }
                if let Some(room) = room.filter(|_| goes) {
                    self.enter(th, room);
                }
            }
        }
    }

    /// Brings the hero to what the action on top is about. `Some(true)`: there. `Some(false)`: on the way. `None`: given up.
    fn approach(&mut self, th: &mut Thread, target: &Name) -> Option<bool> {
        let hero = self.s.hero.clone();
        let Some(Frame::Act { tries, went, .. }) = th.frames.last_mut() else { return None };
        let body = self.s.actors.get(&hero)?;
        let there = self.s.actors.get(target).map_or(Spot::default(), |b| b.at);
        if let Some((end, then)) = went {
            if dist(body.at, *end) < 0.01 && (*then == there || *tries >= AFTER) {
                self.turn_to(&hero, target);
                return Some(true);
            }
            if *tries >= TRIES {
                return None;
            }
            // Another script leads the hero somewhere or has them do something: that first.
            *tries += 1;
            if let Some(w) = &body.walk {
                th.wait = Wait::Walk(hero.clone(), w.id);
            } else if let Some(c) = body.clip.as_ref().filter(|c| c.time < self.clip_length(&hero, &c.name)) {
                th.wait = Wait::Clip(hero.clone(), c.id);
            }
            if th.wait != Wait::No {
                return Some(false);
            }
        }
        let Some((spot, facing, exact)) = self.beside(&hero, target) else { return Some(true) };
        let Some(id) = self.walk_to(&hero, spot, facing, exact, th.id) else { return Some(true) };
        let end = self.s.actors.get(&hero).and_then(|b| b.walk.as_ref()?.path.last().copied());
        *went = end.map(|e| (e, there));
        th.wait = Wait::Walk(hero, id);
        Some(false)
    }

    /// Turns an actor towards another one; who walks looks where they go.
    fn turn_to(&mut self, who: &str, other: &str) {
        let Some(at) = self.s.actors.get(other).map(|b| b.at).filter(|_| who != other) else { return };
        if let Some(b) = self.s.actors.get_mut(who) {
            b.facing = toward(b.at, at).unwrap_or(b.facing);
        }
    }

    fn enter(&mut self, th: &mut Thread, room: Name) {
        self.kill_where(|t| t.kind == Kind::Room);
        if th.kind == Kind::Room {
            th.kind = Kind::Side;
        }
        self.kill_action(th.id);
        self.s.fresh = self.s.visited.insert(room.clone()).then(|| room.clone());
        self.s.room = room.clone();
        self.s.look = None;
        self.s.events.push(Event::Entered(room.clone()));
        th.wait = Wait::Enter(self.spawn(Kind::Room, None, root_frame(Root::Enter(room))));
    }

    /// Does one statement. The frame on top already points at the next one; `i` is this one.
    fn statement(&mut self, th: &mut Thread, i: usize, stmt: &Stmt) {
        match stmt {
            Stmt::Say { who, line } => {
                if th.kind != Kind::Player && !th.holds() && self.hushed(th.id, who) {
                    again(th, i);
                    th.wait = Wait::Voice(who.clone());
                    return;
                }
                self.say(th, who, line)
            }
            Stmt::Walk { who, to, wait } => {
                let Some((spot, facing, exact)) = (match to {
                    Place::Spot(s) => Some((*s, None, true)),
                    Place::Near(n) => self.beside(who, n),
                }) else {
                    return self.fault(th, format!("{who} can not walk to \"{to:?}\", it is not in the same room"));
                };
                if self.s.actors.get(who).is_none_or(|b| b.room.is_none()) {
                    return self.fault(th, format!("{who} can not walk, being in no room"));
                }
                if let Some(id) = self.walk_to(who, spot, facing, exact, th.id)
                    && *wait
                {
                    th.wait = Wait::Walk(who.clone(), id);
                }
            }
            Stmt::Face { who, to } => {
                if let Some(b) = self.s.actors.get_mut(who) {
                    match &mut b.walk {
                        Some(w) => w.arrive = Some(*to),
                        None => b.facing = *to,
                    }
                }
            }
            Stmt::Play { who, clip, hold, wait } => {
                let id = self.id();
                if let Some(b) = self.s.actors.get_mut(who) {
                    b.walk = None;
                    b.shown_time = 0.0;
                    // "stand" is what an actor does anyway: it ends a held clip.
                    b.clip = (clip != "stand").then(|| Clip { id, by: th.id, name: clip.clone(), time: 0.0, hold: *hold });
                    if *wait && b.clip.is_some() {
                        th.wait = Wait::Clip(who.clone(), id);
                    }
                }
            }
            Stmt::Get(item) => {
                if !self.s.items.contains(item) {
                    self.s.items.push(item.clone());
                    self.s.events.push(Event::Got(item.clone()));
                }
            }
            Stmt::Lose(item) => {
                if let Some(i) = self.s.items.iter().position(|n| n == item) {
                    self.s.items.remove(i);
                    self.s.events.push(Event::Lost(item.clone()));
                }
            }
            Stmt::Set { var, to } => {
                let v = self.eval(Some(th), to);
                self.s.vars.insert(var.clone(), v);
            }
            Stmt::If { when, .. } => {
                let which = !truth(&self.eval(Some(th), when)) as usize;
                self.push(th, i, which, None);
            }
            Stmt::While { when, .. } => {
                if truth(&self.eval(Some(th), when)) {
                    again(th, i);
                    self.push(th, i, 0, None);
                }
            }
            Stmt::Turns { id, blocks } => {
                let n = self.s.turns.entry(*id).or_insert(0);
                let which = (*n).min(blocks.len().saturating_sub(1));
                *n = which + 1;
                self.push(th, i, which, None);
            }
            Stmt::Any { id, blocks } => {
                let last = self.s.chance.get(id).copied().filter(|&l| l < blocks.len() && blocks.len() > 1);
                let mut which = self.dice(blocks.len() - last.is_some() as usize);
                if last.is_some_and(|l| which >= l) {
                    which += 1;
                }
                self.s.chance.insert(*id, which);
                self.push(th, i, which, None);
            }
            Stmt::Put { who, room, at, facing } => {
                if !self.story.rooms.contains_key(room) {
                    return self.fault(th, format!("there is no room \"{room}\""));
                }
                let to = Some(Target { room: room.clone(), at: *at, facing: *facing });
                th.frames.push(Frame::Move { who: who.clone(), to, left: false });
            }
            Stmt::Remove(who) => {
                if let Some(b) = self.s.actors.get_mut(who) {
                    (b.room, b.walk, b.clip) = (None, None, None);
                }
            }
            Stmt::Hero(who) => {
                if !self.s.actors.contains_key(who) {
                    return self.fault(th, format!("there is no actor \"{who}\""));
                }
                th.frames.push(Frame::Move { who: who.clone(), to: None, left: false });
            }
            Stmt::State { object, to } => self.change(th, object, |t| t.state = to.clone()),
            Stmt::Show(object) => self.change(th, object, |t| t.hidden = false),
            Stmt::Hide(object) => self.change(th, object, |t| t.hidden = true),
            // Even `wait 0` lets a little time pass, so that a loop with it is no endless one.
            Stmt::Wait(seconds) => th.wait = Wait::Time(seconds.max(1e-6)),
            Stmt::Cutscene(_) => {
                if !th.holds() && self.barred(th.id) {
                    again(th, i);
                    th.wait = Wait::Turn;
                    return;
                }
                self.kill_action(th.id);
                let cut = self.id();
                self.push(th, i, 0, Some(cut));
            }
            Stmt::Start(name) => {
                let runs = |t: &Thread| t.name.as_ref() == Some(name);
                if !runs(th) && !self.s.threads.iter().any(runs) {
                    self.spawn(Kind::Side, Some(name.clone()), root_frame(Root::Script(name.clone())));
                }
            }
            Stmt::Stop(name) => {
                self.kill_where(|t| t.name.as_ref() == Some(name));
                if th.name.as_ref() == Some(name) {
                    self.kill(th);
                }
            }
            Stmt::Call(name) => {
                if th.frames.len() > 500 {
                    self.fault(th, format!("scripts call each other without end, last \"{name}\"; all of them were stopped"));
                    return self.kill(th);
                }
                th.frames.push(root_frame(Root::Script(name.clone())));
            }
            Stmt::Talk(name) => {
                if !self.story.talks.contains_key(name) {
                    return self.fault(th, format!("there is no talk \"{name}\""));
                }
                if !th.holds() && self.barred(th.id) {
                    again(th, i);
                    th.wait = Wait::Turn;
                    return;
                }
                if let Some(old) = talk_at(th) {
                    self.shrink(th, old);
                }
                self.kill_action(th.id);
                th.frames.push(Frame::Talk { talk: name.clone(), opened: false });
            }
            Stmt::EndTalk => {
                if let Some(old) = talk_at(th) {
                    self.shrink(th, old);
                }
            }
            Stmt::Sound(name) => {
                if self.skip.is_none() {
                    self.s.events.push(Event::Sound(name.clone()));
                }
            }
            Stmt::Music(name) => {
                if self.s.music != *name {
                    self.s.music = name.clone();
                    self.s.events.push(Event::Music(name.clone()));
                }
            }
            Stmt::Look(at) => (self.s.look, self.s.look_by) = (*at, th.id),
            Stmt::Fade { out, seconds } => {
                let f = &mut self.s.fade;
                f.goal = *out as u8 as f32;
                f.by = th.id;
                // Out of black, also when nothing made it black before.
                if !out && f.now == 0.0 && *seconds > 0.0 {
                    f.now = 1.0;
                }
                if *seconds > 0.0 {
                    f.rate = 1.0 / seconds
                } else {
                    f.now = f.goal
                }
                th.wait = Wait::Fade;
            }
            Stmt::Return => {
                let start = th.frames.iter().rposition(|f| matches!(f, Frame::Block { path, .. } if path.is_empty()));
                self.shrink(th, start.unwrap_or(0));
            }
            Stmt::End => {
                self.shrink(th, 0);
                self.s.threads.clear();
                self.s.speech.clear();
                self.s.actors.values_mut().for_each(|b| b.walk = None);
                self.s.fade.goal = self.s.fade.now;
                self.skip = None;
                self.s.ended = true;
                self.s.events.push(Event::Ended);
            }
        }
    }

    fn push(&mut self, th: &mut Thread, i: usize, which: usize, cut: Option<u64>) {
        if let Some(Frame::Block { root, path, .. }) = th.frames.last() {
            let (root, mut path) = (root.clone(), path.clone());
            path.push((i, which));
            th.frames.push(Frame::Block { root, path, at: 0, cut });
        }
    }

    /// What a script says by the way in another room is not heard in this one.
    fn heard(&self, th: &Thread, who: &str) -> bool {
        let away = self.s.actors.get(who).and_then(|b| b.room.as_ref()).is_some_and(|r| *r != self.s.room);
        !(away && th.kind == Kind::Side && !th.holds())
    }

    fn say(&mut self, th: &mut Thread, who: &str, line: &Line) {
        let heard = self.heard(th, who);
        let id = self.id();
        self.s.speech.retain(|p| p.who != who);
        let length = self.long(line);
        self.s.speech.push(Speech { id, by: th.id, who: who.into(), line: line.clone(), time: 0.0, length, heard });
        if heard && self.skip.is_none() {
            self.s.events.push(Event::Said(Saying { who: who.into(), line: line.clone(), time: 0.0 }));
        }
        th.wait = Wait::Line(id);
    }

    // ---------- walking ----------

    /// Where `who` stands to use something in the same room, the way they look then, and whether the spot was written down.
    fn beside(&self, who: &str, name: &str) -> Option<(Spot, Option<Facing>, bool)> {
        let me = self.s.actors.get(who)?;
        let room = self.story.rooms.get(me.room.as_ref()?)?;
        if let Some(o) = room.objects.get(name) {
            return Some((o.stand, Some(o.facing), true));
        }
        let other = self.s.actors.get(name).filter(|b| b.room == me.room)?;
        if who == name {
            return Some((me.at, None, false));
        }
        let gap = if room.kind == RoomKind::Flat { BESIDE.0 * scale_at(room, other.at.y) } else { BESIDE.1 };
        let (dx, dy) = (me.at.x - other.at.x, me.at.y - other.at.y);
        if (gap * 0.7..gap * 1.5).contains(&dx.abs()) && dy.abs() < gap * 0.4 {
            return Some((me.at, toward(me.at, other.at), false));
        }
        // On the near side, unless the floor ends there.
        let floor = Floor::new(&room.walk, &room.holes);
        let side = if dx < 0.0 { -gap } else { gap };
        let ends = [side, -side].map(|x| {
            let want = Spot { x: other.at.x + x, y: other.at.y };
            let end = floor.route(me.at, want).last().copied().unwrap_or(me.at);
            (end, dist(end, want))
        });
        let end = if ends[1].1 + gap * 0.5 < ends[0].1 { ends[1].0 } else { ends[0].0 };
        Some((end, toward(end, other.at), false))
    }

    /// `exact`: end at that very spot, even off the floor. `by`: the script. `None` when there is nothing to walk.
    fn walk_to(&mut self, who: &str, to: Spot, arrive: Option<Facing>, exact: bool, by: u64) -> Option<u64> {
        let id = self.id();
        let b = self.s.actors.get_mut(who)?;
        let room = self.story.rooms.get(b.room.as_ref()?)?;
        let mut path = Floor::new(&room.walk, &room.holes).route(b.at, to);
        if exact && path.last() != Some(&to) {
            path.push(to);
        }
        let near = if room.kind == RoomKind::Flat { 0.05 } else { 0.002 };
        if path.iter().all(|&p| dist(p, b.at) < near) {
            b.walk = None;
            b.facing = arrive.unwrap_or(b.facing);
            return None;
        }
        b.clip = None;
        b.walk = Some(Walk { id, by, path, arrive });
        Some(id)
    }

    // ---------- time ----------

    /// Lets a little time pass, then runs the scripts.
    pub(crate) fn pass(&mut self, dt: f32) {
        let over = |(id, b): (&Name, &Body)| {
            let c = b.clip.as_ref().filter(|c| !c.hold)?;
            (c.time + dt >= self.clip_length(id, &c.name)).then(|| id.clone())
        };
        let over: Vec<Name> = self.s.actors.iter().filter_map(over).collect();
        let s = &mut self.s;
        for (id, b) in &mut s.actors {
            b.shown_time += dt;
            if over.contains(id) {
                b.clip = None;
            } else if let Some(c) = &mut b.clip {
                c.time += dt;
            }
            let Some(w) = &mut b.walk else { continue };
            let Some(room) = b.room.as_ref().and_then(|r| self.story.rooms.get(r)) else { continue };
            let mut speed = self.story.actors.get(id).map_or(SPEED, |a| a.speed);
            if speed.is_nan() || speed <= 0.0 {
                speed = SPEED;
            }
            let size = if room.kind == RoomKind::Flat { scale_at(room, b.at.y).max(0.1) } else { 1.0 };
            let mut left = dt * if room.kind == RoomKind::Flat { speed * size } else { speed / 32.0 };
            while let Some(&next) = w.path.first() {
                let far = effort(room.kind, b.at, next);
                b.facing = toward(b.at, next).unwrap_or(b.facing);
                let share = if far > left { left / far } else { 1.0 };
                let step = Spot { x: (next.x - b.at.x) * share, y: (next.y - b.at.y) * share };
                // Only what goes the way the actor looks moves the legs.
                b.stride += match (room.kind, b.facing) {
                    (RoomKind::Space, _) => step.x.hypot(step.y),
                    (_, Facing::Left | Facing::Right) => step.x.abs() / size,
                    _ => step.y.abs() / DEPTH / size,
                };
                if far > left {
                    b.at = Spot { x: b.at.x + step.x, y: b.at.y + step.y };
                    break;
                }
                left -= far;
                b.at = next;
                w.path.remove(0);
            }
            if w.path.is_empty() {
                b.facing = w.arrive.unwrap_or(b.facing);
                b.walk = None;
            }
        }
        s.speech.iter_mut().for_each(|p| p.time += dt);
        s.speech.retain(|p| p.time < p.length);
        for t in &mut s.threads {
            if let Wait::Time(left) = &mut t.wait {
                *left -= dt;
            }
        }
        let f = &mut s.fade;
        f.now = if f.now < f.goal { (f.now + f.rate * dt).min(f.goal) } else { (f.now - f.rate * dt).max(f.goal) };
        if !self.s.ended {
            self.run();
        } else {
            self.pose();
        }
    }

    /// Settles whose words are heard, now that all are where they are, and which clip each actor shows.
    fn pose(&mut self) {
        let by = |p: &Speech| self.s.threads.iter().find(|t| t.id == p.by);
        let heard: Vec<bool> = self.s.speech.iter().map(|p| by(p).map_or(p.heard, |t| self.heard(t, &p.who))).collect();
        let s = &mut self.s;
        s.speech.iter_mut().zip(heard).for_each(|(p, heard)| p.heard = heard);
        for (id, b) in &mut s.actors {
            let name = match &b.clip {
                _ if b.walk.is_some() => "walk",
                Some(c) => &c.name,
                None if s.speech.iter().any(|p| p.heard && p.who == *id) => "talk",
                None => "stand",
            };
            if b.shown != name {
                (b.shown, b.shown_time, b.stride) = (name.into(), 0.0, 0.0);
            }
        }
    }

    // ---------- the player ----------

    /// The object, actor or item that a name means here and now.
    pub(crate) fn find(&self, name: &str) -> Option<Found> {
        let here = self.story.rooms.get(&self.s.room);
        if here.is_some_and(|r| r.objects.contains_key(name)) && !self.thing(&self.s.room, name).hidden {
            Some(Found::Object)
        } else if self.s.actors.get(name).is_some_and(|b| b.room.as_ref() == Some(&self.s.room)) {
            Some(Found::Actor)
        } else {
            self.s.items.iter().any(|i| i == name).then_some(Found::Item)
        }
    }

    pub(crate) fn take_input(&mut self, input: Input) -> bool {
        match input {
            Input::Go(to) => {
                if self.locked() || !to.x.is_finite() || !to.y.is_finite() {
                    return false;
                }
                self.kill_where(|t| t.kind == Kind::Player);
                let hero = self.s.hero.clone();
                self.halt(&hero);
                self.walk_to(&hero, to, None, false, 0);
                self.s.actors.get(&hero).is_some_and(|b| b.room.is_some())
            }
            Input::Act { verb, mut target, mut with } => {
                if self.locked() {
                    return false;
                }
                let holds = |g: &Game, n: &Name| g.s.items.contains(n);
                if let Some(w) = &mut with
                    && !holds(self, w)
                    && holds(self, &target)
                {
                    std::mem::swap(w, &mut target);
                }
                let there = self.find(&target).is_some() && with.as_ref().is_none_or(|w| *w != target && self.find(w).is_some());
                if !there {
                    return false;
                }
                self.kill_where(|t| t.kind == Kind::Player);
                let hero = self.s.hero.clone();
                self.halt(&hero);
                self.spawn(Kind::Player, None, Frame::Act { verb, target, with, tries: 0, went: None });
                true
            }
            Input::Choose(n) => {
                let story = self.story.clone();
                let picked = self.s.threads.iter().find_map(|t| match (&t.wait, t.frames.last()) {
                    (Wait::Choice(list), Some(Frame::Talk { talk, .. })) => Some((t.id, talk.clone(), *list.get(n)?)),
                    _ => None,
                });
                let Some((id, talk, option)) = picked else { return false };
                let Some(choice) = story.talks.get(&talk).and_then(|t| t.options.get(option)) else { return false };
                let Some(mut th) = self.take(id) else { return false };
                if choice.once {
                    self.s.used.insert(once(&talk, option, choice));
                }
                th.wait = Wait::No;
                th.frames.push(root_frame(Root::Option { talk, option }));
                if !choice.silent {
                    let hero = self.s.hero.clone();
                    self.say(&mut th, &hero, &choice.line);
                }
                self.give_back(th);
                true
            }
            Input::NextLine => {
                // Rather a line of the action, cutscene or talk than one said by the way.
                let s = &self.s;
                let main: Vec<u64> = s.threads.iter().filter(|t| t.kind == Kind::Player || t.holds()).map(|t| t.id).collect();
                let any = s.speech.iter().any(|p| main.contains(&p.by));
                let meant = |p: &Speech| if any { main.contains(&p.by) } else { p.heard };
                // Where the next part of each of them begins, if there is one.
                let next = |p: &Speech| self.parts_of(&p.line).iter().map(|part| part.0).find(|from| *from > p.time);
                let jumps: Vec<(u64, Option<f32>)> = s.speech.iter().filter(|p| meant(p)).map(|p| (p.id, next(p))).collect();
                for (id, to) in &jumps {
                    match to {
                        Some(time) => self.s.speech.iter_mut().filter(|p| p.id == *id).for_each(|p| p.time = *time),
                        None => self.s.speech.retain(|p| p.id != *id),
                    }
                }
                !jumps.is_empty()
            }
            Input::SkipScene => {
                // The rest runs as always, only fast and unheard, so it ends just as when watched.
                let Some(cut) = self.s.threads.iter().filter_map(|t| t.cut()).min() else { return false };
                self.skip = Some(cut);
                for _ in 0..(LONGEST / PIECE) as u32 {
                    let choosing = self.s.threads.iter().any(|t| matches!(t.wait, Wait::Choice(_)));
                    if self.skip.is_none() || choosing {
                        break;
                    }
                    self.pass(PIECE);
                }
                if self.skip.take().is_some()
                    && let Some(th) = self.s.threads.iter().find(|t| t.cut() == Some(cut) && !matches!(t.wait, Wait::Choice(_))).cloned()
                {
                    self.fault(&th, format!("this cutscene does not end within {LONGEST} seconds"));
                }
                true
            }
        }
    }

    fn halt(&mut self, who: &str) {
        if let Some(b) = self.s.actors.get_mut(who) {
            b.walk = None;
        }
    }

    /// Whether `SkipScene` would do anything now.
    pub fn skippable(&self) -> bool {
        self.s.threads.iter().any(|t| t.cut().is_some()) && !self.s.threads.iter().any(|t| matches!(t.wait, Wait::Choice(_)))
    }

    /// Whether the player should wait: the hero acts or walks, or there is a talk or a cutscene. Not while choosing.
    pub fn busy(&self) -> bool {
        let choosing = self.s.threads.iter().any(|t| matches!(t.wait, Wait::Choice(_)));
        let acting = self.s.threads.iter().any(|t| t.kind == Kind::Player || t.holds());
        !self.s.ended && !choosing && (acting || self.s.actors.get(&self.s.hero).is_some_and(|b| b.walk.is_some()))
    }

    /// The answers of a thing that is here, and how to name one of them.
    fn answers(&self, name: &str) -> (&[Answer], Option<Name>, Box<dyn Fn(usize) -> Root + '_>) {
        let n: Name = name.into();
        let story = &self.story;
        match self.find(name) {
            Some(Found::Object) => {
                let o = &story.rooms[&self.s.room].objects[name];
                let room = self.s.room.clone();
                let root = move |answer| Root::Object { room: room.clone(), object: n.clone(), answer };
                (&o.answers, o.default_verb.clone(), Box::new(root))
            }
            Some(Found::Actor) if story.actors.contains_key(name) => {
                let a = &story.actors[name];
                (&a.answers, a.default_verb.clone(), Box::new(move |answer| Root::Actor { actor: n.clone(), answer }))
            }
            Some(Found::Item) if story.items.contains_key(name) => {
                (&story.items[name].answers, None, Box::new(move |answer| Root::Item { item: n.clone(), answer }))
            }
            _ => (&[], None, Box::new(move |answer| Root::Item { item: n.clone(), answer })),
        }
    }

    /// What happens now that the hero stands there. `None`: nothing at all.
    fn answer(&mut self, verb: Option<Name>, target: &Name, with: Option<Name>) -> Option<Frame> {
        let story = self.story.clone();
        let (answers, default, root) = self.answers(target);
        let look = |list: &[Answer], v: &str, w: Option<&Name>| list.iter().position(|a| a.verb == v && a.with.as_ref() == w);
        let exact = |v: &str| {
            let w = with.as_ref()?;
            let turned = || {
                let (list, _, root) = self.answers(w);
                look(list, v, Some(target)).map(root)
            };
            look(answers, v, Some(w)).map(&root).or_else(turned)
        };
        let plain = |v: &str| look(answers, v, None).map(&root);

        let exit = (story.rooms.get(&self.s.room).and_then(|r| r.objects.get(target)))
            .filter(|_| with.is_none() && matches!(self.find(target), Some(Found::Object)))
            .and_then(|o| o.exit.clone());
        if let Some(e) = exit {
            // A plain click goes through, unless the default verb was given an answer, as for a locked door.
            let stays = match &verb {
                None => default.as_deref().is_some_and(|v| plain(v).is_some()),
                Some(v) => v != "use" || plain(v).is_some(),
            };
            if !stays {
                let to = Some(Target { room: e.room, at: e.at, facing: e.facing });
                return Some(Frame::Move { who: self.s.hero.clone(), to, left: false });
            }
        }

        let verb = verb.or_else(|| {
            let pairs = || story.verbs.iter().filter(|v| v.joiner.is_some()).map(|v| &v.id);
            let first = || story.verbs.iter().find(|v| v.id == "look").or(story.verbs.first()).map(|v| v.id.clone());
            match &with {
                Some(_) => pairs().find(|v| exact(v).is_some()).or_else(|| pairs().next()).cloned().or_else(first),
                None => default.or_else(first),
            }
        })?;
        // What the verb alone does says nothing about the item: the herring must not ring the bell.
        let own = if with.is_some() { exact(&verb) } else { plain(&verb) };
        if let Some(root) = own {
            return Some(root_frame(root));
        }
        drop(root);
        let list = story.fallback.get(&verb).filter(|l| !l.is_empty())?;
        let n = self.s.fallback.entry(verb.clone()).or_insert(0);
        let turn = *n % list.len();
        *n = turn + 1;
        Some(root_frame(Root::Fallback { verb, turn }))
    }
}

fn root_frame(root: Root) -> Frame {
    Frame::Block { root, path: vec![], at: 0, cut: None }
}

/// The name under which a used-up option is remembered.
fn once(talk: &str, i: usize, o: &Choice) -> String {
    if o.line.key.is_empty() { format!("{talk}/{i}") } else { format!("{talk}/{}", o.line.key) }
}

fn talk_at(th: &Thread) -> Option<usize> {
    th.frames.iter().rposition(|f| matches!(f, Frame::Talk { .. }))
}

/// Lets the block on top do its statement `i` once more.
fn again(th: &mut Thread, i: usize) {
    if let Some(Frame::Block { at, .. }) = th.frames.last_mut() {
        *at = i;
    }
}

/// The `k`th block within a statement.
fn inner(stmt: &Stmt, k: usize) -> Option<&Block> {
    match stmt {
        Stmt::If { then, other, .. } => Some(if k == 0 { then } else { other }),
        Stmt::While { body, .. } | Stmt::Cutscene(body) => Some(body),
        Stmt::Turns { blocks, .. } | Stmt::Any { blocks, .. } => blocks.get(k),
        _ => None,
    }
}
