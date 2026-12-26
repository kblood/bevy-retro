//! Plays the same inputs on the PC's rules (`adv-core`, tick by tick) and on ours, and compares everything that can be seen: room,
//! people, objects, satchel, vars, lines to say, who speaks, and the row of all that happened.
use crate::{Game, USE, fits, state::What};
use adv_contract as pc;
use adv_script::{Step, parse_steps};
use adv_view::{art::Art, letters};
use ami_contract::{
    scene::{Event, Input, Scene, Thing},
    story::{NEW_ROW, NEXT_PART, NO, Story, Words},
};
use ami_pack::story::{Names, Packed, Told, pack, told};
use pc::{Expr, Op, Value};
use std::{collections::BTreeMap, path::PathBuf, sync::Arc};

const TICK: f32 = 0.02;

/// Where `story` and `assets` are: the folder in ADVENTURE_HOME, or the kit itself.
fn home() -> PathBuf {
    std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from)
}

/// A story as both read it.
struct Both {
    story: Arc<pc::Story>,
    packed: &'static Packed,
    told: BTreeMap<String, Told>,
}

fn both(story: pc::Story, told: BTreeMap<String, Told>) -> Both {
    assert_eq!(story.verbs[USE as usize].id, "use");
    let packed = pack(&story, &told).unwrap_or_else(|e| panic!("{e}"));
    fits(Story(&packed.story)).unwrap();
    Both { story: Arc::new(story), packed: Box::leak(Box::new(packed)), told }
}

/// The story that ships; `STORY` names the folder of another one.
fn shipped() -> Both {
    let folder = std::env::var("STORY").map_or_else(|_| home().join("story/first"), PathBuf::from);
    let story = ami_pack::read_story(&folder).unwrap();
    let told = told(&story, &mut Art::new(home().join("assets")));
    both(story, told)
}

fn walkthrough() -> String {
    let folder = std::env::var("STORY").map_or_else(|_| home().join("story/first"), PathBuf::from);
    std::fs::read_to_string(folder.join("walkthrough.txt")).unwrap()
}

#[derive(Clone)]
struct Pair<'a> {
    b: &'a Both,
    core: adv_core::Game,
    ami: Game<'static>,
    /// All that happened since the last comparison, in words, for either.
    log: [Vec<String>; 2],
    /// How often somebody was seen standing, how often in another place, and how often looking another way.
    seen: [u32; 3],
    /// For people: what was done.
    done: Vec<String>,
}

impl<'a> Pair<'a> {
    fn new(b: &'a Both, seed: u64) -> Pair<'a> {
        let mut core = adv_core::Game::new(b.story.clone(), seed);
        for (id, t) in &b.told {
            core.set_size(id, t.wide.round(), t.tall.round());
            core.set_clips(id, pc::RoomKind::Flat, t.clips.clone());
        }
        core.set_parts(letters::parts);
        let mut ami = Game::empty();
        ami.begin(Story(&b.packed.story), Words(&b.packed.words), seed);
        let mut p = Pair { b, core, ami, log: [vec![], vec![]], seen: [0; 3], done: vec![] };
        p.listen();
        p
    }

    /// The same moment once more; ours comes from a saved game.
    fn again(&mut self) -> Pair<'a> {
        let mut bytes = vec![0; crate::SAVED];
        let n = self.ami.save(&mut bytes);
        assert!(n > 0);
        let mut ami = self.ami.clone();
        assert!(!ami.load(self.ami.story, self.ami.words, &bytes[..n - 1]));
        assert!(ami.load(self.ami.story, self.ami.words, &bytes[..n]));
        let mut p = Pair { b: self.b, core: self.core.clone(), ami, log: self.log.clone(), seen: self.seen, done: self.done.clone() };
        // It begins with the room and the music.
        while p.ami.event().is_some() {}
        p
    }

