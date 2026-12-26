//! The colours of the story's pictures: `retro_amiga_picture` finds them, here is what the story fixes.

use ami_contract::{POINTER, WORDS};
use retro_amiga_picture::{
    Finer, Machine,
    palette::{Rgb, Shade},
};

/// What the pointer has in room and panel: edge, fill, mark. Pictures may use these too: a night, a cream and a gold.
pub const POINTER_COLOURS: [Rgb; 3] = [[0x10, 0x08, 0x18], [0xf0, 0xe8, 0xd8], [0xff, 0xc8, 0x60]];

/// The pointer's colours with their numbers.
pub fn pointer() -> Vec<(u8, Rgb)> {
    (POINTER..).zip(POINTER_COLOURS).collect()
}

pub fn of(machine: ami_contract::Machine) -> Machine {
    match machine {
        ami_contract::Machine::A500 => Machine::A500,
        ami_contract::Machine::Aga => Machine::Aga,
    }
}

/// `retro_amiga_picture::finer` for a room.
pub fn finer(shades: &[Shade], base: &[u8], fixed: &[(u8, Rgb)], palettes: usize) -> Finer {
    let mut out = retro_amiga_picture::finer(shades, base, fixed, palettes);
    for p in &mut out.colours {
        // `ami-screen` sets these two; until then they can be read.
        WORDS.iter().for_each(|w| p[*w as usize] = p[POINTER as usize + 1]);
    }
    out
}
