//! Live play: what the Amiga's `play.rs` does, for a mouse, a PC's keys and the DOS panel. The loader calls again and again with
//! the time that has passed and what the mouse and the keys did ([`Now`], `Live::ev`); each call lets the story go on, and gives
//! back a picture if there is something new to see. Clicks of the orders (`click`, `rclick`) come through [`press`] too.

use crate::live_core::{Act, FRAME_BYTES, Rec, WIN_H, WIN_W, compose, dots, small, stands};
use crate::mixer::{Mixer, RING, Sounds};
use crate::panel::{self, CELLS, Hit, NIGHT, PALE, ROWS, WARM};
use crate::{
    Cache, EV_CLICK, EV_KEY, EV_RCLICK, EVENT, FRAME, Live, MIXER, NOW, PATCH, REQ_PRESENT, REQ_WAIT, WINDOW, bytes_mut, files, load_game, save_game,
};
use adv_parts::letters::{ABOVE, Face, Letters, ROWS as LETTER_ROWS};
use adv_parts::scene::{Event, Input, Scene, Thing, ThingKind};
use adv_parts::sound::GOT;
use adv_parts::story::{NEW_ROW, NO, NONE, Story, Words};
use adv_rules::{Game, LOOK};

/// Ticks: what was clicked stays in the panel, a message does, and clicks on choices that have just come do not count.
const TASK: u32 = 110;
const NOTE: u32 = 120;
const HASTY: u32 = 75;
/// Most ticks between two pictures. A machine that is slower than that slows the story down.
const MOST: u32 = 10;
/// Palette indices past the panel's: who speaks, two at once, and the edge of the letters.
const VOICES: u8 = 40;
const EDGE: u8 = 42;
/// The pointer: dots across and down. `Now::ptr_x` counts bytes of a plane, four dots each, so it spans up to four of them.
const PTR_W: usize = 11;
const PTR_H: usize = 16;
/// `#` the edge, `o` inside.
const POINTER: [&[u8; PTR_W]; PTR_H] = [
    b"#          ", b"##         ", b"#o#        ", b"#oo#       ", b"#ooo#      ", b"#oooo#     ", b"#ooooo#    ", b"#oooooo#   ",
    b"#ooooooo#  ", b"#oooooooo# ", b"#ooooo#####", b"#oo#oo#    ", b"#o# #oo#   ", b"##  #oo#   ", b"     #oo#  ", b"      ##   ",
];

/// What the loader and the player tell each other in live play, at `NOW`: 12 dwords.
#[repr(C)]
pub struct Now {
    /// From the loader: ticks since the last call (the player sets it back to 0), and where the mouse is.
    pub ticks: u32,
    pub mx: u32,
    pub my: u32,
    /// From the player: whether the pointer is seen, the byte of a plane and the row that its picture (`PATCH`: four planes of 16 rows
    /// of 4 bytes) begins at. `ptr_new` is 1 when any of it has changed; the loader sets it back.
    pub ptr_on: u32,
    pub ptr_x: u32,
    pub ptr_y: u32,
    pub ptr_new: u32,
    /// From the loader: the ring of the sound card (0: no sound), samples that the card has read, SOUND.BIN and its length.
    pub ring: u32,
    pub played: u32,
    /// From the player: samples that are written.
    pub written: u32,
    pub sounds: u32,
    pub sounds_len: u32,
}

/// The player's side of the panel and the screen. All zeros is the beginning.
#[repr(C)]
pub struct Ui {
    /// The item in the hand, plus one.
    pub held: u32,
    /// The first item, and the first row of choices, that the panel shows.
    cell: u32,
    first: u32,
    /// Which choices there are, and when and where they came under the mouse.
    choices: u32,
    came: (u32, u32, u32),
    /// The number of a message (see [`NOTES`]) and the time it goes.
    note: u32,
    note_end: u32,
    task: Line,
    task_end: u32,
    /// Ticks since the beginning of live play.
    pub clock: u32,
    /// 256 is one dot. And the room it is of, plus one.
    camera: i32,
    room: u32,
    dark: u32,
    voices: [u8; 2],
    spoke: u8,
    /// Sums of what was drawn last.
    drawn: u32,
    panel: u32,
    pointer: u32,
    /// 1: the mixer has begun. 1: the player wants silence. The tune that is heard, plus one.
    mixer: u32,
    mute: u32,
    tune: u32,
    /// For RESULT.TXT.
    pub pictures: u32,
    pub sounds: u32,
    pub tunes: u32,
}