    fn names(&self) -> &'static Names {
        &self.b.packed.names
    }

    fn words(&self, nr: u16) -> String {
        let text = Words(&self.b.packed.words).text(nr).iter().map(|&c| match c {
            NEW_ROW | NEXT_PART => ' ',
            127.. => self.b.packed.codes.0[c as usize - 127],
            c => c as char,
        });
        text.collect::<String>().split_whitespace().collect::<Vec<_>>().join(" ")
    }

    fn listen(&mut self) {
        let n = self.names();
        for e in self.core.events() {
            let plain = |t: &str| t.split_whitespace().collect::<Vec<_>>().join(" ");
            self.log[0].push(match e {
                pc::Event::Entered(r) => format!("room {r}"),
                pc::Event::Said(s) => format!("{}: {}", s.who, plain(&s.line.text)),
                pc::Event::Got(i) => format!("got {i}"),
                pc::Event::Lost(i) => format!("lost {i}"),
                pc::Event::Sound(s) => format!("sound {s}"),
                pc::Event::Music(m) => format!("music {m:?}"),
                pc::Event::Ended => "the end".into(),
            });
        }
        // Ours tells of words by themselves.
        let said: Vec<_> = std::mem::take(&mut self.ami.said);
        for (who, text) in said {
            let line = format!("{}: {}", n.actors[who as usize], self.words(text));
            self.log[1].push(line);
        }
        while let Some(e) = self.ami.event() {
            self.log[1].push(match e {
                Event::Entered(r) => format!("room {}", n.rooms[r as usize]),
                Event::Got(i) => format!("got {}", n.items[i as usize]),
                Event::Lost(i) => format!("lost {}", n.items[i as usize]),
                Event::Sound(s) => format!("sound {}", n.sounds[s as usize]),
                Event::Music(m) => format!("music {:?}", m.map(|m| n.music[m as usize].clone())),
                Event::Ended => "the end".into(),
            });
        }
        assert_eq!(self.core.faults(), Vec::<String>::new());
        assert_eq!(self.ami.fault(), None, "{:#?}", self.done);
    }

    fn tick(&mut self, core: bool, ami: bool) {
        if core {
            self.core.tick(TICK);
        }
        if ami {
            self.ami.tick();
        }
        self.listen();
    }

    /// What can be seen, without places: `None` when both agree.
    fn differs(&self) -> Option<String> {
        let n = self.names();
        let pc = self.core.scene();
        let mut am = Scene::new();
        self.ami.scene(&mut am);
        let name = |list: &[String], nr: u8| list.get(nr as usize).cloned().unwrap_or_default();
        let plain = |t: &str| t.split_whitespace().collect::<Vec<_>>().join(" ");
        macro_rules! same {
            ($what:expr, $a:expr, $b:expr) => {
                let (a, b) = ($a, $b);
                if a != b {
                    return Some(format!("{}: {a:?} on the PC, {b:?} here", $what));
                }
            };
        }
        // Words and other events have an order each; where people speak on their own, some ticks decide who is first.
        let split = |l: &Vec<String>| {
            let mut all = l.iter().cloned().partition::<Vec<_>, _>(|e| e.contains(": "));
            if self.b.story.title == "Odd" {
                all.0.sort();
            }
            all
        };
        same!("what happened", split(&self.log[0]), split(&self.log[1]));
        same!("room", &pc.room, &name(&n.rooms, am.room));
        same!("hero", &pc.hero, &name(&n.actors, am.hero));
        same!("ended", pc.ended, am.ended);
        same!("locked", pc.locked, am.locked);
        same!("busy", self.core.busy(), self.ami.busy());
        same!("skippable", self.core.skippable(), self.ami.skippable());
        same!("items", pc.items, am.items.all().iter().map(|i| name(&n.items, *i)).collect::<Vec<_>>());
        same!(
            "choices",
            pc.choices.iter().map(|c| plain(&c.text)).collect::<Vec<_>>(),
            am.choices.all().iter().map(|c| self.words(*c)).collect::<Vec<_>>()
        );
        same!(
            "who speaks",
            pc.saying.iter().map(|s| (s.who.clone(), plain(&s.line.text))).collect::<Vec<_>>(),
            (am.saying.all().iter())
                .map(|s| {
                    let whole = Words(&self.b.packed.words).text(s.text);
                    let part = whole.split(|b| *b == NEXT_PART).nth(s.part as usize).unwrap();
                    let all = self.words(s.text);
                    let from = whole[..part.as_ptr() as usize - whole.as_ptr() as usize].iter().filter(|b| **b != NEXT_PART).count();
                    let from = from + whole[..part.as_ptr() as usize - whole.as_ptr() as usize].iter().filter(|b| **b == NEXT_PART).count();
                    let text: String = all.chars().skip(from).take(part.len()).collect();
                    (name(&n.actors, s.who), plain(&text))
                })
                .collect::<Vec<_>>()
        );
        for o in &pc.objects {
            let state = am.states[Names::nr(&n.objects, &o.id).unwrap() as usize];
            same!(
                &o.id,
                if o.visible { o.state.clone() } else { "-".into() },
                if state == NO { "-".into() } else { name(&n.states, state) }
            );
        }
        // The walker goes his own way beside everything else, so the two of him are some ticks apart.
        let does = |who: String, clip: String| if who == "walker" { (who, String::new()) } else { (who, clip) };
        same!(
            "people",
            pc.actors.iter().map(|a| does(a.id.clone(), a.clip.clone())).collect::<Vec<_>>(),
            am.actors.all().iter().map(|a| does(name(&n.actors, a.id), name(&n.clips, a.clip))).collect::<Vec<_>>()
        );
        for (i, (var, first)) in self.b.story.vars.iter().enumerate() {
            let v = self.ami.s.vars[i];
            let v = match first {
                Value::Flag(_) => Value::Flag(v != 0),
                Value::Number(_) => Value::Number(v),
                Value::Text(_) => Value::Text(name(&n.states, v as u8)),
            };
            let same = Expr::Two { a: Box::new(Expr::Var(var.clone())), op: Op::Same, b: Box::new(Expr::Is(v.clone())) };
            if !self.core.holds(&same) {
                return Some(format!("var {var} is {v:?} here but not on the PC"));
            }
        }
        None
    }

    /// Compares, after the one that is behind has caught up. The clocks of the two may be some ticks apart after many lines and walks,
    /// and which one is behind is not always to be seen, so each may go on alone for up to two seconds.
    fn compare(&mut self) {
        let mut why = self.differs();
        for alone in [0, 1, 0, 1] {
            if why.is_none() {
                break;
            }
            let mut trial = self.clone();
            for _ in 0..if alone == 0 { 100 } else { 200 } {
                trial.tick(alone == 0, alone == 1);
                if trial.differs().is_none() {
                    (*self, why) = (trial, None);
                    break;
                }
                if trial.log[alone].len() > trial.log[1 - alone].len() + 1 {
                    break;
                }
            }
            if why.is_some() && alone == 1 {
                (0..10).for_each(|_| self.tick(true, true));
                why = self.differs();
            }
        }
        if let Some(why) = why {
            let last = &self.done[self.done.len().saturating_sub(12)..];
            panic!("{why}\nafter {last:#?}\nPC {:#?}\nhere {:#?}\n{:?}", self.log[0], self.log[1], self.ami.s.threads.map(|t| t.id));
        }
        self.places();
        self.log = [vec![], vec![]];
    }

    /// Who stands must stand in the same place and look the same way. Hardly ever may it be another one: when two ways are as good as
    /// each other. A click some dots beside a corner may end at the corner, and who was straight below somebody goes to either side.
    fn places(&mut self) {
        let (pc, mut am) = (self.core.scene(), Scene::new());
        self.ami.scene(&mut am);
        for (p, a) in pc.actors.iter().zip(am.actors.all()).filter(|(p, _)| p.clip != "walk" && p.id != "walker") {
            let far = (p.at.x - a.x as f32).abs().max((p.at.y - a.y as f32).abs());
            self.seen[0] += 1;
            self.seen[2] += (p.facing as u8 != a.facing as u8) as u32;
            if far > 4.0 {
                self.seen[1] += 1;
                return;
            }
            assert!((p.scale * 256.0 - a.size as f32).abs() < 8.0);
        }
        if pc.actors.iter().all(|a| a.clip != "walk" && a.id != "walker") {
            for i in 0..200 {
                let (x, y) = ((i * 37 % 480) as i16, (i * 53 % 180) as i16);
                // Not at the very rim of a person, where a rounded place decides.
                let hits = |dx, dy| self.core.hit(pc::Spot { x: x as f32 + dx, y: y as f32 + dy });
                let there = hits(0.0, 0.0);
                if [(-1.6, 0.0), (1.6, 0.0), (0.0, -1.6), (0.0, 1.6)].iter().all(|d| hits(d.0, d.1) == there) {
                    let here = self.ami.hit(x, y);
                    assert_eq!(there.map_or(Thing::NONE, |t| self.thing(&t)), here, "at {x},{y}");
                }
            }
        }
    }

    fn thing(&self, name: &str) -> Thing {
        let n = self.names();
        let kinds = [(&n.objects, Thing::object as fn(u8) -> Thing), (&n.items, Thing::item), (&n.actors, Thing::actor)];
        kinds.iter().find_map(|(l, f)| l.iter().position(|x| x == name).map(|i| f(i as u8))).unwrap()
    }

    fn input(&mut self, input: pc::Input) {
        self.done.push(format!("{input:?}"));
        let ours = match &input {
            pc::Input::Go(s) => Input::Go(s.x as i16, s.y as i16),
            pc::Input::Act { verb, target, with } => Input::Act {
                verb: verb.as_ref().map(|v| Names::nr(&self.names().verbs, v).unwrap()),
                target: self.thing(target),
                with: with.as_ref().map(|w| self.thing(w)),
            },
            pc::Input::Choose(n) => Input::Choose(*n as u8),
            pc::Input::NextLine => Input::NextLine,
            pc::Input::SkipScene => Input::SkipScene,
        };
        let (a, b) = (self.core.try_input(input), self.ami.input(ours));
        self.listen();
        assert_eq!(a, b, "whether it was of use: {:#?}", self.done.last());
    }

    fn rest(&mut self) {
        for _ in 0..45_000 {
            if !self.core.busy() && !self.ami.busy() {
                break;
            }
            self.tick(self.core.busy(), self.ami.busy());
        }
        self.compare();
    }

    fn choose(&mut self, words: &str) {
        let n = self.core.scene().choices.iter().position(|c| c.text.starts_with(words));
        self.input(pc::Input::Choose(n.unwrap_or_else(|| panic!("no `{words}`"))));
    }

    /// Plays the list of steps. `before` is called at rest before each of them.
    fn steps(&mut self, text: &str, mut before: impl FnMut(&mut Self)) {
        for (_, step) in parse_steps(text).unwrap() {
            self.rest();
            before(self);
            match step {
                Step::Go(to) => self.input(pc::Input::Go(to)),
                Step::Act { verb, target, with } => self.input(pc::Input::Act { verb, target, with }),
                Step::Choose(words) => self.choose(&words),
                Step::Expect(when) => assert!(self.core.holds(&when), "{when:?} after {:#?}", self.done),
                Step::Wait(seconds) => (0..(seconds / TICK) as u32).for_each(|_| self.tick(true, true)),
                Step::Next => self.input(pc::Input::NextLine),
                Step::Skip => self.input(pc::Input::SkipScene),
                Step::Shot(_) | Step::Settings | Step::Set { .. } => {}
            }
        }
        self.rest();
    }
}

