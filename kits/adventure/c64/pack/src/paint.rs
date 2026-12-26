//! Any picture as one of 160 x 144 dots within the limits of a cell: what `c64-pack paint` does.

use crate::{
    choose::{CALM, Scheme, Settings, Sheet, between, calm},
    hand::Grid,
    look::{BAYER, COLOURS, Cell, Costs, HIGH, Inks, Lab, best, smaller},
};
use adv_view::pixels::Pic;
use serde::Serialize;

pub struct Options {
    /// Dots of the C64 across: 160, or half the width of a wide room.
    pub wide: usize,
    pub settings: Settings,
    /// The finished base of the room: only what differs from it is taken, and its ground colour.
    pub base: Option<Grid>,
    /// Only there it may differ: left, top, width and height in dots of the PC (the room is 180 high).
    pub only: Option<[f32; 4]>,
}

/// What became of a picture.
#[derive(Debug, Serialize)]
pub struct Painted {
    pub wide: usize,
    pub high: usize,
    pub ground: u8,
    /// What it is painted in. In a list of the sixteen colours each dot has the one that most of it has, else colours were chosen for it.
    pub inks: Inks,
    /// Width by height of what was given.
    pub shape: f32,
    /// Cells that have more colours than they may: column, row, the colours. They were made to fit.
    pub squeezed: Vec<Squeezed>,
    /// Of 100 dots, how many got another colour for it.
    pub changed: f32,
    /// Cells that are not as in the base.
    pub other_than_base: usize,
    /// Cells that are others than in the base where they may not be: they were left as they are there.
    pub outside: usize,
    pub warnings: Vec<String>,
    #[serde(skip)]
    pub dots: Vec<u8>,
}
#[derive(Clone, Debug, Serialize, PartialEq)]
pub struct Squeezed {
    pub column: usize,
    pub row: usize,
    pub colours: Vec<u8>,
    /// Dots that got another colour.
    pub dots: usize,
}

const NAMES: [&str; 16] = [
    "black",
    "white",
    "red",
    "cyan",
    "purple",
    "green",
    "blue",
    "yellow",
    "orange",
    "brown",
    "light red",
    "dark grey",
    "grey",
    "light green",
    "light blue",
    "light grey",
];
pub fn name(colour: u8) -> &'static str {
    NAMES[colour as usize & 15]
}

/// For each dot what each of the sixteen costs there.
fn votes(pic: &Pic, inks: &Inks, wide: usize) -> Vec<Costs> {
    let off = between().map(|r| r.map(f32::sqrt));
    let is: Vec<u8> = {
        let mut known = std::collections::HashMap::new();
        pic.dots.iter().map(|d| *known.entry(*d).or_insert_with(|| inks.nr([d[0], d[1], d[2]]).0)).collect()
    };
    let (w, h) = (pic.w as f32 / wide as f32, pic.h as f32 / HIGH as f32);
    let mut out = Vec::with_capacity(wide * HIGH);
    for (y, x) in (0..HIGH).flat_map(|y| (0..wide).map(move |x| (y, x))) {
        let (l, r, t, b) = (x as f32 * w, (x + 1) as f32 * w, y as f32 * h, (y + 1) as f32 * h);
        let mut share = [0.0f32; 16];
        for sy in t as i32..(b.ceil() as i32).min(pic.h) {
            for sx in (l as i32..(r.ceil() as i32).min(pic.w)).filter(|sx| pic.at(*sx, sy)[3] > 127) {
                let part = (r.min(sx as f32 + 1.0) - l.max(sx as f32)).max(0.0) * (b.min(sy as f32 + 1.0) - t.max(sy as f32)).max(0.0);
                share[is[(sy * pic.w + sx) as usize] as usize] += part / (w * h);
            }
        }
        out.push(std::array::from_fn(|c| (0..16).map(|k| share[k] * off[k][c]).sum()));
    }
    out
}

/// Dots of the C64 of which less than half is painted.
fn holes(pic: &Pic, wide: usize) -> Vec<bool> {
    if pic.dots.iter().all(|d| d[3] > 127) {
        return vec![false; wide * HIGH];
    }
    let seen = smaller(pic, 0.0, 0.0, pic.w as f32 / wide as f32, pic.h as f32 / HIGH as f32, wide, HIGH);
    seen.iter().map(|d| d.1 < 0.5).collect()
}

fn cheapest(c: &Costs) -> u8 {
    (0..16u8).min_by(|a, b| c[*a as usize].total_cmp(&c[*b as usize])).unwrap_or(0)
}

