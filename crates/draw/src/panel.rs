//! What lies flat on the picture: texts, bars, a map. It is kept as one byte a dot, and whoever paints into it paints only what
//! changed. It goes to [`crate::gl::Gl::flat`] as tiles of 64 x 64, and only those that changed.

use crate::font;
use alloc::{vec, vec::Vec};

/// Red, green, blue, cover.
pub type Ink = [u8; 4];

/// Left, top, width, height.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(C)]
pub struct Area {
    pub x: i32,
    pub y: i32,
    pub w: i32,
    pub h: i32,
}
impl Area {
    pub const fn new(x: i32, y: i32, w: i32, h: i32) -> Area {
        Area { x, y, w, h }
    }
    /// The part inside `o`; its width or height may be 0.
    pub fn cut(self, o: Area) -> Area {
        let (x0, y0) = (self.x.max(o.x), self.y.max(o.y));
        let (x1, y1) = ((self.x + self.w).min(o.x + o.w), (self.y + self.h).min(o.y + o.h));
        Area { x: x0, y: y0, w: (x1 - x0).max(0), h: (y1 - y0).max(0) }
    }
}

/// Edge of a tile.
pub const TILE: i32 = 64;

struct Tile {
    changed: bool,
    empty: bool,
}

pub struct Panel {
    pub width: i32,
    pub height: i32,
    /// Numbers of inks; 0 is nothing.
    dots: Vec<u8>,
    inks: Vec<Ink>,
    tiles: Vec<Tile>,
}

/// A picture from above, one byte a dot: `inks` says what each is painted with.
#[derive(Clone, Copy)]
pub struct Plan<'a> {
    pub width: i32,
    pub height: i32,
    pub dots: &'a [u8],
    pub inks: &'a [Ink],
}

fn mix(under: Ink, over: Ink) -> Ink {
    let cover = over[3] as u32;
    if cover == 255 || under[3] == 0 {
        return over;
    }
    let below = under[3] as u32 * (255 - cover) / 255;
    let total = (cover + below).max(1);
    let c = |k: usize| ((over[k] as u32 * cover + under[k] as u32 * below) / total) as u8;
    [c(0), c(1), c(2), total as u8]
}

fn apart(a: [u8; 3], b: &[u8]) -> i32 {
    let d = |k: usize| a[k] as i32 - b[k] as i32;
    2 * d(0) * d(0) + 4 * d(1) * d(1) + d(2) * d(2)
}
impl Panel {
    pub fn new(width: i32, height: i32) -> Panel {
        let across = (width + TILE - 1) / TILE;
        let tiles = (0..across * ((height + TILE - 1) / TILE)).map(|_| Tile { changed: false, empty: true }).collect();
        Panel {
            width,
            height,
            dots: vec![0; (width * height) as usize],
            inks: vec![[0; 4]],
            tiles,
        }
    }

    /// How wide a line gets.
    pub fn measure(text: &str, scale: i32) -> i32 {
        text.chars().map(|c| (font::shape(c).2 as i32 + 1) * scale).sum::<i32>() - scale
    }

    pub fn whole(&self) -> Area {
        Area::new(0, 0, self.width, self.height)
    }

    /// The number of an ink. With 255 of them in use the most alike is taken.
    fn number(&mut self, ink: Ink) -> u8 {
        if ink[3] == 0 {
            return 0;
        }
        if let Some(i) = self.inks.iter().position(|k| *k == ink) {
            return i as u8;
        }
        if self.inks.len() < 256 {
            self.inks.push(ink);
            return (self.inks.len() - 1) as u8;
        }
        let far = |k: &Ink| apart([ink[0], ink[1], ink[2]], k) + (k[3] as i32 - ink[3] as i32).pow(2) * 8;
        self.inks.iter().enumerate().skip(1).min_by_key(|(_, k)| far(k)).map_or(0, |(i, _)| i as u8)
    }

    fn touch(&mut self, a: Area) {
        if a.w <= 0 || a.h <= 0 {
            return;
        }
        let across = (self.width + TILE - 1) / TILE;
        for j in a.y / TILE..=(a.y + a.h - 1) / TILE {
            for i in a.x / TILE..=(a.x + a.w - 1) / TILE {
                self.tiles[(j * across + i) as usize].changed = true;
            }
        }
    }

    /// Back to nothing.
    pub fn wipe(&mut self, a: Area) {
        let a = a.cut(self.whole());
        self.touch(a);
        self.fill(a, 0);
    }

    fn fill(&mut self, a: Area, number: u8) {
        for y in a.y..a.y + a.h {
            let row = (y * self.width + a.x) as usize;
            self.dots[row..row + a.w as usize].fill(number);
        }
    }

    pub fn rect(&mut self, a: Area, ink: Ink) {
        let a = a.cut(self.whole());
        if a.w <= 0 || a.h <= 0 || ink[3] == 0 {
            return;
        }
        self.touch(a);
        let own = self.number(ink);
        if ink[3] == 255 {
            return self.fill(a, own);
        }
        // Neighbours are mostly alike, so the last answer mostly holds.
        let mut last = (0, own);
        for y in a.y..a.y + a.h {
            for at in (y * self.width + a.x) as usize..(y * self.width + a.x + a.w) as usize {
                let under = self.dots[at];
                if under != last.0 {
                    let mixed = mix(self.inks[under as usize], ink);
                    last = (under, self.number(mixed));
                }
                self.dots[at] = last.1;
            }
        }
    }

