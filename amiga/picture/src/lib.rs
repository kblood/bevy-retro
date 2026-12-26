//! Pictures for the Amiga out of pictures with any number of colours.
//!
//! [`palette::Mixer`] takes all pictures that are seen together, and finds the 32 colours that an A500 shows them with. [`finer`] then
//! gives each of the 32 eight finer ones for the A1200: its number is that of the A500 + 32 x (0 to 7), so both machines have the
//! same first five planes.

mod finer;
pub mod palette;

pub use finer::{Finer, finer};

/// Whose colours.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Machine {
    /// 4096 colours, 32 at once.
    A500,
    /// All colours, 256 at once.
    Aga,
}

/// The number of a hole in a small picture, and black in a large one.
pub const HOLE: u8 = 0;
