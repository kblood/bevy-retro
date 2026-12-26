//! The DOS player's game (32-bit x86, `no_std`, no C runtime): the Amiga's rules (`amiga/rules`) run on the orders of a walkthrough,
//! and each step's screen is composed here, from the Amiga's room data (`dos/shared/live_core.rs`).
//!
//! The loader (`dos/play/play.asm`) puts this flat image at the base of a 2 MB block, with the packed story, its words and the
//! orders at the offsets below, and fills the mailbox. It far-calls `rules_far` (which calls `player_run`) again and again. Each
//! call runs the orders up to the next input, and then does one of three things, which the loader reads from `Live::req`:
//! - REQ_LOAD: asks for a file. The name (8.3, NUL-terminated) is at `NAME`, the most bytes `cap` go to `dest`. The loader writes
//!   the bytes read, or 0xFFFFFFFF if the file is missing, into `got`, and calls again.
//! - REQ_PRESENT: the step's screen is in `FRAME` (a Mode X frame) and its record in `SCENE`. The loader shows the screen, and
//!   appends the record to SCENE.BIN.
//! - REQ_DONE: the orders are over; `RESULT` has the text and `Mail` the status and counts. The loader writes the files.
//! The offsets are the ones play.asm has too.
#![no_std]

#[path = "../../shared/langs.rs"]
mod langs;
#[path = "../../shared/live_core.rs"]
mod live_core;
mod page;
mod panel;

use ami_contract::letters::Letters;
use ami_contract::scene::{Input, Scene, Thing};
use ami_contract::story::{Story, Words};
use ami_rules::{Game, LOOK};
use live_core::{Act, FRAME_BYTES, REC, Rec, Room, WIN_H, WIN_W, compose, hash, planar};

// The block, as offsets from its base. play.asm has the same numbers.
const GAME: usize = 0x1E000;
const SAVE: usize = 0x1F000;
const SAVE_CAP: usize = 0x1000;
const MAIL: usize = 0x20000;
const RESULT: usize = 0x20100;
const RESULT_CAP: usize = 0x0E00;
/// The live protocol (`Live`) and the file name it asks for.
const LIVE: usize = 0x20040;
const NAME: usize = 0x200B0;
/// The live event the loader writes for the player (EVENT_KIND, a, b: three dwords), when `Live::ev` is 1.
const EVENT: usize = 0x200C0;
/// The frame checks the loader makes (a diagnostic): the frames whose buffer differs from the block's, then the VGA planes that
/// differ from the buffer, summed over the presents. Two dwords.
const DIAG: usize = 0x20060;
const _: () = assert!(NAME + 16 <= EVENT && EVENT + 12 <= RESULT && LIVE + 20 <= DIAG && DIAG + 8 <= NAME);
/// The record of the step (REC bytes).
const SCENE: usize = 0x20F00;
/// The Cache (the player's state between its calls).
const CACHE: usize = 0x1F0000;
/// The window of the step (320 x 180 chunky dots), and its Mode X frame.
const WINDOW: usize = 0x40000;
const FRAME: usize = 0x50000;
/// The ground of the room (one at a time), the room's file, and the figures of the room (a slot for each actor, up to FIG_SLOTS).
const GROUND: usize = 0x70000;
const GROUND_CAP: usize = 0x16000;
const ROOM: usize = 0x86000;
const ROOM_CAP: usize = 0x18000;
const FIG: usize = 0x9E000;
const FIG_CAP: usize = 0x20000;
const FIG_SLOTS: usize = 8;
/// The panel's letters (LETTERS.BIN, from the Amiga's panel) and the panel's dots (panel.rs), past the figures and before the Cache.
const LETTERS: usize = 0x1A0000;
const LETTERS_CAP: usize = 0x8000;
const PANEL_BUF: usize = 0x1B0000;
/// LANGS.BIN (dos/shared/langs.rs; packed by dos/packstory with its LANGS_CAP): the flags and names of a story in more than one
/// language, and the words of each language after the first. Past the panel's dots, below the Cache.
const LANGS: usize = 0x1B8000;
const LANGS_CAP: usize = 0x30000;
const _: () = assert!(LANGS >= PANEL_BUF + panel::BYTES);
const _: () = assert!(LANGS + LANGS_CAP <= CACHE);

const REQ_LOAD: u32 = 1;
const REQ_PRESENT: u32 = 2;
const REQ_DONE: u32 = 3;
/// The player has no input to act on: the loader waits for a mouse or keyboard event (EVENT), then calls again.
const REQ_WAIT: u32 = 4;
/// The player asks the loader to write a file (its name at NAME, the bytes at LIVE.dest, LIVE.cap long).
const REQ_WRITE: u32 = 5;
/// The kinds of a live event (EVENT_KIND): a left click, a right click, a key (its PC scan code in `a`).
const EV_CLICK: u32 = 1;
const EV_RCLICK: u32 = 2;
const EV_KEY: u32 = 3;
/// The loader's answer for a missing file, and the length of a file not yet loaded.
const MISSING: u32 = 0xFFFF_FFFF;
const UNKNOWN: u32 = 0xFFFF_FFFE;
/// What a load is for (`Cache::wait`): the room, the ground, or figure slot k (W_FIG + k).
const W_ROOM: u32 = 1;
const W_GROUND: u32 = 2;
const W_LETTERS: u32 = 3;
const W_LANGS: u32 = 5;
/// The game saved in live play (`GAME.SAV`), read back by F9.
const W_SAVE: u32 = 4;
const SAVE_NAME: &[u8] = b"GAME.SAV";
/// The keys of live play (PC scan codes): F5 saves the game, F9 loads it.
const KEY_SAVE: u8 = 0x3F;
const KEY_LOAD: u8 = 0x43;
const W_FIG: u32 = 16;
/// Marks a Cache that has begun ('LIVE').
const MAGIC: u32 = 0x4C49_5645;

