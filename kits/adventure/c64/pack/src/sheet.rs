//! Pictures side by side, so that it is seen what gets lost: every picture is shown at the same size.

use crate::{
    Res,
    look::{FINE, HIGH, SHOWN, WIDE},
};
use adv_view::{
    letters::{self, Face},
    pixels::{Pic, Rect, ink},
};

/// Size of one picture on a sheet.
pub const BOX: (i32, i32) = (640, 360);
const GAP: i32 = 10;
const TITLE: i32 = 26;

/// A room of the C64 in the colours in which VICE shows it.
pub fn shown(dots: &[u8], wide: usize) -> Pic {
    let mut pic = Pic::new(wide as i32, (dots.len() / wide.max(1)) as i32);
    pic.dots.iter_mut().zip(dots).for_each(|(d, c)| *d = ink(SHOWN[*c as usize & 15]));
    pic
}
/// Made as large as the box, the shape of the dots aside: all these pictures show the same room.
pub fn fill(pic: &Pic, w: i32, h: i32) -> Pic {
    let (kx, ky) = (pic.w as f32 / w as f32, pic.h as f32 / h as f32);
    let mut out = Pic::new(w, h);
    for (y, x) in (0..h).flat_map(|y| (0..w).map(move |x| (y, x))) {
        let (l, r, t, b) = (x as f32 * kx, (x + 1) as f32 * kx, y as f32 * ky, (y + 1) as f32 * ky);
        let (mut sum, mut all) = ([0.0f32; 3], 0.0);
        for (sy, sx) in (t as i32..b.ceil() as i32).flat_map(|sy| (l as i32..r.ceil() as i32).map(move |sx| (sy, sx))) {
            let part = (r.min(sx as f32 + 1.0) - l.max(sx as f32)).max(0.0) * (b.min(sy as f32 + 1.0) - t.max(sy as f32)).max(0.0);
            let c = pic.at(sx.min(pic.w - 1), sy.min(pic.h - 1));
            (0..3).for_each(|i| sum[i] += c[i] as f32 * part);
            all += part;
        }
        let c = sum.map(|v| (v / all.max(1e-6)).round() as u8);
        out.dots[(y * w + x) as usize] = [c[0], c[1], c[2], 255];
    }
    out
}
/// A person of 48 x 42 dots laid over it, each dot that many wide and high.
pub fn stand(to: &mut Pic, dots: &[Option<u8>], x: i32, y: i32, wide: i32, high: i32) {
    for (i, c) in dots.iter().enumerate().filter_map(|(i, c)| Some((i as i32, (*c)?))) {
        let across = FINE.0 as i32;
        to.rect(Rect::new(x + i % across * wide, y + i / across * high, wide, high), ink(SHOWN[c as usize & 15]));
    }
}
/// Frames round cells, in a picture that shows 40 x 18 of them.
pub fn mark(pic: &mut Pic, cells: impl Iterator<Item = (usize, usize)>, across: usize) {
    let (w, h) = (pic.w as f32 / across as f32, pic.h as f32 / 18.0);
    for (x, y) in cells {
        let (l, t) = ((x as f32 * w) as i32, (y as f32 * h) as i32);
        let r = Rect::new(l, t, ((x + 1) as f32 * w) as i32 - l, ((y + 1) as f32 * h) as i32 - t);
        pic.frame(r, ink(0xff00ff));
        if r.w > 8 {
            pic.frame(Rect::new(r.x + 1, r.y + 1, r.w - 2, r.h - 2), ink(0xffffff));
        }
    }
}
/// Frames round the things that can be clicked, with their names. The boxes are in dots of the PC.
pub fn name(pic: &mut Pic, things: &std::collections::BTreeMap<String, [i32; 4]>) {
    let (kx, ky) = (pic.w as f32 / adv_view::WIDE as f32, pic.h as f32 / adv_view::HIGH as f32);
    let at = |v: i32, k: f32| (v as f32 * k) as i32;
    for [x, y, w, h] in things.values() {
        let r = Rect::new(at(*x, kx), at(*y, ky), at(*w, kx), at(*h, ky));
        pic.frame(r, ink(0xff00ff));
        pic.frame(Rect::new(r.x + 1, r.y + 1, r.w - 2, r.h - 2), ink(0xffffff));
    }
    for (id, [x, y, ..]) in things {
        let (x, y) = (at(*x, kx) + 4, at(*y, ky) + 4);
        for (dx, dy) in [(-1, 0), (1, 0), (0, -1), (0, 1)] {
            letters::write(pic, Face::Big, x + dx, y + dy, id, ink(0));
        }
        letters::write(pic, Face::Big, x, y, id, ink(0xffffff));
    }
}

/// A name, the files (`-`: none), and what is said below them.
pub type Row = (String, Vec<std::path::PathBuf>, Vec<String>);

#[derive(Default)]
pub struct Sheet {
    pub heads: Vec<String>,
    /// A name, a picture for each column, and what is said below it.
    pub rows: Vec<(String, Vec<Option<Pic>>, Vec<String>)>,
}
impl Sheet {
    pub fn picture(&self) -> Pic {
        let columns = self.rows.iter().map(|r| r.1.len()).max().unwrap_or(0).max(self.heads.len()) as i32;
        let wide = columns * (BOX.0 + GAP) + GAP;
        let line = Face::Big.line() + 2;
        let tall = |r: &(String, Vec<Option<Pic>>, Vec<String>)| {
            r.1.iter().flatten().map(|p| p.h).max().unwrap_or(0) + TITLE + r.2.len() as i32 * line + GAP
        };
        let mut out = Pic::new(wide, TITLE + self.rows.iter().map(tall).sum::<i32>());
        out.fill(ink(0x24242c));
        let left = |i: usize| GAP + i as i32 * (BOX.0 + GAP);
        self.heads.iter().enumerate().for_each(|(i, h)| letters::write(&mut out, Face::Big, left(i), 6, h, ink(0xffffff)));
        let mut y = TITLE;
        for row in &self.rows {
            letters::write(&mut out, Face::Big, GAP, y + 6, &row.0, ink(0xf0d080));
            let high = row.1.iter().flatten().map(|p| p.h).max().unwrap_or(0);
            for (i, pic) in row.1.iter().enumerate() {
                if let Some(pic) = pic {
                    out.lay(pic, pic.whole(), left(i), y + TITLE);
                }
            }
            for (i, text) in row.2.iter().enumerate() {
                letters::write(&mut out, Face::Big, GAP, y + TITLE + high + 4 + i as i32 * line, text, ink(0xc8c8d0));
            }
            y += tall(row);
        }
        out
    }
}

/// `c64-pack side`: files beside each other.
pub fn side(heads: Vec<String>, rows: &[Row]) -> Res<Pic> {
    let mut sheet = Sheet { heads, rows: vec![] };
    for (name, files, notes) in rows {
        let mut pics = vec![];
        for file in files {
            if file.as_os_str() == "-" {
                pics.push(None);
                continue;
            }
            let pic = Pic::load(file)?;
            // A picture for the C64 has its own colours in every program; here they are those of VICE.
            let pic = if pic.h as usize == HIGH && pic.w as usize >= WIDE {
                let (grid, _) = crate::hand::grid(&pic);
                shown(&grid.dots.iter().map(|d| d.unwrap_or(0)).collect::<Vec<_>>(), grid.wide)
            } else {
                pic
            };
            pics.push(Some(fill(&pic, BOX.0, BOX.1)));
        }
        sheet.rows.push((name.clone(), pics, notes.clone()));
    }
    Ok(sheet.picture())
}
