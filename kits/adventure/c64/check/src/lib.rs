//! Plays the same inputs on the C64's rules (`player/rules.c`, compiled for the PC) and on the Amiga's (`ami-rules`, which are proven
//! against `adv-core`), and compares every byte of what they remember after every tick, and every event.
//!
//! [`tape`] writes such a game down for `test/sim.c`: there the same C runs as 6502 code, in a simulator, where whole numbers are
//! only 16 bits wide, and must come to the same sums.

use adv_contract::Story as Pc;
use adv_script::{Step, parse_steps};
use ami_contract::{
    scene::{Event, Input, Scene, Thing},
    story::{Story, Words, part_ticks},
};
use ami_pack::story::{Names, Packed, Told};
use ami_rules::{Game, SAVED};
use std::{
    path::PathBuf,
    sync::{Mutex, MutexGuard},
};

#[repr(C)]
#[derive(Clone, Copy)]
struct Told2 {
    kind: u8,
    nr: u8,
}

unsafe extern "C" {
    fn rules_begin(seed: u64);
    fn rules_go_on();
    fn rules_settle();
    fn rules_ticks(n: u8) -> u8;
    fn rules_go(x: i16, y: i16) -> bool;
    fn rules_act(verb: u8, target: u16, with: u16) -> bool;
    fn rules_choose(n: u8) -> bool;
    fn rules_next_line() -> bool;
    fn rules_skip() -> bool;
    fn rules_event() -> Told2;
    fn rules_fault() -> u8;
    fn rules_busy() -> bool;
    fn rules_skippable() -> bool;
    fn rules_hit(x: i16, y: i16) -> u16;
    fn rules_hit_hero(x: i16, y: i16, thing: u16) -> bool;
    fn rules_likely(thing: u16) -> u8;
    fn rules_dump(to: *mut u8) -> u16;
    fn rules_state_size() -> u16;
    fn rules_state() -> *mut u8;
}

// What `rules.c` asks its surroundings for.
#[unsafe(no_mangle)]
static mut story: *const u8 = std::ptr::null();
static WORDS: Mutex<&'static [u8]> = Mutex::new(&[]);
#[unsafe(export_name = "part_ticks")]
extern "C" fn part_long(text: u16, part: u8) -> u16 {
    Words(*WORDS.lock().unwrap()).part(text, part).map_or(0, |p| part_ticks(p) as u16)
}

/// Where `story` and `assets` are: the folder in ADVENTURE_HOME, or the kit itself.
pub fn home() -> PathBuf {
    std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from)
}

/// A story as the PC and the small machines read it.
pub struct Both {
    pub pc: Pc,
    pub packed: &'static Packed,
}

pub fn shipped() -> Both {
    let (pc, packed) = ami_pack::packed(&home().join("story/first"), &home().join("assets")).unwrap();
    Both { pc, packed: Box::leak(Box::new(packed)) }
}

/// What the shipped story does not use: see `amiga/rules/check`.
pub fn odd() -> Both {
    let text = std::fs::read_to_string(concat!(env!("CARGO_MANIFEST_DIR"), "/../../amiga/rules/check/odd.adv")).unwrap();
    let pc = adv_script::parse(&[("odd.adv".into(), text)]).unwrap_or_else(|f| panic!("{f:#?}"));
    let told = pc.actors.keys().map(|a| (a.clone(), Told { wide: 24.0, tall: 52.0, clips: Default::default() })).collect();
    let packed = ami_pack::story::pack(&pc, &told).unwrap();
    Both { pc, packed: Box::leak(Box::new(packed)) }
}

pub fn walkthrough() -> String {
    std::fs::read_to_string(home().join("story/first/walkthrough.txt")).unwrap()
}

/// How long the parts of each text are shown, for the simulator: n words with the place of the first tick of each text, then ticks,
/// each text ended by 0. Little-endian.
pub fn ticks(b: &Both) -> Vec<u8> {
    let words = Words(&b.packed.words);
    let count = u16::from_be_bytes([b.packed.words[0], b.packed.words[1]]);
    let (mut places, mut out) = (vec![], vec![]);
    for t in 0..count {
        places.extend(((count as usize * 2 + out.len()) as u16).to_le_bytes());
        for part in 0.. {
            let n = words.part(t, part).map_or(0, |p| part_ticks(p) as u16);
            out.extend(n.to_le_bytes());
            if n == 0 {
                break;
            }
        }
    }
    [places, out].concat()
}

