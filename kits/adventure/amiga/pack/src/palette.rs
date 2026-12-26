//! Few colours in place of many, chosen as somebody who paints for the machine would: a face is worth more than a wall, what stands
//! next to each other must stay apart, and only colours that the machine has are tried.

use ami_contract::{BLACK, Machine, POINTER};
use std::{collections::BTreeMap, sync::OnceLock};

pub type Rgb = [u8; 3];

/// What the pointer has in room and panel: edge, fill, mark. Pictures may use these too: a night, a cream and a gold.
pub const POINTER_COLOURS: [Rgb; 3] = [[0x10, 0x08, 0x18], [0xf0, 0xe8, 0xd8], [0xff, 0xc8, 0x60]];

type Seen = [f64; 3];

// These were found by looking at the pictures, not by reckoning.
/// How much worse a wrong hue is than a wrong light: a green lens may be too dark, but not blue.
const HUE: f64 = 3.0;
/// How much more light and strong colours count: they are what one looks at in a night, a coat, a flame.
const VIVID: f64 = 2.0;
/// How much a large surface counts for being large.
const AREA: f64 = 2.0;
/// How much it counts that neighbours stay as different as they were.
const APART: f64 = 0.2;
/// So many neighbours are looked at; the others hardly count.
const NEIGHBOURS: usize = 12;
/// So many tries in vain are enough.
const TRIES: usize = 600;

/// A colour as the eye sees it: equal steps look equal. OKLab, a published formula, with its correction for dark colours, which
/// would count for too much otherwise.
pub fn seen(c: Rgb) -> Seen {
    let l = c.map(|v| {
        let v = v as f64 / 255.0;
        if v <= 0.04045 { v / 12.92 } else { ((v + 0.055) / 1.055).powf(2.4) }
    });
    let x = (0.4122214708 * l[0] + 0.5363325363 * l[1] + 0.0514459929 * l[2]).cbrt();
    let y = (0.2119034982 * l[0] + 0.6806995451 * l[1] + 0.1073969566 * l[2]).cbrt();
    let z = (0.0883024619 * l[0] + 0.2817188376 * l[1] + 0.6299787005 * l[2]).cbrt();
    let light = 0.2104542553 * x + 0.793617785 * y - 0.0040720468 * z;
    let (a, b) = (1.9779984951 * x - 2.428592205 * y + 0.4505937099 * z, 0.0259040371 * x + 0.7827717662 * y - 0.808675766 * z);
    let (k1, k2, k3) = (0.206, 0.03, 1.206 / 1.03);
    let t = k3 * light - k1;
    let less = 0.5 * (t + (t * t + 4.0 * k2 * k3 * light).sqrt());
    // The dark has less of hue too, but only half as much less: a night sky has to stay blue.
    let hue = if light > 0.0 { HUE * (less / light).sqrt() } else { 0.0 };
    [less, a * hue, b * hue]
}

/// The same for one of the A500's 4096.
fn coarse(c: Rgb) -> Seen {
    static ALL: OnceLock<Vec<Seen>> = OnceLock::new();
    let all =
        ALL.get_or_init(|| (0..4096).map(|n: u32| seen([(n >> 8) as u8 * 17, (n >> 4 & 15) as u8 * 17, (n & 15) as u8 * 17])).collect());
    all[c.iter().fold(0, |n, v| n << 4 | (v / 17) as usize)]
}

fn far(a: Seen, b: Seen) -> f64 {
    let d = (a[0] - b[0]).powi(2) + (a[1] - b[1]).powi(2) + (a[2] - b[2]).powi(2);
    // Eight times as bad when twice as far: one colour that is wrong is worse than many that are nearly right.
    d * d.sqrt()
}
fn less(a: Seen, b: Seen) -> Seen {
    [a[0] - b[0], a[1] - b[1], a[2] - b[2]]
}

/// A dot before it has a number: its colour under each palette of the room. None: it is not seen under that one.
pub type Goal = Vec<Option<Rgb>>;

/// A colour just as the PC has it. Those that are nearly the same are one [`Source`] for the A500.
pub struct Shade {
    source: usize,
    pub goal: Goal,
    /// How many dots.
    pub count: f64,
}

/// One colour of one group of pictures.
struct Source {
    group: usize,
    goal: Vec<Option<Seen>>,
    exact: Goal,
    /// How many dots, and the same with more for those that matter.
    count: f64,
    care: f64,
    /// How much it matters, worked out of that.
    weight: f64,
    /// Which others lie beside it.
    near: BTreeMap<usize, f64>,
    /// The same with weights.
    beside: Vec<(usize, f64)>,
}

