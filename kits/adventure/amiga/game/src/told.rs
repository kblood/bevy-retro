//! What the test in the emulator reads out of the memory of the running game, to click as a player would and to compare with the
//! PC: words at fixed places behind eight that it can find. `test/look.cpp` has the same list. Page `Numbers` shows some of it.

use core::ptr::read_volatile;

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
/// Faults of the story: `ami_rules::Fault`.
pub const FAULT: usize = 112;
/// Ticks from the start of the machine to the first page.
pub const START: usize = 113;
/// What the last look at a disk saw: `ami_machine::parts::seen`, copied by the game's wait for a disk.
pub const SEEN: usize = 114;
/// The language the lines are read in, by its place in the story's languages: 0 is the language of the files.
pub const LANGUAGE: usize = SEEN + ami_machine::parts::SEEN_LEN;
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

static mut TOLD: [u16; END] = [0; END];

pub fn begin() {
    // Not as a constant in the program, where the test would find it too.
    for i in 0..8u16 {
        set(i as usize, unsafe { read_volatile(&i) }.wrapping_mul(0x1b35) ^ 0x4a7d);
    }
}
pub fn set(at: usize, value: u16) {
    // SAFETY: nobody else writes there; the test only reads.
    unsafe { (&raw mut TOLD).cast::<u16>().add(at.min(END - 1)).write_volatile(value) }
}
pub fn get(at: usize) -> u16 {
    unsafe { (&raw const TOLD).cast::<u16>().add(at.min(END - 1)).read_volatile() }
}
pub fn add(at: usize, value: u16) {
    set(at, get(at).wrapping_add(value));
}

unsafe extern "C" {
    /// In `start.s`: 10 KB, used from its end on.
    static mut stack: [u32; STACK_LONGS];
}
const STACK_LONGS: usize = 2560;
const PAINT: u32 = 0x5afe_57ac;

/// Paints the stack that is not used yet. The first two KB are enough for what comes from `amiga_main` on.
pub fn paint() {
    for i in 0..STACK_LONGS - 512 {
        unsafe { (&raw mut stack).cast::<u32>().add(i).write_volatile(PAINT) }
    }
}
pub fn unused() -> usize {
    (0..STACK_LONGS).take_while(|i| unsafe { (&raw const stack).cast::<u32>().add(*i).read_volatile() } == PAINT).count() * 4
}
