//! What was packed is read back with the Amiga's readers and must be the story again.

use adv_contract as pc;
use adv_contract::{Expr, Facing, Name, Place, Spot, Stmt, Value};
use ami_contract::{
    long,
    scene::{Thing, ThingKind},
    story::*,
    word,
};
use ami_pack::story::Packed;
use std::path::PathBuf;

struct Reader<'a> {
    story: Story<'a>,
    words: Words<'a>,
    p: &'a Packed,
}

const FACINGS: [Facing; 4] = [Facing::Front, Facing::Back, Facing::Left, Facing::Right];

impl Reader<'_> {
    fn text(&self, nr: u16) -> String {
        let letter = |b: &u8| match b {
            &NEW_ROW | &NEXT_PART => ' ',
            32..=126 => *b as char,
            _ => self.p.codes.0[*b as usize - 127],
        };
        self.words.text(nr).iter().map(letter).collect()
    }
    fn perhaps(&self, nr: u16) -> Option<String> {
        (nr != NONE).then(|| self.text(nr))
    }
    fn verb(&self, nr: u8) -> Option<Name> {
        (nr != NO).then(|| self.p.names.verbs[nr as usize].clone())
    }
    fn thing(&self, t: Thing) -> Option<Name> {
        let n = &self.p.names;
        let list = match t.kind() {
            ThingKind::Object => &n.objects,
            ThingKind::Item => &n.items,
            ThingKind::Actor => &n.actors,
            ThingKind::None => return None,
        };
        Some(list[t.nr() as usize].clone())
    }
    fn block(&self, place: u16) -> pc::Block {
        let mut at = place as usize;
        let mut out = vec![];
        while at != 0 {
            let Some(s) = self.statement(&mut at) else { break };
            out.push(s);
        }
        out
    }
    fn statement(&self, at: &mut usize) -> Option<Stmt> {
        let bytes = self.story.0;
        let mut b = || {
            *at += 1;
            bytes[*at - 1]
        };
        let op = Op::of(b()).expect("a statement");
        let (first, n) = (bytes.get(*at).copied().unwrap_or(0), &self.p.names);
        let name = |list: &[Name], nr: u8| list[nr as usize].clone();
        let mut w = || {
            *at += 2;
            word(bytes, *at - 2)
        };
        let dots = |v: u16| v as i16 as f32;
        // Most have a small number first; what has none goes back.
        let line = |nr| pc::Line { key: String::new(), text: self.text(nr) };
        Some(match op {
            Op::Over => return None,
            Op::EndTalk => Stmt::EndTalk,
            Op::Return => Stmt::Return,
            Op::End => Stmt::End,
            Op::Wait => Stmt::Wait(w() as f32 / 50.0),
            Op::Cutscene => Stmt::Cutscene(self.block(w())),
            Op::Look => match (w(), w()) {
                (0x8000, _) => Stmt::Look(None),
                (x, y) => Stmt::Look(Some(Spot { x: dots(x), y: dots(y) })),
            },
            Op::If => {
                let (then, other) = (self.block(w()), self.block(w()));
                Stmt::If { when: self.sum(at), then, other }
            }
            Op::While => {
                let body = self.block(w());
                Stmt::While { when: self.sum(at), body }
            }
            Op::Turns | Op::Any => {
                let count = bytes[*at + 1] as usize;
                *at += 2 + count * 2;
                let id = n.memories[first as usize];
                let blocks = (0..count).map(|i| self.block(word(bytes, *at - (count - i) * 2))).collect();
                if op == Op::Turns { Stmt::Turns { id, blocks } } else { Stmt::Any { id, blocks } }
            }
            _ => {
                *at += 1;
                let who = || name(&n.actors, first);
                let mut b = || {
                    *at += 1;
                    bytes[*at - 1]
                };
                match op {
                    Op::Get => Stmt::Get(name(&n.items, first)),
                    Op::Lose => Stmt::Lose(name(&n.items, first)),
                    Op::Remove => Stmt::Remove(who()),
                    Op::Hero => Stmt::Hero(who()),
                    Op::Show => Stmt::Show(name(&n.objects, first)),
                    Op::Hide => Stmt::Hide(name(&n.objects, first)),
                    Op::Start => Stmt::Start(name(&n.scripts, first)),
                    Op::Stop => Stmt::Stop(name(&n.scripts, first)),
                    Op::Call => Stmt::Call(name(&n.scripts, first)),
                    Op::Talk => Stmt::Talk(name(&n.talks, first)),
                    Op::Sound => Stmt::Sound(name(&n.sounds, first)),
                    Op::Music => Stmt::Music((first != NO).then(|| name(&n.music, first))),
                    Op::State => Stmt::State { object: name(&n.objects, first), to: name(&n.states, b()) },
                    Op::Face => Stmt::Face { who: who(), to: FACINGS[b() as usize] },
                    Op::Play => {
                        let (clip, flags) = (b(), b());
                        Stmt::Play { who: who(), clip: name(&n.clips, clip), wait: flags & 1 != 0, hold: flags & 2 != 0 }
                    }
                    Op::Set => Stmt::Set { var: name(&n.vars, first), to: self.sum(at) },
                    _ => {
                        let skip = if op == Op::Put { 2 } else { (op == Op::Walk || op == Op::WalkNear) as usize };
                        let more = &bytes[*at..];
                        let w = |i: usize| word(more, skip + i * 2);
                        let spot = || Spot { x: dots(w(0)), y: dots(w(1)) };
                        let (s, long) = match op {
                            Op::Say => (Stmt::Say { who: who(), line: line(w(0)) }, 2),
                            Op::Walk => (Stmt::Walk { who: who(), to: Place::Spot(spot()), wait: more[0] == 1 }, 5),
                            Op::WalkNear => {
                                let to = Place::Near(self.thing(Thing(w(0))).expect("a thing"));
                                (Stmt::Walk { who: who(), to, wait: more[0] == 1 }, 3)
                            }
                            Op::Put => {
                                let room = name(&n.rooms, more[0]);
                                (Stmt::Put { who: who(), room, at: spot(), facing: FACINGS[more[1] as usize] }, 6)
                            }
                            Op::Fade => (Stmt::Fade { out: first == 1, seconds: w(0) as f32 / 50.0 }, 2),
                            _ => panic!("{op:?}"),
                        };
                        *at += long;
                        s
                    }
                }
            }
        })
    }

    /// Texts are not told from numbers here: `plain` makes them numbers in the story too.
    fn sum(&self, at: &mut usize) -> Expr {
        let (bytes, n) = (self.story.0, &self.p.names);
        let mut stack = vec![];
        loop {
            let ex = Ex::of(bytes[*at]).expect("a part of an expression");
            let b = |i: usize| bytes[*at + i];
            let (next, long) = match ex {
                Ex::Over => {
                    *at += 1;
                    assert_eq!(stack.len(), 1);
                    return stack.remove(0);
                }
                Ex::Small => (Expr::Is(Value::Number(b(1) as i8 as i32)), 2),
                Ex::Number => (Expr::Is(Value::Number(long(bytes, *at + 1) as i32)), 5),
                Ex::Var => (Expr::Var(n.vars[b(1) as usize].clone()), 2),
                Ex::Has => (Expr::Has(n.items[b(1) as usize].clone()), 2),
                Ex::StateOf => (Expr::StateOf(n.objects[b(1) as usize].clone()), 2),
                Ex::In => (Expr::In { who: n.actors[b(1) as usize].clone(), room: n.rooms[b(2) as usize].clone() }, 3),
                Ex::Visited => (Expr::Visited(n.rooms[b(1) as usize].clone()), 2),
                Ex::Not => (Expr::Not(Box::new(stack.pop().expect("one"))), 1),
                _ => {
                    let op =
                        [pc::Op::And, pc::Op::Or, pc::Op::Same, pc::Op::Differs, pc::Op::Less, pc::Op::More, pc::Op::Plus, pc::Op::Minus]
                            [ex as usize - Ex::And as usize];
                    let (b, a) = (stack.pop().expect("two"), stack.pop().expect("two"));
                    (Expr::Two { a: Box::new(a), op, b: Box::new(b) }, 1)
                }
            };
            *at += long;
            stack.push(next);
        }
    }

    fn answers(&self, place: u16) -> Vec<pc::Answer> {
        let one = |a: Answer| pc::Answer { verb: self.verb(a.verb).expect("a verb"), with: self.thing(a.with), body: self.block(a.body) };
        self.story.answers(place).map(one).collect()
    }

    /// The whole story again, but for what the Amiga does not need.
    fn whole(&self, of: &pc::Story) -> pc::Story {
        let (s, n) = (&self.story, &self.p.names);
        let mut out = pc::Story {
            title: self.text(s.title()),
            hero: n.actors[s.hero() as usize].clone(),
            start: self.block(s.start()),
            ..Default::default()
        };
        for i in 0..s.verbs() {
            let (label, joiner, last) = s.verb(i);
            let id = n.verbs[i as usize].clone();
            out.verbs.push(pc::Verb { id: id.clone(), label: self.text(label), joiner: self.perhaps(joiner) });
            let (memory, count) = (s.0[last as usize], s.0[last as usize + 1] as usize);
            assert_eq!(memory as usize, n.memories.len() + i as usize);
            let blocks = (0..count).map(|b| self.block(word(s.0, last as usize + 2 + b * 2))).collect();
            out.fallback.insert(id, blocks);
        }
        for (i, name) in n.vars.iter().enumerate() {
            out.vars.insert(name.clone(), Value::Number(s.var(i as u8)));
        }
        for (i, name) in n.actors.iter().enumerate() {
            let a = s.actor(i as u8);
            let actor = pc::Actor {
                label: self.text(a.label),
                look: of.actors[name].look.clone(),
                color: a.colour,
                speed: a.speed as f32 / 256.0,
                default_verb: self.verb(a.default_verb),
                answers: self.answers(a.answers),
            };
            out.actors.insert(name.clone(), actor);
        }
        for (i, name) in n.items.iter().enumerate() {
            let (label, answers) = s.item(i as u8);
            let icon = of.items[name].icon.clone();
            out.items.insert(name.clone(), pc::Item { label: self.text(label), icon, answers: self.answers(answers) });
        }
        for (i, name) in n.rooms.iter().enumerate() {
            let r = s.room(i as u8);
            let old = &of.rooms[name];
            let sizes = &s.0[r.sizes as usize..];
            let size = |i: usize| (word(sizes, 1 + i * 4) as i16 as f32, word(sizes, 3 + i * 4) as f32 / 256.0);
            let mut room = pc::Room {
                label: self.text(r.label),
                width: r.width as f32,
                scale: (0..sizes[0] as usize).map(size).collect(),
                enter: self.block(r.enter),
                leave: self.block(r.leave),
                objects: Default::default(),
                ..old.clone()
            };
            for nr in r.first..r.first + r.objects {
                let o = s.object(nr);
                let spot = |s: (i16, i16)| Spot { x: s.0 as f32, y: s.1 as f32 };
                let name = n.objects[nr as usize].clone();
                let to = || pc::Exit { room: n.rooms[o.to as usize].clone(), at: spot(o.at), facing: FACINGS[o.to_facing as usize] };
                let object = pc::Object {
                    label: self.text(o.label),
                    area: pc::Area { x: o.x as f32, y: o.y as f32, w: o.w as f32, h: o.h as f32 },
                    stand: spot(o.stand),
                    facing: FACINGS[o.facing as usize],
                    state: n.states[o.state as usize].clone(),
                    hidden: o.flags & HIDDEN != 0,
                    default_verb: self.verb(o.default_verb),
                    answers: self.answers(o.answers),
                    exit: (o.flags & EXIT != 0).then(to),
                    tall: old.objects[&name].tall,
                    look: old.objects[&name].look.clone(),
                };
                room.objects.insert(name, object);
            }
            out.rooms.insert(name.clone(), room);
        }
        for (i, name) in n.talks.iter().enumerate() {
            let (open, _, count) = s.talk(i as u8);
            let option = |k| {
                let c = s.choice(i as u8, k);
                pc::Choice {
                    line: pc::Line { key: String::new(), text: self.text(c.text) },
                    when: (c.when != 0).then(|| self.sum(&mut (c.when as usize))),
                    once: c.flags & ONCE != 0,
                    silent: c.flags & SILENT != 0,
                    body: self.block(c.body),
                }
            };
            out.talks.insert(name.clone(), pc::Talk { open: self.block(open), options: (0..count).map(option).collect() });
        }
        for (i, name) in n.scripts.iter().enumerate() {
            out.scripts.insert(name.clone(), self.block(s.script(i as u8)));
        }
        out
    }
}