#[derive(Clone, Copy, PartialEq, Eq)]
#[repr(u32)]
pub enum Note {
    Saved = 1,
    NotSaved,
    Loaded,
    NotLoaded,
    SoundOff,
    SoundOn,
    Skip,
    Leave,
    Ended,
}
const NOTES: [&[u8]; 10] = [
    b"",
    b"Saved.",
    b"Not saved.",
    b"Loaded.",
    b"There is no saved game.",
    b"Sound off",
    b"Sound on",
    b"Esc skips the scene",
    b"Esc once more leaves the game",
    b"Esc leaves the game",
];

/// A row of text put together here.
#[repr(C)]
#[derive(Clone, Copy)]
pub struct Line {
    used: u32,
    text: [u8; 80],
}

impl Line {
    const fn new() -> Line {
        Line { used: 0, text: [0; 80] }
    }
    fn bytes(&self) -> &[u8] {
        &self.text[..self.used as usize]
    }
    fn add(&mut self, t: &[u8]) -> &mut Line {
        for &b in t {
            if let Some(to) = self.text.get_mut(self.used as usize) {
                *to = b;
                self.used += 1;
            }
        }
        self
    }
}

/// A sum over whatever makes a picture what it is.
struct Sum(u32);
impl Sum {
    fn add(&mut self, n: u32) {
        self.0 = (self.0 ^ n).wrapping_mul(0x0100_0193).rotate_left(5);
    }
    fn all(&mut self, bytes: &[u8]) {
        bytes.iter().for_each(|b| self.add(*b as u32));
        self.add(bytes.len() as u32 | 0x1000);
    }
}

/// A left click, a right click (in the panel in dots of the screen, in the room in dots of the room), or a key by its PC scan code.
#[derive(Clone, Copy)]
pub enum Ev {
    Click(i16, i16),
    RClick(i16, i16),
    Key(u8),
}

/// What an event did: an input was given; nothing was (the game did not act, or there was nothing to do); or the player wants to leave.
#[derive(Clone, Copy, PartialEq, Eq)]
pub enum Did {
    Nothing,
    Input,
    Quit,
}

/// The game, what it shows now, and the player's hands.
pub struct Table<'a> {
    pub g: &'a mut Game<'static>,
    pub c: &'a mut Cache,
    pub story: Story<'static>,
    pub words: Words<'static>,
    pub scene: Scene,
}

