//! A room wider than the screen that the C64 scrolls, dot by dot, with a far layer that lags behind.
//!
//! Of the picture two screens lie in memory, for even and for odd columns. Everything here is done beforehand: for each column of the
//! room, programs for the 6502 that change one of these screens from two columns before or behind to this one, and others that lay the far
//! layer over it. They write only what differs, and each is tried out here on what it may find. `scroll.s` and `columns.c` beside this
//! show it on the machine.
//!
//! What changes in a room belongs to a thing that is in some state. Here both have names; the game gives their numbers ([`Numbers`]) when
//! all is put into the cartridge, and answers for them there (`SCROLL_IS` in columns.c).

#![forbid(unsafe_code)]

use retro_c64_cart::{BANK, Banks, Place, WINDOW};
use retro_c64_picture::{
    cells::{Cell, Grid},
    choose::between,
};
use std::collections::{BTreeMap, BTreeSet};

type Name = String;
type Res<T> = Result<T, Box<dyn std::error::Error>>;
/// The things and the state that each is in now; one that is not there is not in the list.
pub type States = [(String, String)];

/// Rows of the room, and its height in dots. What is below is the game's: a panel.
pub const ROWS: usize = 18;
pub const HIGH: usize = ROWS * 8;
/// In place of the number of a thing: always so.
pub const ANY: u8 = 255;
/// In place of the number of a state: any in which the thing is there at all.
pub const SEEN: u8 = 254;
/// A state that no thing has.
const NEVER: u8 = 253;

/// What the game calls things and states. The numbers of things of the far layer are below 64.
pub struct Numbers<'a> {
    pub thing: &'a dyn Fn(&str) -> Res<u8>,
    pub state: &'a dyn Fn(&str) -> Res<u8>,
}

#[derive(Default)]
struct Bytes(Vec<u8>);
impl Bytes {
    fn b(&mut self, n: u8) -> &mut Self {
        self.0.push(n);
        self
    }
    fn w(&mut self, n: u16) -> &mut Self {
        self.0.extend(n.to_le_bytes());
        self
    }
    fn all(&mut self, more: &[u8]) -> &mut Self {
        self.0.extend(more);
        self
    }
}

/// Cells of a row that the chip reads.
const SEE: usize = 40;
/// Two places of the far layer for each column: it moves by a dot when the room has moved by two.
const PHASES: usize = 2;
/// The other screen is made in so many parts, so that the picture's own work fits between them.
const PARTS: usize = 7;
/// Room for what one column needs in the table that the player reads.
const RECORD: usize = 64;
/// Cells of the rectangle in which things change. The player has room for so many.
pub const PATCH: usize = 96;
/// Different pictures of the far layer.
pub const VARIANTS: usize = 4;
/// In a cell where at most so many of the 8 bytes change they are written one by one, which is faster than copying all, but longer.
const SINGLE: usize = 6;

/// A picture that is seen only while a thing has this state.
pub struct Thing {
    pub of: Option<Name>,
    pub state: Option<Name>,
    pub ticks: u8,
    /// It lies on the far layer.
    pub far: bool,
    pub frames: Vec<Grid>,
}

/// Dots and colours of a rectangle of cells.
type Cells = Vec<Cell>;
type Dots = Vec<[u8; 8]>;

/// One picture of the far layer, seen from everywhere.
struct Variant {
    /// Which things of the far layer must be in which states; `None`: any other.
    on: Vec<(Name, Option<Name>)>,
    /// For each column: the cells' colours, and their dots for both places of the far layer.
    columns: Vec<Column>,
}
#[derive(Clone)]
struct Column {
    colours: Vec<(u8, u8)>,
    dots: [Dots; PHASES],
    broken: BTreeMap<usize, Vec<u8>>,
}
struct Part {
    of: Option<Name>,
    state: Option<Name>,
    ticks: u8,
    /// Cells of the patch.
    frames: Vec<Vec<(usize, Cell)>>,
    broken: BTreeMap<usize, Vec<u8>>,
}
#[derive(Clone, Copy, Default, PartialEq)]
struct Patch {
    row: usize,
    col: usize,
    high: usize,
    wide: usize,
}
impl Patch {
    /// The number in the patch of a cell of the room.
    fn nr(&self, row: usize, col: usize) -> Option<usize> {
        let inside = (self.row..self.row + self.high).contains(&row) && (self.col..self.col + self.wide).contains(&col);
        inside.then(|| (row - self.row) * self.wide + col - self.col)
    }
}

pub struct Scroll {
    pub ground: u8,
    /// Cells of a row of the room.
    wide: usize,
    variants: Vec<Variant>,
    patch: Patch,
    under: Cells,
    parts: Vec<Part>,
    /// Things of the far layer.
    pub far: BTreeSet<Name>,
    pub warnings: Vec<String>,
}

/// So many columns of the room can be the first that is seen.
fn columns(wide: usize) -> usize {
    wide - SEE + 1
}

