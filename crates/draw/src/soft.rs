//! The software painter: pixels of 8 bits with a palette made for the scene, and 16 bits of depth.
//!
//! A colour table is made once for each paint, light and strength of fog, so that a pixel costs a comparison and one or two table
//! reads. Textures are right to the eye every 16 pixels and straight in between. What is see-through is a pattern of dots.

use crate::{
    gl::Texture,
    light,
    num::*,
    palette::{Palette, Wanted},
    sprite::Sheet,
    turn::{Fill, Haze, Point, Stamp, Style},
};
use alloc::{boxed::Box, collections::BTreeMap, sync::Arc, vec, vec::Vec};

/// Strengths of fog, the first of them none.
const FOGS: usize = 16;
/// Lights: 0 to 255 in steps of 8.
const LIGHTS: usize = 32;
/// Most colours a texture keeps.
const INKS: usize = crate::sprite::INKS;
/// Pixels from one place where a texture is right to the next; twice as many where the distance hardly changes along a row.
const PIECE: i32 = 16;

/// A texture in 8 bits.
struct Cloth {
    /// How many halvings of the size give 1.
    bits: u32,
    levels: Vec<Box<[u8]>>,
    /// The first is the hole if there are holes.
    inks: Vec<[u8; 3]>,
    /// How much of it has each ink, in 256ths.
    shares: Vec<u32>,
    holes: bool,
}

/// A paint's colours under every light and fog: rows of 1 or [`INKS`] numbers of the palette.
struct Dye {
    colour: [u8; 3],
    texture: u16,
    rows: Vec<u8>,
    /// One bit for each row that has been made.
    made: [u32; LIGHTS * FOGS / 32],
}

/// A sheet's colours with one paint, under every strength of fog.
struct Tint {
    sheet: u16,
    colour: [u8; 3],
    rows: Box<[[u8; INKS]; FOGS]>,
    /// One bit for each that has been made.
    made: u16,
}

/// Pixels of a row in a tile that lie next to each other: solid, or all of one see-through ink.
struct Run {
    y: u8,
    from: u8,
    to: u8,
    through: Option<u16>,
}
struct Tile {
    pixels: Box<[u16]>,
    runs: Vec<Run>,
    /// The solid ones in the palette.
    known: Vec<u8>,
}

/// 1/z, u/z and v/z along the picture. `near` is 2.30; the other two are shifted so that they fit.
#[derive(Clone, Copy)]
struct Slopes {
    /// At the middle of the upper left pixel, for each pixel to the right, for each row down.
    at: [i64; 3],
    x: [i32; 3],
    y: [i32; 3],
}

pub struct Soft {
    width: i32,
    height: i32,
    /// The picture: numbers of the palette. Of a coarse one see [`Soft::shown`].
    pub pixels: Vec<u8>,
    /// The screen in dots, and how many of them a pixel has, across and down, 1 or 2.
    screen: (i32, i32),
    dots: [i32; 2],
    /// A coarse picture on the screen's own dots, and whether this one lies there already.
    wide: Vec<u8>,
    spread: bool,
    depth: Vec<u16>,
    palette: Palette,
    /// Counts up with every new palette.
    pub palettes: u32,
    /// Of the rows: where the polygon at hand begins and ends.
    ends: Vec<(i32, i32)>,
    cloths: Vec<Option<Cloth>>,
    dyes: Vec<Dye>,
    /// Colour and texture to a number of `dyes`, and the last one asked for.
    dyed: BTreeMap<([u8; 3], u16), u16>,
    last: ([u8; 3], u16, u16),
    /// A dye, a texture or the sky is not in the palette yet.
    dirty: bool,
    sky: Vec<[u8; 3]>,
    haze: Option<Haze>,
    near: Fx,
    /// From which 1/z down each strength of fog holds; the first is not used.
    fogs: [i32; FOGS],
    tiles: BTreeMap<u16, Tile>,
    through: BTreeMap<u16, Box<[u16; 256]>>,
    /// With how much of it has each ink, in 256ths.
    sheets: Vec<Option<(Arc<Sheet>, Vec<u32>)>>,
    tints: Vec<Tint>,
    tinted: BTreeMap<([u8; 3], u16), u16>,
    /// Polygons and pixels written.
    pub count: [u32; 2],
}

impl Soft {
    pub fn new(width: i32, height: i32) -> Soft {
        Soft::coarse(width, height, [1; 2])
    }
    /// For weak machines: a pixel is 2 dots wide, or 2 high, or both. Only texts and what else is laid flat on the picture keep the
    /// screen's own dots.
    pub fn coarse(width: i32, height: i32, dots: [i32; 2]) -> Soft {
        let (screen, dots) = ((width, height), dots.map(|d| d.clamp(1, 2)));
        let wide = if dots == [1; 2] { Vec::new() } else { vec![0; (width * height) as usize] };
        let (width, height) = ((width + dots[0] - 1) / dots[0], (height + dots[1] - 1) / dots[1]);
        let all = (width * height) as usize;
        Soft {
            width,
            height,
            screen,
            dots,
            wide,
            spread: false,
            pixels: vec![0; all],
            depth: vec![0; all],
            palette: Palette::default(),
            palettes: 1,
            ends: vec![(0, 0); height as usize],
            cloths: Vec::new(),
            dyes: Vec::new(),
            dyed: BTreeMap::new(),
            last: ([0; 3], 0, u16::MAX),
            dirty: false,
            sky: vec![[0; 3]; height as usize],
            haze: None,
            near: ONE,
            fogs: [0; FOGS],
            tiles: BTreeMap::new(),
            through: BTreeMap::new(),
            sheets: Vec::new(),
            tints: Vec::new(),
            tinted: BTreeMap::new(),
            count: [0; 2],
        }
    }
    /// How near each pixel is; 0 where nothing was drawn.
    pub fn depths(&self) -> &[u16] {
        &self.depth
    }
    /// The picture as it is meant for the screen, after `end`.
    pub fn shown(&self) -> &[u8] {
        if self.dots == [1; 2] { &self.pixels } else { &self.wide }
    }
    /// A coarse picture goes to the screen's own dots before anything is laid on it.
    fn spread(&mut self) {
        if self.dots == [1; 2] || core::mem::replace(&mut self.spread, true) {
            return;
        }
        let (small, wide) = (self.width as usize, self.screen.0 as usize);
        for (from, to) in self.pixels.chunks_exact(small).zip(self.wide.chunks_mut(wide * self.dots[1] as usize)) {
            let (first, second) = to.split_at_mut(wide);
            if self.dots[0] == 2 {
                // Eight at a time: the counting would cost as much as the doubling.
                let (wides, last) = first.as_chunks_mut::<16>();
                let (eights, rest) = from.as_chunks::<8>();
                for (w, e) in wides.iter_mut().zip(eights) {
                    for (two, p) in w.as_chunks_mut::<2>().0.iter_mut().zip(e) {
                        *two = twice(*p);
                    }
                }
                let rest = if rest.is_empty() { eights.last().map_or(rest, |e| e) } else { rest };
                for (two, p) in last.chunks_mut(2).zip(rest) {
                    two.fill(*p);
                }
            } else {
                first.copy_from_slice(from);
            }
            if !second.is_empty() {
                second.copy_from_slice(first);
            }
        }
    }
    pub fn colours(&self) -> &[[u8; 3]; 256] {
        &self.palette.colours
    }