/// A story as the Amiga keeps it: whole dots, ticks, numbers for texts and flags, no keys.
fn plain(mut s: pc::Story, states: &[Name]) -> pc::Story {
    fn value(v: &mut Value, states: &[Name]) {
        *v = Value::Number(match v {
            Value::Flag(b) => *b as i32,
            Value::Number(n) => *n,
            Value::Text(t) => states.iter().position(|s| s == t).expect("a state") as i32,
        });
    }
    fn sum(e: &mut Expr, states: &[Name]) {
        match e {
            Expr::Is(v) => value(v, states),
            Expr::Not(e) => sum(e, states),
            Expr::Two { a, b, .. } => [a, b].into_iter().for_each(|e| sum(e, states)),
            _ => {}
        }
    }
    fn dot(s: &mut Spot) {
        (s.x, s.y) = (s.x.round(), s.y.round());
    }
    fn ticks(s: &mut f32) {
        *s = ami_pack::story::ticks(*s) as f32 / 50.0;
    }
    fn block(b: &mut pc::Block, states: &[Name]) {
        for s in b {
            match s {
                Stmt::Say { line, .. } => line.key.clear(),
                Stmt::Walk { to: Place::Spot(at), .. } | Stmt::Put { at, .. } | Stmt::Look(Some(at)) => dot(at),
                Stmt::Set { to, .. } => sum(to, states),
                Stmt::If { when, then, other } => {
                    sum(when, states);
                    [then, other].into_iter().for_each(|b| block(b, states));
                }
                Stmt::While { when, body } => {
                    sum(when, states);
                    block(body, states);
                }
                Stmt::Turns { blocks, .. } | Stmt::Any { blocks, .. } => blocks.iter_mut().for_each(|b| block(b, states)),
                Stmt::Cutscene(body) => block(body, states),
                Stmt::Wait(s) | Stmt::Fade { seconds: s, .. } => ticks(s),
                _ => {}
            }
        }
    }
    let answers = |list: &mut Vec<pc::Answer>| list.iter_mut().for_each(|a| block(&mut a.body, states));
    block(&mut s.start, states);
    s.vars.values_mut().for_each(|v| value(v, states));
    s.items.values_mut().for_each(|i| answers(&mut i.answers));
    s.scripts.values_mut().for_each(|b| block(b, states));
    for v in &s.verbs {
        s.fallback.entry(v.id.clone()).or_default().iter_mut().for_each(|b| block(b, states));
    }
    for a in s.actors.values_mut() {
        answers(&mut a.answers);
        a.speed = if a.speed > 0.0 { a.speed } else { 60.0 };
    }
    for r in s.rooms.values_mut() {
        [&mut r.enter, &mut r.leave].into_iter().for_each(|b| block(b, states));
        r.width = if r.width > 0.0 { r.width } else { 320.0 };
        r.scale.iter_mut().for_each(|s| *s = (s.0.round(), (s.1 * 256.0).round() / 256.0));
        for o in r.objects.values_mut() {
            answers(&mut o.answers);
            dot(&mut o.stand);
            o.exit.iter_mut().for_each(|e| dot(&mut e.at));
            for v in [&mut o.area.x, &mut o.area.y, &mut o.area.w, &mut o.area.h] {
                *v = v.round();
            }
        }
    }
    for t in s.talks.values_mut() {
        block(&mut t.open, states);
        for o in &mut t.options {
            o.line.key.clear();
            o.when.iter_mut().for_each(|e| sum(e, states));
            block(&mut o.body, states);
        }
    }
    s
}