/// Which dots of the drawn room lie before the far layer: those that differ from it and hang together with the ground at the bottom. An
/// island in the sky belongs to the far layer, which has its own picture of it. The far layer's commonest colour, the sky, is a hole too.
pub fn near(base: &Grid, far: &Grid) -> Vec<Option<u8>> {
    let w = base.wide;
    let mut count = [0usize; 16];
    far.dots.iter().flatten().for_each(|c| count[*c as usize & 15] += 1);
    let sky = (0..16u8).max_by_key(|c| count[*c as usize]);
    let mut mine = vec![false; w * HIGH];
    let mut todo: Vec<usize> = (w * (HIGH - 1)..w * HIGH).collect();
    todo.iter().for_each(|i| mine[*i] = true);
    while let Some(i) = todo.pop() {
        let (x, y) = ((i % w) as i32, (i / w) as i32);
        for (dx, dy) in (-1..=1).flat_map(|x| (-1..=1).map(move |y| (x, y))) {
            let (nx, ny) = (x + dx, y + dy);
            if nx < 0 || ny < 0 || nx >= w as i32 || ny >= HIGH as i32 {
                continue;
            }
            let n = ny as usize * w + nx as usize;
            if !mine[n] && base.dots[n] != far.dots[n] && (base.dots[n] != sky || far.dots[n].is_none()) {
                mine[n] = true;
                todo.push(n);
            }
        }
    }
    base.dots.iter().zip(&far.dots).zip(mine).map(|((b, f), m)| if m || f.is_none() { *b } else { None }).collect()
}

/// Where each colour goes if a cell has it: common ones always to the same place, so that neighbours have the same bytes.
struct Places {
    ground: u8,
    place: [usize; 16],
    /// What a place holds that a cell does not need.
    usual: [u8; 3],
}
impl Places {
    fn new(cells: &[BTreeMap<u8, usize>], ground: u8) -> Places {
        let mut count = [0usize; 16];
        cells.iter().flat_map(|c| c.keys()).for_each(|c| count[*c as usize & 15] += 1);
        let mut by: Vec<u8> = (0..16).filter(|c| *c != ground).collect();
        by.sort_by_key(|c| std::cmp::Reverse(count[*c as usize]));
        // The commonest into the colour RAM, which exists once and has the least time.
        let mut place = [0; 16];
        by.iter().enumerate().for_each(|(i, c)| place[*c as usize] = [2, 0, 1][i % 3]);
        let usual = std::array::from_fn(|p| *by.iter().find(|c| place[**c as usize] == p).unwrap_or(&0));
        Places { ground, place, usual }
    }
    /// The three colours of a cell; `fixed` have their place already.
    fn three(&self, colours: &[u8], fixed: [Option<u8>; 3]) -> [u8; 3] {
        let mut out = fixed;
        let missing = |out: &[Option<u8>; 3]| -> Vec<u8> {
            colours.iter().copied().filter(|c| *c != self.ground && !out.contains(&Some(*c))).collect()
        };
        for c in missing(&out) {
            let p = self.place[c as usize & 15];
            if out[p].is_none() {
                out[p] = Some(c);
            }
        }
        for c in missing(&out) {
            if let Some(free) = out.iter_mut().find(|o| o.is_none()) {
                *free = Some(c);
            }
        }
        std::array::from_fn(|i| out[i].unwrap_or(self.usual[i]))
    }
}

/// The dots of a cell with these colours; one that is missing becomes the nearest.
fn dots_of(colours: &[u8; 32], ground: u8, three: [u8; 3], like: &[[f32; 16]; 16]) -> [u8; 8] {
    let four = [ground, three[0], three[1], three[2]];
    let mut out = [0; 8];
    for (i, c) in colours.iter().enumerate() {
        let near = |p: &usize| like[*c as usize & 15][four[*p] as usize & 15];
        let nr = (0..4).find(|p| four[*p] == *c).or_else(|| (0..4).min_by(|a, b| near(a).total_cmp(&near(b)))).unwrap_or(0);
        out[i / 4] |= (nr as u8) << (6 - 2 * (i % 4));
    }
    out
}
fn count(colours: &[u8]) -> BTreeMap<u8, usize> {
    let mut out = BTreeMap::new();
    colours.iter().for_each(|c| *out.entry(*c).or_insert(0) += 1);
    out
}
/// The three commonest beside the ground.
fn most(all: &BTreeMap<u8, usize>, ground: u8) -> Vec<u8> {
    let mut by: Vec<(u8, usize)> = all.iter().map(|(c, n)| (*c, *n)).filter(|c| c.0 != ground).collect();
    by.sort_by_key(|c| std::cmp::Reverse(c.1));
    by.into_iter().take(3).map(|c| c.0).collect()
}

/// A room as it is seen, before it has bytes.
struct Look<'a> {
    wide: usize,
    near: Vec<Option<u8>>,
    far: Option<&'a Grid>,
}
impl Look<'_> {
    /// A cell of the room, the far layer moved by `n - 1` dots to the right.
    fn cell(&self, over: &[&Grid], far_over: &[&Grid], row: usize, col: usize, n: usize) -> [u8; 32] {
        std::array::from_fn(|i| {
            let (x, y) = (col * 4 + i % 4, row * 8 + i / 4);
            let on = |g: &Grid, x: usize| g.dots[y * g.wide + x.min(g.wide - 1)];
            let from = (x + 1).saturating_sub(n);
            (over.iter().rev().find_map(|g| on(g, x)))
                .or(self.near[y * self.wide * 4 + x])
                .or_else(|| far_over.iter().rev().find_map(|g| on(g, from)))
                .or_else(|| self.far.and_then(|f| on(f, from)))
                .unwrap_or(0)
        })
    }
}

