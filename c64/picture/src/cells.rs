//! A picture as the cells of the chip: a bitmap in multicolour, where 4 x 8 dots share the ground colour of the whole and three more.

use crate::{
    choose::{CALM, Scheme, Sheet, between, calm},
    colours::{BAYER, COLOURS, Costs, Inks, Lab, palette, smaller},
};
use retro_pixels::Pic;

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Dot {
    /// A colour of the PC.
    Seen(Lab),
    /// One of the sixteen, drawn for the C64.
    Is(u8),
}

/// Cells of a screen, and its dots in one row. How high a picture is is the game's own business: 200 lines are the whole screen.
pub const COLUMNS: usize = 40;
pub const SCREEN: usize = COLUMNS * 4;

/// How many cells cover so many dots across and down.
pub fn cells(wide: usize, high: usize) -> usize {
    wide.div_ceil(4) * high.div_ceil(8)
}
/// Where the 32 dots of a cell lie in a picture as wide as this; `None` beyond its right edge.
pub fn places(wide: usize, cell: usize) -> impl Iterator<Item = Option<usize>> {
    let across = wide.div_ceil(4);
    let (x0, y0) = (cell % across * 4, cell / across * 8);
    (0..32).map(move |i| (x0 + i % 4 < wide).then_some((y0 + i / 4) * wide + x0 + i % 4))
}

/// A picture in the sixteen colours; `None`: what lies under it is seen.
#[derive(Clone, Debug)]
pub struct Grid {
    pub wide: usize,
    pub dots: Vec<Option<u8>>,
}
/// Reads one picture dot for dot, and says what colours it has.
pub fn grid(pic: &Pic) -> (Grid, Inks) {
    let inks = Inks::of(pic);
    let mut seen: std::collections::HashMap<[u8; 3], u8> = Default::default();
    let dots = pic.dots.iter().map(|d| (d[3] > 127).then(|| *seen.entry([d[0], d[1], d[2]]).or_insert_with_key(|rgb| inks.nr(*rgb).0)));
    (Grid { wide: pic.w as usize, dots: dots.collect() }, inks)
}
/// Dots of the sixteen colours as a picture of a PC, in the colours of [`COLOURS`].
pub fn picture(dots: &[u8], wide: usize) -> Pic {
    let mut pic = Pic::new(wide as i32, (dots.len() / wide.max(1)) as i32);
    pic.dots.iter_mut().zip(dots).for_each(|(d, c)| *d = retro_pixels::ink(COLOURS[*c as usize & 15]));
    pic
}

/// A picture on the way to its cells: rows of `wide` dots, some still in colours of the PC, some drawn for the C64 already.
#[derive(Clone)]
pub struct View {
    pub wide: usize,
    pub dots: Vec<Dot>,
}
/// What each of the sixteen costs for each dot of a picture: from this come the ground colour and the cells.
pub struct Priced {
    pub wide: usize,
    pub costs: Vec<Costs>,
}

