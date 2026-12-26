//! The page of flags (live play, a story in more than one language): each language's flag and name, drawn in the window's dots
//! from LANGS.BIN (dos/shared/langs.rs). The mouse picks a flag, or its name. On the keys, a digit (1 to 9) or Enter or Space picks
//! (Enter and Space pick the one the light is on), Left and Right move the light, and Esc picks the language of the files.

use crate::langs::{FLAG_H, FLAG_INK, FLAG_W, Langs, hit, place};
use crate::live_core::{WIN_H, WIN_W};
use crate::panel::{self, LINE, NIGHT, PALE, RGB, WARM};
use crate::{EV_CLICK, EV_KEY};
use ami_contract::letters::{Face, Letters};

/// What an event does on the page.
pub enum Event {
    /// The language with this place in the story's languages is picked: the game begins in it.
    Pick(usize),
    /// The light moves to this language: the page is drawn again.
    Move(usize),
    Idle,
}

/// What the event of `kind` (with `a` and `b`, as the loader wrote them) does, with the light on `pick` of `count` languages.
pub fn event(kind: u32, a: u32, b: u32, pick: usize, count: usize) -> Event {
    match kind {
        EV_CLICK => hit(a as i32, b as i32, count).map_or(Event::Idle, Event::Pick),
        EV_KEY => match a as u8 {
            0x1C | 0x39 => Event::Pick(pick),
            0x01 => Event::Pick(0),
            0x4B => Event::Move((pick + count - 1) % count),
            0x4D => Event::Move((pick + 1) % count),
            n @ 2..=10 if (n as usize - 2) < count => Event::Pick(n as usize - 2),
            _ => Event::Idle,
        },
        _ => Event::Idle,
    }
}

/// The page: the window's dots (WIN_W by WIN_H) and the palette the frame gets (768 bytes). The flags are their own colours
/// (from FLAG_INK), the panel's colours are the panel's (NIGHT..), the rest black. `letters` is LETTERS.BIN, or empty.
pub fn draw(langs: &Langs, pick: usize, letters: &Letters, window: &mut [u8], palette: &mut [u8]) {
    window.fill(NIGHT);
    palette.fill(0);
    for (i, c) in RGB.iter().enumerate() {
        set_colour(palette, NIGHT as usize + i, *c);
    }
    for k in 0..langs.colours {
        set_colour(palette, FLAG_INK as usize + k, langs.rgb[k]);
    }
    for nr in 0..langs.count {
        let (x, y) = place(nr, langs.count);
        let flag = langs.flag(nr);
        for j in 0..FLAG_H {
            for i in 0..FLAG_W {
                window[(y as usize + j) * WIN_W + x as usize + i] = FLAG_INK + flag[j * FLAG_W + i];
            }
        }
        let near = nr == pick;
        outline(window, x, y, FLAG_W as i32, FLAG_H as i32, if near { WARM } else { LINE });
        if letters.0.is_empty() {
            continue;
        }
        let name = langs.name(nr);
        let span = letters.width(Face::Small, name) as i32;
        let at = x + (FLAG_W as i32 - span) / 2;
        panel::text(window, WIN_H as i32, letters, Face::Small, at, y + FLAG_H as i32 + 8, WIN_W as i32, name, if near { WARM } else { PALE });
    }
}

/// A colour of the palette: 8 bits a gun in LANGS.BIN, 6 bits in the DAC.
fn set_colour(palette: &mut [u8], nr: usize, rgb: [u8; 3]) {
    let at = 3 * nr;
    palette[at..at + 3].copy_from_slice(&[rgb[0] >> 2, rgb[1] >> 2, rgb[2] >> 2]);
}

/// A frame of two dots round the rectangle, outside it.
fn outline(window: &mut [u8], x: i32, y: i32, w: i32, h: i32, ink: u8) {
    for py in (y - 3)..(y + h + 3) {
        for px in (x - 3)..(x + w + 3) {
            let inside = (x - 1..x + w + 1).contains(&px) && (y - 1..y + h + 1).contains(&py);
            if !inside && (0..WIN_W as i32).contains(&px) && (0..WIN_H as i32).contains(&py) {
                window[py as usize * WIN_W + px as usize] = ink;
            }
        }
    }
}