impl Scroll {
    pub fn new(base: &Grid, far: Option<&Grid>, things: &[Thing], far_names: BTreeSet<Name>) -> Res<Scroll> {
        let wide = base.wide / 4;
        let columns = columns(wide);
        let near = match far {
            Some(f) => near(base, f),
            None => base.dots.clone(),
        };
        let look = Look { wide, near, far };
        let mut warnings = vec![];

        // The pictures of the far layer.
        let mut whole: Vec<Vec<(Name, Option<Name>)>> = vec![vec![]];
        let owners: BTreeSet<&Name> = things.iter().filter(|t| t.far).filter_map(|t| t.of.as_ref()).collect();
        for of in &owners {
            let mut can: Vec<Option<Name>> = vec![];
            for t in things.iter().filter(|t| t.far && t.of.as_ref() == Some(*of)) {
                let one = Some(t.state.clone().unwrap_or_default());
                if !can.contains(&one) {
                    can.push(one);
                }
            }
            // Any state comes behind the special ones.
            can.sort_by_key(|c| c.as_ref().is_some_and(String::is_empty));
            can.push(None);
            whole = whole.iter().flat_map(|w| can.iter().map(|c| [w.clone(), vec![((*of).clone(), c.clone())]].concat())).collect();
        }
        if whole.len() > VARIANTS || owners.len() > 3 {
            return Err(format!("its far layer has {} pictures by the states of its things, {VARIANTS} are the most", whole.len()).into());
        }
        let far_things = |on: &[(Name, Option<Name>)]| -> Vec<&Grid> {
            let shows = |t: &&Thing| {
                t.far
                    && t.of.as_ref().is_none_or(|o| {
                        let now = on.iter().find(|w| w.0 == *o).and_then(|w| w.1.as_ref());
                        now.is_some_and(|now| now == t.state.as_ref().unwrap_or(&String::new()))
                    })
            };
            things.iter().filter(shows).filter_map(|t| t.frames.first()).collect()
        };
        if things.iter().any(|t| t.far && t.ticks > 0) {
            warnings.push("things of the far layer that move by themselves stand still on a C64".into());
        }

        // Where things of the near layer change: one rectangle of cells for all of them.
        let mine: Vec<&Thing> = things.iter().filter(|t| !t.far).collect();
        let middle = |col: usize| col.saturating_sub(SEE / 2).min(columns - 1) * PHASES + 1;
        let plain = &whole[whole.len() - 1];
        let behind = far_things(plain);
        let all_cells = || (0..ROWS).flat_map(|r| (0..wide).map(move |c| (r, c)));
        let mut touched: BTreeSet<(usize, usize)> = BTreeSet::new();
        for t in &mine {
            for g in &t.frames {
                touched.extend(all_cells().filter(|(r, c)| {
                    look.cell(&[g], &behind, *r, *c, middle(*c)) != look.cell(&[], &behind, *r, *c, middle(*c))
                }));
            }
        }
        let mut patch = Patch::default();
        if let (Some(top), Some(bottom)) = (touched.iter().map(|c| c.0).min(), touched.iter().map(|c| c.0).max()) {
            let (left, right) = touched.iter().fold((wide, 0), |s, c| (s.0.min(c.1), s.1.max(c.1)));
            patch = Patch { row: top, col: left, high: bottom - top + 1, wide: right - left + 1 };
            if patch.high * patch.wide > PATCH || patch.wide > 32 {
                return Err(format!(
                    "the things that change in it lie too far apart: together they cover {} x {} cells, {PATCH} cells are the most",
                    patch.wide, patch.high
                )
                .into());
            }
        }

        // The colours of each cell, wherever it is seen from.
        let seen_from = |col: usize| (col + 1).saturating_sub(SEE)..(col + 1).min(columns);
        let views: Vec<Vec<&Grid>> = whole.iter().map(|on| far_things(on)).collect();
        let one = |v: usize, r: usize, c: usize, n: usize| look.cell(&[], &views[v], r, c, n);
        let mut sets: Vec<BTreeMap<u8, usize>> = vec![];
        let mut unions: Vec<BTreeMap<u8, usize>> = vec![];
        for (r, c) in all_cells() {
            let mut union = BTreeMap::new();
            for v in 0..views.len() {
                for col in seen_from(c) {
                    let mut set = BTreeMap::new();
                    for f in 0..PHASES {
                        count(&one(v, r, c, col * PHASES + f)).into_iter().for_each(|(k, n)| *set.entry(k).or_insert(0) += n);
                    }
                    set.iter().for_each(|(k, n)| *union.entry(*k).or_insert(0) += n);
                    if !sets.contains(&set) {
                        sets.push(set);
                    }
                }
            }
            unions.push(union);
        }
        let too_many = |s: &BTreeMap<u8, usize>, g: u8| s.keys().filter(|c| **c != g).count() > 3;
        let ground = (0..16u8)
            .min_by_key(|g| {
                let broken = sets.iter().filter(|s| too_many(s, *g)).count();
                (broken, std::cmp::Reverse(unions.iter().filter(|u| u.contains_key(g)).count()))
            })
            .unwrap_or(0);
        let places = Places::new(&unions, ground);
        let like = between();

        let mut variants = vec![];
        for (v, on) in whole.iter().enumerate() {
            let mut all = vec![];
            for col in 0..columns {
                let mut to = Column { colours: vec![], dots: [vec![], vec![]], broken: BTreeMap::new() };
                for (r, k) in (0..ROWS).flat_map(|r| (0..SEE).map(move |k| (r, k))) {
                    let c = col + k;
                    let both: [[u8; 32]; PHASES] = std::array::from_fn(|f| one(v, r, c, col * PHASES + f));
                    let union = &unions[r * wide + c];
                    // What belongs to the near layer keeps its place from every column.
                    let mine: Vec<u8> = (0..32).filter_map(|i| look.near[(r * 8 + i / 4) * wide * 4 + c * 4 + i % 4]).collect();
                    let three = if union.keys().filter(|c| **c != ground).count() <= 3 {
                        places.three(&most(union, ground), [None; 3])
                    } else {
                        let set = count(&both.concat());
                        let chosen = most(&set, ground);
                        if too_many(&set, ground) {
                            to.broken.insert(r * SEE + k, set.keys().copied().filter(|c| *c != ground).collect());
                        }
                        let own: Vec<u8> = most(&count(&mine), ground).into_iter().filter(|c| chosen.contains(c)).collect();
                        let first = places.three(&own, [None; 3]);
                        places.three(&chosen, std::array::from_fn(|i| own.contains(&first[i]).then_some(first[i])))
                    };
                    to.colours.push((three[0] << 4 | three[1], three[2]));
                    both.iter().enumerate().for_each(|(f, d)| to.dots[f].push(dots_of(d, ground, three, &like)));
                }
                all.push(to);
            }
            variants.push(Variant { on: on.clone(), columns: all });
        }

        // What changes, each thing by itself over the bare room.
        let inside = || (patch.row..patch.row + patch.high).flat_map(|r| (patch.col..patch.col + patch.wide).map(move |c| (r, c)));
        let made = |over: &[&Grid], r: usize, c: usize| -> (Cell, Option<Vec<u8>>) {
            let colours = look.cell(over, &behind, r, c, middle(c));
            let set = count(&colours);
            let three = places.three(&most(&set, ground), [None; 3]);
            let cell = Cell { dots: dots_of(&colours, ground, three, &like), two: three[0] << 4 | three[1], third: three[2] };
            (cell, too_many(&set, ground).then(|| set.keys().copied().filter(|c| *c != ground).collect()))
        };
        let under: Cells = inside().map(|(r, c)| made(&[], r, c).0).collect();
        let still = inside().filter(|(r, c)| seen_from(*c).any(|col| one(whole.len() - 1, *r, *c, col * PHASES) != look.cell(&[], &behind, *r, *c, middle(*c))));
        let still = still.count();
        if still > 0 {
            warnings.push(format!("in {still} cells around the things that change the far layer stands still"));
        }
        let mut parts: Vec<Part> = vec![];
        let mut taken: Vec<(Option<Name>, BTreeSet<usize>)> = vec![];
        for t in &mine {
            let same = t.frames.windows(2).all(|w| w[0].dots == w[1].dots);
            let frames: Vec<&Grid> = if same { t.frames.iter().take(1).collect() } else { t.frames.iter().collect() };
            let cells: BTreeSet<(usize, usize)> = inside()
                .filter(|(r, c)| frames.iter().any(|g| look.cell(&[g], &behind, *r, *c, middle(*c)) != look.cell(&[], &behind, *r, *c, middle(*c))))
                .collect();
            if cells.is_empty() {
                continue;
            }
            let mut broken = BTreeMap::new();
            let frames = frames.iter().enumerate().map(|(i, g)| {
                let cell = |(r, c): &(usize, usize)| {
                    let (cell, wrong) = made(&[g], *r, *c);
                    if let Some(w) = wrong.filter(|_| i == 0) {
                        broken.insert(r * wide + c, w);
                    }
                    (patch.nr(*r, *c).unwrap_or(0), cell)
                };
                cells.iter().map(cell).collect()
            });
            let frames: Vec<Vec<(usize, Cell)>> = frames.collect();
            let numbers: BTreeSet<usize> = frames[0].iter().map(|c| c.0).collect();
            for (of, other) in &taken {
                let both = numbers.intersection(other).count();
                if both > 0 && (t.of.is_none() || *of != t.of) {
                    let called = |of: &Option<Name>| of.clone().unwrap_or("something of the room".into());
                    warnings.push(format!("{} and {} share {both} cells of the picture, one hides the other there", called(&t.of), called(of)));
                }
            }
            taken.push((t.of.clone(), numbers));
            parts.push(Part { of: t.of.clone(), state: t.state.clone(), ticks: if frames.len() > 1 { t.ticks } else { 0 }, frames, broken });
        }
        Ok(Scroll { ground, wide, variants, patch, under, parts, far: far_names, warnings })
    }