    /// A palette for all paints seen so far, in light and shade, near and far.
    fn renew(&mut self) {
        let mut wanted = Wanted::default();
        for row in &self.sky {
            wanted.add(*row, 4000);
        }
        let fog = self.haze.map(|h| h.colour);
        for dye in &self.dyes {
            let plain = (vec![[255; 3]], vec![256], false);
            let (inks, shares, holes) = match self.cloths.get(dye.texture as usize) {
                Some(Some(c)) if dye.texture > 0 => (c.inks.clone(), c.shares.clone(), c.holes),
                _ => plain,
            };
            for (ink, share) in inks.iter().zip(shares).skip(holes as usize) {
                let colour = light::times(dye.colour, *ink);
                for light in (24..=255).step_by(33) {
                    let lit = light::lit(colour, light as u8);
                    wanted.add(lit, share * 4);
                    for part in fog.iter().flat_map(|_| [64, 128, 192]) {
                        wanted.add(mix(lit, fog.unwrap_or_default(), part), share);
                    }
                }
            }
        }
        for tint in &mut self.tints {
            tint.made = 0;
            let Some(Some((sheet, shares))) = self.sheets.get(tint.sheet as usize) else { continue };
            for (i, (ink, share)) in sheet.inks.iter().zip(shares).enumerate() {
                let colour = if i >= sheet.paint as usize { light::times(tint.colour, *ink) } else { *ink };
                wanted.add(colour, share * 16);
                for part in fog.iter().flat_map(|_| [64, 128, 192]) {
                    wanted.add(mix(colour, fog.unwrap_or_default(), part), share * 4);
                }
            }
        }
        self.palette = wanted.palette();
        self.palettes += 1;
        self.through.clear();
        for tile in self.tiles.values_mut() {
            tile.learn(&mut self.palette);
        }
        for dye in &mut self.dyes {
            dye.made = Default::default();
        }
        self.dirty = false;
    }

    fn dye(&mut self, colour: [u8; 3], texture: u16) -> usize {
        if (self.last.0, self.last.1) == (colour, texture) && self.last.2 != u16::MAX {
            return self.last.2 as usize;
        }
        let next = self.dyes.len();
        let i = *self.dyed.entry((colour, texture)).or_insert(next.min(u16::MAX as usize - 1) as u16);
        if i as usize == next {
            let wide = if texture == 0 { 1 } else { INKS };
            self.dyes.push(Dye { colour, texture, rows: vec![0; LIGHTS * FOGS * wide], made: Default::default() });
            self.dirty = true;
        }
        self.last = (colour, texture, i);
        i as usize
    }

    /// Makes sure that the rows for this light and the strengths of fog `from..=to` are there.
    fn dip(&mut self, dye: usize, light: usize, from: usize, to: usize) {
        for fog in from..=to {
            let row = light * FOGS + fog;
            let d = &mut self.dyes[dye];
            if d.made[row / 32] >> (row % 32) & 1 != 0 {
                continue;
            }
            d.made[row / 32] |= 1 << (row % 32);
            let shine = (light * 255 / (LIGHTS - 1)) as u8;
            let haze = self.haze.map_or([0; 3], |h| h.colour);
            let cloth = if d.texture == 0 { None } else { self.cloths.get(d.texture as usize).and_then(Option::as_ref) };
            let inks: &[[u8; 3]] = cloth.map_or(&[[255; 3]], |c| &c.inks);
            let wide = if d.texture == 0 { 1 } else { INKS };
            for (out, ink) in d.rows[row * wide..][..wide].iter_mut().zip(inks) {
                let colour = light::lit(light::times(d.colour, *ink), shine);
                *out = self.palette.nearest(mix(colour, haze, (fog * 256 / (FOGS - 1)) as u32));
            }
        }
    }

    /// The numbers of the palette for a sheet's inks.
    fn tint(&mut self, id: u16, colour: [u8; 3], fog: usize) -> Option<[u8; INKS]> {
        let (sheet, _) = self.sheets.get(id as usize)?.as_ref()?;
        // Without paint all are the same.
        let colour = if sheet.paint as usize >= sheet.inks.len() { [255; 3] } else { colour };
        let next = self.tints.len();
        let i = *self.tinted.entry((colour, id)).or_insert(next.min(u16::MAX as usize - 1) as u16) as usize;
        if i == next {
            self.tints.push(Tint { sheet: id, colour, rows: Box::new([[0; INKS]; FOGS]), made: 0 });
            self.dirty = true;
        }
        let t = self.tints.get_mut(i)?;
        if t.made >> fog & 1 == 0 {
            t.made |= 1 << fog;
            let haze = self.haze.map_or([0; 3], |h| h.colour);
            for (i, (out, ink)) in t.rows[fog].iter_mut().zip(&sheet.inks).enumerate() {
                let own = if i >= sheet.paint as usize { light::times(colour, *ink) } else { *ink };
                *out = self.palette.nearest(mix(own, haze, (fog * 256 / (FOGS - 1)) as u32));
            }
        }
        Some(t.rows[fog])
    }

    /// Which strength of fog there is at a distance.
    fn fog_at(&self, near: i32) -> usize {
        self.fogs[1..].partition_point(|&f| near <= f)
    }
}

#[inline(always)]
fn twice(p: u8) -> [u8; 2] {
    #[cfg(target_arch = "x86")]
    {
        let mut both = p as u32;
        // SAFETY: only this register, which has a name for its second byte.
        unsafe { core::arch::asm!("mov {0:h}, {0:l}", inout(reg_abcd) both, options(pure, nomem, nostack, preserves_flags)) };
        (both as u16).to_le_bytes()
    }
    #[cfg(not(target_arch = "x86"))]
    [p; 2]
}

/// `part` of 256 is `b`.
fn mix(a: [u8; 3], b: [u8; 3], part: u32) -> [u8; 3] {
    core::array::from_fn(|i| ((a[i] as u32 * (256 - part) + b[i] as u32 * part) >> 8) as u8)
}
fn of_565(c: u16) -> [u8; 3] {
    let up = |v: u16, most: u16| (v as u32 * 255 / most as u32) as u8;
    [up(c >> 11, 31), up(c >> 5 & 63, 63), up(c & 31, 31)]
}
fn of_4444(c: u16) -> [u8; 3] {
    [(c >> 12) as u8 * 17, (c >> 8 & 15) as u8 * 17, (c >> 4 & 15) as u8 * 17]
}

