//! What `amiga-pack` writes on the PC and the game reads on the Amiga, and what the parts of the game tell each other.
//! `docs/AMIGA.md` has the same formats as tables. Everything is big-endian, whole numbers only, no allocation.
#![cfg_attr(not(test), no_std)]

pub mod disk;
pub mod figure;
pub mod panel;
pub mod room;
pub mod scene;
pub mod story;

pub use amiga_bare_format::{Machine, SHARED, TICKS, WIDE, letters, long, lz4, word};
/// Also the sound for every thing that was got: it is on the disk under the number `GOT` too; the story does not name it.
pub mod sound {
    pub use amiga_bare_format::sound::*;
    pub const GOT: u8 = 255;
}

/// Changes whenever a byte of a format does.
pub const FORMAT: u16 = 3;

/// Bitplanes of the panel.
pub const PANEL_PLANES: usize = 5;

/// The screen is 320 x 256: the room, a few empty lines in which the copper changes the colours, the panel.
pub const ROOM_HIGH: usize = 180;
pub const GAP: usize = 4;
pub const PANEL_TOP: usize = ROOM_HIGH + GAP;
pub const PANEL_HIGH: usize = 72;

/// Colours with a fixed meaning, the same in every palette of room and panel.
pub const BLACK: u8 = 0;
/// Sprite 0 has these three: edge, fill, and the mark on it.
pub const POINTER: u8 = 17;
/// Spoken words. `amiga-screen` sets them to the colour of who speaks; a third voice at once takes the older one.
pub const WORDS: [u8; 2] = [20, 21];
/// The first colour of the hero, who looks the same in every room: the ten from here on. The pictures of a room and the
/// other people may use them too.
pub const HERO: u8 = 22;
pub const HERO_COLOURS: usize = 10;