struct Dice(u64);
impl Dice {
    fn roll(&mut self, sides: usize) -> usize {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        (self.0 % sides as u64) as usize
    }
}

#[test]
fn the_whole_story_comes_out_the_same() {
    let b = shipped();
    println!("story {} bytes, words {}", b.packed.story.len(), b.packed.words.len());
    let mut p = Pair::new(&b, 1);
    let mut most = 0;
    p.steps(&walkthrough(), |p| most = most.max(p.ami.save(&mut [0; crate::SAVED])));
    assert!(p.core.scene().ended);
    // Once more: impatient, and out of a saved game at every step.
    let mut p = Pair::new(&b, 2);
    let mut skip = 0;
    p.steps(&walkthrough(), |p| *p = p.again());
    assert!(p.core.scene().ended);
    let mut p = Pair::new(&b, 3);
    for (_, step) in parse_steps(&walkthrough()).unwrap() {
        for _ in 0..400 {
            if !p.core.busy() {
                break;
            }
            let input = if p.core.skippable() { pc::Input::SkipScene } else { pc::Input::NextLine };
            skip += (input == pc::Input::SkipScene) as u32;
            if input == pc::Input::SkipScene || !p.core.scene().saying.is_empty() {
                p.input(input);
            }
            p.compare();
            (0..20).for_each(|_| p.tick(true, true));
        }
        p.rest();
        match step {
            Step::Act { verb, target, with } => p.input(pc::Input::Act { verb, target, with }),
            Step::Choose(words) => p.choose(&words),
            Step::Expect(when) => assert!(p.core.holds(&when)),
            _ => {}
        }
    }
    println!("saved game: {most} bytes at most; {skip} cutscenes skipped");
}

