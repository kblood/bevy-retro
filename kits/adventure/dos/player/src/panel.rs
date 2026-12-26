//! The panel under the room: frame rows WIN_H..WIN_H + HIGH, in the letters of the Amiga's panel (LETTERS.BIN, packed by
//! dos/packstory from the same blob the Amiga's panel uses). The top line is the sentence: what a click would do, or a message. Under
//! it, the verbs in a column and the satchel in twelve cells, by name. While there is something to choose, rows with the choices are in
//! the place of all that. Two arrows at the top right turn the page of a longer satchel or of more choices.
//!
//! What the DOS panel leaves out: the pictures of the things.

use crate::live_core::{WIN_H, WIN_W, dots};
use adv_parts::letters::{ABOVE, Face, Letters, ROWS as LETTER_ROWS};
use adv_parts::story::{Story, Words};

/// The panel's rows, under the room's.
pub const HIGH: usize = 60;
/// The panel's dots (palette indices), `BYTES` of them.
pub const BYTES: usize = WIN_W * HIGH;
/// The verbs the panel shows, and the satchel's cells.
pub const VERBS: usize = 4;
pub const CELLS: usize = 12;
/// Rows of choices.
pub const ROWS: usize = 5;

/// The panel's palette indices: past the room's 32 colours, so that the room's palette stays as it is.
pub const NIGHT: u8 = 32;
pub const LINE: u8 = 33;
pub const DIM: u8 = 34;
pub const PALE: u8 = 35;
pub const WARM: u8 = 36;
/// The colours of the indices NIGHT..=WARM, as the Amiga's panel has them, 8 bits a gun.
pub const RGB: [[u8; 3]; 5] = [[0x14, 0x12, 0x2a], [0x4a, 0x44, 0x70], [0xa0, 0x98, 0xb0], [0xe8, 0xe0, 0xd0], [0xff, 0xc8, 0x60]];

/// What a click on the panel is on.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Hit {
    Nothing,
    /// The verb in this place of the column (its number in the story, if the story has one there).
    Verb(u8),
    /// The satchel's cell, counted from the first one that is seen.
    Cell(u8),
    /// The row of the choices, in the same way.
    Row(u8),
    /// The two arrows.
    Back,
    Forth,
}

impl Hit {
    /// A number of its own for each.
    pub fn sum(self) -> u32 {
        match self {
            Hit::Nothing => 0,
            Hit::Verb(n) => 0x100 | n as u32,
            Hit::Cell(n) => 0x200 | n as u32,
            Hit::Row(n) => 0x300 | n as u32,
            Hit::Back => 0x400,
            Hit::Forth => 0x500,
        }
    }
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

const BACK: Rect = Rect { x: 293, y: 1, w: 12, h: 11 };
const FORTH: Rect = Rect { x: 306, y: 1, w: 12, h: 11 };

fn row_box(n: usize) -> Rect {
    Rect { x: 2, y: 2 + n as i32 * 11, w: 288, h: 11 }
}

/// What lies at frame row `y` (the room's rows and the panel's, as the device gives them). `rows`: there are choices.
pub fn hit(x: i16, y: i16, rows: bool) -> Hit {
    let (x, y) = (x as i32, y as i32 - WIN_H as i32);
    if !(0..HIGH as i32).contains(&y) {
        return Hit::Nothing;
    }
    let find = |n: usize, at: fn(usize) -> Rect| (0..n).find(|&i| at(i).contains(x, y)).map(|i| i as u8);
    match () {
        _ if BACK.contains(x, y) => Hit::Back,
        _ if FORTH.contains(x, y) => Hit::Forth,
        _ if rows => find(ROWS, row_box).map_or(Hit::Nothing, Hit::Row),
        _ => find(VERBS, verb_box).map(Hit::Verb).or(find(CELLS, cell_box).map(Hit::Cell)).unwrap_or(Hit::Nothing),
    }
}

/// How much of a text fits in a row of choices; what follows begins with a space.
pub fn fit(letters: &Letters, text: &[u8]) -> usize {
    let most = row_box(0).w as usize - 6;
    let (wide, _) = letters.face(Face::Big);
    let (mut used, mut space) = (0, 0);
    for (i, &c) in text.iter().enumerate() {
        if c <= b' ' {
            space = i;
        }
        used += Letters::one(wide, c.max(b' ')) + 1;
        if used > most + 1 {
            return if space > 0 { space } else { i };
        }
    }
    text.len()
}

/// What the panel shows.
pub struct Look<'a> {
    pub sentence: &'a [u8],
    pub ink: u8,
    /// Verbs and satchel; false while there is only something to watch.
    pub verbs: bool,
    pub chosen: Option<u8>,
    /// From the first one that is seen.
    pub items: &'a [u8],
    pub held: Option<u8>,
    /// What lies under the pointer is lit.
    pub over: Hit,
    /// The arrows: there is something before, behind.
    pub more: [bool; 2],
    /// Choices in place of all the rest; those that are lit.
    pub rows: Option<&'a [(&'a [u8], bool)]>,
}