impl Source {
    fn vivid(&self) -> f64 {
        let one = |c: &Seen| (0.5 + c[0]) * (1.0 + VIVID * c[1].hypot(c[2]));
        self.goal.iter().flatten().map(one).fold(0.0, f64::max)
    }
}

/// Pictures that share their colours: a ground, all small things, or a person.
struct Group {
    /// How much it matters beside the others.
    much: f64,
    /// Whether it may have number 0, which is a hole in a small picture.
    whole: bool,
}

/// A picture whose dots are numbers of shades.
pub struct Dots {
    pub w: usize,
    pub h: usize,
    dots: Vec<Option<usize>>,
}

impl Dots {
    /// The number of each dot; a hole is 0. `of`: the number of each shade.
    pub fn numbers<'a>(&'a self, of: &'a [u8]) -> impl Fn(usize, usize) -> u8 + 'a {
        |x, y| self.dots[y * self.w + x].map_or(BLACK, |s| of[s])
    }
    /// The shade of each dot.
    pub fn all(&self) -> impl Iterator<Item = usize> {
        self.dots.iter().flatten().copied()
    }
}

pub struct Mixer {
    machine: Machine,
    /// Numbers that there are.
    size: usize,
    palettes: usize,
    groups: Vec<Group>,
    sources: Vec<Source>,
    known: BTreeMap<(usize, Goal), usize>,
    shades: Vec<Shade>,
    exact: BTreeMap<(usize, Goal), usize>,
}

pub struct Palettes {
    machine: Machine,
    pub colours: Vec<Vec<Rgb>>,
    pub shades: Vec<Shade>,
    /// Of each shade.
    pub numbers: Vec<u8>,
    /// How far all is from what it should be.
    pub cost: f64,
}

impl Mixer {
    pub fn new(machine: Machine, size: usize, palettes: usize) -> Mixer {
        Mixer { machine, size, palettes, groups: vec![], sources: vec![], known: BTreeMap::new(), shades: vec![], exact: BTreeMap::new() }
    }

    pub fn group(&mut self, much: f64, whole: bool) -> usize {
        self.groups.push(Group { much, whole });
        self.groups.len() - 1
    }

    /// `dot`: what is there and how much one cares for it.
    pub fn picture(&mut self, group: usize, w: usize, h: usize, dot: impl Fn(usize, usize) -> Option<(Goal, f64)>) -> Dots {
        let mut dots: Vec<Option<usize>> = vec![];
        for (x, y) in (0..h).flat_map(|y| (0..w).map(move |x| (x, y))) {
            let shade = dot(x, y).map(|(mut exact, care)| {
                let goal = exact.clone();
                if self.machine == Machine::A500 {
                    // Nearly the same is the same: a soft edge has a hundred colours that nobody could tell apart here.
                    exact.iter_mut().flatten().for_each(|c| *c = c.map(|v| (v & 0xf8) | v >> 5));
                }
                let next = self.sources.len();
                let nr = *self.known.entry((group, exact.clone())).or_insert(next);
                if nr == next {
                    let goal = exact.iter().map(|c| c.map(seen)).collect();
                    self.sources.push(Source {
                        group,
                        goal,
                        exact,
                        count: 0.0,
                        care: 0.0,
                        weight: 0.0,
                        near: BTreeMap::new(),
                        beside: vec![],
                    });
                }
                self.sources[nr].count += 1.0;
                self.sources[nr].care += care;
                let next = self.shades.len();
                let shade = *self.exact.entry((nr, goal.clone())).or_insert(next);
                if shade == next {
                    self.shades.push(Shade { source: nr, goal, count: 0.0 });
                }
                self.shades[shade].count += 1.0;
                shade
            });
            let of = |s: usize| self.shades[s].source;
            let source = shade.map(of);
            let left = (x > 0).then(|| dots[y * w + x - 1]).flatten().map(of);
            let above = (y > 0).then(|| dots[(y - 1) * w + x]).flatten().map(of);
            for (a, b) in [left, above].into_iter().filter_map(|o| Some((source?, o?))).filter(|(a, b)| a != b) {
                *self.sources[a].near.entry(b).or_default() += 1.0;
                *self.sources[b].near.entry(a).or_default() += 1.0;
            }
            dots.push(shade);
        }
        Dots { w, h, dots }
    }

    pub fn colours(&self) -> usize {
        let mut all: Vec<Rgb> = self.sources.iter().flat_map(|s| s.exact.iter().flatten()).copied().collect();
        all.sort();
        all.dedup();
        all.len()
    }