/// A game on both. There is one of C at a time, so it is kept as long as the lock.
pub struct Pair<'a> {
    b: &'a Both,
    pub ami: Box<Game<'static>>,
    _one: MutexGuard<'static, ()>,
    /// See [`tape`]: ticks, inputs and sums.
    pub tape: Vec<u8>,
    waited: u8,
    /// Ticks that the C is still behind.
    owed: u8,
    compared: u8,
    done: Vec<String>,
}

static ONE: Mutex<()> = Mutex::new(());

/// A moment to come back to.
pub struct Moment(Vec<u8>, Vec<u8>);

/// Of all bytes that a game remembers. Also in `test/sim.c`.
pub fn sum(bytes: &[u8]) -> u16 {
    bytes.iter().fold(0x1234, |s: u16, b| (s.rotate_left(1)).wrapping_add(*b as u16))
}

impl<'a> Pair<'a> {
    pub fn new(b: &'a Both, seed: u64) -> Pair<'a> {
        let one = ONE.lock().unwrap_or_else(|e| e.into_inner());
        *WORDS.lock().unwrap() = &b.packed.words;
        let mut ami = Box::new(Game::empty());
        ami.begin(Story(&b.packed.story), Words(&b.packed.words), seed);
        // SAFETY: only who has the lock touches the game in C.
        unsafe {
            story = b.packed.story.as_ptr();
            rules_begin(seed);
        }
        let mut p = Pair { b, ami, _one: one, tape: vec![], waited: 0, owed: 0, compared: 0, done: vec![] };
        p.compare();
        p
    }

    pub fn moment(&mut self) -> Moment {
        self.compare();
        let mut bytes = vec![0; SAVED];
        let n = self.ami.save(&mut bytes);
        bytes.truncate(n);
        // SAFETY: as above.
        let c = unsafe { std::slice::from_raw_parts(rules_state(), rules_state_size() as usize) }.to_vec();
        Moment(bytes, c)
    }
    pub fn back(&mut self, m: &Moment) {
        self.owed = 0;
        assert!(self.ami.load(Story(&self.b.packed.story), Words(&self.b.packed.words), &m.0));
        // SAFETY: as above.
        unsafe {
            std::ptr::copy_nonoverlapping(m.1.as_ptr(), rules_state(), m.1.len());
            rules_go_on();
        }
        self.compare();
    }

    /// Everything that is remembered, and what happened.
    fn compare(&mut self) -> u16 {
        self.compared = self.compared.wrapping_add(1);
        // SAFETY: as above.
        unsafe {
            while self.owed > 0 {
                self.owed -= rules_ticks(self.owed);
            }
            rules_settle();
        }
        let (mut a, mut c) = ([0; SAVED], [0; SAVED]);
        let n = self.ami.save(&mut a);
        // SAFETY: as above; what is written down is less than SAVED.
        let m = unsafe { rules_dump(c.as_mut_ptr()) } as usize;
        if a[..n] != c[..m] {
            let at = a.iter().zip(&c).position(|(a, c)| a != c).unwrap_or(n.min(m));
            panic!("byte {at} of {n} and {m}: {:?} on the Amiga, {:?} here, after {:#?}", &a[at..n.min(at + 12)], &c[at..m.min(at + 12)], self.last());
        }
        loop {
            let ami = self.ami.event().map_or((0, 0), |e| match e {
                Event::Entered(r) => (1, r),
                Event::Sound(s) => (2, s),
                Event::Music(m) => (3, m.unwrap_or(255)),
                Event::Got(i) => (4, i),
                Event::Lost(i) => (5, i),
                Event::Ended => (6, 0),
            });
            // SAFETY: as above.
            let c = unsafe { rules_event() };
            assert_eq!(ami, (c.kind, c.nr), "what happened, after {:#?}", self.last());
            if c.kind == 0 {
                break;
            }
        }
        // SAFETY: as above.
        unsafe {
            assert_eq!(self.ami.fault().map_or(0, |f| f as u8), rules_fault(), "fault after {:#?}", self.last());
            assert_eq!(self.ami.busy(), rules_busy());
            assert_eq!(self.ami.skippable(), rules_skippable());
        }
        sum(&a[..n])
    }
    fn last(&self) -> &[String] {
        &self.done[self.done.len().saturating_sub(8)..]
    }

    /// What lies under the pointer, and what a click on it would do.
    pub fn places(&mut self) {
        self.compare();
        for i in 0..150i32 {
            let (x, y) = ((i * 37 % 480) as i16, (i * 53 % 180) as i16);
            let thing = self.ami.hit(x, y);
            // SAFETY: as above.
            unsafe {
                assert_eq!(thing.0, rules_hit(x, y), "at {x},{y} after {:#?}", self.last());
                assert_eq!(self.ami.hit_hero(x, y, thing), rules_hit_hero(x, y, thing.0), "the hero at {x},{y}");
                assert_eq!(self.ami.likely(thing).unwrap_or(255), rules_likely(thing.0));
            }
        }
    }

    pub fn tick(&mut self) {
        self.ami.tick();
        // The player lets several go by at once if it can: now one, now two, and so on.
        self.owed += 1;
        if self.owed > self.compared % 7 {
            self.compare();
        }
        self.waited += 1;
        if self.waited == 200 {
            self.note(&[]);
        }
    }
    /// On the tape: ticks to wait, an input (or 0), the sum behind it.
    fn note(&mut self, input: &[u8]) {
        let sum = self.compare();
        self.tape.push(self.waited);
        self.tape.extend(if input.is_empty() { &[0] } else { input });
        self.tape.extend(sum.to_le_bytes());
        self.waited = 0;
    }

    pub fn input(&mut self, input: Input) -> bool {
        self.compare();
        self.done.push(format!("{input:?}"));
        let a = self.ami.input(input);
        let two = |v: u16| v.to_le_bytes();
        // SAFETY: as above.
        let (c, bytes) = unsafe {
            match input {
                Input::Go(x, y) => (rules_go(x, y), [&[1][..], &two(x as u16), &two(y as u16)].concat()),
                Input::Act { verb, target, with } => {
                    let (v, w) = (verb.unwrap_or(255), with.unwrap_or(Thing::NONE).0);
                    (rules_act(v, target.0, w), [&[2, v][..], &two(target.0), &two(w)].concat())
                }
                Input::Choose(n) => (rules_choose(n), vec![3, n]),
                Input::NextLine => (rules_next_line(), vec![4]),
                Input::SkipScene => (rules_skip(), vec![5]),
            }
        };
        assert_eq!(a, c, "whether it was of use: {:#?}", self.last());
        self.note(&bytes);
        a
    }
    pub fn rest(&mut self) {
        for _ in 0..45_000 {
            if !self.ami.busy() {
                return;
            }
            self.tick();
        }
        panic!("busy without end after {:#?}", self.last());
    }
    pub fn scene(&self) -> Scene {
        let mut s = Scene::new();
        self.ami.scene(&mut s);
        s
    }

    fn words(&self, nr: u16) -> String {
        let one = |&c: &u8| match c {
            10 | 12 => ' ',
            127.. => self.b.packed.codes.0[c as usize - 127],
            c => c as char,
        };
        Words(&self.b.packed.words).text(nr).iter().map(one).collect()
    }

    /// Plays the steps of the walkthrough. `before` is called at rest before each of them. What they expect has been tested between
    /// PC and Amiga.
    pub fn steps(&mut self, text: &str, mut before: impl FnMut(&mut Self)) {
        let n = &self.b.packed.names;
        let verb = |v: &Option<String>| v.as_ref().map(|v| Names::nr(&n.verbs, v).unwrap());
        for (_, step) in parse_steps(text).unwrap() {
            self.rest();
            before(self);
            match step {
                Step::Go(to) => _ = self.input(Input::Go(to.x as i16, to.y as i16)),
                Step::Act { verb: v, target, with } => {
                    let with = with.map(|w| n.thing(&w).unwrap());
                    self.input(Input::Act { verb: verb(&v), target: n.thing(&target).unwrap(), with });
                }
                Step::Choose(words) => {
                    let at = self.scene().choices.all().iter().position(|c| self.words(*c).starts_with(&words));
                    self.input(Input::Choose(at.unwrap_or_else(|| panic!("no `{words}`")) as u8));
                }
                Step::Wait(seconds) => (0..(seconds * 50.0) as u32).for_each(|_| self.tick()),
                Step::Next => _ = self.input(Input::NextLine),
                Step::Skip => _ = self.input(Input::SkipScene),
                _ => {}
            }
        }
        self.rest();
        self.note(&[]);
    }
}

/// The whole story, written down for `test/sim.c`.
pub fn tape(b: &Both) -> Vec<u8> {
    let mut p = Pair::new(b, 1);
    p.steps(&walkthrough(), |_| {});
    assert!(p.scene().ended);
    let mut out = std::mem::take(&mut p.tape);
    out.push(255);
    out
}

#[cfg(test)]
mod tests {
    use super::*;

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
        let mut p = Pair::new(&b, 1);
        p.steps(&walkthrough(), |p| p.places());
        assert!(p.scene().ended);
        println!("{} bytes of tape", p.tape.len());
        drop(p);
        // Impatient, and out of a saved game at every step.
        let mut p = Pair::new(&b, 3);
        p.steps(&walkthrough(), |p| {
            let m = p.moment();
            p.back(&m);
        });
        assert!(p.scene().ended);
    }

