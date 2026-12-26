//! What the test in the emulator reads out of the memory of the running game, to click as a player would and to compare with the
//! PC: words at fixed places behind eight that it can find. `test/look.cpp` has the same list. Page `Numbers` shows some of it.

use amiga_bare::told::Told;
pub use amiga_bare::told::{paint, unused};

/// Pictures since the start.
pub const PICTURES: usize = 8;
pub const ROOM: usize = 9;
pub const CAMERA: usize = 10;
/// Where the pointer is, two words.
pub const MOUSE: usize = 11;
/// See below.
pub const FLAGS: usize = 13;
/// The thing under the pointer, `Thing`.
pub const OVER: usize = 14;
pub const PAGE: usize = 15;
/// Their number, then the things in the satchel.
pub const ITEMS: usize = 16;
pub const CHOICES: usize = 49;
/// What each of the six rows does, or 255.
pub const ROWS: usize = 50;
pub const VERB: usize = 56;
/// The item in hand plus 1.
pub const HELD: usize = 57;
/// Number, then of each: who, x, y, clip.
pub const PEOPLE: usize = 58;
/// By room: ticks while the hero walked, the pictures in this time, and the ticks of the last loading.
pub const WALKED: usize = 76;
pub const DRAWN: usize = 84;
pub const LOADED: usize = 92;
/// Longs: free and all of the chip memory, free and all of the other.
pub const MEMORY: usize = 100;
/// Parts in memory, and all of them.
pub const PARTS: usize = 108;
/// Faults of the sums and moves in `check`, and bytes of the stack that nobody has used yet: written with page `Numbers`.
pub const WRONG: usize = 110;
pub const STACK: usize = 111;
/// Faults of the story: `adv_rules::Fault`.
pub const FAULT: usize = 112;
/// Ticks from the start of the machine to the first page.
pub const START: usize = 113;
/// What the last look at a disk saw: `amiga_bare::parts::seen`, copied by the game's wait for a disk.
pub const SEEN: usize = 114;
/// The language the lines are read in, by its place in the story's languages: 0 is the language of the files.
pub const LANGUAGE: usize = SEEN + amiga_bare::parts::SEEN_LEN;
/// While the game asks for a disk: its number, from 1; else 0.
pub const WANTED: usize = LANGUAGE + 1;
const END: usize = WANTED + 1;

pub const SPEAKING: u16 = 1;
pub const LOCKED: u16 = 2;
/// Somebody walks, acts or talks.
pub const BUSY: u16 = 4;
pub const DARK: u16 = 8;
pub const ENDED: u16 = 16;
/// The panel shows rows.
pub const LINES: u16 = 32;

static TOLD: Told<END> = Told::new();

pub fn begin() {
    TOLD.begin();
}
pub fn set(at: usize, value: u16) {
    TOLD.set(at, value);
}
pub fn get(at: usize) -> u16 {
    TOLD.get(at)
}
pub fn add(at: usize, value: u16) {
    TOLD.add(at, value);
}