    /// Finds the colours. `fixed`: numbers whose colours are given and that everybody may use; `free`: numbers to choose for.
    pub fn solve(mut self, fixed: &[(u8, Rgb)], free: &[u8]) -> Palettes {
        for g in 0..self.groups.len() {
            let much = self.groups[g].much;
            let of = |s: &Source| s.group == g;
            let whole: f64 = self.sources.iter().filter(|s| of(s)).map(|s| s.count).sum();
            let edges: f64 = self.sources.iter().filter(|s| of(s)).flat_map(|s| s.near.values()).sum();
            for s in self.sources.iter_mut().filter(|s| s.group == g) {
                // A small thing must not lose its colour altogether, so little counts for more than it is.
                let share = s.count / whole;
                s.weight = much * (share.sqrt() + AREA * share) * s.care / s.count * s.vivid();
                s.beside = s.near.iter().map(|(o, n)| (*o, much * APART * (n / edges).sqrt())).collect();
                s.beside.sort_by(|a, b| b.1.total_cmp(&a.1));
                s.beside.truncate(NEIGHBOURS);
            }
        }
        let shown = |c: Rgb| shown(self.machine, c);
        let mut table: Vec<Vec<Rgb>> = vec![vec![[0; 3]; self.size]; self.palettes];
        for p in &mut table {
            fixed.iter().for_each(|(nr, c)| p[*nr as usize] = shown(*c));
        }
        let mut work = Work {
            mixer: &self,
            all: fixed.iter().map(|f| f.0).chain(free.iter().copied()).collect(),
            free: free.to_vec(),
            seen: table.iter().map(|p| p.iter().map(|c| seen(*c)).collect()).collect(),
            table,
            numbers: vec![0; self.sources.len()],
        };
        work.begin(fixed);
        work.settle(30);
        if self.machine == Machine::A500 {
            work.shake();
        }
        let cost = work.cost();
        let (colours, numbers) = (work.table, work.numbers);
        let numbers = self.shades.iter().map(|s| numbers[s.source]).collect();
        Palettes { machine: self.machine, colours, shades: self.shades, numbers, cost }
    }
}

/// As the machine shows it: the A500 has 16 steps.
pub fn shown(machine: Machine, c: Rgb) -> Rgb {
    match machine {
        Machine::A500 => c.map(|v| ((v as u16 * 15 + 127) / 255) as u8 * 17),
        Machine::Aga => c,
    }
}

#[derive(Clone)]
struct Work<'a> {
    mixer: &'a Mixer,
    /// Numbers that pictures may use, and those whose colours are to be chosen.
    all: Vec<u8>,
    free: Vec<u8>,
    /// The colours of each palette, and as the eye sees them.
    table: Vec<Vec<Rgb>>,
    seen: Vec<Vec<Seen>>,
    /// Of each source.
    numbers: Vec<u8>,
}