    pub fn parts(&self) -> usize {
        self.parts.len()
    }
    /// What is seen from there, dot by dot, and the cells with too many colours. The first column is the one that holds the dot `left` + 7:
    /// where the chip's fine scrolling begins, 7 - (`left` + 7) % 8 dots further to the right.
    pub fn seen(&self, left: i32, states: &States) -> (Vec<u8>, BTreeMap<usize, Vec<u8>>) {
        let is = |o: &str| states.iter().find(|s| s.0 == o).map(|s| s.1.as_str());
        let cam = left.max(0) as usize + 7;
        let (col, place) = ((cam / 8).min(columns(self.wide) - 1), cam / 4 % PHASES);
        let fits = |v: &&Variant| v.on.iter().all(|(o, s)| s.as_ref().is_none_or(|s| is(o).is_some_and(|now| s.is_empty() || now == s)));
        let Some(v) = self.variants.iter().find(fits) else { return (vec![0; SEE * 4 * HIGH], BTreeMap::new()) };
        let from = &v.columns[col];
        let mut broken = from.broken.clone();
        let mut patch = self.under.clone();
        for part in &self.parts {
            let shows = part.of.as_ref().is_none_or(|o| is(o).is_some_and(|now| part.state.as_ref().is_none_or(|s| s == now)));
            if shows {
                part.frames[0].iter().for_each(|(i, c)| patch[*i] = *c);
                for (at, colours) in &part.broken {
                    let (r, c) = (at / self.wide, at % self.wide);
                    if (col..col + SEE).contains(&c) {
                        broken.insert(r * SEE + c - col, colours.clone());
                    }
                }
            }
        }
        let mut out = vec![0; SEE * 4 * HIGH];
        for (r, k) in (0..ROWS).flat_map(|r| (0..SEE).map(move |k| (r, k))) {
            let i = r * SEE + k;
            let cell = match self.patch.nr(r, col + k) {
                Some(nr) => patch[nr],
                None => Cell { dots: from.dots[place][i], two: from.colours[i].0, third: from.colours[i].1 },
            };
            for (d, c) in cell.colours(self.ground).into_iter().enumerate() {
                out[(r * 8 + d / 4) * SEE * 4 + k * 4 + d % 4] = c;
            }
        }
        (out, broken)
    }
}