fn first() -> (pc::Story, Packed) {
    let home = std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from);
    // Another folder can be tried without changing this one.
    let of = |name: &str, or: &str| std::env::var(name).map_or(home.join(or), PathBuf::from);
    ami_pack::packed(&of("STORY", "story/first"), &of("ASSETS", "assets")).expect("it can be packed")
}

#[test]
fn the_same_story_comes_out() {
    let (story, p) = first();
    let r = Reader { story: Story(&p.story), words: Words(&p.words), p: &p };
    let (want, got) = (plain(story.clone(), &p.names.states), r.whole(&story));
    println!("story {} bytes, words {}", p.story.len(), p.words.len());
    // Bit by bit, for a whole story is too much to read.
    assert_eq!(want.verbs, got.verbs);
    assert_eq!(want.vars, got.vars);
    want.scripts.iter().for_each(|(k, v)| assert_eq!(*v, got.scripts[k], "script {k}"));
    want.talks.iter().for_each(|(k, v)| assert_eq!(*v, got.talks[k], "talk {k}"));
    want.items.iter().for_each(|(k, v)| assert_eq!(*v, got.items[k], "item {k}"));
    want.actors.iter().for_each(|(k, v)| assert_eq!(*v, got.actors[k], "actor {k}"));
    want.rooms.iter().for_each(|(k, v)| assert_eq!(*v, got.rooms[k], "room {k}"));
    assert!(want == got);
}

