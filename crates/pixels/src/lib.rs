//! Pictures as plain rows of dots, and drawing on them. What turns pictures into those of an old machine begins and ends here. No Bevy.

#![forbid(unsafe_code)]

use std::path::Path;

/// Red, green, blue, cover.
pub type Ink = [u8; 4];

pub const CLEAR: Ink = [0; 4];

/// 0xRRGGBB, fully covering.
pub const fn ink(rgb: u32) -> Ink {
    [(rgb >> 16) as u8, (rgb >> 8) as u8, rgb as u8, 255]
}

/// The same colour, less covering.
pub const fn thin(rgb: u32, cover: u8) -> Ink {
    [(rgb >> 16) as u8, (rgb >> 8) as u8, rgb as u8, cover]
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Rect {
    pub x: i32,
    pub y: i32,
    pub w: i32,
    pub h: i32,
}

impl Rect {
    pub const fn new(x: i32, y: i32, w: i32, h: i32) -> Rect {
        Rect { x, y, w, h }
    }
    pub fn holds(&self, x: f32, y: f32) -> bool {
        x >= self.x as f32 && y >= self.y as f32 && x < (self.x + self.w) as f32 && y < (self.y + self.h) as f32
    }
    pub fn meets(&self, o: &Rect) -> bool {
        self.x < o.x + o.w && o.x < self.x + self.w && self.y < o.y + o.h && o.y < self.y + self.h
    }
    /// How many dots two of them share.
    pub fn shared(&self, o: &Rect) -> i32 {
        let w = (self.x + self.w).min(o.x + o.w) - self.x.max(o.x);
        let h = (self.y + self.h).min(o.y + o.h) - self.y.max(o.y);
        w.max(0) * h.max(0)
    }
    /// Moved, not cut, so that it lies in `room`; what is larger than the room begins at its top left.
    pub fn kept_in(mut self, room: &Rect) -> Rect {
        self.x = self.x.min(room.x + room.w - self.w).max(room.x);
        self.y = self.y.min(room.y + room.h - self.h).max(room.y);
        self
    }
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Pic {
    pub w: i32,
    pub h: i32,
    pub dots: Vec<Ink>,
}

impl Pic {
    pub fn new(w: i32, h: i32) -> Pic {
        let (w, h) = (w.max(0), h.max(0));
        Pic { w, h, dots: vec![CLEAR; (w * h) as usize] }
    }

    pub fn whole(&self) -> Rect {
        Rect::new(0, 0, self.w, self.h)
    }

    pub fn bytes(&self) -> &[u8] {
        self.dots.as_flattened()
    }

    pub fn fill(&mut self, ink: Ink) {
        self.dots.fill(ink);
    }

    pub fn at(&self, x: i32, y: i32) -> Ink {
        if x < 0 || y < 0 || x >= self.w || y >= self.h { CLEAR } else { self.dots[(y * self.w + x) as usize] }
    }

    fn clip(&self, r: Rect) -> Option<(usize, usize, usize, usize)> {
        let (x0, y0) = (r.x.max(0), r.y.max(0));
        let (x1, y1) = (r.x.saturating_add(r.w).min(self.w), r.y.saturating_add(r.h).min(self.h));
        (x0 < x1 && y0 < y1).then_some((x0 as usize, x1 as usize, y0 as usize, y1 as usize))
    }

    pub fn dot(&mut self, x: i32, y: i32, ink: Ink) {
        if x >= 0 && y >= 0 && x < self.w && y < self.h {
            blend(&mut self.dots[(y * self.w + x) as usize], ink);
        }
    }

    pub fn rect(&mut self, r: Rect, ink: Ink) {
        if let Some((x0, x1, y0, y1)) = self.clip(r) {
            for y in y0..y1 {
                let row = y * self.w as usize;
                self.dots[row + x0..row + x1].iter_mut().for_each(|d| blend(d, ink));
            }
        }
    }

    /// Only the edge, one dot wide.
    pub fn frame(&mut self, r: Rect, ink: Ink) {
        self.rect(Rect::new(r.x, r.y, r.w, 1), ink);
        self.rect(Rect::new(r.x, r.y + r.h - 1, r.w, 1), ink);
        self.rect(Rect::new(r.x, r.y + 1, 1, r.h - 2), ink);
        self.rect(Rect::new(r.x + r.w - 1, r.y + 1, 1, r.h - 2), ink);
    }

    /// Lays a part of another picture over this one, without stretching.
    pub fn lay(&mut self, from: &Pic, part: Rect, x: i32, y: i32) {
        let Some((x0, x1, y0, y1)) = self.clip(Rect::new(x, y, part.w, part.h)) else { return };
        for ty in y0..y1 {
            let sy = ty as i32 - y + part.y;
            if sy < 0 || sy >= from.h {
                continue;
            }
            for tx in x0..x1 {
                let sx = tx as i32 - x + part.x;
                if sx >= 0 && sx < from.w {
                    blend(&mut self.dots[ty * self.w as usize + tx], from.dots[(sy * from.w + sx) as usize]);
                }
            }
        }
    }

    /// Lays a part of another picture into the box from `x`, `y`, `w` x `h` large, taking the nearest dot; `mirror` swaps left and
    /// right.
    pub fn stretch(&mut self, from: &Pic, part: Rect, x: f32, y: f32, w: f32, h: f32, mirror: bool) {
        if w <= 0.0 || h <= 0.0 || part.w <= 0 || part.h <= 0 {
            return;
        }
        let (left, top) = (x.round() as i32, y.round() as i32);
        let (right, low) = ((x + w).round() as i32, (y + h).round() as i32);
        let Some((x0, x1, y0, y1)) = self.clip(Rect::new(left, top, right - left, low - top)) else { return };
        // Measured from the rounded edges, so that a whole multiple hits every dot equally often.
        let (across, down) = (part.w as f32 / (right - left) as f32, part.h as f32 / (low - top) as f32);
        for ty in y0..y1 {
            let sy = part.y + (((ty as i32 - top) as f32 + 0.5) * down) as i32;
            for tx in x0..x1 {
                let step = (((tx as i32 - left) as f32 + 0.5) * across) as i32;
                let sx = part.x + if mirror { part.w - 1 - step } else { step };
                let ink = from.at(sx, sy);
                if ink[3] > 0 {
                    blend(&mut self.dots[ty * self.w as usize + tx], ink);
                }
            }
        }
    }

    /// A small drawing in letters: each is looked up in `inks`, all others leave what is there.
    pub fn stamp(&mut self, x: i32, y: i32, rows: &[&str], inks: &[(char, Ink)]) {
        for (j, row) in rows.iter().enumerate() {
            for (i, c) in row.chars().enumerate() {
                if let Some((_, ink)) = inks.iter().find(|(k, _)| *k == c) {
                    self.dot(x + i as i32, y + j as i32, *ink);
                }
            }
        }
    }

    /// Fills a many-cornered shape, middle of the dot decides.
    pub fn poly(&mut self, points: &[(f32, f32)], ink: Ink) {
        let low = points.iter().map(|p| p.1).fold(f32::MAX, f32::min).max(0.0) as i32;
        let high = (points.iter().map(|p| p.1).fold(0.0, f32::max).ceil() as i32).min(self.h);
        for y in low..high {
            let py = y as f32 + 0.5;
            let mut cuts: Vec<f32> = (0..points.len())
                .filter_map(|i| {
                    let (a, b) = (points[i], points[(i + 1) % points.len()]);
                    ((a.1 > py) != (b.1 > py)).then(|| (b.0 - a.0) * (py - a.1) / (b.1 - a.1) + a.0)
                })
                .collect();
            cuts.sort_by(f32::total_cmp);
            for two in cuts.chunks(2).filter(|c| c.len() == 2) {
                let (from, to) = (two[0].round() as i32, two[1].round() as i32);
                self.rect(Rect::new(from, y, to - from, 1), ink);
            }
        }
    }

    /// Everything a little darker or gone: 0 changes nothing, 1 is black.
    pub fn darken(&mut self, by: f32) {
        self.rect(self.whole(), [0, 0, 0, (by.clamp(0.0, 1.0) * 255.0) as u8]);
    }

    /// Each dot as a square of `k` x `k`.
    pub fn enlarged(&self, k: i32) -> Pic {
        let mut out = Pic::new(self.w * k, self.h * k);
        out.stretch(self, self.whole(), 0.0, 0.0, out.w as f32, out.h as f32, false);
        out
    }

    /// The smallest box round everything that can be seen in a part.
    pub fn seen(&self, part: Rect) -> Option<Rect> {
        let (mut x0, mut y0, mut x1, mut y1) = (i32::MAX, i32::MAX, i32::MIN, i32::MIN);
        for y in part.y..part.y + part.h {
            for x in part.x..part.x + part.w {
                if self.at(x, y)[3] > 127 {
                    (x0, y0, x1, y1) = (x0.min(x), y0.min(y), x1.max(x), y1.max(y));
                }
            }
        }
        (x0 <= x1).then(|| Rect::new(x0, y0, x1 - x0 + 1, y1 - y0 + 1))
    }

    pub fn load(path: &Path) -> Result<Pic, String> {
        let bytes = std::fs::read(path).map_err(|e| format!("{}: {e}", path.display()))?;
        Pic::decode(&bytes).map_err(|e| format!("{}: {e}", path.display()))
    }

    /// From the bytes of a PNG.
    pub fn decode(bytes: &[u8]) -> Result<Pic, String> {
        let fault = |e: &dyn std::fmt::Display| e.to_string();
        let mut decoder = png::Decoder::new(std::io::Cursor::new(bytes));
        // Palettes, few bits and sixteen bits all become eight bits a colour.
        decoder.set_transformations(png::Transformations::normalize_to_color8());
        let mut reader = decoder.read_info().map_err(|e| fault(&e))?;
        let size = reader.output_buffer_size().ok_or_else(|| fault(&"too large"))?;
        let mut raw = vec![0; size];
        let info = reader.next_frame(&mut raw).map_err(|e| fault(&e))?;
        let raw = &raw[..info.buffer_size()];
        let dots: Vec<Ink> = match info.color_type {
            png::ColorType::Rgba => raw.as_chunks::<4>().0.to_vec(),
            png::ColorType::Rgb => raw.as_chunks::<3>().0.iter().map(|p| [p[0], p[1], p[2], 255]).collect(),
            png::ColorType::GrayscaleAlpha => raw.as_chunks::<2>().0.iter().map(|p| [p[0], p[0], p[0], p[1]]).collect(),
            _ => raw.iter().map(|&v| [v, v, v, 255]).collect(),
        };
        let pic = Pic { w: info.width as i32, h: info.height as i32, dots };
        if pic.dots.len() != (pic.w * pic.h) as usize {
            return Err(fault(&"wrong number of dots"));
        }
        Ok(pic)
    }

    pub fn save(&self, path: &Path) -> Result<(), String> {
        let fault = |e: &dyn std::fmt::Display| format!("{}: {e}", path.display());
        if let Some(folder) = path.parent() {
            std::fs::create_dir_all(folder).map_err(|e| fault(&e))?;
        }
        std::fs::write(path, self.encode().map_err(|e| fault(&e))?).map_err(|e| fault(&e))
    }

    /// The bytes of a PNG.
    pub fn encode(&self) -> Result<Vec<u8>, String> {
        let fault = |e: png::EncodingError| e.to_string();
        let mut bytes = Vec::new();
        let mut encoder = png::Encoder::new(&mut bytes, self.w as u32, self.h as u32);
        encoder.set_color(png::ColorType::Rgba);
        encoder.set_depth(png::BitDepth::Eight);
        let mut writer = encoder.write_header().map_err(fault)?;
        writer.write_image_data(self.bytes()).map_err(fault)?;
        writer.finish().map_err(fault)?;
        Ok(bytes)
    }
}

/// Lays `ink` over a dot. Works on see-through dots too: the result has straight colours, not multiplied ones.
#[inline]
pub fn blend(under: &mut Ink, ink: Ink) {
    let cover = ink[3] as u32;
    if cover == 255 || (under[3] == 0 && cover > 0) {
        *under = ink;
        return;
    }
    if cover == 0 {
        return;
    }
    let below = under[3] as u32 * (255 - cover) / 255;
    let all = cover + below;
    for k in 0..3 {
        under[k] = ((ink[k] as u32 * cover + under[k] as u32 * below + all / 2) / all) as u8;
    }
    under[3] = all as u8;
}

/// A bright colour that is always the same for the same name: for things without a picture.
pub fn colour_of(name: &str) -> u32 {
    let hash = name.bytes().fold(0x811c_9dc5_u32, |h, b| (h ^ b as u32).wrapping_mul(0x0100_0193));
    let hue = (hash % 360) as f32 / 60.0;
    let x = 1.0 - (hue % 2.0 - 1.0).abs();
    let (r, g, b) = match hue as u32 {
        0 => (1.0, x, 0.0),
        1 => (x, 1.0, 0.0),
        2 => (0.0, 1.0, x),
        3 => (0.0, x, 1.0),
        4 => (x, 0.0, 1.0),
        _ => (1.0, 0.0, x),
    };
    let part = |v: f32| (70.0 + v * 165.0) as u32;
    part(r) << 16 | part(g) << 8 | part(b)
}

/// Between two colours; 0 is the first.
pub fn mix(a: u32, b: u32, t: f32) -> u32 {
    let part = |shift: u32| {
        let (x, y) = ((a >> shift & 255) as f32, (b >> shift & 255) as f32);
        ((x + (y - x) * t.clamp(0.0, 1.0)).round() as u32) << shift
    };
    part(16) | part(8) | part(0)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_picture_goes_out_as_png_and_comes_back() {
        let mut pic = Pic::new(5, 3);
        pic.rect(Rect::new(1, 1, 9, 1), thin(0x102030, 200));
        pic.dot(0, 0, ink(0xffffff));
        assert_eq!(Pic::decode(&pic.encode().unwrap()).unwrap(), pic);
        assert_eq!(pic.seen(pic.whole()), Some(Rect::new(0, 0, 5, 2)));
        assert!(Pic::decode(b"no picture").is_err());
    }
    #[test]
    fn stretching_by_a_whole_number_hits_every_dot_equally_often() {
        let mut pic = Pic::new(2, 1);
        (pic.dots[0], pic.dots[1]) = (ink(0xff0000), ink(0x0000ff));
        let large = pic.enlarged(3);
        assert_eq!((large.w, large.h, large.dots.iter().filter(|d| **d == ink(0xff0000)).count()), (6, 3, 9));
        let mut turned = Pic::new(2, 1);
        turned.stretch(&pic, pic.whole(), 0.0, 0.0, 2.0, 1.0, true);
        assert_eq!(turned.at(0, 0), ink(0x0000ff));
    }
}