impl Table<'_> {
    fn verb(&self) -> Option<u8> {
        self.c.verb.checked_sub(1).map(|v| v as u8)
    }
    fn held(&self) -> Option<u8> {
        self.c.ui.held.checked_sub(1).map(|v| v as u8)
    }
    fn drop_all(&mut self) {
        (self.c.verb, self.c.ui.held) = (0, 0);
    }
    fn speaks(&self) -> bool {
        !self.scene.saying.all().is_empty()
    }
    fn chooses(&self) -> bool {
        !self.scene.choices.all().is_empty()
    }
    pub fn say(&mut self, note: Note) {
        (self.c.ui.note, self.c.ui.note_end) = (note as u32, self.c.ui.clock + NOTE);
    }
    fn noted(&self) -> u32 {
        if self.c.ui.clock < self.c.ui.note_end { self.c.ui.note } else { 0 }
    }

    /// What lies there; a verb and a thing in hand can be used on the hero too.
    fn hit(&self, x: i16, y: i16) -> Thing {
        let found = self.g.hit(x, y);
        let hero = (self.c.verb != 0 || self.c.ui.held != 0) && self.g.hit_hero(x, y, found);
        if hero { Thing::actor(self.scene.hero) } else { found }
    }
    /// A click there would be on the hero.
    pub fn in_the_way(&self, x: i16, y: i16) -> bool {
        self.hit(x, y) == Thing::actor(self.scene.hero)
    }
    /// The verb that puts two things together: the chosen one if it can, else the first that can.
    fn joining(&self) -> Option<u8> {
        self.verb().filter(|v| self.story.verb(*v).1 != NONE).or(self.g.joining())
    }
    fn label(&self, thing: Thing) -> &'static [u8] {
        self.words.text(match thing.kind() {
            ThingKind::Object => self.story.object(thing.nr()).label,
            ThingKind::Item => self.story.item(thing.nr()).0,
            ThingKind::Actor => self.story.actor(thing.nr()).label,
            ThingKind::None => return b"",
        })
    }
    /// What a click on this thing would do, in words.
    fn order(&self, thing: Thing) -> Line {
        let (mut line, label) = (Line::new(), self.label(thing));
        let verb = |v: u8| self.words.text(self.story.verb(v).0);
        if let (Some(held), Some(v)) = (self.held().map(Thing::item), self.joining()) {
            line.add(verb(v)).add(b" ").add(self.label(held));
            if thing != held {
                line.add(b" ").add(self.words.text(self.story.verb(v).1)).add(b" ").add(label);
            }
        } else if let Some(v) = self.verb() {
            line.add(verb(v)).add(b" ").add(label);
        } else if thing != Thing::NONE {
            line.add(self.g.likely(thing).map_or(b"Go to", verb)).add(b" ").add(label);
        }
        line
    }

    fn act(&mut self, verb: Option<u8>, target: Thing, with: Option<u8>) -> Option<Input> {
        (self.c.ui.task, self.c.ui.task_end) = (self.order(target), self.c.ui.clock + TASK);
        self.drop_all();
        Some(Input::Act { verb, target, with: with.map(Thing::item) })
    }

    /// The same verb again clears it.
    pub fn choose_verb(&mut self, nr: i64) {
        if !self.scene.locked && !self.chooses() && (0..self.story.verbs() as i64).contains(&nr) {
            self.c.ui.held = 0;
            self.c.verb = if self.c.verb == nr as u32 + 1 { 0 } else { nr as u32 + 1 };
        }
    }

    fn click(&mut self, x: i16, y: i16) -> Option<Input> {
        if self.speaks() {
            return Some(Input::NextLine);
        }
        if self.scene.ended || self.chooses() {
            return None;
        }
        if self.scene.locked {
            if self.g.skippable() {
                self.say(Note::Skip);
            }
            return None;
        }
        let thing = self.hit(x, y);
        if thing != Thing::NONE {
            let verb = if self.held().is_some() { self.joining() } else { self.verb() };
            return self.act(verb, thing, self.held());
        }
        // The verb was a slip; a thing in hand is carried along.
        (self.c.verb, self.c.ui.task_end) = (0, 0);
        Some(Input::Go(x, y))
    }

    fn click_panel(&mut self, x: i16, y: i16, letters: &Letters) -> Option<Input> {
        if self.speaks() {
            return Some(Input::NextLine);
        }
        let place = panel::hit(x, y, self.chooses());
        if self.chooses() {
            let (mut rows, mut chosen, first) = (0, None, self.c.ui.first);
            rows_of(&self.scene, &self.words, letters, |choice, _| {
                if place == Hit::Row((rows as u32).wrapping_sub(first) as u8) && rows as u32 >= first {
                    chosen = Some(Input::Choose(choice));
                }
                rows += 1;
            });
            match place {
                Hit::Back => self.c.ui.first = first.saturating_sub(ROWS as u32),
                Hit::Forth if first + (ROWS as u32) < rows => self.c.ui.first += ROWS as u32,
                _ => {}
            }
            return chosen;
        }
        if self.scene.ended || self.scene.locked {
            return None;
        }
        let items = self.scene.items.all().len() as u32;
        match place {
            Hit::Verb(n) => self.choose_verb(n as i64),
            Hit::Back => self.c.ui.cell = self.c.ui.cell.saturating_sub(CELLS as u32),
            Hit::Forth if self.c.ui.cell + (CELLS as u32) < items => self.c.ui.cell += CELLS as u32,
            Hit::Cell(k) => {
                let item = *self.scene.items.all().get(self.c.ui.cell as usize + k as usize)?;
                let thing = Thing::item(item);
                match (self.held(), self.verb()) {
                    // Twice on the same thing: use it by itself.
                    (Some(held), _) => return self.act(self.joining(), thing, Some(held).filter(|h| *h != item)),
                    (None, Some(v)) if Some(v) != self.joining() => return self.act(Some(v), thing, None),
                    _ => self.c.ui.held = item as u32 + 1,
                }
            }
            _ => {}
        }
        None
    }

    fn rclick(&mut self, thing: Thing) -> Option<Input> {
        if self.c.verb != 0 || self.c.ui.held != 0 {
            self.drop_all();
            return None;
        }
        if self.scene.locked || self.chooses() || thing == Thing::NONE {
            return self.speaks().then_some(Input::NextLine);
        }
        self.c.verb = LOOK as u32 + 1;
        self.act(Some(LOOK), thing, None)
    }

    /// Gives one event to the game, as the Amiga's play does it. Err(1): the game did not take the input the event gave (in the orders a
    /// failure, in a live game nothing).
    pub fn press(&mut self, ev: Ev, letters: &Letters) -> Result<Did, u32> {
        let input = match ev {
            Ev::Click(x, y) if y >= WIN_H as i16 => self.click_panel(x, y, letters),
            Ev::Click(x, y) => self.click(x, y),
            Ev::RClick(x, y) => {
                let thing = match panel::hit(x, y, self.chooses()) {
                    Hit::Cell(k) => self.scene.items.all().get(self.c.ui.cell as usize + k as usize).map_or(Thing::NONE, |i| Thing::item(*i)),
                    _ if y < WIN_H as i16 && !self.scene.ended => self.g.hit(x, y),
                    _ => Thing::NONE,
                };
                self.rclick(thing)
            }
            // Enter, Space
            Ev::Key(0x1C | 0x39) => self.speaks().then_some(Input::NextLine),
            // Esc
            // The end leaves the scene locked.
            Ev::Key(0x01) if self.scene.ended => return Ok(Did::Quit),
            Ev::Key(0x01) if self.scene.locked => self.g.skippable().then_some(Input::SkipScene),
            Ev::Key(0x01) if self.c.verb != 0 || self.c.ui.held != 0 => {
                self.drop_all();
                None
            }
            Ev::Key(0x01) => {
                if self.noted() == Note::Leave as u32 {
                    return Ok(Did::Quit);
                }
                self.say(Note::Leave);
                None
            }
            // 1 to 9
            Ev::Key(n @ 2..=10) if self.chooses() => Some(Input::Choose(n - 2)),
            Ev::Key(n @ 2..=10) => {
                self.choose_verb(n as i64 - 2);
                None
            }
            _ => None,
        };
        let Some(input) = input else { return Ok(Did::Nothing) };
        self.c.steps += 1;
        let used = self.g.input(input);
        self.g.scene(&mut self.scene);
        if used { Ok(Did::Input) } else { Err(1) }
    }
}