impl View {
    /// The whole of `pic`, whatever its size, in so many dots.
    pub fn new(pic: &Pic, wide: usize, high: usize) -> View {
        let (w, h) = (pic.w as f32 / wide as f32, pic.h as f32 / high as f32);
        View { wide, dots: smaller(pic, 0.0, 0.0, w, h, wide, high).into_iter().map(|c| Dot::Seen(c.0)).collect() }
    }
    /// How many cells it has.
    pub fn cells(&self) -> usize {
        cells(self.wide, self.dots.len() / self.wide)
    }
    /// Its dots as colours that can be compared.
    pub fn labs(&self) -> Vec<Lab> {
        let all = palette();
        self.dots
            .iter()
            .map(|d| match d {
                Dot::Seen(l) => *l,
                Dot::Is(c) => all[*c as usize & 15],
            })
            .collect()
    }
    /// For finding the colours of pictures that belong together. What is drawn by hand already has its colours.
    pub fn sheet(&self) -> Sheet {
        let of = |d: &Dot| match d {
            Dot::Seen(l) => Some(*l),
            Dot::Is(_) => None,
        };
        Sheet { wide: self.wide, dots: self.dots.iter().map(of).collect() }
    }
    /// The cells in which two pictures differ.
    pub fn differs(&self, other: &View) -> Vec<usize> {
        (0..self.cells()).filter(|c| places(self.wide, *c).flatten().any(|i| !same(&self.dots[i], &other.dots[i]))).collect()
    }
    /// What each of the sixteen costs for each dot.
    pub fn costs(&self, scheme: &Scheme) -> Priced {
        let (exact, wide) = (between(), self.wide);
        let one = |(i, d): (usize, &Dot)| match d {
            Dot::Seen(l) => Some(scheme.costs(*l, (BAYER[i / wide % 4][i % wide % 4] + 0.5) / 16.0 - 0.5)),
            Dot::Is(c) => Some(exact[*c as usize]),
        };
        let mut out: Vec<Option<Costs>> = self.dots.iter().enumerate().map(one).collect();
        calm(&mut out, wide, CALM * (1.0 - scheme.mix), &|i| matches!(self.dots[i], Dot::Is(_)));
        Priced { wide, costs: out.into_iter().flatten().collect() }
    }
    /// The colours drawn by hand in a cell, if they are more than it can have beside the ground colour.
    pub fn broken(&self, cell: usize, ground: u8) -> Option<Vec<u8>> {
        let mut all: Vec<u8> = places(self.wide, cell)
            .flatten()
            .filter_map(|i| match self.dots[i] {
                Dot::Is(c) if c != ground => Some(c),
                _ => None,
            })
            .collect();
        all.sort_unstable();
        all.dedup();
        (all.len() > 3).then_some(all)
    }
}
impl Priced {
    fn count(&self) -> usize {
        cells(self.wide, self.costs.len() / self.wide)
    }
    fn part(&self, cell: usize) -> Vec<Costs> {
        places(self.wide, cell).map(|i| i.map_or([0.0; 16], |i| self.costs[i])).collect()
    }
    /// The ground colour with which the whole comes out best; first of all, with which the fewest cells of `drawn` break.
    pub fn ground(&self, drawn: &[&View]) -> u8 {
        let cells: Vec<Vec<Costs>> = (0..self.count()).map(|c| self.part(c)).collect();
        let sum = |g: u8| cells.iter().map(|c| best(c, g).0).sum::<f32>();
        let broken = |g: u8| drawn.iter().map(|v| (0..self.count()).filter(|c| v.broken(*c, g).is_some()).count()).sum::<usize>();
        (0..16).map(|g| (broken(g), sum(g), g)).min_by(|a, b| a.0.cmp(&b.0).then(a.1.total_cmp(&b.1))).unwrap_or_default().2
    }
    pub fn cell(&self, cell: usize, ground: u8) -> Cell {
        Cell::new(&self.part(cell), ground)
    }
}
fn same(a: &Dot, b: &Dot) -> bool {
    match (a, b) {
        (Dot::Seen(a), Dot::Seen(b)) => (0..3).all(|i| (a[i] - b[i]).abs() <= 0.004),
        _ => a == b,
    }
}

impl Cell {
    pub fn new(c: &[Costs], ground: u8) -> Cell {
        let set = best(c, ground).1;
        let mut four = [ground, set[0], set[1], set[2]];
        // Colours that no dot has are left out, so that the same dots give the same bytes.
        let pick = |c: &Costs, four: &[u8; 4]| (0..4).min_by(|a, b| c[four[*a] as usize].total_cmp(&c[four[*b] as usize])).unwrap_or(0);
        let used: Vec<usize> = c.iter().map(|c| pick(c, &four)).collect();
        (1..4).filter(|i| !used.contains(i)).for_each(|i| four[i] = ground);
        let mut dots = [0; 8];
        c.iter().enumerate().for_each(|(i, c)| dots[i / 4] |= (pick(c, &four) as u8) << (6 - 2 * (i % 4)));
        Cell { dots, two: four[1] << 4 | four[2], third: four[3] }
    }
    /// The 32 colours that are seen.
    pub fn colours(&self, ground: u8) -> [u8; 32] {
        let four = [ground, self.two >> 4, self.two & 15, self.third & 15];
        std::array::from_fn(|i| four[(self.dots[i / 4] >> (6 - 2 * (i % 4)) & 3) as usize])
    }
}

/// As the chip wants it: 01 is the high half of `two`, 10 the low one, 11 is `third`.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Cell {
    pub dots: [u8; 8],
    pub two: u8,
    pub third: u8,
}

/// Which three colours beside the ground colour suit a cell best.
pub fn best(cell: &[Costs], ground: u8) -> (f32, [u8; 3]) {
    let mut out = (f32::MAX, [0; 3]);
    let others: Vec<u8> = (0..16).filter(|c| *c != ground).collect();
    let mut base = [0.0f32; 32];
    cell.iter().zip(&mut base).for_each(|(c, b)| *b = c[ground as usize]);
    let with = |from: &[f32; 32], c: u8| {
        let mut to = *from;
        cell.iter().zip(&mut to).for_each(|(k, t)| *t = t.min(k[c as usize]));
        to
    };
    for (i, a) in others.iter().enumerate() {
        let one = with(&base, *a);
        for (j, b) in others.iter().enumerate().skip(i + 1) {
            let two = with(&one, *b);
            for c in &others[j + 1..] {
                let sum: f32 = cell.iter().zip(&two).map(|(k, t)| t.min(k[*c as usize])).sum();
                if sum < out.0 {
                    out = (sum, [*a, *b, *c]);
                }
            }
        }
    }
    out
}