// The game must fit its slot in the block (between GAME and SAVE), and the regions must not overlap.
const _: () = assert!(core::mem::size_of::<Game<'static>>() <= SAVE - GAME);
const _: () = assert!(core::mem::size_of::<Cache>() <= 0x1_0000);
const _: () = assert!(CACHE >= FIG + FIG_SLOTS * FIG_CAP);
const _: () = assert!(FIG + FIG_SLOTS * FIG_CAP <= 0x20_0000);
const _: () = assert!(WINDOW + WIN_W * WIN_H <= FRAME);
const _: () = assert!(FRAME + FRAME_BYTES <= GROUND);
const _: () = assert!(GROUND + GROUND_CAP <= ROOM);
const _: () = assert!(ROOM + ROOM_CAP <= FIG);
const _: () = assert!(SCENE + REC <= 0x21000);

/// The loader's mailbox: 15 dwords at `MAIL`. The loader writes the first eight, the seed and `mouse`; the player writes the rest.
#[repr(C)]
pub struct Mail {
    pub story: u32,
    pub story_len: u32,
    pub words: u32,
    pub words_len: u32,
    pub orders: u32,
    pub orders_len: u32,
    pub seed_lo: u32,
    pub seed_hi: u32,
    /// Bytes of the first save (0 if it did not fit).
    pub save_len: u32,
    /// Bytes of the result text.
    pub result_len: u32,
    /// 0 the orders ran to the end and the game ended; 1 a step was refused; 2 a check failed; 3 the orders ran out before
    /// the game ended; 4 an order was not understood; 5 the first save did not fit; 6 a file the screen needs is missing or
    /// does not fit.
    pub status: u32,
    /// The line of the orders that failed (1-based), or 0.
    pub line: u32,
    /// Steps given to the game.
    pub steps: u32,
    /// Checks made.
    pub checks: u32,
    /// 1 when the loader found a mouse driver (INT 33h); written by the loader (dword 14, offset 56).
    pub mouse: u32,
}

/// The loader's file requests and the screens (at `LIVE`): what the player asks for, where, and what it got.
#[repr(C)]
pub struct Live {
    pub req: u32,
    pub dest: u32,
    pub cap: u32,
    pub got: u32,
    /// 1 when an event is in EVENT for the player (live play only; the loader sets it, the player clears it).
    pub ev: u32,
}

/// The player's state between its calls, in the block (at `CACHE`). Lengths are UNKNOWN until loaded; 0 is a missing file.
#[repr(C)]
pub struct Cache {
    pub magic: u32,
    /// Where the next line of the orders begins.
    pub cursor: u32,
    /// The line of the orders last read (1-based).
    pub line: u32,
    pub steps: u32,
    pub checks: u32,
    /// The room a check failed in.
    pub fail_room: u32,
    /// 1 when an input was given and its screen is still to be composed.
    pub pending: u32,
    /// What the file asked for is for (W_ROOM, W_GROUND, W_FIG + k), or 0.
    pub wait: u32,
    pub room: i32,
    pub room_len: u32,
    pub ground_room: i32,
    pub ground: i32,
    pub ground_len: u32,
    /// The panel's letters (LETTERS.BIN): their length, UNKNOWN until loaded, 0 when missing.
    pub letters_len: u32,
    /// Live play: the saves (F5) asked for, and the loads (F9) that worked.
    pub saves: u32,
    pub loads: u32,
    /// Diagnostics for live play: the keys the player got, the last key's scan code, the bytes of the last save (0: it failed),
    /// and the bytes of the file the last F9 read.
    pub keys: u32,
    pub last_key: u32,
    pub save_bytes: u32,
    pub load_len: u32,
    /// The same save into a 64 KB buffer (the window's area, free between steps): its length, 0 when the rules refuse it at all.
    pub save_big: u32,
    /// When a save fails: the rules' report (see `Game::save_report`): held, choices, speaking, deepest thread, the largest kind,
    /// why and what, the bytes the game takes, and whether it is kept.
    pub save_counts: [u32; 9],
    pub fig_id: [i32; FIG_SLOTS],
    pub fig_len: [u32; FIG_SLOTS],
    /// The verb chosen for the next click, plus one (0: none), as the Amiga's `verb` (choose_verb).
    pub verb: u32,
    /// LANGS.BIN's length: UNKNOWN until asked for, 0 when the story is in one language.
    pub langs_len: u32,
    /// 1 once the game has begun (in the language picked, see `lang`).
    pub started: u32,
    /// The language the lines are read in: its place in the story's languages (0: the language of the files).
    pub lang: u32,
    /// The language the light is on at the page of flags, and 1 once the page is drawn.
    pub pick: u32,
    pub page: u32,
}

/// For the loader: `rules_panic` is 0x50 once a panic has happened, and `rules_line` is the line it was on. Both start nonzero so
/// that they are in the flat image. `rules_esp` is the stack pointer at the entry of the last far stub.
#[unsafe(no_mangle)]
pub static mut rules_panic: u32 = 0x11;
#[unsafe(no_mangle)]
pub static mut rules_line: u32 = 0x11;
#[unsafe(no_mangle)]
pub static mut rules_esp: u32 = 0x11;

unsafe extern "C" {
    /// Returns to the loader from the last far stub, as if the call had returned (see `rules_far` below).
    fn rules_unwind() -> !;
}

/// A panic does not hang: it records where it was and returns to the loader, which records it too.
#[panic_handler]
fn on_panic(info: &core::panic::PanicInfo) -> ! {
    unsafe {
        core::ptr::write_volatile(&raw mut rules_line, info.location().map_or(0, |l| l.line()));
        core::ptr::write_volatile(&raw mut rules_panic, 0x50);
        rules_unwind()
    }
}

// The far entry point and the way back from a panic. The loader's far call pushes CS and EIP; `rules_far` remembers its stack
// pointer, calls the Rust entry as a near function and returns with retf. `rules_unwind` goes back to that stack pointer.
core::arch::global_asm!(
    ".globl rules_far",
    "rules_far:",
    "mov dword ptr [rules_esp], esp",
    "call player_run",
    "retf",
    ".globl rules_unwind",
    "rules_unwind:",
    "mov esp, dword ptr [rules_esp]",
    "retf",
);

// The C routines the rules call (no C runtime is linked). Volatile accesses keep the compiler from turning these loops back
// into a call to themselves.

/// # Safety
/// `d` and `s` must be valid for `n` bytes and must not overlap.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn memcpy(d: *mut u8, s: *const u8, n: usize) -> *mut u8 {
    let mut i = 0;
    while i < n {
        unsafe { core::ptr::write_volatile(d.add(i), core::ptr::read_volatile(s.add(i))) };
        i += 1;
    }
    d
}