    /// Somebody who clicks without sense, interrupts and skips.
    fn wild(p: &mut Pair, seed: u64, inputs: usize) -> bool {
        let mut dice = Dice(seed * 7919);
        for _ in 0..inputs {
            if dice.roll(4) == 0 { (0..dice.roll(120)).for_each(|_| p.tick()) } else { p.rest() }
            let scene = p.scene();
            if scene.ended {
                return true;
            }
            let choices = scene.choices.all().len();
            if choices > 0 && dice.roll(8) != 0 {
                p.input(Input::Choose(dice.roll(choices) as u8));
                continue;
            }
            let n = &p.b.packed.names;
            match dice.roll(10) {
                0 => _ = p.input(Input::NextLine),
                1 => _ = p.input(Input::SkipScene),
                2 => _ = p.input(Input::Go(dice.roll(500) as i16 - 10, dice.roll(200) as i16)),
                _ => {
                    let items = scene.items.all();
                    let mut things: Vec<Thing> = (0..n.objects.len()).filter(|o| scene.states[*o] != 255).map(|o| Thing::object(o as u8)).collect();
                    things.extend(scene.actors.all().iter().map(|a| Thing::actor(a.id)));
                    things.extend(items.iter().map(|i| Thing::item(*i)));
                    let with = (!items.is_empty() && dice.roll(2) == 0).then(|| Thing::item(items[dice.roll(items.len())]));
                    let verb = (dice.roll(5) != 0).then(|| if with.is_some() { 1 } else { dice.roll(n.verbs.len()) as u8 });
                    p.input(Input::Act { verb, target: things[dice.roll(things.len())], with });
                }
            }
            if dice.roll(10) == 0 {
                p.places();
            }
        }
        p.scene().ended
    }

    /// They set out from every step of the walkthrough.
    #[test]
    fn wild_players_see_the_same() {
        let b = shipped();
        let (mut seed, mut ended) = (0, 0);
        Pair::new(&b, 1).steps(&walkthrough(), |p| {
            let m = p.moment();
            seed += 1;
            ended += wild(p, seed, 60) as usize;
            p.back(&m);
        });
        println!("{seed} games, {ended} of them to the end");
    }

    #[test]
    fn an_odd_story_too() {
        let b = odd();
        let ended = (1..=60).filter(|s| wild(&mut Pair::new(&b, *s), *s, 300)).count();
        println!("{ended} odd games to the end");
    }
}
