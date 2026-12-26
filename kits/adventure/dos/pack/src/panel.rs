//! The panel under the room: 320 x 60 dots in the PC's letters. The name of the room is in warm colours on the top line, and the line
//! being said, if one is, is under it.

use crate::{PANEL_HIGH, WIDE};
use adv_contract::{Scene, Story};
use adv_view::{
    letters::{self, Face},
    pixels::{Ink, Pic},
};

const BACK: u32 = 0x14122a;
const PALE: u32 = 0xe8e0d0;
const WARM: u32 = 0xffc860;

fn ink(c: u32) -> Ink {
    [(c >> 16) as u8, (c >> 8) as u8, c as u8, 255]
}

/// The panel of a scene.
pub fn draw(story: &Story, scene: &Scene) -> Pic {
    let mut pic = Pic::new(WIDE as i32, PANEL_HIGH as i32);
    pic.fill(ink(BACK));
    let name = story.rooms.get(&scene.room).map_or("", |r| r.label.as_str());
    letters::write(&mut pic, Face::Big, 6, 5, name, ink(WARM));
    if let Some(said) = scene.saying.first() {
        for (n, line) in letters::wrap(Face::Big, &said.line.text, WIDE as i32 - 12).iter().take(2).enumerate() {
            letters::write(&mut pic, Face::Big, 6, 24 + n as i32 * Face::Big.line(), line, ink(PALE));
        }
    }
    pic
}