/// At every step of the walkthrough: each verb on each thing, and each item on each thing.
#[test]
fn every_answer_is_the_same() {
    let b = shipped();
    let mut tried = 0;
    let mut seen = std::collections::BTreeSet::new();
    Pair::new(&b, 1).steps(&walkthrough(), |p| {
        let scene = p.core.scene();
        if scene.ended || !scene.choices.is_empty() {
            return;
        }
        let mut things: Vec<String> = scene.objects.iter().filter(|o| o.visible).map(|o| o.id.clone()).collect();
        things.extend(scene.actors.iter().map(|a| a.id.clone()));
        things.extend(scene.items.clone());
        // What has been tried in just this state of affairs need not be tried again.
        let state = format!("{:?} {:?} {:?}", scene.room, scene.items, p.ami.s.vars);
        for target in &things {
            let plain = b.story.verbs.iter().map(|v| (Some(v.id.clone()), None)).chain([(None, None)]);
            let with = scene
                .items
                .iter()
                .filter(|i| *i != target)
                .flat_map(|i| [(Some("use".to_string()), Some(i.clone())), (None, Some(i.clone()))]);
            for (verb, with) in plain.chain(with) {
                if seen.insert(format!("{state} {verb:?} {target} {with:?}")) {
                    let mut trial = p.again();
                    trial.input(pc::Input::Act { verb: verb.clone(), target: target.clone(), with: with.clone() });
                    trial.rest();
                    can_save(&mut trial.ami, &format!("{state} {verb:?} {target} {with:?}"));
                    tried += 1;
                }
            }
        }
    });
    println!("{tried} things tried");
}

