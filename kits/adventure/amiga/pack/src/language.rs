//! A language of a story as the DOS packer needs it: its name, and its flag in dots. The flag is the PC's own drawing
//! (adv_view::flags), the same as the Amiga's panel draws it. Kept here so that the DOS packer needs no direct dependency on
//! the shared crates (its workspace does not resolve them together with this one).

use crate::Res;
use adv_view::{flags, pixels::{Pic, Rect}};

/// A language's name, and its flag: `w * h` dots of red, green and blue, a row after a row.
pub struct Language {
    pub name: String,
    pub dots: Vec<[u8; 3]>,
}

/// The language `code`, its flag drawn at `w` by `h` dots.
pub fn language(code: &str, w: usize, h: usize) -> Res<Language> {
    let mut pic = Pic::new(w as i32, h as i32);
    flags::draw(&mut pic, code, Rect::new(0, 0, w as i32, h as i32));
    let mut dots = Vec::with_capacity(w * h);
    for y in 0..h as i32 {
        for x in 0..w as i32 {
            let d = pic.at(x, y);
            if d[3] < 128 {
                return Err(format!("the flag of {code} has a dot that is not drawn at {x},{y}").into());
            }
            dots.push([d[0], d[1], d[2]]);
        }
    }
    Ok(Language { name: adv_script::language_name(code), dots })
}