/// The ground colour with which the fewest cells of a finished picture break the rule.
pub fn ground_of(grid: &Grid) -> u8 {
    ground_for(&[grid])
}
fn ground_for(all: &[&Grid]) -> u8 {
    let bad = |p: &Grid, g: u8| (0..p.wide.div_ceil(4) * 18).filter(|c| colours(p.wide, *c, &|i| p.dots[i], g).len() > 3).count();
    let breaks = |g: u8| all.iter().map(|p| bad(p, g)).sum::<usize>();
    let has = |g: u8| all.iter().flat_map(|p| &p.dots).filter(|d| **d == Some(g)).count();
    (0..16u8).min_by_key(|g| (breaks(*g), usize::MAX - has(*g))).unwrap_or(0)
}
fn places(wide: usize, cell: usize) -> impl Iterator<Item = Option<usize>> {
    let across = wide.div_ceil(4);
    let (x0, y0) = (cell % across * 4, cell / across * 8);
    (0..32).map(move |i| (x0 + i % 4 < wide).then_some((y0 + i / 4) * wide + x0 + i % 4))
}
/// The colours of a cell beside the ground colour.
fn colours(wide: usize, cell: usize, at: &dyn Fn(usize) -> Option<u8>, ground: u8) -> Vec<u8> {
    let mut all: Vec<u8> = places(wide, cell).flatten().filter_map(at).filter(|c| *c != ground).collect();
    all.sort_unstable();
    all.dedup();
    all
}

pub fn paint(pic: &Pic, to: &Options) -> Painted {
    let wide = to.wide;
    let inks = Inks::of(pic);
    let holes = holes(pic, wide);
    let mut costs: Vec<Costs> = match inks.list {
        Some(_) => votes(pic, &inks, wide),
        None => {
            let seen = smaller(pic, 0.0, 0.0, pic.w as f32 / wide as f32, pic.h as f32 / HIGH as f32, wide, HIGH);
            let scheme = Scheme::new(
                &[Sheet { wide, dots: seen.iter().zip(&holes).map(|(d, h)| (!h).then_some(d.0)).collect() }],
                to.settings,
                false,
            );
            let one = |(i, d): (usize, &(Lab, f32))| scheme.costs(d.0, (BAYER[i / wide % 4][i % wide % 4] + 0.5) / 16.0 - 0.5);
            let mut all: Vec<Option<Costs>> = seen.iter().enumerate().map(|d| Some(one(d))).collect();
            calm(&mut all, wide, CALM * (1.0 - to.settings.dots), &|_| false);
            all.into_iter().flatten().collect()
        }
    };
    // Through a hole the base is seen.
    for (i, cost) in costs.iter_mut().enumerate().filter(|c| holes[c.0]) {
        let under = to.base.as_ref().and_then(|b| b.dots[i]).unwrap_or(0);
        *cost = std::array::from_fn(|c| if c == under as usize { 0.0 } else { 1.0 });
    }
    let count = wide.div_ceil(4) * 18;
    let cells: Vec<Vec<Costs>> = (0..count).map(|c| places(wide, c).map(|i| i.map_or([0.0; 16], |i| costs[i])).collect()).collect();
    let sum = |g: u8| cells.iter().map(|c| best(c, g).0).sum::<f32>();
    let ground = match &to.base {
        Some(b) => ground_of(b),
        None => (0..16).map(|g| (sum(g), g)).min_by(|a, b| a.0.total_cmp(&b.0)).unwrap_or_default().1,
    };
    let want: Vec<u8> = costs.iter().map(cheapest).collect();
    let mut dots = want.clone();
    let mut out = Painted {
        wide,
        high: HIGH,
        ground,
        warnings: inks.told().into_iter().collect(),
        inks,
        shape: pic.w as f32 / pic.h.max(1) as f32,
        squeezed: vec![],
        changed: 0.0,
        other_than_base: 0,
        outside: 0,
        dots: vec![],
    };
    if to.base.is_none() && holes.contains(&true) {
        out.warnings.push("the picture has holes; a base can have none, so they are black".into());
    }
    let mut lost = 0;
    let across = wide.div_ceil(4);
    // Dots of each cell that are others than in the base, where they may be.
    let inside = |c: usize| {
        to.only.is_none_or(|[x, y, w, h]| {
            let (l, t) = ((c % across) as f32 * 8.0, (c / across) as f32 * 10.0);
            l < x + w && x < l + 8.0 && t < y + h && y < t + 10.0
        })
    };
    let differ = |c: usize| to.base.as_ref().map_or(0, |b| places(wide, c).flatten().filter(|i| b.dots[*i] != Some(want[*i])).count());
    let mut differ: Vec<usize> = (0..count).map(differ).collect();
    for c in (0..count).filter(|c| !inside(*c)) {
        out.outside += usize::from(differ[c] >= 4);
        differ[c] = 0;
    }
    for (c, cell) in cells.iter().enumerate() {
        let (column, row) = (c % across, c / across);
        if let Some(base) = &to.base {
            // A few dots are a trembling hand and not another state, unless they are the rim of one.
            let near = |o: usize| (o % across).abs_diff(column) < 2 && (o / across).abs_diff(row) < 2;
            if differ[c] == 0 || (differ[c] < 4 && !(0..count).any(|o| differ[o] >= 4 && near(o))) {
                places(wide, c).flatten().for_each(|i| dots[i] = base.dots[i].unwrap_or(ground));
                continue;
            }
            out.other_than_base += 1;
        }
        let has = colours(wide, c, &|i| Some(want[i]), ground);
        let fits = Cell::new(cell, ground).colours(ground);
        let mut other = 0;
        for (i, at) in places(wide, c).enumerate() {
            let Some(at) = at else { continue };
            other += usize::from(fits[i] != want[at]);
            dots[at] = fits[i];
        }
        lost += other;
        if has.len() > 3 {
            out.squeezed.push(Squeezed { column, row, colours: has, dots: other });
        }
    }
    out.changed = 100.0 * lost as f32 / dots.len() as f32;
    out.dots = dots;
    // The picture of a C64 is 160 x 144 dots; on the screen each is twice as wide. Painters give one, the other or the PC's shape.
    let scale = wide as f32 / 160.0;
    if ![10.0 / 9.0, 16.0 / 9.0, 20.0 / 9.0].iter().any(|s| (out.shape / (s * scale) - 1.0).abs() < 0.12) {
        out.warnings.push(format!(
            "the picture is {:.2} times as wide as high; it was stretched to fill the room (10:9, 16:9 and 20:9 look best)",
            out.shape
        ));
    }
    if out.squeezed.len() * 5 > count {
        out.warnings.push(format!(
            "{} of {count} cells had more than four colours and lost some: use larger areas and fewer colours",
            out.squeezed.len()
        ));
    }
    out
}

