//! The panel under the room: frame rows WIN_H..WIN_H + HIGH, in the letters of the Amiga's panel (LETTERS.BIN, packed by
//! dos/packstory from the same blob the Amiga's panel uses). The top line is the sentence: the line being said, else the chosen verb.
//! Under it, the verbs in a column and the satchel in twelve cells, by name.
//!
//! What the DOS panel leaves out, for now: the icons, the arrows of a longer satchel (the first twelve items only), the held item,
//! and the sentence of a thing under the pointer (the device sends no pointer motion, only clicks).

use crate::live_core::{PLANE_BYTES, WIN_H, WIN_W};
use ami_contract::letters::{ABOVE, Face, Letters, ROWS};
use ami_contract::scene::Scene;
use ami_contract::story::{Story, Words};

/// The panel's rows, under the room's.
pub const HIGH: usize = 60;
/// The panel's dots (palette indices), `BYTES` of them.
pub const BYTES: usize = WIN_W * HIGH;
/// The verbs the panel shows, and the satchel's cells.
pub const VERBS: usize = 4;
pub const CELLS: usize = 12;

/// The panel's palette indices: past the room's 32 colours, so that the room's palette stays as it is.
pub const NIGHT: u8 = 32;
pub const LINE: u8 = 33;
pub const PALE: u8 = 35;
pub const WARM: u8 = 36;
/// The colours of the indices NIGHT..=WARM (34 is DIM, not drawn yet), as the Amiga's panel has them, 8 bits a gun.
pub const RGB: [[u8; 3]; 5] = [[0x14, 0x12, 0x2a], [0x4a, 0x44, 0x70], [0xa0, 0x98, 0xb0], [0xe8, 0xe0, 0xd0], [0xff, 0xc8, 0x60]];

/// What a click on the panel is on.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Hit {
    Nothing,
    /// The verb in this place of the column (its number in the story, if the story has one there).
    Verb(u8),
    /// The satchel's cell: the place of the item in the satchel, as `Scene::items` lists them.
    Cell(u8),
}

#[derive(Clone, Copy)]
struct Rect {
    x: i32,
    y: i32,
    w: i32,
    h: i32,
}

impl Rect {
    fn contains(self, x: i32, y: i32) -> bool {
        x >= self.x && x < self.x + self.w && y >= self.y && y < self.y + self.h
    }
}

/// The verb in place `n` of the column (its box, in the panel's own rows).
fn verb_box(n: usize) -> Rect {
    Rect { x: 2, y: 14 + n as i32 * 11, w: 84, h: 10 }
}

/// The satchel's cell `k`: three a row, four rows.
fn cell_box(k: usize) -> Rect {
    Rect { x: 92 + (k % 3) as i32 * 75, y: 14 + (k / 3) as i32 * 11, w: 74, h: 10 }
}

/// What the click at frame row `y` (the room's rows and the panel's, as the device gives them) is on.
pub fn hit(x: i16, y: i16) -> Hit {
    let (x, y) = (x as i32, y as i32 - WIN_H as i32);
    if !(0..HIGH as i32).contains(&y) {
        return Hit::Nothing;
    }
    if let Some(n) = (0..VERBS).find(|&n| verb_box(n).contains(x, y)) {
        return Hit::Verb(n as u8);
    }
    match (0..CELLS).find(|&k| cell_box(k).contains(x, y)) {
        Some(k) => Hit::Cell(k as u8),
        None => Hit::Nothing,
    }
}

/// Draws the panel into `buf` (BYTES palette indices), then into the frame's planes under the room. The frame's palette holds the
/// panel's colours at NIGHT.. (its bytes 96 on are the panel's; the room's 32 colours are the first 96). `letters` is LETTERS.BIN.
pub fn draw(scene: &Scene, story: &Story, words: &Words, verbs: u8, chosen: Option<u8>, letters: &[u8], buf: &mut [u8], frame: &mut [u8]) {
    let letters = Letters(letters);
    buf[..BYTES].fill(NIGHT);
    let said = scene.saying.all().first().map(|s| words.part(s.text, s.part).unwrap_or(words.text(s.text)));
    let (sentence, ink) = match (said, chosen) {
        (Some(line), _) => (line, PALE),
        (None, Some(v)) => (words.text(story.verb(v).0), WARM),
        (None, None) => (&[][..], WARM),
    };
    text(buf, HIGH as i32, &letters, Face::Big, 4, 0, WIN_W as i32 - 4, sentence, ink);
    for n in 0..(verbs as usize).min(VERBS) {
        let r = verb_box(n);
        let on = chosen == Some(n as u8);
        fill(buf, r, if on { WARM } else { LINE });
        let line = Face::Small.line() as i32;
        text(buf, HIGH as i32, &letters, Face::Small, r.x + 3, r.y + (r.h - line) / 2, r.x + r.w - 2, words.text(story.verb(n as u8).0), if on { NIGHT } else { PALE });
    }
    for k in 0..CELLS {
        let r = cell_box(k);
        fill(buf, r, LINE);
        if let Some(&nr) = scene.items.all().get(k) {
            text(buf, HIGH as i32, &letters, Face::Small, r.x + 3, r.y, r.x + r.w - 2, words.text(story.item(nr).0), PALE);
        }
    }
    // The palette: the panel's colours at NIGHT.., the rest black (the room's 0..31 are copied by `planar`, before this).
    frame[96..768].fill(0);
    for (i, c) in RGB.iter().enumerate() {
        let at = 3 * (NIGHT as usize + i);
        frame[at..at + 3].copy_from_slice(&[c[0] >> 2, c[1] >> 2, c[2] >> 2]);
    }
    // The dots: plane x & 3 holds every fourth dot, as the room's rows are (see live_core::planar).
    for y in 0..HIGH {
        for x in 0..WIN_W {
            frame[768 + (x & 3) * PLANE_BYTES + (WIN_H + y) * 80 + x / 4] = buf[y * WIN_W + x];
        }
    }
}

fn fill(buf: &mut [u8], r: Rect, ink: u8) {
    for y in r.y.max(0)..(r.y + r.h).min(HIGH as i32) {
        for x in r.x.max(0)..(r.x + r.w).min(WIN_W as i32) {
            buf[y as usize * WIN_W + x as usize] = ink;
        }
    }
}

/// The text, its top line at `y` (the letters' top, below their ABOVE rows), from `x`, stopping before `right`. A letter is drawn
/// only whole: the text is cut at the first that does not fit.
/// The text on a buffer of `height` rows (WIN_W dots a row): the panel's `HIGH` rows, or the page's window.
pub fn text(buf: &mut [u8], height: i32, letters: &Letters, face: Face, x: i32, y: i32, right: i32, bytes: &[u8], ink: u8) {
    let mut x = x;
    for &c in bytes {
        let (w, rows) = letters.letter(face, c);
        if x + w as i32 > right {
            break;
        }
        for r in 0..ROWS {
            let py = y - ABOVE as i32 + r as i32;
            if !(0..height).contains(&py) {
                continue;
            }
            for col in 0..w.min(8) {
                let px = x + col as i32;
                if (rows[r] >> (7 - col)) & 1 == 1 && (0..WIN_W as i32).contains(&px) {
                    buf[py as usize * WIN_W + px as usize] = ink;
                }
            }
        }
        x += w as i32 + 1;
    }
}