impl Cloth {
    fn new(t: &Texture) -> Cloth {
        let mut wanted = Wanted::default();
        let first = t.levels.first().map_or(&[][..], |l| &l[..]);
        let mut counts = BTreeMap::new();
        for &c in first.iter().filter(|c| !t.holes || **c != 0) {
            *counts.entry(c).or_insert(0u32) += 1;
        }
        let holes = t.holes as usize;
        // Few colours are kept as they are; many are gathered in a palette, of which the most used stay.
        let mut inks: Vec<[u8; 3]> = vec![[0; 3]; holes];
        if counts.len() + holes <= INKS {
            inks.extend(counts.keys().map(|&c| of_565(c)));
        } else {
            for (&c, &n) in &counts {
                wanted.add(of_565(c), n);
            }
            inks.extend(wanted.few(INKS - holes));
        }
        let mut known = BTreeMap::new();
        let mut find = |c: u16| -> u8 {
            if t.holes && c == 0 {
                return 0;
            }
            *known.entry(c).or_insert_with(|| {
                let c = of_565(c);
                let apart = |i: &[u8; 3]| (0..3).map(|k| [3, 5, 2][k] * (i[k] as i32 - c[k] as i32).pow(2)).sum::<i32>();
                (inks.iter().enumerate().skip(holes).min_by_key(|(_, i)| apart(i)).map_or(0, |(i, _)| i)) as u8
            })
        };
        let levels: Vec<Box<[u8]>> = t.levels.iter().map(|l| l.iter().map(|&c| find(c)).collect()).collect();
        let mut shares = vec![0; inks.len()];
        for &i in levels.first().map_or(&[][..], |l| l) {
            shares[i as usize] += 1;
        }
        let all = first.len().max(1) as u32;
        let shares = shares.iter().map(|s| (s * 256 / all).max(1)).collect();
        Cloth { bits: t.size.max(1).ilog2(), levels, inks, shares, holes: t.holes }
    }
}

impl Tile {
    fn learn(&mut self, palette: &mut Palette) {
        self.known.clear();
        self.known.extend(self.pixels.iter().map(|&p| if p & 15 == 15 { palette.nearest(of_4444(p)) } else { 0 }));
    }
    fn new(pixels: &[u16], palette: &mut Palette) -> Tile {
        let mut runs = Vec::new();
        for (y, row) in pixels.chunks_exact(64).enumerate() {
            let kind = |p: u16| if p & 15 == 15 { None } else { Some(p) };
            let mut x = 0;
            while let Some(gap) = row[x..].iter().position(|p| p & 15 != 0) {
                let from = x + gap;
                let through = kind(row[from]);
                x = row[from..].iter().position(|&p| p & 15 == 0 || kind(p) != through).map_or(64, |n| from + n);
                runs.push(Run { y: y as u8, from: from as u8, to: x as u8, through });
            }
        }
        let mut tile = Tile { pixels: pixels.into(), runs, known: Vec::new() };
        tile.learn(palette);
        tile
    }
}

/// `sum * 2^up / area`, where `r` is 2^62 / (area * 2^s).
#[inline]
fn slope(sum: i64, r: u32, s: u32, up: i32) -> i32 {
    let long = 64 - sum.unsigned_abs().leading_zeros() as i32;
    let drop = (long - 31).max(0);
    let shift = 62 - s as i32 - drop - up;
    let v = (sum >> drop) * r as i64;
    let v = if shift >= 0 { v >> shift.min(63) } else { v.saturating_mul(1 << (-shift).min(62)) };
    v.clamp(-(i32::MAX as i64), i32::MAX as i64) as i32
}

/// Every fourth dot of a pattern of 4 x 4 for each 16 of cover.
fn door(cover: u8, y: i32) -> u32 {
    const PATTERN: [[u8; 4]; 4] = [[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]];
    let row = PATTERN[(y & 3) as usize];
    let four = (0..4).fold(0, |m, i| m | ((row[i] * 16 + 8 < cover) as u32) << i);
    four * 0x1111_1111
}

/// What stays the same for a whole polygon.
struct Job<'a> {
    rows: &'a [u8],
    /// Of the light's first row in `rows`, and from one strength of fog to the next.
    row: usize,
    wide: usize,
    write_depth: bool,
}

/// The largest u/z and v/z.
const LIMIT: i32 = (1 << 30) - 1;

/// A solid polygon whose values all fit in 32 bits, which is nearly every one.
struct Woven<'a> {
    /// As in [`Slopes`], but at the first pixel of the picture's first row only what is left in 32 bits.
    at: [i32; 3],
    x: [i32; 3],
    y: [i32; 3],
    /// The least and the most 1/z, how much further it is shifted than the depth buffer's, and u and v than 16.16.
    ends: [i32; 2],
    lift: i32,
    fine: i32,
    /// The rows of the light in the dye, and between which strengths of fog.
    inks: &'a [[u8; INKS]],
    /// Of one colour: only one ink for each strength of fog.
    ink: &'a [u8],
    fog: [usize; 2],
    fogs: &'a [i32; FOGS],
    sizes: &'a [(&'a [u8], u32); 9],
    turns: &'a [i32; 9],
    levels: [usize; 2],
}
impl Woven<'_> {
    /// Draws the rows from `y` on and says at which it had to stop, because rounding brings its values out of bounds there.
    #[inline(never)]
    fn rows<const TEXTURE: bool>(&self, mut y: i32, bottom: i32, ends: &[(i32, i32)], pixels: &mut [u8], depth: &mut [u16], width: i32, count: &mut u32) -> i32 {
        let mut line: [i32; 3] = core::array::from_fn(|k| self.at[k].wrapping_add(self.y[k].wrapping_mul(y)));
        let (mut fog, mut level) = (self.fog[0], self.levels[0]);
        let dz = self.x[0];
        let foggy = self.fog[0] != self.fog[1];
        let piece = if TEXTURE { piece(dz, self.ends[0]) } else if foggy && dz != 0 { PIECE } else { 32 };
        while y < bottom {
            let (from, to) = ends[y as usize];
            let (x0, x1) = (edge(from, width), edge(to, width));
            if from > to || x0 >= x1 {
                (y, line) = (y + 1, core::array::from_fn(|k| line[k].wrapping_add(self.y[k])));
                continue;
            }
            let wide = x1 - x0;
            let start = |k: usize| line[k].wrapping_add(self.x[k].wrapping_mul(x0));
            let mut z = start(0);
            let last = z.wrapping_add(dz.wrapping_mul(wide - 1));
            let (u, v) = if TEXTURE { (start(1), start(2)) } else { (0, 0) };
            let past = |k: usize, v: i32| v.wrapping_add(self.x[k].wrapping_mul(wide));
            // The limit is a row of ones.
            if z.min(last) < self.ends[0] || z.max(last) > self.ends[1] || TEXTURE && (u | v | past(1, u) | past(2, v)) as u32 > LIMIT as u32 {
                return y;
            }
            let row = (y * width + x0) as usize;
            let out = &mut pixels[row..row + wide as usize];
            let depth = &mut depth[row..row + wide as usize];
            let mut x = 0;
            if !TEXTURE {
                let (mut own, down) = (z >> self.lift, dz >> self.lift);
                while x < wide {
                    let long = piece.min(wide - x);
                    let part = x as usize..(x + long) as usize;
                    if foggy {
                        own = z >> self.lift;
                    }
                    let behind = hidden(&mut depth[part.clone()], own, down);
                    if behind != u32::MAX >> (32 - long) {
                        if foggy {
                            settle(self.fogs, self.fog, &mut fog, z.wrapping_add(dz.wrapping_mul(long / 2)) >> self.lift);
                        }
                        *count += lay(&mut out[part], self.ink[fog], behind);
                    }
                    (x, z, own) = (x + long, z.wrapping_add(dz.wrapping_mul(long)), own.wrapping_add(down.wrapping_mul(long)));
                }
                (y, line) = (y + 1, core::array::from_fn(|k| line[k].wrapping_add(self.y[k])));
                continue;
            }
            // u and v at the beginning of the piece, if the one before it has worked them out.
            let (mut known, mut uv) = (false, [0; 2]);
            while x < wide {
                let long = piece.min(wide - x);
                let part = x as usize..(x + long) as usize;
                let behind = hidden(&mut depth[part.clone()], z >> self.lift, dz >> self.lift);
                // Where all is hidden nothing else is worked out.
                if behind == u32::MAX >> (32 - long) {
                    z = z.wrapping_add(dz.wrapping_mul(piece));
                    (x, known) = (x + piece, false);
                    continue;
                }
                *count += if behind == 0 { long as u32 } else { long as u32 - behind.count_ones() };
                let whole = |x: i32, z: i32| {
                    let on = |k: usize, v: i32| over((v.wrapping_add(self.x[k].wrapping_mul(x)) as u64) << 31, z.max(1) as u32) >> self.fine;
                    [on(1, u), on(2, v)]
                };
                if !known {
                    uv = whole(x, z);
                }
                let next_z = z.wrapping_add(dz.wrapping_mul(long));
                // One past the end may lie outside the polygon.
                let (next, step) = if next_z >= self.ends[0] && next_z <= self.ends[1] {
                    let next = whole(x + long, next_z);
                    (next, steps(uv, next, long))
                } else if long > 1 {
                    let last = whole(x + long - 1, next_z.wrapping_sub(dz));
                    (last, steps(uv, last, long - 1))
                } else {
                    (uv, [0; 2])
                };
                if foggy {
                    settle(self.fogs, self.fog, &mut fog, z.wrapping_add(dz.wrapping_mul(long / 2)) >> self.lift);
                }
                while level < self.levels[1] && z < self.turns[level] {
                    level += 1;
                }
                while level > self.levels[0] && z >= self.turns[level - 1] {
                    level -= 1;
                }
                let (texels, bits) = self.sizes[level];
                let (at, step) = packed(uv, step);
                match WEAVES.get(bits.wrapping_sub(1) as usize) {
                    Some(weave) => weave(&mut out[part], texels, &self.inks[fog], at, step, behind),
                    None => sole(&mut out[part], texels, bits, &self.inks[fog], at, step, behind),
                }
                (x, z, uv, known) = (x + long, next_z, next, true);
            }
            (y, line) = (y + 1, core::array::from_fn(|k| line[k].wrapping_add(self.y[k])));
        }
        y
    }
}

