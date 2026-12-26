//! Flags of the languages, drawn from shapes in the program: Denmark and the United Kingdom, and a plain box with the code for any
//! other language. Nothing is read from a picture, so every size of a flag is the same flag.
use crate::letters::{self, Face};
use crate::pixels::{Pic, Rect, ink};

const PALE: u32 = 0xe8e0d0;

/// The flag of a language in the rectangle `r`.
pub fn draw(out: &mut Pic, code: &str, r: Rect) {
    match code {
        "da" => denmark(out, r),
        "en" => britain(out, r),
        _ => plain(out, code, r),
    }
}

/// Red, with a white cross that stands left of the middle.
fn denmark(out: &mut Pic, r: Rect) {
    const RED: u32 = 0xc60c30;
    const WHITE: u32 = 0xffffff;
    let (w, h) = (r.w as f32, r.h as f32);
    let (cross_x, half) = (0.34 * w, 0.1 * h);
    for y in 0..r.h {
        for x in 0..r.w {
            let (px, py) = (x as f32 + 0.5, y as f32 + 0.5);
            let white = (px - cross_x).abs() < half || (py - h / 2.0).abs() < half;
            out.dot(r.x + x, r.y + y, ink(if white { WHITE } else { RED }));
        }
    }
}

/// Blue, with white diagonals and a white cross, each with a red line in it.
fn britain(out: &mut Pic, r: Rect) {
    const BLUE: u32 = 0x012169;
    const WHITE: u32 = 0xffffff;
    const RED: u32 = 0xc8102e;
    let (w, h) = (r.w as f32, r.h as f32);
    let (cx, cy) = (w / 2.0, h / 2.0);
    let norm = (w * w + h * h).sqrt();
    for y in 0..r.h {
        for x in 0..r.w {
            let (px, py) = (x as f32 + 0.5, y as f32 + 0.5);
            // Distances from the two diagonals, which run corner to corner, in dots.
            let across = (h * px - w * py).abs() / norm;
            let back = (h * px + w * py - w * h).abs() / norm;
            let diagonal = across.min(back);
            let red_cross = (px - cx).abs() < 0.05 * h || (py - cy).abs() < 0.05 * h;
            let white_cross = (px - cx).abs() < 0.1 * h || (py - cy).abs() < 0.1 * h;
            let colour = if red_cross {
                RED
            } else if white_cross {
                WHITE
            } else if diagonal < 0.035 * h {
                RED
            } else if diagonal < 0.08 * h {
                WHITE
            } else {
                BLUE
            };
            out.dot(r.x + x, r.y + y, ink(colour));
        }
    }
}

/// Any other language: a grey box with its code.
fn plain(out: &mut Pic, code: &str, r: Rect) {
    out.rect(r, ink(0x3a3450));
    let text = code.to_uppercase();
    let x = r.x + (r.w - letters::width(Face::Small, &text)) / 2;
    letters::write(out, Face::Small, x, r.y + (r.h - Face::Small.tall()) / 2, &text, ink(PALE));
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::WIDE;

    #[test]
    fn a_flag_is_drawn_in_its_own_place_only() {
        let mut out = Pic::new(WIDE, 180);
        let r = Rect::new(10, 10, 18, 11);
        draw(&mut out, "da", r);
        // The top right corner of a Danish flag is red; nothing is drawn beside it.
        assert_eq!(out.at(r.x + r.w - 1, r.y), ink(0xc60c30));
        assert_eq!(out.at(r.x - 1, r.y), [0; 4], "nothing is drawn beside the flag");
        assert_eq!(out.at(r.x + r.w, r.y + r.h), [0; 4], "nothing is drawn below the flag");
    }
}