/// What is wrong with a picture that was drawn for the C64, dot for dot: docs/work/C64-ART-SPEC.md. Gives its ground colour, the faults,
/// and the cells with too many colours. `base`: this one is a state of a room, and where it has holes the base is seen; both have one ground
/// colour.
pub fn check(pic: &Pic, wide: usize, base: Option<&Grid>) -> (u8, Vec<String>, Vec<Squeezed>) {
    if (pic.w as usize, pic.h as usize) != (wide, HIGH) {
        return (0, vec![format!("it has {} x {} dots, it must have {wide} x {HIGH}", pic.w, pic.h)], vec![]);
    }
    let (mut grid, inks) = crate::hand::grid(pic);
    let mut faults: Vec<String> = inks.told().into_iter().collect();
    if pic.dots.iter().any(|d| !matches!(d[3], 0 | 255)) {
        faults.push("some dots are half transparent".into());
    }
    if let Some(base) = base.filter(|b| b.dots.len() == grid.dots.len()) {
        grid.dots.iter_mut().zip(&base.dots).for_each(|(d, b)| *d = d.or(*b));
    }
    if grid.dots.iter().any(Option::is_none) {
        faults.push("it has holes, and only a state of a room can have them, with its base.png beside it".into());
    }
    let ground = ground_for(&base.into_iter().chain([&grid]).collect::<Vec<_>>());
    let across = wide.div_ceil(4);
    let broken = (0..across * 18).map(|c| Squeezed {
        column: c % across,
        row: c / across,
        colours: colours(wide, c, &|i| grid.dots[i], ground),
        dots: 0,
    });
    let broken: Vec<Squeezed> = broken.filter(|s| s.colours.len() > 3).collect();
    if !broken.is_empty() {
        faults.push(format!("{} cells have more than three colours beside the ground colour, {}", broken.len(), name(ground)));
    }
    (ground, faults, broken)
}

/// Only what is other than in the base, and holes elsewhere: a picture of a state for `c64/`.
pub fn over(dots: &[u8], base: &Grid) -> Pic {
    let mut pic = picture(dots, base.wide);
    pic.dots.iter_mut().zip(dots.iter().zip(&base.dots)).filter(|(_, (d, b))| Some(**d) == **b).for_each(|(p, _)| *p = [0; 4]);
    pic
}
/// The dots as a picture that `c64/` takes: the sixteen colours as they are in [`COLOURS`].
pub fn picture(dots: &[u8], wide: usize) -> Pic {
    let mut pic = Pic::new(wide as i32, (dots.len() / wide.max(1)) as i32);
    pic.dots.iter_mut().zip(dots).for_each(|(d, c)| *d = adv_view::pixels::ink(COLOURS[*c as usize & 15]));
    pic
}