/// # Safety
/// `d` and `s` must be valid for `n` bytes; they may overlap.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn memmove(d: *mut u8, s: *const u8, n: usize) -> *mut u8 {
    if (d as usize) <= (s as usize) || (d as usize) >= (s as usize) + n {
        let mut i = 0;
        while i < n {
            unsafe { core::ptr::write_volatile(d.add(i), core::ptr::read_volatile(s.add(i))) };
            i += 1;
        }
    } else {
        let mut i = n;
        while i > 0 {
            i -= 1;
            unsafe { core::ptr::write_volatile(d.add(i), core::ptr::read_volatile(s.add(i))) };
        }
    }
    d
}

/// # Safety
/// `d` must be valid for `n` bytes.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn memset(d: *mut u8, c: i32, n: usize) -> *mut u8 {
    let mut i = 0;
    while i < n {
        unsafe { core::ptr::write_volatile(d.add(i), c as u8) };
        i += 1;
    }
    d
}

/// What the orders' checks write: a small buffer at `RESULT`, written with volatile stores.
struct Out {
    at: *mut u8,
    cap: usize,
    len: usize,
}

impl Out {
    fn bytes(&mut self, s: &[u8]) {
        for &b in s {
            if self.len < self.cap {
                unsafe { core::ptr::write_volatile(self.at.add(self.len), b) };
            }
            self.len += 1;
        }
    }

    fn num(&mut self, n: i64) {
        if n < 0 {
            self.bytes(b"-");
        }
        let mut m = n.unsigned_abs();
        let mut digits = [0u8; 20];
        let mut k = 0;
        loop {
            digits[k] = b'0' + (m % 10) as u8;
            k += 1;
            m /= 10;
            if m == 0 {
                break;
            }
        }
        while k > 0 {
            k -= 1;
            self.bytes(&digits[k..k + 1]);
        }
    }

    fn line(&mut self, label: &str, n: i64) {
        self.bytes(label.as_bytes());
        self.num(n);
        self.bytes(b"\n");
    }
}

/// Words of one line, split at spaces and tabs.
struct Words2<'a> {
    rest: &'a [u8],
}

impl<'a> Words2<'a> {
    fn next(&mut self) -> Option<&'a [u8]> {
        let start = self.rest.iter().position(|&b| b != b' ' && b != b'\t')?;
        let rest = &self.rest[start..];
        let end = rest.iter().position(|&b| b == b' ' || b == b'\t').unwrap_or(rest.len());
        self.rest = &rest[end..];
        Some(&rest[..end])
    }

    fn int(&mut self) -> Option<i64> {
        let w = self.next()?;
        let (neg, digits) = match *w.first()? {
            b'-' => (true, &w[1..]),
            _ => (false, w),
        };
        if digits.is_empty() {
            return None;
        }
        let mut n: i64 = 0;
        for &b in digits {
            if !b.is_ascii_digit() {
                return None;
            }
            n = n.checked_mul(10)?.checked_add((b - b'0') as i64)?;
        }
        Some(if neg { -n } else { n })
    }
}

/// Where the orders stopped: an input was given (the step's screen is due), or the orders are over with a status.
enum Flow {
    Stepped,
    Finished(u32),
    /// Live play only: nothing to do until the next event.
    Idle,
    /// Live play only: a request is left for the loader (a file to write or read); the player is called again after it.
    Asked,
}

/// What a left click in the room does, as the Amiga's `click` does it with no thing in hand. The room is the dots above the
/// panel. A spoken line ends on any click; nothing happens while a choice is up or the scene is locked. On a thing, the verb
/// (or the likely one, None) acts; on the floor the hero goes there. The bool: the verb is cleared, as after an act or a walk.
fn click(g: &Game<'static>, scene: &Scene, verb: Option<u8>, x: i16, y: i16) -> (Option<Input>, bool) {
    if !scene.saying.all().is_empty() {
        return (Some(Input::NextLine), false);
    }
    if y >= WIN_H as i16 || scene.ended || scene.locked || !scene.choices.all().is_empty() {
        return (None, false);
    }
    let thing = g.hit(x, y);
    if thing == Thing::NONE { (Some(Input::Go(x, y)), true) } else { (Some(Input::Act { verb, target: thing, with: None }), true) }
}

/// What a right click does, as the Amiga's right click does it: it clears a verb; on a thing it looks at it (LOOK), unless the
/// scene is locked or there is no thing, when it ends a spoken line. The bool: the verb is cleared.
fn rclick(g: &Game<'static>, scene: &Scene, verb: Option<u8>, x: i16, y: i16) -> (Option<Input>, bool) {
    if verb.is_some() {
        return (None, true);
    }
    let thing = g.hit(x, y);
    if scene.locked || thing == Thing::NONE || y >= WIN_H as i16 {
        let next = (!scene.saying.all().is_empty()).then_some(Input::NextLine);
        return (next, false);
    }
    (Some(Input::Act { verb: Some(LOOK), target: thing, with: None }), false)
}

/// The Amiga's choose_verb: a verb the story has, while the scene is not locked; the same verb again clears it.
fn pick_verb(c: &mut Cache, scene: &Scene, verbs: u8, n: i64) {
    if !scene.locked && n >= 0 && n < verbs as i64 {
        c.verb = if c.verb == n as u32 + 1 { 0 } else { n as u32 + 1 };
    }
}