/// Up to 32 pixels of one colour, and how many were written.
#[inline(always)]
fn lay(out: &mut [u8], ink: u8, hidden: u32) -> u32 {
    if hidden == 0 {
        let (fours, rest) = out.as_chunks_mut::<4>();
        let four = ink as u32 * 0x0101_0101;
        for f in fours {
            *f = four.to_ne_bytes();
        }
        for o in rest {
            *o = ink;
        }
        return out.len() as u32;
    }
    let (mut count, mut left) = (0, hidden);
    for o in out {
        if left & 1 == 0 {
            *o = ink;
            count += 1;
        }
        left >>= 1;
    }
    count
}

/// The first pixel whose middle is not left of an edge.
#[inline(always)]
fn edge(x: i32, width: i32) -> i32 {
    (x.wrapping_add((7 << 16) + 0xFFFF) >> 20).clamp(0, width)
}
/// Over 32 pixels a straight line is less than half a texel off if 1/z changes so little.
fn piece(dz: i32, least: i32) -> i32 {
    if dz.unsigned_abs() <= least as u32 >> 10 { 2 * PIECE } else { PIECE }
}
/// Each pixel's step from one place to another.
#[inline(always)]
fn steps(from: [u32; 2], to: [u32; 2], long: i32) -> [u32; 2] {
    let way = |k: usize| to[k].wrapping_sub(from[k]) as i32;
    // Nearly all are full, and a number known here needs no division.
    let step = match long {
        PIECE => [way(0) / PIECE, way(1) / PIECE],
        32 => [way(0) / 32, way(1) / 32],
        _ => [way(0) / long, way(1) / long],
    };
    step.map(|v| v as u32)
}
/// The strength of fog between the two `ends` for a distance, from the one before.
#[inline(always)]
fn settle(fogs: &[i32; FOGS], [from, to]: [usize; 2], fog: &mut usize, near: i32) {
    while *fog < to && near <= fogs[*fog + 1] {
        *fog += 1;
    }
    while *fog > from && near > fogs[*fog] {
        *fog -= 1;
    }
}

/// Up to 32 pixels of a texture. `u` and `v` are 16.16 in texels.
#[inline(always)]
#[allow(clippy::too_many_arguments)]
fn strip<const HOLES: bool, const DOOR: bool>(
    out: &mut [u8], depth: &mut [u16], (texels, bits): (&[u8], u32), ink: &[u8], write: bool, mut z: i32, dz: i32, uv: [u32; 2], step: [u32; 2], mut mask: u32,
) -> u32 {
    // u above v in one register would lose too much; two additions it is.
    let (mut u, mut v) = (uv[0], uv[1]);
    let low = (1u32 << bits) - 1;
    let ink: &[u8; INKS] = ink.try_into().unwrap_or(&[0; INKS]);
    let mut count = 0;
    for (o, d) in out.iter_mut().zip(depth) {
        let near = (z >> 14) as u32 as u16;
        if near >= *d && (!DOOR || mask & 1 != 0) {
            let at = (v >> 16 & low) << bits | u >> 16 & low;
            debug_assert!((at as usize) < texels.len());
            // SAFETY: both parts are below 2^bits, and `Soft::polygon` checked that there are 2^(2 bits) texels.
            let texel = unsafe { *texels.get_unchecked(at as usize) };
            if !HOLES || texel != 0 {
                *o = ink[texel as usize & (INKS - 1)];
                if write {
                    *d = near;
                }
                count += 1;
            }
        }
        z = z.wrapping_add(dz);
        u = u.wrapping_add(step[0]);
        v = v.wrapping_add(step[1]);
        if DOOR {
            mask = mask.rotate_right(1);
        }
    }
    count
}