/// Somebody who clicks without sense, interrupts, skips and saves.
fn wild(mut p: Pair, seed: u64, inputs: usize, seen: &mut [u32; 3]) -> bool {
    let mut dice = Dice(seed * 7919);
    for _ in 0..inputs {
        if dice.roll(4) == 0 {
            (0..dice.roll(120)).for_each(|_| p.tick(true, true));
            p.compare();
        } else {
            p.rest();
        }
        can_save(&mut p.ami, &format!("wild game {seed}"));
        let scene = p.core.scene();
        if scene.ended {
            break;
        }
        if dice.roll(20) == 0 {
            p = p.again();
        }
        if !scene.choices.is_empty() {
            p.input(pc::Input::Choose(dice.roll(scene.choices.len())));
            continue;
        }
        match dice.roll(10) {
            0 => p.input(pc::Input::NextLine),
            1 => p.input(pc::Input::SkipScene),
            2 => p.input(pc::Input::Go(pc::Spot { x: dice.roll(500) as f32 - 10.0, y: dice.roll(200) as f32 })),
            _ => {
                let objects = scene.objects.iter().filter(|o| o.visible).map(|o| &o.id);
                let things: Vec<&String> =
                    objects.chain(scene.actors.iter().map(|a| &a.id).filter(|a| *a != "walker")).chain(&scene.items).collect();
                let target = things[dice.roll(things.len())].clone();
                let with = (!scene.items.is_empty() && dice.roll(2) == 0).then(|| scene.items[dice.roll(scene.items.len())].clone());
                let verb = if with.is_some() { "use" } else { ["look", "use", "take", "talk"][dice.roll(4)] };
                let verb = (dice.roll(5) != 0 && p.b.story.verbs.iter().any(|v| v.id == verb)).then(|| verb.to_string());
                p.input(pc::Input::Act { verb, target, with });
            }
        }
    }
    (0..3).for_each(|i| seen[i] += p.seen[i]);
    p.core.scene().ended
}

fn number(name: &str, usual: usize) -> usize {
    std::env::var(name).ok().and_then(|n| n.parse().ok()).unwrap_or(usual)
}

/// They set out from every step of the walkthrough.
#[test]
fn wild_players_see_the_same() {
    let b = shipped();
    let (games, inputs) = (number("GAMES", 1), number("INPUTS", 40));
    let (mut seen, mut ended, mut seed) = ([0; 3], 0, 0);
    Pair::new(&b, 1).steps(&walkthrough(), |p| {
        for _ in 0..games {
            seed += 1;
            let mut p = p.again();
            p.seen = [0; 3];
            ended += wild(p, seed, inputs, &mut seen) as usize;
        }
    });
    println!("{seed} games of {inputs} inputs at most, {ended} of them to the end; stood, elsewhere, looked elsewhere {seen:?}");
    assert!(seen[1] * 1000 <= seen[0] && seen[2] * 100 < seen[0]);
}

/// What the shipped story does not use: everybody at once, wandering, another hero, chance, held clips, doors with a mind.
fn odd() -> Both {
    let text = std::fs::read_to_string(concat!(env!("CARGO_MANIFEST_DIR"), "/check/odd.adv")).unwrap();
    let story = adv_script::parse(&[("odd.adv".into(), text)]).unwrap_or_else(|f| panic!("{f:#?}"));
    let one = || Told { wide: 24.0, tall: 52.0, clips: BTreeMap::new() };
    let told = story.actors.keys().map(|a| (a.clone(), one())).collect();
    both(story, told)
}