/// A left click on the panel (below the room): a line being said ends; a verb is chosen (or unchosen, as in the room); an item in
/// the satchel is acted on, with the verb chosen if there is one. Nothing else on the panel does anything.
fn panel_click(c: &mut Cache, scene: &Scene, verbs: u8, verb: Option<u8>, x: i16, y: i16) -> (Option<Input>, bool) {
    if !scene.saying.all().is_empty() {
        return (Some(Input::NextLine), false);
    }
    if scene.ended || scene.locked || !scene.choices.all().is_empty() {
        return (None, false);
    }
    match panel::hit(x, y) {
        panel::Hit::Verb(n) => {
            pick_verb(c, scene, verbs, n as i64);
            (None, false)
        }
        panel::Hit::Cell(k) => match scene.items.all().get(k as usize) {
            Some(&nr) => (Some(Input::Act { verb, target: Thing::item(nr), with: None }), true),
            None => (None, false),
        },
        panel::Hit::Nothing => (None, false),
    }
}

/// A right click on the panel: clears a verb; a line being said ends; on an item of the satchel it looks at it, unless the scene is
/// locked.
fn panel_rclick(scene: &Scene, verb: Option<u8>, x: i16, y: i16) -> (Option<Input>, bool) {
    if verb.is_some() {
        return (None, true);
    }
    if !scene.saying.all().is_empty() {
        return (Some(Input::NextLine), false);
    }
    match panel::hit(x, y) {
        panel::Hit::Cell(k) if !scene.locked => match scene.items.all().get(k as usize) {
            Some(&nr) => (Some(Input::Act { verb: Some(LOOK), target: Thing::item(nr), with: None }), false),
            None => (None, false),
        },
        _ => (None, false),
    }
}

/// What an event did: an input was given; nothing was (the game did not act, or there was nothing to do); or the player should
/// end (Esc with no verb chosen, and no skip, in a live game).
#[derive(Clone, Copy, PartialEq, Eq)]
enum Did {
    Nothing,
    Input,
    Quit,
}

/// One event for the game: a left click on the room, a right click, or a key by its PC scan code.
#[derive(Clone, Copy)]
enum Ev {
    Click(i16, i16),
    RClick(i16, i16),
    Key(u8),
}

/// Gives one event to the game, as the Amiga's play does it (`press`, `key`). Keys: Enter and space end a spoken line; Esc skips a
/// locked scene, clears a verb, else quits; 1 to 9 choose a line while choices are up, else choose a verb. Err(1): the game did not
/// take the input the event gave (in the orders, a failure; in a live game, nothing).
fn apply(g: &mut Game<'static>, c: &mut Cache, verbs: u8, ev: Ev) -> Result<Did, u32> {
    let mut scene = Scene::new();
    g.scene(&mut scene);
    let verb = if c.verb == 0 { None } else { Some((c.verb - 1) as u8) };
    let (input, clear) = match ev {
        Ev::Click(x, y) if y >= WIN_H as i16 => panel_click(c, &scene, verbs, verb, x, y),
        Ev::RClick(x, y) if y >= WIN_H as i16 => panel_rclick(&scene, verb, x, y),
        Ev::Click(x, y) => click(g, &scene, verb, x, y),
        Ev::RClick(x, y) => rclick(g, &scene, verb, x, y),
        Ev::Key(scan) => match scan {
            0x1C | 0x39 => (Some(Input::NextLine), false),
            0x01 if scene.locked => (Some(Input::SkipScene), false),
            0x01 if verb.is_some() => (None, true),
            0x01 => return Ok(Did::Quit),
            2..=10 if !scene.choices.all().is_empty() => (Some(Input::Choose(scan - 2)), false),
            2..=10 => {
                pick_verb(c, &scene, verbs, scan as i64 - 2);
                (None, false)
            }
            _ => (None, false),
        },
    };
    if clear {
        c.verb = 0;
    }
    let Some(input) = input else { return Ok(Did::Nothing) };
    c.steps += 1;
    if g.input(input) { Ok(Did::Input) } else { Err(1) }
}

/// Live play: the event the loader wrote at EVENT, if there is one. Idle when there is none, or when the game does not take it.
///
/// # Safety
/// The loader writes EVENT (three dwords) before it sets `Live::ev`.
unsafe fn live_flow(g: &mut Game<'static>, c: &mut Cache, live: &mut Live, verbs: u8) -> Flow {
    if live.ev == 0 {
        return Flow::Idle;
    }
    live.ev = 0;
    let at = EVENT as *const u32;
    let (kind, a, b) = unsafe { (core::ptr::read_volatile(at), core::ptr::read_volatile(at.add(1)), core::ptr::read_volatile(at.add(2))) };
    let ev = match kind {
        EV_CLICK => Ev::Click(a as i16, b as i16),
        EV_RCLICK => Ev::RClick(a as i16, b as i16),
        EV_KEY => Ev::Key(a as u8),
        _ => return Flow::Idle,
    };
    if let Ev::Key(k) = ev {
        c.keys += 1;
        c.last_key = k as u32;
    }
    match ev {
        Ev::Key(KEY_SAVE) => return unsafe { save_game(g, c, live) },
        Ev::Key(KEY_LOAD) => return unsafe { load_game(c, live) },
        _ => {}
    }
    match apply(g, c, verbs, ev) {
        Ok(Did::Input) => Flow::Stepped,
        Ok(Did::Quit) => Flow::Finished(0),
        Ok(Did::Nothing) | Err(1) => Flow::Idle,
        Err(s) => Flow::Finished(s),
    }
}