/// Draws the panel into `buf` (BYTES palette indices), then into the frame's planes under the room, and its colours into the frame's
/// palette (index 32 on; the room's 32 colours before them stay).
pub fn draw(look: &Look, story: &Story, words: &Words, letters: &Letters, buf: &mut [u8], frame: &mut [u8]) {
    let high = HIGH as i32;
    buf[..BYTES].fill(NIGHT);
    let button = |buf: &mut [u8], r: Rect, face: Face, words: &[u8], on: bool, lit: bool| {
        fill(buf, r, if on { WARM } else if lit { DIM } else { LINE });
        let y = r.y + if face == Face::Small && r.h == 10 { (r.h - Face::Small.line() as i32) / 2 } else { 1 };
        text(buf, high, letters, face, r.x + 3, y, r.x + r.w - 2, words, if on { NIGHT } else { PALE });
    };
    if let Some(rows) = look.rows {
        for (n, (line, lit)) in rows.iter().enumerate() {
            let r = row_box(n);
            text(buf, high, letters, Face::Big, r.x + 3, r.y + 1, r.x + r.w, line, if *lit { WARM } else { PALE });
        }
    } else {
        text(buf, high, letters, Face::Big, 4, 2, BACK.x - 2, look.sentence, look.ink);
    }
    if look.verbs && look.rows.is_none() {
        for n in 0..(story.verbs() as usize).min(VERBS) {
            button(buf, verb_box(n), Face::Small, words.text(story.verb(n as u8).0), look.chosen == Some(n as u8), look.over == Hit::Verb(n as u8));
        }
        for k in 0..CELLS {
            let item = look.items.get(k).copied();
            let name = item.map_or(&b""[..], |nr| words.text(story.item(nr).0));
            button(buf, cell_box(k), Face::Small, name, item.is_some() && item == look.held, item.is_some() && look.over == Hit::Cell(k as u8));
        }
    }
    if look.verbs || look.rows.is_some() {
        for (r, sign, more, hit) in [(BACK, b"<", look.more[0], Hit::Back), (FORTH, b">", look.more[1], Hit::Forth)] {
            if more {
                button(buf, r, Face::Big, sign, false, look.over == hit);
            }
        }
    }
    // The palette: the panel's colours at NIGHT.., the rest black (the room's 0..31 are copied by `planar`).
    frame[96..768].fill(0);
    for (i, c) in RGB.iter().enumerate() {
        let at = 3 * (NIGHT as usize + i);
        frame[at..at + 3].copy_from_slice(&[c[0] >> 2, c[1] >> 2, c[2] >> 2]);
    }
    dots(&buf[..BYTES], WIN_H, frame);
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
        let (w, rows) = letters.letter(face, c.max(b' '));
        if x + w as i32 > right {
            break;
        }
        for r in 0..LETTER_ROWS {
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