#[test]
fn an_odd_story_too() {
    let b = odd();
    let mut seen = [0; 3];
    let ended = (1..=number("GAMES", 40)).filter(|s| wild(Pair::new(&b, *s as u64), *s as u64, 300, &mut seen)).count();
    println!("{ended} odd games to the end; stood, elsewhere, looked elsewhere {seen:?}");
    assert!(seen[1] * 50 < seen[0] && seen[2] * 50 < seen[0]);
}

/// From and to any place in every room, the way must be as long and end at the same place.
#[test]
fn ways_are_as_short() {
    use crate::walk::{Map, Spot};
    let (first, odd) = (shipped(), odd());
    for b in [&first, &odd] {
        for (i, name) in b.packed.names.rooms.iter().enumerate() {
            let room = &b.story.rooms[name];
            let floor = adv_core::walk::Floor::new(&room.walk, &room.holes);
            let map = Map::new(Story(&b.packed.story).floor(i as u8));
            let mut dice = Dice(77);
            for _ in 0..number("WAYS", 2000) {
                let mut any = || (dice.roll(400) as i16 - 10, dice.roll(100) as i16 + 90);
                let (from, to) = (any(), any());
                let far = |a: (f32, f32), b: (f32, f32)| (a.0 - b.0).hypot(a.1 - b.1);
                let mut at = (from.0 as f32, from.1 as f32);
                let (mut pc, mut am, mut end, start) = (0.0, 0.0, at, at);
                for s in floor.route(pc::Spot { x: at.0, y: at.1 }, pc::Spot { x: to.0 as f32, y: to.1 as f32 }) {
                    pc += far(end, (s.x, s.y));
                    end = (s.x, s.y);
                }
                let mut way = map.route(Spot::dots(from.0, from.1), Spot::dots(to.0, to.1));
                let mut all = vec![];
                while let Some(s) = way.next(&map) {
                    let s = (s.x as f32 / 16.0, s.y as f32 / 16.0);
                    am += far(at, s);
                    at = s;
                    all.push(s);
                }
                // Two places may be as near as each other, but for the rounding.
                let aim = (to.0 as f32, to.1 as f32);
                let good = if far(end, at) < 1.5 { (am - pc).abs() < 3.0 } else { (far(aim, end) - far(aim, at)).abs() < 0.1 };
                assert!(good, "{name}: {start:?} to {to:?}: {pc} to {end:?}, here {am} by {all:?}");
            }
        }
    }
}

/// Where the frame ends and what it holds is worked out by hand in many places.
#[test]
fn sizes() {
    println!("the game takes {} bytes, a script {}", size_of::<Game>(), size_of::<crate::state::Thread>());
    assert!(size_of::<crate::state::Frame>() == 4 && What::Lead as u8 == 5);
}

/// A live game can be saved at any moment: `State::all` must pass, or the save is 0 bytes (the DOS lane saw that in play).
fn can_save(ami: &mut Game, what: &str) {
    let (held, choices, speaking) = (ami.s.held, ami.s.choices, ami.s.speaking);
    let deep = ami.s.threads.iter().map(|t| t.deep).max().unwrap_or(0);
    let mut bytes = vec![0; crate::SAVED];
    let n = ami.save(&mut bytes);
    assert!(
        n > 0,
        "{what}: save is {n} bytes: held {held} of {}, choices {choices} of {}, speaking {speaking} of {}, deepest thread {deep} of {}",
        ami_contract::scene::ITEMS,
        crate::state::CHOICES,
        crate::state::ACTORS,
        crate::state::FRAMES,
    );
}

/// A live game saves after one click, in a new game.
#[test]
fn saves_after_one_click() {
    let b = shipped();
    let mut p = Pair::new(&b, 1);
    p.input(pc::Input::Go(pc::Spot { x: 160.0, y: 120.0 }));
    can_save(&mut p.ami, "a walk click");
    // Every place on the screen, one click each, from the same new game.
    for y in (0..240).step_by(20) {
        for x in (0..320).step_by(20) {
            let mut trial = Pair::new(&b, 1);
            trial.input(pc::Input::Go(pc::Spot { x: x as f32, y: y as f32 }));
            trial.rest();
            can_save(&mut trial.ami, &format!("a walk click to {x},{y}"));
        }
    }
}