// ---------- programs for the 6502 ----------

const RTS: u8 = 0x60;
const JMP: u8 = 0x4c;
/// Where the even columns lie, and the odd ones: dots and the first two colours.
fn screens(col: usize) -> (u16, u16) {
    if col % 2 == 1 { (0xa000, 0x8c00) } else { (0xe000, 0xcc00) }
}

/// Bytes to be written: value and place.
type Writes = Vec<(u8, u16)>;
/// lda #, then sta for each place with this value.
fn store(mut writes: Writes) -> Vec<u8> {
    writes.sort_unstable();
    let mut out = vec![];
    let mut now = None;
    for (value, at) in writes {
        if now != Some(value) {
            out.extend([0xa9, value]);
            now = Some(value);
        }
        out.push(0x8d);
        out.extend(at.to_le_bytes());
    }
    out
}

/// Copies these cells of 8 bytes: runs of them, cut into pieces of 16, 8, 4, 2 and 1 cells; pieces of the same size share a loop.
fn copies(cells: &[bool], source: u16, stride: usize, to: u16) -> Vec<(usize, Vec<u8>)> {
    let sizes = [(16usize, 3usize), (8, 6), (4, 12), (2, 20), (1, 20)];
    let mut pieces: Vec<Vec<(u16, u16)>> = vec![vec![]; sizes.len()];
    for r in 0..ROWS {
        let mut c = 0;
        while c < SEE {
            if !cells[r * SEE + c] {
                c += 1;
                continue;
            }
            let i = (0..sizes.len()).find(|i| c + sizes[*i].0 <= SEE && cells[r * SEE + c..][..sizes[*i].0].iter().all(|x| *x)).unwrap_or(4);
            pieces[i].push((source + (r * stride + c * 8) as u16, to + (r * SEE * 8 + c * 8) as u16));
            c += sizes[i].0;
        }
    }
    let mut out = vec![];
    for (some, (size, most)) in pieces.iter().zip(sizes) {
        for some in some.chunks(most) {
            let mut code = vec![0xa2, (size * 8 - 1) as u8];
            for (from, to) in some {
                code.push(0xbd);
                code.extend(from.to_le_bytes());
                code.push(0x9d);
                code.extend(to.to_le_bytes());
            }
            let back = 253 - (code.len() - 2);
            code.extend([0xca, 0x10, back as u8]);
            out.push((size * 8 * (9 * some.len() + 5), code));
        }
    }
    out
}
/// Pieces of a program, by how long each takes, as at most [`PARTS`] programs that take about as long.
fn split(pieces: Vec<(usize, Vec<u8>)>) -> Vec<Vec<u8>> {
    let whole = pieces.iter().map(|p| p.0).sum::<usize>().max(1);
    let mut parts = vec![vec![]; PARTS];
    let mut done = 0;
    for (steps, code) in pieces {
        parts[((done + steps / 2) * PARTS / whole).min(PARTS - 1)].extend(code);
        done += steps;
    }
    parts.retain(|p| !p.is_empty());
    parts.iter_mut().for_each(|p| p.push(RTS));
    parts
}
/// Does what these programs do, and tells how many steps of the processor it takes, without what the chip steals. `rom`: the bank;
/// `begin`: where in `code` it begins. Jumps go to places in the bank.
pub fn run(code: &[u8], begin: usize, memory: &mut [u8], rom: &[u8]) -> Option<usize> {
    let word = |i: usize| Some(u16::from_le_bytes([*code.get(i)?, *code.get(i + 1)?]) as usize);
    let (mut at, mut steps, mut a) = (begin, 0, 0);
    loop {
        match *code.get(at)? {
            RTS => return Some(steps + 6),
            JMP => (at, steps) = (word(at + 1)?.checked_sub(WINDOW as usize)?, steps + 3),
            0xa9 => (a, at, steps) = (*code.get(at + 1)?, at + 2, steps + 2),
            0x8d => {
                *memory.get_mut(word(at + 1)?)? = a;
                (at, steps) = (at + 3, steps + 4);
            }
            0xa2 => {
                let n = *code.get(at + 1)? as usize + 1;
                at += 2;
                while *code.get(at)? == 0xbd {
                    let (from, to) = (word(at + 1)?, word(at + 4)?);
                    for i in (0..n).rev() {
                        memory[to + i] = *rom.get(from + i - WINDOW as usize)?;
                    }
                    steps += 9 * n + ((from & 255) + n).saturating_sub(256);
                    at += 6;
                }
                (at, steps) = (at + 3, steps + 5 * n + 1);
            }
            _ => return None,
        }
    }
}

/// What a screen may hold in each of its cells: dots of 8 bytes, or `None` where anything can be.
type May = Vec<Option<[u8; 8]>>;