/// From corner to corner the packed ways are those that `adv-core` takes.
#[test]
fn the_same_ways() {
    let (story, p) = first();
    for (i, room) in story.rooms.values().enumerate() {
        let floor = Story(&p.story).floor(i as u8).0;
        let [walks, holes, n, _] = [0, 1, 2, 3].map(|i| floor[i] as usize);
        let mut at = 4;
        for _ in 0..walks + holes {
            at += 2 + floor[at] as usize * 4;
        }
        let corner =
            |i: usize| Spot { x: word(floor, at + i * 4) as i16 as f32 / 16.0, y: word(floor, at + i * 4 + 2) as i16 as f32 / 16.0 };
        let next = |i: usize, j: usize| floor[at + n * 4 + i * n + j] as usize;
        let long = |i: usize, j: usize| word(floor, at + n * 4 + (n * n).next_multiple_of(2) + (i * n + j) * 2) as f32 / 16.0;
        let far = |a: Spot, b: Spot| (a.x - b.x).hypot(a.y - b.y);
        let pc = adv_core::walk::Floor::new(&room.walk, &room.holes);
        for (i, j) in (0..n).flat_map(|i| (0..n).map(move |j| (i, j))) {
            let (mut here, mut way) = (i, 0.0);
            while here != j {
                assert_ne!(next(here, j), 255, "room {}: no way from {i} to {j}", room.label);
                way += far(corner(here), corner(next(here, j)));
                here = next(here, j);
            }
            let (mut last, mut want) = (corner(i), 0.0);
            for s in pc.route(corner(i), corner(j)) {
                want += far(last, s);
                last = s;
            }
            assert!((way - long(i, j)).abs() < 0.2 * n as f32 && (way - want).abs() < 0.5, "{way} {} {want}", long(i, j));
        }
    }
}