/// Writes the depth of up to 32 pixels that are not behind what is there. The others are the bits that come back, the first pixel's lowest.
#[inline(never)]
fn hidden(depth: &mut [u16], mut z: i32, dz: i32) -> u32 {
    if dz == 0 {
        return hidden_level(depth, (z >> 14) as u32 as u16);
    }
    let (mut hidden, mut done) = (0, 0);
    let (eights, rest) = depth.as_chunks_mut::<8>();
    for e in eights {
        // Eight known places need no counter and no bit that wanders along.
        let mut here = 0;
        for (i, d) in e.iter_mut().enumerate() {
            let near = (z >> 14) as u32 as u16;
            if near >= *d { *d = near } else { here |= 1 << i }
            z = apart(z.wrapping_add(dz) as u32) as i32;
        }
        hidden |= here << done;
        done += 8;
    }
    for d in rest {
        let near = (z >> 14) as u32 as u16;
        if near >= *d { *d = near } else { hidden |= 1 << done }
        z = z.wrapping_add(dz);
        done += 1;
    }
    hidden
}
/// The same where all are equally far away.
#[inline(never)]
fn hidden_level(depth: &mut [u16], near: u16) -> u32 {
    // Where nothing has been drawn yet there is nothing to compare with. That is found out for two pixels at a time.
    let (eights, rest) = depth.as_chunks_mut::<8>();
    let mut any = rest.iter().fold(0, |any, d| any | *d as u32);
    for e in &mut *eights {
        for p in e.as_chunks::<2>().0 {
            // SAFETY: two numbers of 16 bits are one of 32, wherever they lie.
            any |= unsafe { p.as_ptr().cast::<u32>().read_unaligned() };
        }
    }
    if any == 0 {
        for e in eights {
            for p in e.as_chunks_mut::<2>().0 {
                // SAFETY: as above.
                unsafe { p.as_mut_ptr().cast::<u32>().write_unaligned(near as u32 * 0x1_0001) };
            }
        }
        rest.fill(near);
        return 0;
    }
    let (mut hidden, mut done) = (0, 0);
    for e in eights {
        let mut here = 0;
        for (i, d) in e.iter_mut().enumerate() {
            if near >= *d { *d = near } else { here |= 1 << i }
        }
        hidden |= here << done;
        done += 8;
    }
    for d in rest {
        if near >= *d { *d = near } else { hidden |= 1 << done }
        done += 1;
    }
    hidden
}

/// The same number, but the compiler does not know that. It would turn four additions in a row into four sums with registers of their own, of
/// which an x86 has too few.
#[inline(always)]
fn apart(v: u32) -> u32 {
    #[cfg(target_arch = "x86")]
    let v = {
        let mut v = v;
        // SAFETY: no instruction at all.
        unsafe { core::arch::asm!("/* {0} */", inout(reg) v, options(pure, nomem, nostack, preserves_flags)) };
        v
    };
    v
}

/// Up to 32 pixels of a texture of 2^BITS x 2^BITS, 1 to 8, without holes, whose depth is settled.
///
/// One register holds the place in the texture: v in its upper half, u in its lower, each with its whole part at the top; see [`packed`].
/// The rest, 8 bits or more, is enough for so few pixels.
#[inline(never)]
fn weave<const BITS: u32>(out: &mut [u8], texels: &[u8], ink: &[u8; INKS], mut at: u32, step: u32, hidden: u32) {
    let read = |at: u32| -> u8 {
        let i = at >> (32 - 2 * BITS) & ((1 << BITS) - 1) << BITS | (at & 0xFFFF) >> (16 - BITS);
        debug_assert!((i as usize) < texels.len());
        // SAFETY: both parts are below 2^BITS, and `Soft::polygon` has checked that there are 2^(2 BITS) texels.
        let texel = unsafe { *texels.get_unchecked(i as usize) };
        debug_assert!((texel as usize) < INKS);
        // SAFETY: `Cloth::new` numbers no more than `INKS` colours.
        unsafe { *ink.get_unchecked(texel as usize) }
    };
    if hidden == 0 {
        let (fours, rest) = out.as_chunks_mut::<4>();
        for four in fours {
            for o in four {
                *o = read(at);
                at = apart(at.wrapping_add(step));
            }
        }
        for o in rest {
            *o = read(at);
            at = at.wrapping_add(step);
        }
    } else {
        for (i, o) in out.iter_mut().enumerate() {
            if hidden >> i & 1 == 0 {
                *o = read(at);
            }
            at = at.wrapping_add(step);
        }
    }
}
/// The place and the step for `weave` from 16.16 of the whole texture, of which only what is behind the point counts.
#[inline(always)]
fn packed(uv: [u32; 2], step: [u32; 2]) -> (u32, u32) {
    (uv[1] << 16 | uv[0] & 0xFFFF, (step[1] << 16).wrapping_add(step[0] as i16 as u32))
}
type Weave = fn(&mut [u8], &[u8], &[u8; INKS], u32, u32, u32);
/// The same for sizes that hardly ever occur: one texel, or more than 256 across.
#[cold]
fn sole(out: &mut [u8], texels: &[u8], bits: u32, ink: &[u8; INKS], at: u32, step: u32, hidden: u32) {
    for (i, o) in out.iter_mut().enumerate().filter(|(i, _)| hidden >> i & 1 == 0) {
        let at = at.wrapping_add(step.wrapping_mul(i as u32));
        let place = |v: u32| ((v & 0xFFFF) << bits >> 16) as usize;
        *o = ink[texels[place(at >> 16) << bits | place(at)] as usize & (INKS - 1)];
    }
}
const WEAVES: [Weave; 8] = [weave::<1>, weave::<2>, weave::<3>, weave::<4>, weave::<5>, weave::<6>, weave::<7>, weave::<8>];

fn plain<const DOOR: bool>(out: &mut [u8], depth: &mut [u16], ink: u8, mut z: i32, dz: i32, mut mask: u32, write: bool) -> u32 {
    let mut count = 0;
    for (o, d) in out.iter_mut().zip(depth) {
        let near = (z >> 14) as u32 as u16;
        if near >= *d && (!DOOR || mask & 1 != 0) {
            *o = ink;
            if write {
                *d = near;
            }
            count += 1;
        }
        z = z.wrapping_add(dz);
        if DOOR {
            mask = mask.rotate_right(1);
        }
    }
    count
}

/// Up to 32 pixels of a run of texels, whose depth is settled. `at` is 16.16 and stays inside the run.
#[inline(never)]
fn copy(out: &mut [u8], texels: &[u8], ink: &[u8; INKS], mut at: u32, step: u32, hidden: u32) {
    let read = |at: u32| -> u8 {
        debug_assert!(((at >> 16) as usize) < texels.len());
        // SAFETY: `Soft::stamp` has checked the first and the last place, and the others lie between them.
        let texel = unsafe { *texels.get_unchecked((at >> 16) as usize) };
        debug_assert!((texel as usize) < INKS);
        // SAFETY: `Soft::sheet` takes only sheets whose texels are numbers of inks.
        unsafe { *ink.get_unchecked(texel as usize) }
    };
    if hidden == 0 {
        let (fours, rest) = out.as_chunks_mut::<4>();
        for four in fours {
            for o in four {
                *o = read(at);
                at = apart(at.wrapping_add(step));
            }
        }
        for o in rest {
            *o = read(at);
            at = at.wrapping_add(step);
        }
    } else {
        for (i, o) in out.iter_mut().enumerate() {
            if hidden >> i & 1 == 0 {
                *o = read(at);
            }
            at = at.wrapping_add(step);
        }
    }
}

impl Fill for Soft {
    fn size(&self) -> (i32, i32) {
        (self.width, self.height)
    }

    fn texture(&mut self, id: u16, texture: Option<&Texture>) {
        let id = id as usize;
        if self.cloths.len() <= id {
            self.cloths.resize_with(id + 1, || None);
        }
        let square = |t: &&Texture| {
            t.size.is_power_of_two() && !t.levels.is_empty() && t.levels.iter().enumerate().all(|(i, l)| l.len() == (t.size as usize >> i).pow(2) && !l.is_empty())
        };
        self.cloths[id] = texture.filter(square).map(Cloth::new);
        self.dirty = true;
    }

