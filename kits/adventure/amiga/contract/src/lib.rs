//! What `ami-pack` writes on the PC and the game reads on the Amiga, and what the parts of the game tell each other.
//! `docs/AMIGA.md` has the same formats as tables. Everything is big-endian, whole numbers only, no allocation.
#![cfg_attr(not(test), no_std)]

pub mod disk;
pub mod figure;
pub mod letters;
pub mod lz4;
pub mod panel;
pub mod room;
pub mod scene;
pub mod sound;
pub mod story;

/// Changes whenever a byte of a format does.
pub const FORMAT: u16 = 3;

/// Bitplanes of the room that both machines show: the whole picture in 32 colours. The A1200 has three more, which only say which
/// finer colour lies behind each: its number is that of the A500 + 32 x (0 to 7). They are parts of their own.
pub const SHARED: usize = 5;

/// The two machines. One disk is for both, with a program and a list of parts for each.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Machine {
    A500 = 0,
    Aga = 1,
}

impl Machine {
    /// Bitplanes of the room.
    pub const fn planes(self) -> usize {
        match self {
            Machine::A500 => SHARED,
            Machine::Aga => 8,
        }
    }
    /// Those that only this machine has.
    pub const fn finer(self) -> usize {
        self.planes() - SHARED
    }
    /// Bitplanes of the panel.
    pub const fn panel_planes(self) -> usize {
        5
    }
    /// Colours of a palette, and its size: 0x0RGB words or 0x00RRGGBB longs.
    pub const fn colours(self) -> usize {
        1 << self.planes()
    }
    pub const fn colour_bytes(self) -> usize {
        match self {
            Machine::A500 => 2,
            Machine::Aga => 4,
        }
    }
    /// Bytes of one plane of one row of a picture so wide. The A1200 fetches eight bytes at a time.
    pub const fn row(self, dots: usize) -> usize {
        match self {
            Machine::A500 => dots.div_ceil(16) * 2,
            Machine::Aga => dots.div_ceil(64) * 8,
        }
    }
    /// Bytes of the picture of a room on the screen. On the disk its rows are those of the A500 for both.
    pub const fn ground(self, dots: usize) -> usize {
        self.row(dots) * self.planes() * ROOM_HIGH
    }
}

/// The screen is 320 x 256: the room, a few empty lines in which the copper changes the colours, the panel.
pub const WIDE: usize = 320;
pub const ROOM_HIGH: usize = 180;
pub const GAP: usize = 4;
pub const PANEL_TOP: usize = ROOM_HIGH + GAP;
pub const PANEL_HIGH: usize = 72;
/// Ticks a second: one for each picture of the beam.
pub const TICKS: u32 = 50;

/// Colours with a fixed meaning, the same in every palette of room and panel.
pub const BLACK: u8 = 0;
/// Sprite 0 has these three: edge, fill, and the mark on it.
pub const POINTER: u8 = 17;
/// Spoken words. `ami-screen` sets them to the colour of who speaks; a third voice at once takes the older one.
pub const WORDS: [u8; 2] = [20, 21];
/// The first colour of the hero, who looks the same in every room: the ten from here on. The pictures of a room and the
/// other people may use them too.
pub const HERO: u8 = 22;
pub const HERO_COLOURS: usize = 10;

/// A word at a place that may be odd, which a 68000 can not read at once.
#[inline]
pub fn word(b: &[u8], at: usize) -> u16 {
    u16::from_be_bytes([b[at], b[at + 1]])
}
#[inline]
pub fn long(b: &[u8], at: usize) -> u32 {
    u32::from_be_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]])
}