    /// One line of text with its top left at `x`, `y`, nothing outside `room`. `grow` makes every dot larger to all sides, for
    /// a dark edge under the text proper.
    #[allow(clippy::too_many_arguments)]
    pub fn text(&mut self, x: i32, y: i32, text: &str, scale: i32, ink: Ink, grow: i32, room: Area) {
        let mut pen = x;
        for c in text.chars() {
            let (rows, left, wide) = font::shape(c);
            for (j, bits) in rows.iter().enumerate().filter(|(_, b)| **b != 0) {
                // Dots beside each other go in one piece.
                let mut column = 0;
                while column < 5 {
                    let set = |k: i32| k < 5 && bits >> (4 - k) & 1 == 1;
                    let long = (column..5).take_while(|k| set(*k)).count() as i32;
                    if long > 0 {
                        let at = (pen + (column - left as i32) * scale, y + j as i32 * scale);
                        self.rect(Area::new(at.0 - grow, at.1 - grow, long * scale + 2 * grow, scale + 2 * grow).cut(room), ink);
                    }
                    column += long + 1;
                }
            }
            pen += (wide as i32 + 1) * scale;
        }
    }

    /// Dots `from..to` of row `y` from a plan: `at` is the place under the first of them and `step` the way to the next, in
    /// 65536ths of a dot of the plan. Outside, its outermost dots go on.
    pub fn plan(&mut self, y: i32, from: i32, to: i32, at: (i32, i32), step: (i32, i32), plan: &Plan) {
        let a = Area::new(from, y, to - from, 1).cut(self.whole());
        if a.w <= 0 || a.h <= 0 {
            return;
        }
        self.touch(a);
        let mut numbers = [0; 32];
        for (n, ink) in numbers.iter_mut().zip(plan.inks) {
            *n = self.number(*ink);
        }
        let skipped = a.x - from;
        let (mut u, mut v) = (at.0.wrapping_add(step.0 * skipped), at.1.wrapping_add(step.1 * skipped));
        let end = (u.wrapping_add(step.0 * (a.w - 1)), v.wrapping_add(step.1 * (a.w - 1)));
        let row = (y * self.width + a.x) as usize;
        let row = &mut self.dots[row..row + a.w as usize];
        let holds = |u: i32, v: i32| u >= 0 && v >= 0 && u >> 16 < plan.width && v >> 16 < plan.height;
        let read = |u: i32, v: i32| numbers[(plan.dots[(v * plan.width + u) as usize] & 31) as usize];
        if holds(u, v) && holds(end.0, end.1) {
            for d in row {
                *d = read(u >> 16, v >> 16);
                (u, v) = (u.wrapping_add(step.0), v.wrapping_add(step.1));
            }
        } else {
            for d in row {
                *d = read((u >> 16).clamp(0, plan.width - 1), (v >> 16).clamp(0, plan.height - 1));
                (u, v) = (u.wrapping_add(step.0), v.wrapping_add(step.1));
            }
        }
    }

    /// Red, green, blue and cover of a dot.
    pub fn ink(&self, x: i32, y: i32) -> Ink {
        self.inks[self.dots[(y * self.width + x) as usize] as usize]
    }

    /// Hands out the tiles for a 3D card: every one that is not empty, with its number and place, and its dots as 4-4-4-4 bits
    /// (red highest, cover lowest) if they changed since the last call.
    pub fn tiles(&mut self, mut each: impl FnMut(u16, i32, i32, Option<&[u16]>)) {
        let across = (self.width + TILE - 1) / TILE;
        let mut inks = [0u16; 256];
        for (n, i) in inks.iter_mut().zip(&self.inks) {
            *n = (i[0] as u16 >> 4) << 12 | (i[1] as u16 >> 4) << 8 | i[2] as u16 & 0xF0 | i[3] as u16 >> 4;
        }
        let mut pixels = [0u16; (TILE * TILE) as usize];
        for (n, tile) in self.tiles.iter_mut().enumerate() {
            let (x, y) = (n as i32 % across * TILE, n as i32 / across * TILE);
            let changed = core::mem::take(&mut tile.changed);
            if changed {
                let mut any = 0;
                let (wide, high) = ((self.width - x).min(TILE) as usize, (self.height - y).min(TILE) as usize);
                pixels.fill(0);
                for (j, out) in pixels.chunks_exact_mut(TILE as usize).enumerate().take(high) {
                    let row = &self.dots[((y + j as i32) * self.width + x) as usize..][..wide];
                    for (o, d) in out.iter_mut().zip(row) {
                        any |= *d;
                        *o = inks[*d as usize];
                    }
                }
                tile.empty = any == 0;
            }
            if !tile.empty {
                each(n as u16, x, y, changed.then_some(&pixels[..]));
            }
        }
    }
}