    fn begin(&mut self, near: Fx, sky: &mut dyn FnMut(i32) -> [u8; 3], haze: Option<&Haze>) {
        self.count = [0; 2];
        self.spread = false;
        let mut change = self.dirty;
        for (y, kept) in self.sky.iter_mut().enumerate() {
            *kept = sky(y as i32);
        }
        if self.haze.map(|h| h.colour) != haze.map(|h| h.colour) {
            change = true;
        }
        if (self.near, self.haze) != (near, haze.copied()) || self.palettes == 1 {
            (self.near, self.haze) = (near, haze.copied());
            self.fogs = [i32::MIN; FOGS];
            if let Some(h) = haze {
                for (k, f) in self.fogs.iter_mut().enumerate().skip(1) {
                    let far = h.start as i64 + (h.end as i64 - h.start as i64).max(1) * (2 * k as i64 - 1) / (2 * FOGS as i64 - 2);
                    *f = over((near as u64) << 30, far.clamp(near as i64, i32::MAX as i64) as u32) as i32;
                }
            }
        }
        if change {
            self.renew();
        }
        let wide = self.width as usize;
        for (row, colour) in self.pixels.chunks_exact_mut(wide).zip(&self.sky) {
            row.fill(self.palette.nearest(*colour));
        }
        self.depth.fill(0);
    }