/// The choices as rows of the panel, one after the other; a line that is too wide takes more than one.
fn rows_of(scene: &Scene, words: &Words<'static>, letters: &Letters, mut row: impl FnMut(u8, &'static [u8])) {
    for (i, text) in scene.choices.all().iter().enumerate() {
        let mut rest = words.text(*text);
        while !rest.is_empty() {
            let long = panel::fit(letters, rest).max(1);
            row(i as u8, &rest[..long]);
            rest = &rest[long..];
        }
    }
}

/// What the rules tell, and what of it is heard. True: there is another room.
unsafe fn news(t: &mut Table, now: &mut Now) -> bool {
    let (mut moved, mut got, mut played) = (false, false, false);
    let sounds = sounds(now);
    while let Some(e) = t.g.event() {
        match e {
            Event::Entered(_) => {
                moved = true;
                (t.c.ui.dark, t.c.ui.camera, t.c.ui.room) = (64, -1, 0);
            }
            Event::Sound(nr) => {
                // The story may have its own sound for what is taken.
                let same = |a: u8| sounds.sound(a).map(|s| s.0);
                played |= same(nr).is_some() && same(nr) == same(GOT);
                unsafe { hear(t, now, nr) };
            }
            Event::Music(tune) => {
                let wanted = tune.map_or(0, |t| t as u32 + 1);
                if wanted != t.c.ui.tune {
                    t.c.ui.tune = wanted;
                    let piece = tune.and_then(|t| sounds.music(t));
                    if let Some((mixer, ring)) = unsafe { mixer(t.c, now) } {
                        t.c.ui.tunes += piece.is_some() as u32;
                        mixer.music(now.played, ring, piece);
                    }
                }
            }
            Event::Got(item) => {
                got = true;
                t.g.scene(&mut t.scene);
                let nr = t.scene.items.all().iter().position(|i| *i == item).unwrap_or(0);
                t.c.ui.cell = (nr / CELLS * CELLS) as u32;
            }
            Event::Lost(item) => {
                if t.c.ui.held == item as u32 + 1 {
                    t.c.ui.held = 0;
                }
            }
            Event::Ended => {
                t.drop_all();
                t.c.ui.dark = 64;
            }
        }
    }
    if got && !played {
        unsafe { hear(t, now, GOT) };
    }
    moved
}

fn sounds(now: &Now) -> Sounds<'static> {
    // SAFETY: the loader has put SOUND.BIN there for as long as the game runs.
    Sounds(if now.sounds_len == 0 { &[] } else { unsafe { core::slice::from_raw_parts(now.sounds as *const u8, now.sounds_len as usize) } })
}