#[derive(Default)]
struct Codes {
    known: BTreeMap<Vec<u8>, Place>,
    open: Vec<Vec<u8>>,
    bytes: usize,
}
impl Codes {
    /// The same program for each picture of the far layer. What they have in common is there once: the programs jump there when they
    /// have done what is theirs alone. The banks count from the first of all these.
    fn put(&mut self, all: &[Writes]) -> Vec<Place> {
        let sets: Vec<BTreeSet<(u8, u16)>> = all.iter().map(|w| w.iter().copied().collect()).collect();
        let common: Writes = sets[0].iter().copied().filter(|w| sets.iter().all(|s| s.contains(w))).collect();
        let mut code = store(common.clone());
        code.push(RTS);
        let mut begins = vec![];
        let mut jumps = vec![];
        for set in &sets {
            let own: Writes = set.iter().copied().filter(|w| !common.contains(w)).collect();
            if own.is_empty() {
                begins.push(0);
                continue;
            }
            begins.push(code.len() as u16);
            code.extend(store(own));
            code.extend([JMP, 0, 0]);
            jumps.push(code.len() - 2);
        }
        let place = self.known.get(&code).copied().unwrap_or_else(|| {
            self.bytes += code.len();
            let nr = self.open.iter().position(|b| b.len() + code.len() <= BANK).unwrap_or_else(|| {
                self.open.push(vec![]);
                self.open.len() - 1
            });
            let place = Place { bank: nr as u8, at: WINDOW + self.open[nr].len() as u16 };
            let from = self.open[nr].len();
            self.open[nr].extend(&code);
            for j in jumps {
                self.open[nr][from + j..][..2].copy_from_slice(&place.at.to_le_bytes());
            }
            self.known.insert(code, place);
            place
        });
        begins.into_iter().map(|b| Place { bank: place.bank, at: place.at + b }).collect()
    }
}

/// Where a room is in the cartridge, how large it is, and how long its programs take.
#[derive(Debug, Default)]
pub struct Size {
    /// The bank with the table of it all.
    pub bank: u8,
    pub columns: usize,
    pub bytes: usize,
    pub banks: usize,
    /// Steps of the processor for one column: on average and at most.
    pub steps: (usize, usize),
    /// The most bytes that each of the six kinds of programs writes over the dots of a column.
    pub writes: [usize; 6],
}

impl Scroll {
    /// The dots that each cell of the room has most often while it is seen.
    fn usual(&self) -> Dots {
        let columns = columns(self.wide);
        let mut out = vec![[0; 8]; ROWS * self.wide];
        for (i, to) in out.iter_mut().enumerate() {
            let (r, c) = (i / self.wide, i % self.wide);
            let mut seen: BTreeMap<[u8; 8], usize> = BTreeMap::new();
            for col in (c + 1).saturating_sub(SEE)..(c + 1).min(columns) {
                for v in &self.variants {
                    v.columns[col].dots.iter().for_each(|d| *seen.entry(d[r * SEE + c - col]).or_insert(0) += 1);
                }
            }
            *to = seen.into_iter().max_by_key(|s| s.1).map(|s| s.0).unwrap_or_default();
        }
        out
    }
    /// All that can lie on the screen of column `col` when column `old` was shown there, or something between both.
    fn may(&self, usual: &Dots, col: usize, old: Option<usize>) -> Vec<May> {
        let mut out = vec![];
        for from in [Some(col), old].into_iter().flatten() {
            let known = |i: usize| self.patch.nr(i / SEE, from + i % SEE).is_none();
            let one = |d: &dyn Fn(usize) -> [u8; 8]| (0..ROWS * SEE).map(|i| known(i).then(|| d(i))).collect::<May>();
            out.push(one(&|i| usual[i / SEE * self.wide + from + i % SEE]));
            for v in &self.variants {
                out.extend(v.columns[from].dots.iter().map(|d| one(&|i| d[i])));
            }
        }
        out
    }
    /// Which cells of the screen the patch does not cover from there.
    fn mine(&self, col: usize) -> Vec<bool> {
        (0..ROWS * SEE).map(|i| self.patch.nr(i / SEE, col + i % SEE).is_none()).collect()
    }