impl Work<'_> {
    fn set(&mut self, p: usize, nr: u8, c: Rgb) {
        self.table[p][nr as usize] = c;
        self.seen[p][nr as usize] = seen(c);
    }

    /// Joins the two that harm least until there are only so many left. That is where the search begins.
    fn begin(&mut self, fixed: &[(u8, Rgb)]) {
        // Middle and weight under each palette. What is never seen together may share a number for nothing.
        type Heap = (Vec<(Seen, [f64; 3], f64)>, Vec<usize>);
        let m = self.mixer;
        let heap = |(i, s): (usize, &Source)| -> Heap {
            let one = |(g, e): (&Option<Seen>, &Option<Rgb>)| {
                (g.unwrap_or_default(), e.unwrap_or_default().map(f64::from), if g.is_some() { s.weight } else { 0.0 })
            };
            (s.goal.iter().zip(&s.exact).map(one).collect(), vec![i])
        };
        let mut heaps: Vec<Heap> = m.sources.iter().enumerate().map(heap).collect();
        let join = |a: &Heap, b: &Heap| -> f64 {
            a.0.iter().zip(&b.0).map(|(a, b)| if a.2 * b.2 > 0.0 { far(a.0, b.0) * a.2 * b.2 / (a.2 + b.2) } else { 0.0 }).sum()
        };
        let take = |a: &Heap, nr: u8| -> f64 {
            a.0.iter().enumerate().map(|(p, h)| if h.2 > 0.0 { far(h.0, self.seen[p][nr as usize]) * h.2 } else { 0.0 }).sum()
        };
        while heaps.len() > self.free.len() {
            let mut best = (f64::MAX, 0, 0);
            for (i, h) in heaps.iter().enumerate() {
                for (k, (nr, _)) in fixed.iter().enumerate() {
                    let cost = take(h, *nr);
                    if cost < best.0 {
                        best = (cost, i, usize::MAX - k);
                    }
                }
                for (j, o) in heaps.iter().enumerate().skip(i + 1) {
                    let cost = join(h, o);
                    if cost < best.0 {
                        best = (cost, i, j);
                    }
                }
            }
            let (_, i, j) = best;
            if j >= heaps.len() {
                heaps.remove(i);
                continue;
            }
            let b = heaps.remove(j);
            let a = &mut heaps[i];
            for (a, b) in a.0.iter_mut().zip(b.0) {
                let part = if b.2 > 0.0 { b.2 / (a.2 + b.2) } else { 0.0 };
                for k in 0..3 {
                    a.0[k] += (b.0[k] - a.0[k]) * part;
                    a.1[k] += (b.1[k] - a.1[k]) * part;
                }
                a.2 += b.2;
            }
            a.1.extend(b.1);
        }
        for (h, nr) in heaps.iter().zip(self.free.clone()) {
            for (p, (_, c, much)) in h.0.iter().enumerate() {
                if *much > 0.0 {
                    self.set(p, nr, shown(m.machine, c.map(|v| v.round() as u8)));
                }
            }
        }
        // The nearest one, without a look at the neighbours.
        for i in 0..self.numbers.len() {
            self.numbers[i] = self.best(i, false);
        }
    }

    /// What a source costs with a number.
    fn price(&self, source: usize, nr: u8, neighbours: bool) -> f64 {
        let s = &self.mixer.sources[source];
        let mut sum = 0.0;
        for (p, goal) in s.goal.iter().enumerate() {
            let Some(goal) = goal else { continue };
            let here = self.seen[p][nr as usize];
            sum += s.weight * far(*goal, here);
            for (o, much) in s.beside.iter().filter(|_| neighbours) {
                if let Some(there) = self.mixer.sources[*o].goal[p] {
                    let is = less(here, self.seen[p][self.numbers[*o] as usize]);
                    sum += much * far(is, less(*goal, there));
                }
            }
        }
        sum
    }

    fn best(&self, source: usize, neighbours: bool) -> u8 {
        let whole = self.mixer.groups[self.mixer.sources[source].group].whole;
        let all = self.all.iter().copied().chain(whole.then_some(BLACK));
        let priced = all.map(|nr| (self.price(source, nr, neighbours), nr));
        priced.min_by(|a, b| a.0.total_cmp(&b.0)).map_or(BLACK, |b| b.1)
    }

    fn cost(&self) -> f64 {
        (0..self.numbers.len()).map(|i| self.price(i, self.numbers[i], true)).sum()
    }

    /// Better numbers for the sources, better colours for the numbers, until nothing changes.
    fn settle(&mut self, rounds: usize) {
        for _ in 0..rounds {
            let mut changed = false;
            for i in 0..self.numbers.len() {
                let nr = self.best(i, true);
                if nr != self.numbers[i] && self.price(i, nr, true) < self.price(i, self.numbers[i], true) - 1e-12 {
                    self.numbers[i] = nr;
                    changed = true;
                }
            }
            if self.mixer.machine == Machine::A500 {
                for nr in self.free.clone() {
                    for p in 0..self.table.len() {
                        changed |= self.mend(p, nr, if rounds > 2 { 5 } else { 3 });
                    }
                }
            }
            if !changed {
                break;
            }
        }
    }

    /// Tries all colours a little beside the one that a number has; `wide`: how many steps of each part.
    fn mend(&mut self, p: usize, nr: u8, wide: i32) -> bool {
        let m = self.mixer;
        let mine: Vec<usize> = (0..self.numbers.len()).filter(|i| self.numbers[*i] == nr && m.sources[*i].goal[p].is_some()).collect();
        if mine.is_empty() {
            return false;
        }
        // Where the colour should be, and how much: from each source and from each of its neighbours that has another number.
        let mut wanted: Vec<(Seen, f64)> = vec![];
        for i in &mine {
            let s = &m.sources[*i];
            let Some(goal) = s.goal[p] else { continue };
            wanted.push((goal, s.weight));
            for (o, much) in &s.beside {
                if let Some(there) = m.sources[*o].goal[p]
                    && self.numbers[*o] != nr
                {
                    let is = self.seen[p][self.numbers[*o] as usize];
                    // Each pair is counted from both sides.
                    wanted.push(([0, 1, 2].map(|k| is[k] + goal[k] - there[k]), much * 2.0));
                }
            }
        }
        let price = |c: Rgb| {
            let c = coarse(c);
            wanted.iter().map(|(w, much)| far(*w, c) * much).sum::<f64>()
        };
        let mut best = (price(self.table[p][nr as usize]) - 1e-12, self.table[p][nr as usize]);
        let old = best.1;
        loop {
            let at = best.1.map(|v| v as i32 / 17);
            for n in 0..wide * wide * wide {
                let c = [n / wide / wide, n / wide % wide, n % wide];
                let c = [0, 1, 2].map(|k| (at[k] + c[k] - wide / 2).clamp(0, 15) as u8 * 17);
                let cost = price(c);
                if cost < best.0 {
                    best = (cost, c);
                }
            }
            if best.1.map(|v| v as i32 / 17) == at {
                break;
            }
        }
        self.set(p, nr, best.1);
        best.1 != old
    }

    /// A number gets just the colours of a source.
    fn give(&mut self, nr: u8, source: usize) {
        for (p, c) in self.mixer.sources[source].exact.iter().enumerate() {
            if let Some(c) = c {
                self.set(p, nr, shown(self.mixer.machine, *c));
            }
        }
    }

    /// Gives one or two numbers to sources that are badly off, again and again, and keeps what is better. The dice always fall
    /// the same way, so the same pictures give the same colours.
    fn shake(&mut self) {
        // No number is free to change (a game whose pictures all have their colours given): there is nothing to shake, and the dice
        // below have nothing to choose from (a roll below 0 divided by zero).
        if self.free.is_empty() || self.numbers.is_empty() {
            return;
        }
        let mut dice = 1u64;
        let mut roll = move |below: usize| {
            dice = dice.wrapping_mul(0x5851_f42d_4c95_7f2d).wrapping_add(0x1405_7b7e_f767_814f);
            (dice >> 33) as usize % below
        };
        let mut cost = self.cost();
        // First all exchanges of one, as long as that helps.
        loop {
            let price: Vec<f64> = (0..self.numbers.len()).map(|i| self.price(i, self.numbers[i], true)).collect();
            let mut worst: Vec<usize> = (0..price.len()).collect();
            worst.sort_by(|a, b| price[*b].total_cmp(&price[*a]));
            let mut tries = vec![];
            for source in worst.into_iter().take(25) {
                for nr in &self.free {
                    let mut other = self.clone();
                    other.give(*nr, source);
                    other.settle(1);
                    tries.push((other.cost(), other));
                }
            }
            tries.sort_by(|a, b| a.0.total_cmp(&b.0));
            let better = tries.into_iter().take(10).map(|(_, mut other)| {
                other.settle(30);
                (other.cost(), other)
            });
            match better.min_by(|a, b| a.0.total_cmp(&b.0)) {
                Some((now, other)) if now < cost - 1e-9 => (cost, *self) = (now, other),
                _ => break,
            }
        }
        let mut idle = 0;
        while idle < TRIES {
            idle += 1;
            let mut other = self.clone();
            for _ in 0..1 + roll(2) {
                // The worst of a few.
                let price = |i: &usize| self.price(*i, self.numbers[*i], true);
                let few = [(); 6].map(|_| roll(self.numbers.len()));
                let source = few.into_iter().max_by(|a, b| price(a).total_cmp(&price(b))).unwrap_or(0);
                let nr = self.free[roll(self.free.len())];
                other.give(nr, source);
            }
            other.settle(2);
            if other.cost() > cost * 1.02 {
                continue;
            }
            other.settle(30);
            let now = other.cost();
            if now < cost - 1e-9 {
                (cost, *self) = (now, other);
                idle = 0;
            }
        }
    }
}

impl Palettes {
    pub fn bytes(&self) -> Vec<u8> {
        bytes(self.machine, &self.colours)
    }
}

/// As they lie in a part.
pub fn bytes(machine: Machine, colours: &[Vec<Rgb>]) -> Vec<u8> {
    let one = |c: &Rgb| match machine {
        Machine::A500 => vec![c[0] >> 4, (c[1] & 0xf0) | c[2] >> 4],
        Machine::Aga => vec![0, c[0], c[1], c[2]],
    };
    colours.iter().flatten().flat_map(one).collect()
}

/// The pointer's colours with their numbers.
pub fn pointer() -> Vec<(u8, Rgb)> {
    (POINTER..).zip(POINTER_COLOURS).collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A game with no number free to choose (its colours all given, or no picture at all) must solve: it used to divide by zero in
    /// `shake`, which stopped the packer on the editor's new game.
    #[test]
    fn solves_without_free_numbers() {
        let _ = Mixer::new(Machine::A500, 16, 1).solve(&[], &[]);
        let _ = Mixer::new(Machine::A500, 16, 1).solve(&[], &[3]);
        let _ = Mixer::new(Machine::Aga, 16, 1).solve(&[], &[]);
    }
}
