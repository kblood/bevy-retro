//! What pictures of this kit are like for `retro-c64-picture`: 160 x 144 dots, above a panel, and people with black and light red.

pub use retro_c64_picture::{
    cells::{COLUMNS, Cell, Dot, Priced, View},
    colours::{COLOURS, Inks, PEPTO, SHOWN, ink, palette},
    figures::Dots,
    sprites::{COARSE as PERSON, FINE, FRAME, Sprites, Style},
};

pub const ROWS: usize = 18;
pub const CELLS: usize = COLUMNS * ROWS;
pub const WIDE: usize = COLUMNS * 4;
pub const HIGH: usize = ROWS * 8;

/// The two colours that all sprites of people have, for the bits 01 and 11.
pub const SHARED: [u8; 2] = [0, 10];
/// The PC's pictures are 180 lines high, these 144.
pub const STYLE: Style = Style { shared: SHARED, lines: 0.8 };

/// What is seen of a room at once, 320 x 180 dots on the PC.
pub fn view(pic: &adv_view::pixels::Pic) -> View {
    View::new(pic, WIDE, HIGH)
}
/// One picture drawn dot for dot, 24 x 42, as the sprites show it: see docs/work/C64-FIGURE-SPEC.md.
pub fn exact(dots: &[Option<u8>]) -> Sprites {
    retro_c64_picture::sprites::exact(dots, &STYLE)
}