unsafe fn mixer(c: &mut Cache, now: &Now) -> Option<(&'static mut Mixer, &'static mut [u8])> {
    if now.ring == 0 {
        return None;
    }
    let at = MIXER as *mut Mixer;
    unsafe {
        if c.ui.mixer == 0 {
            c.ui.mixer = 1;
            Mixer::begin(at);
        }
        Some((&mut *at, core::slice::from_raw_parts_mut(now.ring as *mut u8, RING)))
    }
}

unsafe fn hear(t: &mut Table, now: &Now, nr: u8) {
    if let (Some(sound), Some((mixer, ring))) = (sounds(now).sound(nr), unsafe { mixer(t.c, now) }) {
        t.c.ui.sounds += 1;
        mixer.play(now.played, ring, sound);
    }
}

/// How often the card has overtaken the mixer.
pub unsafe fn late(c: &mut Cache) -> u32 {
    let now = unsafe { &*(NOW as *const Now) };
    unsafe { mixer(c, now) }.map_or(0, |m| m.0.late)
}

/// One call of the loader in live play. Ok(None): the request is written (a file, a picture, or to wait); Ok(Some): the player leaves.
///
/// # Safety
/// The loader has filled `NOW` and, when `Live::ev` is 1, `EVENT`.
pub unsafe fn run(t: &mut Table, live: &mut Live) -> Result<Option<u32>, u32> {
    let now = unsafe { &mut *(NOW as *mut Now) };
    let letters = Letters(unsafe { crate::letters(t.c) });
    unsafe { news(t, now) };
    t.g.scene(&mut t.scene);
    if live.ev != 0 {
        live.ev = 0;
        let at = EVENT as *const u32;
        let (kind, a, b) = unsafe { (at.read_volatile(), at.add(1).read_volatile(), at.add(2).read_volatile()) };
        let (x, y, view) = (a as i16, b as i16, view(t.c));
        // What was clicked is what was seen: the room lies `view` dots to the left.
        let there = if y < WIN_H as i16 { x + view as i16 } else { x };
        let ev = match kind {
            EV_CLICK => Some(Ev::Click(there, y)),
            EV_RCLICK => Some(Ev::RClick(there, y)),
            EV_KEY => {
                t.c.keys += 1;
                t.c.last_key = a;
                Some(Ev::Key(a as u8))
            }
            _ => None,
        };
        match ev {
            Some(Ev::Key(crate::KEY_SAVE)) => {
                let asked = !t.scene.ended && unsafe { save_game(t.g, t.c, live) };
                t.say(if asked { Note::Saved } else { Note::NotSaved });
                if asked {
                    return Ok(None);
                }
            }
            Some(Ev::Key(crate::KEY_LOAD)) => {
                unsafe { load_game(t.c, live) };
                return Ok(None);
            }
            // M
            Some(Ev::Key(0x32)) => {
                t.c.ui.mute ^= 1;
                let on = t.c.ui.mute == 0;
                if let Some((mixer, ring)) = unsafe { mixer(t.c, now) } {
                    mixer.allow(now.played, ring, on);
                }
                t.say(if on { Note::SoundOn } else { Note::SoundOff });
            }
            Some(Ev::Click(..)) if t.chooses() && y >= WIN_H as i16 && hasty(t.c, a, b) => t.c.ui.came = (t.c.ui.clock, a, b),
            Some(ev) => {
                if t.press(ev, &letters) == Ok(Did::Quit) {
                    return Ok(Some(0));
                }
            }
            None => {}
        }
        unsafe { news(t, now) };
    }

    let passed = now.ticks.min(MOST);
    now.ticks = 0;
    for _ in 0..passed {
        t.c.ui.clock += 1;
        t.c.ui.dark = t.c.ui.dark.saturating_sub(if t.scene.ended { 2 } else { 4 });
        t.g.tick();
        if unsafe { news(t, now) } {
            break;
        }
    }
    t.g.scene(&mut t.scene);
    if t.scene.locked || t.chooses() {
        t.drop_all();
    }
    follow(t, passed);
    // Another question, or none any more.
    let mut sum = Sum(0);
    t.scene.choices.all().iter().for_each(|c| sum.add(*c as u32 + 1));
    if sum.0 != t.c.ui.choices {
        (t.c.ui.choices, t.c.ui.first) = (sum.0, 0);
        t.c.ui.came = (t.c.ui.clock, now.mx, now.my);
    }
    if let Some((mixer, ring)) = unsafe { mixer(t.c, now) } {
        mixer.go_on(now.played, ring);
        now.written = mixer.written();
    }
    unsafe { picture(t, live, now, &letters) }.map(|_| None)
}

