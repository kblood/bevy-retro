//! Any picture as one of a room, 160 x 144 dots or wider: what `c64-pack paint` does.

use crate::look::HIGH;
use adv_view::pixels::Pic;
use retro_c64_picture::{cells::Grid, choose::Settings, paint};

pub use retro_c64_picture::{
    cells::picture,
    colours::name,
    paint::{Painted, Squeezed, ground_of, over},
};

pub struct Options {
    /// Dots of the C64 across: 160, or half the width of a wide room.
    pub wide: usize,
    pub settings: Settings,
    /// The finished base of the room: only what differs from it is taken, and its ground colour.
    pub base: Option<Grid>,
    /// Only there it may differ: left, top, width and height in dots of the PC (the room is 180 high).
    pub only: Option<[f32; 4]>,
}

pub fn paint(pic: &Pic, to: &Options) -> Painted {
    let across = to.wide.div_ceil(4);
    // A cell is 8 x 10 dots of the PC.
    let inside = |[x, y, w, h]: [f32; 4]| {
        let cell = |c: usize| {
            let (l, t) = ((c % across) as f32 * 8.0, (c / across) as f32 * 10.0);
            l < x + w && x < l + 8.0 && t < y + h && y < t + 10.0
        };
        (0..across * HIGH / 8).map(cell).collect()
    };
    let to = paint::Options {
        wide: to.wide,
        high: HIGH,
        settings: to.settings,
        base: to.base.clone(),
        only: to.only.map(inside),
        // The dots of the C64, the PC's shape, and one in which every dot is as wide as on the screen.
        shapes: &[(10, 9), (16, 9), (20, 9)],
    };
    paint::paint(pic, &to)
}
/// What is wrong with a picture that was drawn for the C64, dot for dot: docs/work/C64-ART-SPEC.md, see `retro_c64_picture`.
pub fn check(pic: &Pic, wide: usize, base: Option<&Grid>) -> (u8, Vec<String>, Vec<Squeezed>) {
    paint::check(pic, wide, HIGH, base)
}