/// F5 (live play): the game is saved in the block's save area, and the loader writes it as GAME.SAV (REQ_WRITE). The player is
/// called again after that and waits for the next event.
///
/// # Safety
/// The save area and NAME are the block's; the loader writes GAME.SAV from them when it sees REQ_WRITE.
unsafe fn save_game(g: &mut Game<'static>, c: &mut Cache, live: &mut Live) -> Flow {
    let n = g.save(unsafe { bytes_mut(SAVE, SAVE_CAP) });
    c.save_bytes = n as u32;
    c.save_big = g.save(unsafe { bytes_mut(WINDOW, FRAME - WINDOW) }) as u32;
    if n == 0 {
        c.save_counts = g.save_report(unsafe { bytes_mut(WINDOW, FRAME - WINDOW) });
        return Flow::Idle;
    }
    let mut name = [0u8; 16];
    name[..SAVE_NAME.len()].copy_from_slice(SAVE_NAME);
    for (i, b) in name.iter().enumerate() {
        unsafe { core::ptr::write_volatile((NAME + i) as *mut u8, *b) };
    }
    live.dest = SAVE as u32;
    live.cap = n as u32;
    live.req = REQ_WRITE;
    c.saves += 1;
    Flow::Asked
}

/// F9 (live play): GAME.SAV is read into the save area (W_SAVE); the next call loads it, if it is there and is a save of this story.
///
/// # Safety
/// The save area and NAME are the block's.
unsafe fn load_game(c: &mut Cache, live: &mut Live) -> Flow {
    let mut name = [0u8; 16];
    name[..SAVE_NAME.len()].copy_from_slice(SAVE_NAME);
    unsafe { request(live, c, W_SAVE, name, SAVE, SAVE_CAP) };
    Flow::Asked
}

/// Runs the orders from the cursor up to the next input the game accepts. Returns when one has been given, or when the orders
/// end or fail (their status). `verbs` is the number of verbs the story has.
fn next_input(g: &mut Game<'static>, text: &[u8], c: &mut Cache, mail: &mut Mail, verbs: u8) -> Flow {
    let mut scene = Scene::new();
    loop {
        let from = c.cursor as usize;
        if from >= text.len() {
            // The orders are over: the game settles, then it must have ended.
            let mut left = 60_000;
            while g.busy() && left > 0 {
                tick(g);
                left -= 1;
            }
            g.scene(&mut scene);
            return Flow::Finished(if scene.ended { 0 } else { 3 });
        }
        let to = match text[from..].iter().position(|&b| b == b'\n') {
            Some(p) => from + p,
            None => text.len(),
        };
        c.cursor = (to + 1) as u32;
        c.line += 1;
        let line = trim(&text[from..to]);
        if line.is_empty() || line[0] == b'#' {
            continue;
        }
        let mut w = Words2 { rest: line };
        let Some(word) = w.next() else { continue };
        let outcome: Result<bool, u32> = match word {
            b"calm" => {
                let mut left = w.int().unwrap_or(0);
                while g.busy() && left > 0 {
                    tick(g);
                    left -= 1;
                }
                Ok(false)
            }
            b"is" => {
                // `is <room> <item> ...`: the room and the satchel, in order, as the Amiga's test checks them.
                c.checks += 1;
                g.scene(&mut scene);
                let items = scene.items.all();
                let mut same = w.int() == Some(scene.room as i64);
                let mut i = 0;
                let mut again = Words2 { rest: w.rest };
                while let Some(n) = again.int() {
                    match items.get(i) {
                        Some(&it) if it as i64 == n => {}
                        _ => same = false,
                    }
                    i += 1;
                }
                if i != items.len() {
                    same = false;
                }
                if same {
                    Ok(false)
                } else {
                    c.fail_room = scene.room as u32;
                    Err(2)
                }
            }
            b"act" => match (w.int(), w.int(), w.int()) {
                (Some(verb), Some(target), Some(with)) => {
                    c.steps += 1;
                    let input = Input::Act {
                        verb: if verb == 0 { None } else { Some((verb - 1) as u8) },
                        target: Thing(target as u16),
                        with: if with == 0 { None } else { Some(Thing::item((with - 1) as u8)) },
                    };
                    if g.input(input) { Ok(true) } else { Err(1) }
                }
                _ => Err(4),
            },
            b"choose" => match (w.int(), w.int()) {
                (Some(at), Some(_all)) => {
                    c.steps += 1;
                    if g.input(Input::Choose(at as u8)) { Ok(true) } else { Err(1) }
                }
                _ => Err(4),
            },
            b"go" => match (w.int(), w.int()) {
                (Some(x), Some(y)) => {
                    c.steps += 1;
                    if g.input(Input::Go(x as i16, y as i16)) { Ok(true) } else { Err(1) }
                }
                _ => Err(4),
            },
            b"verb" => match w.int() {
                Some(n) => {
                    g.scene(&mut scene);
                    pick_verb(c, &scene, verbs, n);
                    Ok(false)
                }
                None => Err(4),
            },
            b"click" | b"rclick" => match (w.int(), w.int()) {
                (Some(x), Some(y)) => {
                    let (x, y) = (x as i16, y as i16);
                    let ev = if word == b"rclick" { Ev::RClick(x, y) } else { Ev::Click(x, y) };
                    match apply(g, c, verbs, ev) {
                        Ok(Did::Input) => Ok(true),
                        Ok(_) => Ok(false),
                        Err(s) => Err(s),
                    }
                }
                _ => Err(4),
            },
            b"key" => match w.int() {
                Some(40) => {
                    c.steps += 1;
                    if g.input(Input::NextLine) { Ok(true) } else { Err(1) }
                }
                Some(45) => {
                    c.steps += 1;
                    if g.input(Input::SkipScene) { Ok(true) } else { Err(1) }
                }
                _ => Err(4),
            },
            b"run" => {
                let mut left = w.int().unwrap_or(0);
                while left > 0 {
                    tick(g);
                    left -= 1;
                }
                Ok(false)
            }
            b"picture" => Ok(false),
            _ => Err(4),
        };
        match outcome {
            Ok(true) => return Flow::Stepped,
            Ok(false) => continue,
            Err(s) => {
                mail.line = c.line;
                return Flow::Finished(s);
            }
        }
    }
}

/// One tick of the game; its events are taken here, as the loader's loop would.
fn tick(g: &mut Game<'static>) {
    g.tick();
    while g.event().is_some() {}
}