/// Choices have just come under a mouse that did not move: the click was meant for the line before them.
fn hasty(c: &Cache, x: u32, y: u32) -> bool {
    let (since, cx, cy) = c.ui.came;
    c.ui.clock < since + HASTY && x.abs_diff(cx) <= 3 && y.abs_diff(cy) <= 3
}

/// The room's x of the window's left edge.
fn view(c: &Cache) -> i32 {
    (c.ui.camera.max(0) + 128) >> 8
}

/// The camera follows the hero through a wide room, or looks where the story wants, slowly.
fn follow(t: &mut Table, ticks: u32) {
    let width = t.story.room(t.scene.room).width as i32;
    let hero = t.scene.actors.all().iter().find(|a| a.id == t.scene.hero);
    let Some(x) = t.scene.look.map(|l| l.0).or(hero.map(|h| h.x)) else { return };
    let wanted = (x as i32 - WIN_W as i32 / 2).clamp(0, (width - WIN_W as i32).max(0)) << 8;
    if t.c.ui.room != t.scene.room as u32 + 1 {
        (t.c.ui.room, t.c.ui.camera) = (t.scene.room as u32 + 1, wanted);
    }
    for _ in 0..ticks {
        t.c.ui.camera += (wanted - t.c.ui.camera) * if t.scene.look.is_some() { 11 } else { 22 } >> 8;
    }
}

/// A picture, if anything in it has changed: REQ_PRESENT; else REQ_WAIT. Or a file that it needs first: REQ_LOAD.
unsafe fn picture(t: &mut Table, live: &mut Live, now: &mut Now, letters: &Letters) -> Result<(), u32> {
    let actors = t.scene.actors.all();
    let mut rec = Rec::new();
    (rec.room, rec.hero, rec.states, rec.n_actors) = (t.scene.room, t.scene.hero, t.scene.states, actors.len().min(4));
    for (to, a) in rec.actors.iter_mut().zip(actors) {
        *to = Act { id: a.id, facing: a.facing as u8, clip: a.clip, x: a.x, y: a.y, size: a.size, ticks: a.ticks, stride: a.stride };
    }
    let Some(here) = (unsafe { files(t.c, live, &rec)? }) else { return Ok(()) };
    let (cam, clock) = (view(t.c), t.c.ui.clock);
    let fade = (t.scene.fade as u32).max(t.c.ui.dark).min(64);

    // The room.
    let mut sum = Sum(1);
    [rec.room as u32, here.ground_nr as u32, cam as u32, fade, t.scene.ended as u32, t.c.lang].iter().for_each(|n| sum.add(*n));
    sum.all(&rec.states);
    for l in (0..here.room.layers()).map(|l| here.room.layer(l)).filter(|l| l.frames > 1 && stands(&rec.states, l.object, l.state)) {
        sum.add(l.frame(clock));
    }
    for a in &rec.actors[..rec.n_actors] {
        let cut = here.figure(a.id).and_then(|f| f.cut(a)).map_or(0, |c| c.dots);
        [a.id as u32, a.facing as u32, a.x as u32, a.y as u32, a.size as u32, cut as u32].iter().for_each(|n| sum.add(*n));
    }
    for s in t.scene.saying.all() {
        [s.who as u32, s.text as u32, s.part as u32].iter().for_each(|n| sum.add(*n));
    }
    let frame = unsafe { bytes_mut(FRAME, FRAME_BYTES) };
    let mut new = sum.0 != t.c.ui.drawn;
    if new {
        t.c.ui.drawn = sum.0;
        let window = unsafe { bytes_mut(WINDOW, WIN_W * WIN_H) };
        compose(&here.room, here.ground, here.figs(), &rec, Some(cam), clock, window);
        let heads: [i32; 4] = core::array::from_fn(|i| {
            let a = &rec.actors[i];
            a.y as i32 - small(here.figure(a.id).map_or(50, |f| f.high()), a.size)
        });
        captions(t, &rec, &heads, cam, letters, window);
        dots(window, 0, frame);
    }

    // The panel, with what lies under the pointer.
    let (x, y) = (now.mx as i16, now.my as i16);
    let place = panel::hit(x, y, t.chooses());
    let thing = match place {
        _ if t.chooses() || t.scene.locked || t.scene.ended => Thing::NONE,
        _ if y < WIN_H as i16 => t.hit(x + cam as i16, y),
        Hit::Cell(k) => t.scene.items.all().get(t.c.ui.cell as usize + k as usize).map_or(Thing::NONE, |i| Thing::item(*i)),
        _ => Thing::NONE,
    };
    let note = NOTES[if t.scene.ended { Note::Ended as u32 } else { t.noted() } as usize];
    let order = if t.speaks() || t.scene.locked { Line::new() } else { t.order(thing) };
    let task = if order.bytes().is_empty() && clock < t.c.ui.task_end { t.c.ui.task } else { order };
    let mut rows = [(&b""[..], false); ROWS];
    let (mut count, mut lit) = (0, None);
    let first = t.c.ui.first as usize;
    // First which choice the pointer is on: all its rows are lit.
    rows_of(&t.scene, &t.words, letters, |choice, _| {
        if place == Hit::Row(count.max(first) as u8 - first as u8) && count >= first {
            lit = Some(choice);
        }
        count += 1;
    });
    let mut nr = 0;
    rows_of(&t.scene, &t.words, letters, |choice, text| {
        if let Some(row) = nr.max(first).checked_sub(first).filter(|_| nr >= first).and_then(|n| rows.get_mut(n)) {
            *row = (text, lit == Some(choice));
        }
        nr += 1;
    });
    let items = t.scene.items.all();
    let cell = (t.c.ui.cell as usize).min(items.len());
    let more = if t.chooses() { [first > 0, first + ROWS < count] } else { [cell > 0, cell + CELLS < items.len()] };
    let look = panel::Look {
        sentence: if note.is_empty() { task.bytes() } else { note },
        ink: WARM,
        verbs: !t.scene.locked && !t.scene.ended,
        chosen: t.verb(),
        items: &items[cell..],
        held: t.held(),
        over: if thing != Thing::NONE || !matches!(place, Hit::Cell(_)) { place } else { Hit::Nothing },
        more,
        rows: t.chooses().then_some(&rows[..]),
    };
    let mut sum = Sum(2);
    sum.all(look.sentence);
    sum.all(look.items);
    [look.verbs as u32, t.c.verb, t.c.ui.held, more[0] as u32, more[1] as u32, t.c.ui.choices, first as u32, look.over.sum(), t.c.lang].iter().for_each(|n| sum.add(*n));
    sum.add(lit.map_or(0, |l| l as u32 + 1));
    if sum.0 != t.c.ui.panel {
        t.c.ui.panel = sum.0;
        new = true;
        unsafe { panel::draw(&look, &t.story, &t.words, letters, bytes_mut(crate::PANEL_BUF, panel::BYTES), frame) };
    }
    if new {
        colours(t, here.room.palette(here.palette), fade, frame);
        t.c.ui.pictures += 1;
    }

    // The pointer lies on the picture that is shown.
    let on = !t.scene.locked || t.chooses();
    let warm = thing != Thing::NONE || !matches!(look.over, Hit::Nothing);
    let mut sum = Sum(3);
    [now.mx, now.my, on as u32, warm as u32].iter().for_each(|n| sum.add(*n));
    if new || sum.0 != t.c.ui.pointer {
        t.c.ui.pointer = sum.0;
        pointer(now, on, if warm && !t.speaks() { WARM } else { PALE }, frame);
    }
    live.req = if new { REQ_PRESENT } else { REQ_WAIT };
    Ok(())
}