    fn polygon(&mut self, corners: &[Point], style: &Style) {
        self.count[0] += 1;
        // The rows it covers and its ends in each; a pixel belongs to it if its middle does.
        let (top, bottom) = corners.iter().fold((i32::MAX, i32::MIN), |(t, b), p| (t.min(p.y), b.max(p.y)));
        let (top, bottom) = ((top + 7 >> 4).max(0), (bottom + 7 >> 4).min(self.height));
        if top >= bottom {
            return;
        }
        self.ends[top as usize..bottom as usize].fill((i32::MAX, i32::MIN));
        let mut a = corners[corners.len() - 1];
        for &b in corners {
            let (p, q) = if a.y < b.y { (a, b) } else { (b, a) };
            let (from, to) = (p.y + 7 >> 4, q.y + 7 >> 4);
            if from < to {
                let slope = (q.x - p.x << 16) / (q.y - p.y);
                let mut x = (p.x << 16) + (slope as i64 * (from * 16 + 8 - p.y) as i64) as i32;
                for (low, high) in &mut self.ends[from.max(0) as usize..to.min(self.height) as usize] {
                    *low = (*low).min(x);
                    *high = (*high).max(x);
                    x = x.wrapping_add(slope << 4);
                }
            }
            a = b;
        }
        // The largest triangle of its corners says how things change along the picture.
        let o = corners[0];
        let mut best = (0i64, 1, 2);
        for i in 1..corners.len() - 1 {
            let (p, q) = (corners[i], corners[i + 1]);
            let area = (p.x - o.x) as i64 * (q.y - o.y) as i64 - (p.y - o.y) as i64 * (q.x - o.x) as i64;
            if area.abs() > best.0.abs() {
                best = (area, i, i + 1);
            }
        }
        if best.0 == 0 {
            return;
        }
        let cloth = if style.texture == 0 { None } else { self.cloths.get(style.texture as usize).and_then(Option::as_ref) };
        let texture = if cloth.is_some() { style.texture } else { 0 };
        let (low, high) = corners.iter().fold((i32::MAX, 0), |(l, h), p| (l.min(p.near), h.max(p.near)));
        // u and v are counted from the lowest whole one, as textures repeat, and in units in which the largest fills 15 bits.
        let mut base = [0; 2];
        let mut fine = 0;
        if cloth.is_some() {
            let mut most = 1;
            for k in 0..2 {
                let (l, h) = corners.iter().fold((i32::MAX, i32::MIN), |(l, h), p| (l.min(p.uv[k]), h.max(p.uv[k])));
                base[k] = l & !0xFFFF;
                most = most.max(h.wrapping_sub(base[k]) as u32);
            }
            fine = 31 - (32 - most.leading_zeros() as i32);
        }
        // 1/z is stretched so that its largest fills 30 bits; that makes the most of small far ones.
        let lift = (high.max(1) as u32).leading_zeros() as i32 - 2;
        // u/z = u * 2^fine * z / 2^31, below 2^30.
        let values = |p: &Point| -> [i64; 3] {
            let z = (p.near as i64) << lift;
            let t = |k: usize| (((p.uv[k] - base[k]) as i64) << fine) * z >> 31;
            [z, t(0), t(1)]
        };
        let (p, q) = (corners[best.1], corners[best.2]);
        let (vo, vp, vq) = (values(&o), values(&p), values(&q));
        let s = best.0.unsigned_abs().leading_zeros() - 33;
        let r = over(1 << 62, ((best.0.unsigned_abs() << s) as u32).max((1 << 30) + 1));
        let sign = best.0.signum();
        let (px, py, qx, qy) = ((p.x - o.x) as i64, (p.y - o.y) as i64, (q.x - o.x) as i64, (q.y - o.y) as i64);
        let several = if cloth.is_some() { 3 } else { 1 };
        let mut slopes = Slopes { at: [0; 3], x: [0; 3], y: [0; 3] };
        for k in 0..several {
            let (dp, dq) = (vp[k] - vo[k], vq[k] - vo[k]);
            // For a whole pixel, which is 16 of the corners' units.
            slopes.x[k] = slope((dp * qy - dq * py) * sign, r, s, 4);
            slopes.y[k] = slope((dq * px - dp * qx) * sign, r, s, 4);
            slopes.at[k] = vo[k] + (slopes.x[k] as i64 * (8 - o.x) as i64 + slopes.y[k] as i64 * (8 - o.y) as i64 >> 4);
        }
        // Inside the polygon no value is beyond the corners' by more than its rounding, and one pixel beside it by no more than one step
        // besides. So 32 bits hold all of them, if no step is too large.
        let calm = slopes.x.iter().chain(&slopes.y).all(|s| s.unsigned_abs() < 1 << 28);
        let light = style.light as usize * (LIGHTS - 1) / 255;
        let (from, to) = if style.fog && self.haze.is_some() { (self.fog_at(high), self.fog_at(low)) } else { (0, 0) };
        let dye = self.dye(style.colour, texture);
        self.dip(dye, light, from, to);
        let cloth = if texture == 0 { None } else { self.cloths.get(texture as usize).and_then(Option::as_ref) };
        let wide = if texture == 0 { 1 } else { INKS };
        let job = Job { rows: &self.dyes[dye].rows, row: light * FOGS * wide, wide, write_depth: style.cover == 255 };
        // The sizes of the texture, and below which z each one after the first is used.
        let mut sizes: [(&[u8], u32); 9] = [(&[], 0); 9];
        let mut turns = [0i32; 9];
        let mut first = 0;
        if let Some(c) = cloth {
            // Texels to a pixel in the middle of the polygon: the root of how large it is there over how large it is here.
            let cross = |a: &[i32; 2], b: &[i32; 2]| a[0] as i64 * b[1] as i64 - a[1] as i64 * b[0] as i64;
            let part = |p: &Point| [p.uv[0].wrapping_sub(o.uv[0]) >> 4, p.uv[1].wrapping_sub(o.uv[1]) >> 4];
            let texture = cross(&part(&p), &part(&q)).unsigned_abs(); // 24 bits after the point
            let screen = best.0.unsigned_abs(); // 8 bits
            let texels = (texture << (2 * c.bits).min(24)) >> 16; // as the screen's 8 bits
            let last = c.levels.len().min(9) - 1;
            for (i, (size, level)) in sizes.iter_mut().zip(&c.levels).enumerate() {
                *size = (level, c.bits - i as u32);
            }
            // A halving once there are more than about 1.5 texels to a pixel across.
            let most = screen * 2 + screen / 4;
            if high < low + low / 2 {
                let mut texels = texels;
                while texels > most && first < last {
                    texels >>= 2;
                    first += 1;
                }
                turns[0] = i32::MIN;
            } else {
                // Over a triangle that ratio is the one where z^3 is the product of the corners' z, and goes with 1 / z^3.
                let product = [vo, vp, vq].iter().map(|v| (v[0] >> 11) as u64).product::<u64>();
                let ratio = (texels << 6) / most.max(1);
                let z = cube_root(if ratio < 1 << 6 { (product >> 6) * ratio } else { product.saturating_mul(ratio >> 6) }) as i64;
                let mut z = (z << 11).min(i32::MAX as i64) as i32;
                for t in &mut turns[..last] {
                    *t = z;
                    z = (z as i64 * 41285 >> 16) as i32; // 4^(-1/3)
                }
            }
        }
        let last = cloth.map_or(0, |c| c.levels.len().min(9) - 1);
        let holes = cloth.is_some_and(|c| c.holes);
        let (zlow, zhigh) = ((low as i64) << lift, (high as i64) << lift);
        let fogs = &self.fogs;
        // z back to 16 bits: `lift` more than the depth buffer's.
        let mut count = 0;
        let woven = (calm && !holes && job.write_depth).then(|| Woven {
            at: slopes.at.map(|v| v as i32),
            x: slopes.x,
            y: slopes.y,
            ends: [zlow as i32, zhigh as i32],
            lift,
            fine,
            inks: job.rows[job.row..].as_chunks().0,
            ink: &job.rows[job.row..],
            fog: [from, to],
            fogs,
            sizes: &sizes,
            turns: &turns,
            levels: [first, last],
        });
        let mut next = top;
        while next < bottom {
            if let Some(w) = &woven {
                let rows = if cloth.is_some() { Woven::rows::<true> } else { Woven::rows::<false> };
                next = rows(w, next, bottom, &self.ends, &mut self.pixels, &mut self.depth, self.width, &mut count);
                if next == bottom {
                    break;
                }
            }
            let y = next;
            next += 1;
            let (from_x, to_x) = self.ends[y as usize];
            if from_x > to_x {
                continue;
            }
            let (x0, x1) = (edge(from_x, self.width), edge(to_x, self.width));
            if x0 >= x1 {
                continue;
            }
            let start = |k: usize| slopes.at[k] + slopes.y[k] as i64 * y as i64 + slopes.x[k] as i64 * x0 as i64;
            let z0 = start(0);
            let z1 = z0 + slopes.x[0] as i64 * (x1 - 1 - x0) as i64;
            let (mut z, mut dz) = (z0, slopes.x[0]);
            if z0.min(z1) < zlow || z0.max(z1) > zhigh {
                // Rounding on a sliver: from one end to the other within its bounds.
                z = z0.clamp(zlow, zhigh);
                dz = ((z1.clamp(zlow, zhigh) - z) / (x1 - x0) as i64) as i32;
            }
            let mut z = z as i32;
            let row = (y * self.width) as usize;
            let out = &mut self.pixels[row + x0 as usize..row + x1 as usize];
            let depth = &mut self.depth[row + x0 as usize..row + x1 as usize];
            // The depth buffer's own steps.
            let (own, down) = (z >> lift, dz >> lift);
            let mut mask = if style.cover == 255 { !0 } else { door(style.cover, y).rotate_right(x0 as u32 & 31) };
            let mut fog = if from == to { from } else { fogs[1..].partition_point(|&f| own <= f).clamp(from, to) };
            if cloth.is_none() {
                if from == to {
                    let ink = job.rows[job.row + fog];
                    count += if style.cover == 255 {
                        plain::<false>(out, depth, ink, own, down, mask, true)
                    } else {
                        plain::<true>(out, depth, ink, own, down, mask, false)
                    };
                    continue;
                }
                for (out, depth) in out.chunks_mut(PIECE as usize).zip(depth.chunks_mut(PIECE as usize)) {
                    let long = out.len() as i32;
                    settle(fogs, [from, to], &mut fog, z.wrapping_add(dz.wrapping_mul(long / 2)) >> lift);
                    let ink = job.rows[job.row + fog];
                    count += if style.cover == 255 {
                        plain::<false>(out, depth, ink, z >> lift, down, mask, true)
                    } else {
                        plain::<true>(out, depth, ink, z >> lift, down, mask, false)
                    };
                    z = z.wrapping_add(dz.wrapping_mul(long));
                    mask = mask.rotate_right(long as u32 & 31);
                }
                continue;
            }
            let mut uz = [start(1), start(2)].map(|v| v.clamp(0, LIMIT as i64) as i32);
            // u = uz / z * 2^31 / 2^fine, 16.16 of the whole texture.
            let whole = |uz: [i32; 2], z: i32| uz.map(|v| over((v as u64) << 31, z.max(1) as u32) >> fine);
            let piece = piece(dz, zlow as i32);
            let mut level = first;
            // At the beginning of the piece, if the one before it has worked it out.
            let mut known = None;
            for (out, depth) in out.chunks_mut(piece as usize).zip(depth.chunks_mut(piece as usize)) {
                let long = out.len() as i32;
                let next_z = z.wrapping_add(dz.wrapping_mul(long));
                // Whatever does not fit in 32 bits is beyond the limit as well.
                let on = |k: usize, by: i32| uz[k].saturating_add(slopes.x[k + 1].saturating_mul(by)).clamp(0, LIMIT);
                let next_uz = [on(0, long), on(1, long)];
                // What is solid settles its depth first, and where all is hidden nothing else is worked out.
                let solid = job.write_depth && !holes;
                let behind = if solid { hidden(depth, z >> lift, down) } else { 0 };
                if behind == u32::MAX >> (32 - long) {
                    (z, uz, known) = (next_z, next_uz, None);
                    continue;
                }
                if from != to {
                    settle(fogs, [from, to], &mut fog, z.wrapping_add(dz.wrapping_mul(long / 2)) >> lift);
                }
                let uv = known.unwrap_or_else(|| whole(uz, z));
                // One past the end may lie outside the polygon, where 1/z can be anything but is still above 0 for a full piece.
                let (next, step) = if next_z >= zlow as i32 && next_z <= zhigh as i32 {
                    let next = whole(next_uz, next_z);
                    (next, steps(uv, next, long))
                } else if long > 1 {
                    let last_z = z.wrapping_add(dz.wrapping_mul(long - 1));
                    let last = whole([on(0, long - 1), on(1, long - 1)], last_z);
                    (last, steps(uv, last, long - 1))
                } else {
                    (uv, [0; 2])
                };
                while level < last && z < turns[level] {
                    level += 1;
                }
                while level > first && z >= turns[level - 1] {
                    level -= 1;
                }
                let (texels, bits) = sizes[level];
                let (place, by) = packed(uv, step);
                let (at, step) = (uv.map(|v| v << bits), step.map(|v: u32| v << bits));
                let texels = (texels, bits);
                let ink = &job.rows[job.row + fog * job.wide..][..INKS];
                let own = z >> lift;
                count += match (holes, job.write_depth) {
                    (false, true) => {
                        match (WEAVES.get(bits.wrapping_sub(1) as usize), <&[u8; INKS]>::try_from(ink)) {
                            (Some(weave), Ok(ink)) => weave(out, texels.0, ink, place, by, behind),
                            (None, Ok(ink)) => sole(out, texels.0, bits, ink, place, by, behind),
                            _ => {}
                        }
                        long as u32 - behind.count_ones()
                    }
                    (true, true) => strip::<true, false>(out, depth, texels, ink, true, own, down, at, step, mask),
                    (false, false) => strip::<false, true>(out, depth, texels, ink, false, own, down, at, step, mask),
                    (true, false) => strip::<true, true>(out, depth, texels, ink, false, own, down, at, step, mask),
                };
                (z, uz, known) = (next_z, next_uz, Some(next));
                mask = mask.rotate_right(long as u32 & 31);
            }
        }
        self.count[1] += count;
    }