    /// Everything into the cartridge.
    pub fn put(&self, numbers: &Numbers, banks: &mut Banks) -> Res<Size> {
        let columns = columns(self.wide);
        let usual = self.usual();
        let mut random = 1u32;
        let mut next = || {
            random = random.wrapping_mul(1_103_515_245).wrapping_add(12345);
            (random >> 16) as usize
        };
        let mut steps = vec![0usize; columns * 2];

        // Banks with the dots of some columns each, and the programs that bring one of these columns onto its screen.
        let mut slabs = None;
        'sizes: for per in (1..=columns).rev() {
            let stride = (SEE - 1 + per) * 8;
            let mut made: Vec<Vec<u8>> = vec![];
            let mut records: Vec<(u8, u16, Vec<[u16; PARTS]>)> = vec![];
            for begin in (0..columns).step_by(per) {
                let mut bank = vec![0u8; ROWS * stride];
                if bank.len() > BANK {
                    continue 'sizes;
                }
                for (r, c) in (0..ROWS).flat_map(|r| (0..stride / 8).map(move |c| (r, c))) {
                    if begin + c < self.wide {
                        bank[r * stride + c * 8..][..8].copy_from_slice(&usual[r * self.wide + begin + c]);
                    }
                }
                for col in begin..(begin + per).min(columns) {
                    let new: Dots = (0..ROWS * SEE).map(|i| usual[i / SEE * self.wide + col + i % SEE]).collect();
                    let mine = self.mine(col);
                    let (to, _) = screens(col);
                    let source = WINDOW + ((col - begin) * 8) as u16;
                    let mut lists = vec![];
                    for (way, old) in [col.checked_sub(2), Some(col + 2).filter(|c| *c < columns)].into_iter().enumerate() {
                        let may = self.may(&usual, col, old);
                        let (mut whole, mut single) = (vec![false; ROWS * SEE], vec![]);
                        for i in (0..ROWS * SEE).filter(|i| mine[*i]) {
                            let differs = |b: usize| may.iter().any(|m| m[i].is_none_or(|m| m[b] != new[i][b]));
                            let bytes: Vec<usize> = (0..8).filter(|b| differs(*b)).collect();
                            if bytes.len() > SINGLE {
                                whole[i] = true;
                            } else {
                                single.extend(bytes.iter().map(|b| (new[i][*b], to + (i * 8 + b) as u16)));
                            }
                        }
                        single.sort_unstable();
                        let mut pieces = copies(&whole, source, stride, to);
                        pieces.extend(single.chunks(64).map(|s| (s.len() * 4 + 8, store(s.to_vec()))));
                        let parts = split(pieces);
                        // Tried out on a mixture of all that may be there.
                        let mut memory = vec![0u8; 0x10000];
                        let have = |i: usize, b: usize, n: usize| may[n % may.len()][i].map_or(n as u8, |m| m[b]);
                        for (i, b) in (0..ROWS * SEE).flat_map(|i| (0..8).map(move |b| (i, b))) {
                            memory[to as usize + i * 8 + b] = have(i, b, next());
                        }
                        let mut sum = 0;
                        for p in &parts {
                            sum += run(p, 0, &mut memory, &bank).ok_or("a program for a room that scrolls is broken")?;
                        }
                        let right = |i: &usize| memory[to as usize + i * 8..][..8] == new[*i];
                        if !(0..ROWS * SEE).filter(|i| mine[*i]).all(|i| right(&i)) {
                            return Err(format!("column {col} does not come out right").into());
                        }
                        if old.is_some() {
                            steps[col * 2 + way] = sum;
                        }
                        let mut list = [0; PARTS];
                        for (p, to) in parts.iter().zip(&mut list) {
                            *to = WINDOW + bank.len() as u16;
                            bank.extend(p);
                            if bank.len() > BANK {
                                continue 'sizes;
                            }
                        }
                        lists.push(list);
                    }
                    records.push((made.len() as u8, source, lists));
                }
                made.push(bank);
            }
            slabs = Some((made, records, stride));
            break;
        }
        let (slabs, records, stride) = slabs.ok_or("one column of it does not fit into a bank")?;

        // What lies over them, and the colours.
        let mut codes = Codes::default();
        let mut writes = [0; 6];
        let mut tables = vec![vec![[Place::default(); 6]; columns]; self.variants.len()];
        for col in 0..columns {
            let mine = self.mine(col);
            let (to, colours) = screens(col);
            let bare: Dots = (0..ROWS * SEE).map(|i| usual[i / SEE * self.wide + col + i % SEE]).collect();
            let over = |old: &Dots, new: &Dots| -> Writes {
                let cells = (0..ROWS * SEE).filter(|i| mine[*i]).flat_map(|i| (0..8).map(move |b| (i, b)));
                cells.filter(|(i, b)| old[*i][*b] != new[*i][*b]).map(|(i, b)| (new[i][b], to + (i * 8 + b) as u16)).collect()
            };
            // Colours of the screens change by two columns, the colour RAM by one.
            let paint = |v: &Variant, far: usize, base: u16, of: &dyn Fn(&(u8, u8)) -> u8| -> Writes {
                let now = &v.columns[col].colours;
                let olds: Vec<usize> = [col.checked_sub(far), Some(col + far).filter(|c| *c < columns)].into_iter().flatten().collect();
                let differs = |i: &usize| {
                    olds.iter().any(|o| self.patch.nr(i / SEE, o + i % SEE).is_some() || of(&v.columns[*o].colours[*i]) != of(&now[*i]))
                };
                (0..ROWS * SEE).filter(|i| mine[*i]).filter(differs).map(|i| (of(&now[i]), base + i as u16)).collect()
            };
            for which in 0..6 {
                let one = |v: &Variant| {
                    let dots = &v.columns[col].dots;
                    match which {
                        0 | 1 => over(&bare, &dots[which]),
                        2 => over(&dots[0], &dots[1]),
                        3 => over(&dots[1], &dots[0]),
                        4 => paint(v, 2, colours, &|c| c.0),
                        _ => paint(v, 1, 0xd800, &|c| c.1),
                    }
                };
                let all: Vec<Writes> = self.variants.iter().map(one).collect();
                writes[which] = writes[which].max(all.iter().map(Vec::len).max().unwrap_or(0));
                codes.put(&all).into_iter().zip(&mut tables).for_each(|(p, t)| t[col][which] = p);
            }
        }

        let slab_at: Vec<Place> = slabs.iter().map(|b| banks.whole(b)).collect::<Result<_, _>>()?;
        let code_at: Vec<Place> = codes.open.iter().map(|b| banks.whole(b)).collect::<Result<_, _>>()?;