/// The line without spaces and tabs at either end, and without a carriage return.
fn trim(mut s: &[u8]) -> &[u8] {
    while let [first, rest @ ..] = s {
        if *first == b' ' || *first == b'\t' || *first == b'\r' {
            s = rest;
        } else {
            break;
        }
    }
    while let [rest @ .., last] = s {
        if *last == b' ' || *last == b'\t' || *last == b'\r' {
            s = rest;
        } else {
            break;
        }
    }
    s
}

/// The bytes at a block offset.
///
/// # Safety
/// The block holds `n` bytes at `at`, and they stay put while the slice is used.
unsafe fn bytes<'a>(at: usize, n: usize) -> &'a [u8] {
    unsafe { core::slice::from_raw_parts(at as *const u8, n) }
}

/// The bytes at a block offset, to write.
///
/// # Safety
/// As `bytes`, and nothing else uses them while the slice is used.
unsafe fn bytes_mut<'a>(at: usize, n: usize) -> &'a mut [u8] {
    unsafe { core::slice::from_raw_parts_mut(at as *mut u8, n) }
}

/// Two decimal digits of a number below 100.
fn two(v: usize) -> Result<[u8; 2], u32> {
    if v < 100 { Ok([b'0' + (v / 10) as u8, b'0' + (v % 10) as u8]) } else { Err(6) }
}

/// The 8.3 name of a live file: `RMnn.BIN` (kind "RM"), `GRnn_gg.BIN` ("GR") or `FGnn_aa.BIN` ("FG"), NUL-terminated.
fn name_of(kind: [u8; 2], room: usize, sub: Option<usize>) -> Result<[u8; 16], u32> {
    let mut n = [0u8; 16];
    n[0] = kind[0];
    n[1] = kind[1];
    let r = two(room)?;
    n[2] = r[0];
    n[3] = r[1];
    let mut at = 4;
    if let Some(s) = sub {
        let t = two(s)?;
        n[4] = b'_';
        n[5] = t[0];
        n[6] = t[1];
        at = 7;
    }
    n[at..at + 4].copy_from_slice(b".BIN");
    Ok(n)
}

/// Asks the loader for a file: the name goes to NAME, the destination and the most bytes to the protocol, and `wait` says what
/// the file is for (see `Cache::wait`).
///
/// # Safety
/// The protocol's block offsets are the loader's.
unsafe fn request(live: &mut Live, c: &mut Cache, wait: u32, name: [u8; 16], dest: usize, cap: usize) {
    for (i, b) in name.iter().enumerate() {
        unsafe { core::ptr::write_volatile((NAME + i) as *mut u8, *b) };
    }
    live.dest = dest as u32;
    live.cap = cap as u32;
    c.wait = wait;
    live.req = REQ_LOAD;
}

/// The step's screen: the room, the ground and the figures it needs are loaded first. A file is asked for when one is missing
/// (Ok(false): the loader loads it and calls again). Ok(true): FRAME holds the screen and SCENE its record.
///
/// # Safety
/// The block offsets are the loader's, and the story's files are there when asked for.
unsafe fn compose_step(g: &Game<'static>, c: &mut Cache, live: &mut Live, story: &Story, words: &Words) -> Result<bool, u32> {
    let mut scene = Scene::new();
    g.scene(&mut scene);
    let mut rec = Rec::new();
    rec.room = scene.room;
    rec.hero = scene.hero;
    rec.states = scene.states;
    let items = scene.items.all();
    rec.n_items = items.len().min(32);
    rec.items[..rec.n_items].copy_from_slice(&items[..rec.n_items]);
    let actors = scene.actors.all();
    rec.n_actors = actors.len().min(4);
    for (i, a) in actors[..rec.n_actors].iter().enumerate() {
        rec.actors[i] = Act { id: a.id, facing: a.facing as u8, clip: a.clip, x: a.x, y: a.y, ticks: a.ticks, stride: a.stride };
    }

    // The room. A new room forgets its ground and figures.
    let room = rec.room as i32;
    if c.room != room {
        c.room = room;
        c.room_len = UNKNOWN;
        c.ground_room = -1;
        c.ground = -1;
        c.ground_len = UNKNOWN;
        for k in 0..FIG_SLOTS {
            c.fig_id[k] = -1;
            c.fig_len[k] = UNKNOWN;
        }
    }
    if c.room_len == UNKNOWN {
        let name = name_of(*b"RM", rec.room as usize, None)?;
        unsafe { request(live, c, W_ROOM, name, ROOM, ROOM_CAP) };
        return Ok(false);
    }
    if c.room_len == 0 {
        return Err(6);
    }
    let room_file = Room { d: unsafe { bytes(ROOM, c.room_len as usize) } };

    // The ground, of the states now.
    let (gi, palette) = room_file.ground_of(&rec.states);
    if c.ground_room != room || c.ground != gi as i32 {
        c.ground_room = room;
        c.ground = gi as i32;
        c.ground_len = UNKNOWN;
    }
    if c.ground_len == UNKNOWN {
        let name = name_of(*b"GR", rec.room as usize, Some(gi))?;
        unsafe { request(live, c, W_GROUND, name, GROUND, GROUND_CAP) };
        return Ok(false);
    }
    if c.ground_len == 0 {
        return Err(6);
    }

    // The figures: one slot for each actor of the room (a missing figure is simply not drawn).
    for i in 0..rec.n_actors {
        let id = rec.actors[i].id as i32;
        let k = match (0..FIG_SLOTS).find(|&k| c.fig_id[k] == id) {
            Some(k) => k,
            None => {
                let free = (0..FIG_SLOTS).find(|&k| c.fig_id[k] == -1).ok_or(6u32)?;
                c.fig_id[free] = id;
                c.fig_len[free] = UNKNOWN;
                free
            }
        };
        if c.fig_len[k] == UNKNOWN {
            let name = name_of(*b"FG", rec.room as usize, Some(rec.actors[i].id as usize))?;
            unsafe { request(live, c, W_FIG + k as u32, name, FIG + k * FIG_CAP, FIG_CAP) };
            return Ok(false);
        }
    }

    // The panel's letters: asked for once (a missing file leaves the panel without its text).
    if c.letters_len == UNKNOWN {
        let mut name = [0u8; 16];
        name[..11].copy_from_slice(b"LETTERS.BIN");
        unsafe { request(live, c, W_LETTERS, name, LETTERS, LETTERS_CAP) };
        return Ok(false);
    }

    // All files are here: compose the window, its hash, the record and the Mode X frame.
    let ground = unsafe { bytes(GROUND, c.ground_len as usize) };
    let mut figs: [(u8, &[u8]); FIG_SLOTS] = [(0u8, &[] as &[u8]); FIG_SLOTS];
    let mut n = 0;
    for k in 0..FIG_SLOTS {
        if c.fig_id[k] >= 0 && c.fig_len[k] > 0 {
            figs[n] = (c.fig_id[k] as u8, unsafe { bytes(FIG + k * FIG_CAP, c.fig_len[k] as usize) });
            n += 1;
        }
    }
    let window = unsafe { bytes_mut(WINDOW, WIN_W * WIN_H) };
    compose(&room_file, ground, &figs[..n], &rec, window);
    rec.hash = hash(window);
    rec.palette = palette;
    unsafe {
        rec.write(bytes_mut(SCENE, REC));
        planar(window, room_file.palette(palette), bytes_mut(FRAME, FRAME_BYTES));
        if c.letters_len > 0 {
            let chosen = if c.verb == 0 { None } else { Some((c.verb - 1) as u8) };
            panel::draw(
                &scene,
                story,
                words,
                story.verbs(),
                chosen,
                bytes(LETTERS, c.letters_len as usize),
                bytes_mut(PANEL_BUF, panel::BYTES),
                bytes_mut(FRAME, FRAME_BYTES),
            );
        }
    }
    Ok(true)
}