    fn sheet(&mut self, id: u16, sheet: Option<&Arc<Sheet>>) -> bool {
        let i = id as usize;
        if self.sheets.len() <= i {
            self.sheets.resize_with(i + 1, || None);
        }
        let right = |s: &&Arc<Sheet>| s.inks.len() <= INKS && s.texels.iter().all(|&t| (t as usize) < s.inks.len());
        self.sheets[i] = sheet.filter(right).map(|s| {
            let mut shares = vec![0u32; s.inks.len()];
            s.texels.iter().for_each(|&t| shares[t as usize] += 1);
            let all = s.texels.len().max(1) as u64;
            (s.clone(), shares.iter().map(|&n| (n as u64 * 256 / all).max(1) as u32).collect())
        });
        self.dirty = true;
        true
    }

    fn stamp(&mut self, s: &Stamp) {
        let fog = if s.fog && self.haze.is_some() { self.fog_at(s.near) } else { 0 };
        let Some(ink) = self.tint(s.sheet, s.colour, fog) else { return };
        let Some(Some((sheet, _))) = self.sheets.get(s.sheet as usize) else { return };
        let Some(f) = sheet.frames.get(s.frame as usize) else { return };
        let foot = f.foot.map(i64::from);
        // From texels to sixteenths of a pixel, and the first pixel whose middle is not before that.
        let place = |texel: i64, k: usize| (texel - foot[k]) * s.pixels[k] as i64 >> 12;
        let pixel = |sixteenths: i64| (sixteenths + 7 >> 4) as i32;
        // The texel under the middle of a pixel, 16.16.
        let under = |pixel: i32, k: usize| (pixel as i64 * 16 + 8 - s.foot[k] as i64) * s.texels[k] as i64 >> 4;
        let top = pixel(s.foot[1] as i64 + place(0, 1)).max(0);
        let bottom = pixel(s.foot[1] as i64 + place(f.high as i64, 1)).min(self.height);
        let mut count = 0;
        for y in top..bottom {
            let row = ((under(y, 1) >> 16) + foot[1]).clamp(0, f.high as i64 - 1) as usize;
            let below = (y * 16 + 8 - s.foot[1]).max(0) as i64;
            let near = (s.near as i64 + (s.fall as i64 * below >> 4)).min((1 << 30) - 1) as i32;
            let start = (y * self.width) as usize;
            let bounds = &sheet.rows[f.rows as usize + row..][..2];
            for run in &sheet.runs[bounds[0] as usize..bounds[1] as usize] {
                let (from, to) = (run.from as i64, run.to as i64);
                let (x0, x1) = if s.over {
                    (s.foot[0] as i64 - place(to, 0), s.foot[0] as i64 - place(from, 0))
                } else {
                    (s.foot[0] as i64 + place(from, 0), s.foot[0] as i64 + place(to, 0))
                };
                let (x0, mut x1) = (pixel(x0).max(0), pixel(x1).min(self.width));
                if x0 >= x1 {
                    continue;
                }
                // Within the run, whatever the rounding says.
                let last = (to - from << 16) - 1;
                let (mut at, step) = if s.over { (-under(x0, 0) - 1, -(s.texels[0] as i64)) } else { (under(x0, 0), s.texels[0] as i64) };
                at = (at + (foot[0] - from << 16)).clamp(0, last);
                while x1 > x0 + 1 && !(0..=last).contains(&(at + step * (x1 - 1 - x0) as i64)) {
                    x1 -= 1;
                }
                let texels = &sheet.texels[run.at as usize..][..(to - from) as usize];
                let out = &mut self.pixels[start + x0 as usize..start + x1 as usize];
                let depth = &mut self.depth[start + x0 as usize..start + x1 as usize];
                for (out, depth) in out.chunks_mut(32).zip(depth.chunks_mut(32)) {
                    let long = out.len() as u32;
                    let behind = hidden(depth, near, 0);
                    if behind != u32::MAX >> (32 - long) {
                        copy(out, texels, &ink, at as u32, step as u32, behind);
                        count += long - behind.count_ones();
                    }
                    at += step * long as i64;
                }
            }
        }
        self.count[1] += count;
    }

    fn flat(&mut self, id: u16, x: i32, y: i32, pixels: Option<&[u16]>) {
        if let Some(p) = pixels {
            self.tiles.insert(id, Tile::new(p, &mut self.palette));
        }
        self.spread();
        let (width, height) = self.screen;
        let to = if self.dots == [1; 2] { &mut self.pixels } else { &mut self.wide };
        let Some(tile) = self.tiles.get(&id) else { return };
        for run in &tile.runs {
            let row = y + run.y as i32;
            let (first, last) = ((x + run.from as i32).max(0), (x + run.to as i32).min(width));
            if row < 0 || row >= height || first >= last {
                continue;
            }
            let at = (row * width) as usize;
            let out = &mut to[at + first as usize..at + last as usize];
            let Some(ink) = run.through else {
                let own = run.y as usize * 64 + (first - x) as usize;
                out.copy_from_slice(&tile.known[own..own + out.len()]);
                continue;
            };
            let table = self.through.entry(ink).or_insert_with(|| Box::new([0; 256]));
            for o in out {
                let made = &mut table[*o as usize];
                if *made == 0 {
                    let mixed = mix(self.palette.colours[*o as usize], of_4444(ink), (ink & 15) as u32 * 256 / 15);
                    *made = self.palette.nearest(mixed) as u16 | 256;
                }
                *o = *made as u8;
            }
        }
    }

    fn end(&mut self) {
        self.spread();
    }

    fn read(&mut self) -> Option<Vec<u16>> {
        self.spread();
        let colours = self.palette.colours.map(|[r, g, b]| (r as u16 >> 3) << 11 | (g as u16 >> 2) << 5 | b as u16 >> 3);
        Some(self.shown().iter().map(|&p| colours[p as usize]).collect())
    }
    fn told(&self) -> Vec<(&'static str, u32)> {
        vec![("pixels", self.count[1]), ("palettes", self.palettes)]
    }
}