/// The first colours of the palette are the room's, as dark as it is; then come those of who speaks. The panel sets its own.
fn colours(t: &Table, room: &[u8], fade: u32, frame: &mut [u8]) {
    for (to, from) in frame.iter_mut().zip(&room[..96]) {
        *to = (*from as u32 * (64 - fade) / 64) as u8;
    }
    for (i, who) in t.c.ui.voices.iter().enumerate() {
        let c = if *who < t.story.actors() { t.story.actor(*who).colour } else { 0xe8e0d0 };
        let at = 3 * (VOICES as usize + i);
        frame[at..at + 3].copy_from_slice(&[(c >> 18) as u8 & 63, (c >> 10) as u8 & 63, (c >> 2) as u8 & 63]);
    }
    let at = 3 * EDGE as usize;
    frame[at..at + 3].copy_from_slice(&[2, 2, 4]);
}

/// Words stand above the head of who says them, inside of the picture, and above other heads and words that are in the way.
fn captions(t: &mut Table, rec: &Rec, heads: &[i32; 4], cam: i32, letters: &Letters, window: &mut [u8]) {
    let people = &rec.actors[..rec.n_actors];
    let mut lies = [(0i32, 0i32, 0i32, 0i32); 3];
    let mut used = 0;
    for s in t.scene.saying.all() {
        let Some(text) = t.words.part(s.text, s.part) else { continue };
        let (w, h) = size(letters, text);
        let who = people.iter().position(|a| a.id == s.who);
        let (x, mut y) = who.map_or((WIN_W as i32 / 2, 60), |i| (people[i].x as i32 - cam, heads[i] - 3));
        let x = (x - w / 2).clamp(2, (WIN_W as i32 - 2 - w).max(2));
        y -= h;
        for (i, a) in people.iter().enumerate() {
            let (px, top) = (a.x as i32 - cam, heads[i]);
            if px + 9 > x && px - 9 < x + w && top + 12 > y && top < y + h {
                y = top - h - 3;
            }
        }
        for &(ox, oy, ow, oh) in &lies[..used] {
            if x < ox + ow && ox < x + w && y < oy + oh && oy < y + h {
                y = oy - h;
            }
        }
        // Two colours: a third one takes that of who spoke longest ago.
        let ui = &mut t.c.ui;
        let slot = ui.voices.iter().position(|v| *v == s.who).unwrap_or(1 - ui.spoke as usize);
        (ui.voices[slot], ui.spoke) = (s.who, slot as u8);
        caption(window, letters, x, y.max(1), w, text, VOICES + slot as u8);
        if let Some(l) = lies.get_mut(used) {
            *l = (x, y, w, h);
            used += 1;
        }
    }
    if t.scene.ended {
        let title = t.words.text(t.story.title());
        for (text, y) in [(&b"The End"[..], 10), (title, 23)] {
            let w = size(letters, text).0;
            caption(window, letters, (WIN_W as i32 - w) / 2, y, w, text, PALE);
        }
    }
}