/// The end of the orders: the status, the counts and the result text go to the mailbox and RESULT.
///
/// # Safety
/// `RESULT` is the block's result area.
unsafe fn finish(g: &Game<'static>, c: &Cache, mail: &mut Mail, live: &mut Live, status: u32) {
    mail.status = status;
    mail.steps = c.steps;
    mail.checks = c.checks;
    let mut scene = Scene::new();
    g.scene(&mut scene);
    let mut out = Out { at: RESULT as *mut u8, cap: RESULT_CAP, len: 0 };
    if status == 2 {
        out.line("check failed in room ", c.fail_room as i64);
    }
    out.line("status ", status as i64);
    out.line("steps ", mail.steps as i64);
    out.line("checks ", mail.checks as i64);
    out.line("mouse ", mail.mouse as i64);
    // the frame checks (DIAG): the copies into the screen buffer that differ, then the VGA planes that differ
    let diag = DIAG as *const u32;
    let (copy_bad, vga_bad) = unsafe { (core::ptr::read_volatile(diag), core::ptr::read_volatile(diag.add(1))) };
    out.line("copy bad ", copy_bad as i64);
    out.line("vga bad ", vga_bad as i64);
    out.line("letters ", c.letters_len as i64);
    out.line("saved ", c.saves as i64);
    out.line("loaded ", c.loads as i64);
    out.line("keys ", c.keys as i64);
    out.line("last key ", c.last_key as i64);
    out.line("save bytes ", c.save_bytes as i64);
    out.line("load bytes ", c.load_len as i64);
    out.line("save big ", c.save_big as i64);
    out.line("save held ", c.save_counts[0] as i64);
    out.line("save choices ", c.save_counts[1] as i64);
    out.line("save speaking ", c.save_counts[2] as i64);
    out.line("save deep ", c.save_counts[3] as i64);
    out.line("save kind ", c.save_counts[4] as i64);
    out.line("save why ", c.save_counts[5] as i64);
    out.line("save what ", c.save_counts[6] as i64);
    out.line("save takes ", c.save_counts[7] as i64);
    out.line("save good ", c.save_counts[8] as i64);
    out.line("room ", scene.room as i64);
    out.line("ended ", scene.ended as i64);
    if mail.line != 0 {
        out.line("line ", mail.line as i64);
    }
    mail.result_len = out.len.min(RESULT_CAP) as u32;
    live.req = REQ_DONE;
}

/// The words the lines are read in: those of the language picked (LANGS.BIN), else WORDS.BIN.
///
/// # Safety
/// The block holds WORDS.BIN at the mailbox's offsets, and LANGS when `langs_len` says so.
unsafe fn words_of(mail: &Mail, c: &Cache) -> Words<'static> {
    if c.lang > 0 {
        if let Some(words) = unsafe { langs_of(c) }.and_then(|l| l.words(c.lang as usize)) {
            return Words(words);
        }
    }
    Words(unsafe { bytes(mail.words as usize, mail.words_len as usize) })
}

/// The languages of the story, read from LANGS.BIN; None when the story is in one language (or the file is not one).
///
/// # Safety
/// LANGS holds the file when `langs_len` is its length.
unsafe fn langs_of(c: &Cache) -> Option<langs::Langs<'static>> {
    if c.langs_len == 0 || c.langs_len == UNKNOWN {
        return None;
    }
    langs::parse(unsafe { bytes(LANGS, c.langs_len as usize) })
}

/// The page of flags, composed into FRAME for the loader to show. The page is not a step of the orders, so its record (SCENE) is
/// empty. Its letters are read only when they are there (`letters_len` is 0 for a missing file).
///
/// # Safety
/// The window, frame and scene are the block's.
unsafe fn draw_page(c: &Cache, file: &langs::Langs<'_>) {
    let window = unsafe { bytes_mut(WINDOW, WIN_W * WIN_H) };
    let n = if c.letters_len == UNKNOWN { 0 } else { c.letters_len as usize };
    let letters = Letters(unsafe { bytes(LETTERS, n) });
    let mut palette = [0u8; 768];
    page::draw(file, c.pick as usize, &letters, window, &mut palette);
    let frame = unsafe { bytes_mut(FRAME, FRAME_BYTES) };
    planar(window, &palette, frame);
    frame[..768].copy_from_slice(&palette);
    unsafe { core::ptr::write_bytes(SCENE as *mut u8, 0, REC) };
}