        // The bank with the table: a head of 64 bytes, then what it points to.
        let mut on = Bytes::default();
        for v in 0..VARIANTS {
            for i in 0..3 {
                match self.variants.get(v).and_then(|v| v.on.get(i)) {
                    Some((o, Some(s))) => on
                        .b((numbers.thing)(o)?)
                        .b(if s.is_empty() { SEEN } else { (numbers.state)(s).unwrap_or(NEVER) }),
                    _ => on.b(ANY).b(ANY),
                };
            }
        }
        let mut far = [0u8; 8];
        for o in &self.far {
            let nr = (numbers.thing)(o)? as usize & 63;
            far[nr / 8] |= 1 << (nr % 8);
        }
        const HEAD: usize = 64;
        let mut rest = Bytes::default();
        let here = |rest: &Bytes| WINDOW + (HEAD + rest.0.len()) as u16;
        // The dots of the patch, then its colours.
        let under_at = here(&rest);
        self.under.iter().for_each(|c| _ = rest.all(&c.dots));
        self.under.iter().for_each(|c| _ = rest.b(c.two));
        self.under.iter().for_each(|c| _ = rest.b(c.third));
        // The colours of the whole room for each picture of the far layer, and the cells that have others from some columns.
        let wide_at = here(&rest);
        let mut others: Vec<Vec<(u16, (u8, u8))>> = vec![];
        for v in &self.variants {
            let mut all = vec![];
            for i in 0..ROWS * self.wide {
                let (r, c) = (i / self.wide, i % self.wide);
                let mut seen: BTreeMap<(u8, u8), usize> = BTreeMap::new();
                for col in (c + 1).saturating_sub(SEE)..(c + 1).min(columns) {
                    *seen.entry(v.columns[col].colours[r * SEE + c - col]).or_insert(0) += 1;
                }
                all.push(seen.into_iter().max_by_key(|s| s.1).map(|s| s.0).unwrap_or_default());
            }
            all.iter().for_each(|c| _ = rest.b(c.0));
            all.iter().for_each(|c| _ = rest.b(c.1));
            for (col, now) in v.columns.iter().enumerate() {
                let usual = |i: usize| all[i / SEE * self.wide + col + i % SEE];
                let differs = now.colours.iter().enumerate().filter(|(i, c)| usual(*i) != **c);
                others.push(differs.map(|(i, c)| (i as u16, *c)).collect());
            }
        }
        // For each picture of the far layer and column a list: their number, then place and both colours of each.
        let list_at = here(&rest);
        let mut at = list_at + others.len() as u16 * 2;
        for list in &others {
            rest.w(at);
            at += 2 + list.len() as u16 * 4;
        }
        for list in &others {
            rest.w(list.len() as u16);
            list.iter().for_each(|(i, c)| _ = rest.w(*i).b(c.0).b(c.1));
        }
        // What changes: whose it is, its state, how many pictures and ticks for each, where its list is and how long; then the lists: how many
        // cells of the patch, and for each its number, dots and colours.
        let parts_at = here(&rest);
        let mut at = parts_at + self.parts.len() as u16 * 8;
        let mut lists = Bytes::default();
        for part in &self.parts {
            let of = part.of.as_ref().map_or(Ok(ANY), |o| (numbers.thing)(o))?;
            let state = match &part.state {
                _ if part.of.is_none() => ANY,
                Some(s) => (numbers.state)(s)?,
                None => SEEN,
            };
            let long = 2 + part.frames[0].len() as u16 * 12;
            rest.b(of).b(state).b(part.frames.len() as u8).b(part.ticks).w(at).w(long);
            for frame in &part.frames {
                lists.w(frame.len() as u16);
                frame.iter().for_each(|(i, c)| _ = lists.w(*i as u16).all(&c.dots).b(c.two).b(c.third));
                at += long;
            }
        }
        rest.all(&lists.0);
        // Everything that a column needs: the parts of its dots for both ways, their bank, the other programs, where its dots lie.
        let records_at = here(&rest);
        for table in &tables {
            for (col, places) in table.iter().enumerate() {
                let begin = rest.0.len();
                let (slab, source, lists) = &records[col];
                for list in lists {
                    list.iter().for_each(|a| _ = rest.w(*a));
                    rest.w(0);
                }
                rest.b(slab_at[*slab as usize].bank);
                for p in places {
                    let bank = code_at[p.bank as usize];
                    rest.b(bank.bank).w(p.at);
                }
                rest.w(*source);
                rest.0.resize(begin + RECORD, 0);
            }
        }
        let mut head = Bytes::default();
        head.b(self.ground).b(columns as u8 - 1).b(self.variants.len() as u8).b(self.wide as u8).all(&on.0);
        head.b(self.patch.row as u8).b(self.patch.col as u8).b(self.patch.high as u8).b(self.patch.wide as u8).all(&far);
        head.b(self.parts.len() as u8).b(0).w(under_at).w(wide_at).w(list_at).w(parts_at).w(records_at).w(stride as u16);
        head.0.resize(HEAD, 0);
        head.all(&rest.0);
        if head.0.len() > BANK {
            return Err(format!("its table takes {} bytes, {BANK} are the most", head.0.len()).into());
        }
        let table = banks.whole(&head.0)?;
        let bytes = head.0.len() + slabs.iter().map(Vec::len).sum::<usize>() + codes.bytes;
        let some: Vec<usize> = steps.into_iter().filter(|s| *s > 0).collect();
        Ok(Size {
            bank: table.bank,
            columns,
            bytes,
            banks: 1 + slabs.len() + codes.open.len(),
            steps: (some.iter().sum::<usize>() / some.len().max(1), some.iter().copied().max().unwrap_or(0)),
            writes,
        })
    }
}