/// How wide and high a text is in `Big`.
fn size(letters: &Letters, text: &[u8]) -> (i32, i32) {
    let (mut wide, mut lines) = (0, 0);
    for line in text.split(|b| *b == NEW_ROW) {
        wide = wide.max(letters.width(Face::Big, line));
        lines += 1;
    }
    (wide as i32 + 2, ((lines - 1) * Face::Big.line() + LETTER_ROWS + 2) as i32)
}

/// Rows of text, each in the middle of `w` dots, with a dark edge round each letter.
fn caption(window: &mut [u8], letters: &Letters, x: i32, y: i32, w: i32, text: &[u8], ink: u8) {
    for (edge, ink) in [(true, EDGE), (false, ink)] {
        let mut top = y + 1 + ABOVE as i32;
        for line in text.split(|b| *b == NEW_ROW) {
            let left = x + (w - letters.width(Face::Big, line) as i32) / 2;
            let around: &[(i32, i32)] = if edge { &[(-1, -1), (0, -1), (1, -1), (-1, 0), (1, 0), (-1, 1), (0, 1), (1, 1)] } else { &[(0, 0)] };
            for (dx, dy) in around {
                panel::text(window, WIN_H as i32, letters, Face::Big, left + dx, top + dy, WIN_W as i32, line, ink);
            }
            top += Face::Big.line() as i32;
        }
    }
}

/// The picture of the pointer and what lies behind it, for the loader to put on the screen as it is.
fn pointer(now: &mut Now, on: bool, fill: u8, frame: &[u8]) {
    let (x, y) = ((now.mx as usize).min(WIN_W - 1), (now.my as usize).min(239));
    let left = x / 4;
    let patch = unsafe { bytes_mut(PATCH, 256) };
    for plane in 0..4 {
        for row in 0..PTR_H {
            for byte in 0..4 {
                let (sx, sy) = ((left + byte) * 4 + plane, y + row);
                let mut dot = if left + byte < 80 && sy < 240 { frame[768 + plane * 19200 + sy * 80 + left + byte] } else { 0 };
                if let Some(shape) = sx.checked_sub(x).and_then(|i| POINTER[row].get(i)) {
                    dot = match shape {
                        b'#' => NIGHT,
                        b'o' => fill,
                        _ => dot,
                    };
                }
                patch[plane * 64 + row * 4 + byte] = dot;
            }
        }
    }
    (now.ptr_on, now.ptr_x, now.ptr_y, now.ptr_new) = (on as u32, left as u32, y as u32, 1);
}

/// The pointer on the page of flags, lit where a click would pick.
///
/// # Safety
/// `FRAME` holds the page.
pub unsafe fn page_pointer(count: usize) {
    let now = unsafe { &mut *(NOW as *mut Now) };
    let fill = if crate::langs::hit(now.mx as i32, now.my as i32, count).is_some() { WARM } else { PALE };
    pointer(now, true, fill, unsafe { bytes_mut(FRAME, FRAME_BYTES) });
}

const _: () = assert!(NO == 255 && core::mem::size_of::<Now>() == 48);