/// The page's answer to the event the loader wrote, if there is one.
///
/// # Safety
/// The loader writes EVENT (three dwords) before it sets `Live::ev`.
unsafe fn page_event(c: &Cache, live: &mut Live, count: usize) -> page::Event {
    if live.ev == 0 {
        return page::Event::Idle;
    }
    live.ev = 0;
    let at = EVENT as *const u32;
    let (kind, a, b) = unsafe { (core::ptr::read_volatile(at), core::ptr::read_volatile(at.add(1)), core::ptr::read_volatile(at.add(2))) };
    page::event(kind, a, b, c.pick as usize, count)
}

/// Called by the loader through `rules_far`, again and again (see the top of this file). Each call does one step of the protocol.
///
/// # Safety
/// The loader has put the story, words and orders in the block at the mailbox's offsets, as bytes that stay put.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn player_run() {
    unsafe {
        let mail = &mut *(MAIL as *mut Mail);
        let live = &mut *(LIVE as *mut Live);
        let c = &mut *(CACHE as *mut Cache);
        let g = GAME as *mut Game<'static>;
        if c.magic != MAGIC {
            // The first call: the cache is set up. The game begins once its language is known (below).
            core::ptr::write_bytes(c as *mut Cache as *mut u8, 0, core::mem::size_of::<Cache>());
            c.room = -1;
            c.ground_room = -1;
            c.ground = -1;
            c.room_len = UNKNOWN;
            c.ground_len = UNKNOWN;
            c.letters_len = UNKNOWN;
            c.langs_len = UNKNOWN;
            for k in 0..FIG_SLOTS {
                c.fig_id[k] = -1;
                c.fig_len[k] = UNKNOWN;
            }
            core::ptr::write(g, Game::empty());
            c.magic = MAGIC;
        }
        // A file the loader has read for an earlier request.
        if c.wait != 0 {
            let len = if live.got == MISSING { 0 } else { live.got };
            match c.wait {
                W_ROOM => c.room_len = len,
                W_GROUND => c.ground_len = len,
                W_LETTERS => c.letters_len = len,
                W_LANGS => c.langs_len = len,
                W_SAVE => {
                    c.load_len = len;
                    let story = Story(bytes(mail.story as usize, mail.story_len as usize));
                    let words = words_of(mail, c);
                    if len > 0 && (*g).load(story, words, bytes(SAVE, len as usize)) {
                        c.verb = 0;
                        c.loads += 1;
                        c.pending = 1;
                    }
                }
                w => c.fig_len[(w - W_FIG) as usize] = len,
            }
            c.wait = 0;
        }
        let orders = bytes(mail.orders as usize, mail.orders_len as usize);
        let story = Story(bytes(mail.story as usize, mail.story_len as usize));
        let verbs = story.verbs();
        // The languages are asked for first; a missing LANGS.BIN is a story in one language.
        if c.langs_len == UNKNOWN {
            let mut name = [0u8; 16];
            name[..9].copy_from_slice(b"LANGS.BIN");
            request(live, c, W_LANGS, name, LANGS, LANGS_CAP);
            return;
        }
        if c.started == 0 {
            // Live play of a story in more than one language: the page of flags, until a language is picked. The orders have
            // their language in the walkthrough, so they do not show the page.
            if let Some(file) = langs_of(c).filter(|f| f.count > 1 && mail.orders_len == 0) {
                if c.letters_len == UNKNOWN {
                    let mut name = [0u8; 16];
                    name[..11].copy_from_slice(b"LETTERS.BIN");
                    request(live, c, W_LETTERS, name, LETTERS, LETTERS_CAP);
                    return;
                }
                if c.page == 0 {
                    c.page = 1;
                    draw_page(c, &file);
                    live.req = REQ_PRESENT;
                    return;
                }
                match page_event(c, live, file.count) {
                    page::Event::Pick(nr) => c.lang = nr as u32,
                    page::Event::Move(nr) => {
                        c.pick = nr as u32;
                        draw_page(c, &file);
                        live.req = REQ_PRESENT;
                        return;
                    }
                    page::Event::Idle => {
                        live.req = REQ_WAIT;
                        return;
                    }
                }
            }
            // The game begins in the language picked (or the language of the files).
            let seed = mail.seed_lo as u64 | (mail.seed_hi as u64) << 32;
            let words = words_of(mail, c);
            (*g).begin(story, words, seed);
            mail.save_len = (*g).save(bytes_mut(SAVE, SAVE_CAP)) as u32;
            if mail.save_len == 0 {
                mail.status = 5;
                live.req = REQ_DONE;
                return;
            }
            // Live play (no orders): the first screen is composed now; the loader waits for events after it.
            if mail.orders_len == 0 {
                c.pending = 1;
            }
            c.started = 1;
        }
        let words_now = words_of(mail, c);
        let flow_orders = mail.orders_len != 0;
        let status = loop {
            if c.pending != 0 {
                match compose_step(&*g, c, live, &story, &words_now) {
                    Ok(true) => {
                        c.pending = 0;
                        live.req = REQ_PRESENT;
                        return;
                    }
                    Ok(false) => return,
                    Err(s) => break s,
                }
            }
            let flow = if !flow_orders { live_flow(&mut *g, c, live, verbs) } else { next_input(&mut *g, orders, c, mail, verbs) };
            match flow {
                Flow::Stepped => c.pending = 1,
                Flow::Finished(s) => break s,
                Flow::Asked => return,
                Flow::Idle => {
                    live.req = REQ_WAIT;
                    return;
                }
            }
        };
        finish(&*g, c, mail, live, status);
    }
}
