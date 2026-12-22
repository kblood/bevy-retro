//! 256 colours for a scene, and which of them is nearest to any other.
use alloc::{boxed::Box, vec, vec::Vec};

/// Colours a palette is wanted for, in steps of 1/32 of red, green and blue.
pub struct Wanted {
    weights: Vec<u32>,
}
impl Default for Wanted {
    fn default() -> Self {
        Wanted { weights: vec![0; 1 << 15] }
    }
}

fn cell(c: [u8; 3]) -> usize {
    (c[0] as usize >> 3) << 10 | (c[1] as usize >> 3) << 5 | c[2] as usize >> 3
}
fn channel(cell: usize, i: usize) -> usize {
    cell >> (10 - 5 * i) & 31
}

/// Always there, for texts and signs: black, greys, white and the plain colours.
const FIXED: [[u8; 3]; 16] = [
    [0, 0, 0], [64, 64, 64], [128, 128, 128], [192, 192, 192], [255, 255, 255], [255, 0, 0], [255, 128, 0], [255, 220, 0],
    [0, 200, 0], [0, 220, 220], [0, 90, 255], [160, 0, 220], [128, 0, 0], [0, 80, 0], [0, 0, 110], [110, 70, 30],
];

impl Wanted {
    pub fn add(&mut self, colour: [u8; 3], weight: u32) {
        let w = &mut self.weights[cell(colour)];
        *w = w.saturating_add(weight);
    }

    /// The same for the same colours in any order and on any machine.
    pub fn palette(&self) -> Palette {
        let mut colours = [[0; 3]; 256];
        colours[..16].copy_from_slice(&FIXED);
        let few = self.few(240);
        colours[16..16 + few.len()].copy_from_slice(&few);
        Palette { count: 16 + few.len(), colours, near: vec![0; 1 << 15].into_boxed_slice() }
    }

    /// At most `most` colours that stand for all.
    pub fn few(&self, most: usize) -> Vec<[u8; 3]> {
        struct Group {
            from: usize,
            to: usize,
            weight: u64,
            /// The longest edge of its box, in steps, and along which colour.
            edge: usize,
            along: usize,
        }
        let mut cells: Vec<(u16, u32)> =
            self.weights.iter().enumerate().filter(|(_, w)| **w > 0).map(|(c, w)| (c as u16, w.isqrt() + 1)).collect();
        let group = |cells: &[(u16, u32)], from: usize, to: usize| -> Group {
            let mut ends = [(31, 0); 3];
            let mut weight = 0;
            for &(c, w) in &cells[from..to] {
                weight += w as u64;
                for (i, (low, high)) in ends.iter_mut().enumerate() {
                    let v = channel(c as usize, i);
                    (*low, *high) = ((*low).min(v), (*high).max(v));
                }
            }
            // The eye tells greens apart best and blues worst.
            let long = |i: usize| (ends[i].1 - ends[i].0) * [3, 4, 2][i];
            let along = (0..3).rev().max_by_key(|&i| long(i)).unwrap_or(0);
            Group { from, to, weight, edge: long(along), along }
        };
        let mut groups = Vec::with_capacity(most);
        if !cells.is_empty() {
            groups.push(group(&cells, 0, cells.len()));
        }
        while groups.len() < most {
            // The group in which the most is most wrong is halved.
            let worst = (0..groups.len()).max_by_key(|&i| (groups[i].weight * (groups[i].edge * groups[i].edge) as u64, i));
            let Some(worst) = worst.filter(|&i| groups[i].edge > 0) else { break };
            let g = groups.swap_remove(worst);
            let part = &mut cells[g.from..g.to];
            part.sort_unstable_by_key(|&(c, _)| (channel(c as usize, g.along), c));
            let (mut sum, mut at) = (0, 0);
            while sum * 2 < g.weight {
                sum += part[at].1 as u64;
                at += 1;
            }
            // Never within one step of the colour, and never nothing on one side.
            let step = |i: usize| channel(part[i].0 as usize, g.along);
            while at < part.len() && at > 0 && step(at) == step(at - 1) {
                at += 1;
            }
            if at >= part.len() {
                at = part.len() - 1;
                while step(at) == step(at - 1) {
                    at -= 1;
                }
            }
            groups.push(group(&cells, g.from, g.from + at));
            groups.push(group(&cells, g.from + at, g.to));
        }
        let mean = |g: &Group| {
            let sum = |i: usize| cells[g.from..g.to].iter().map(|&(c, w)| channel(c as usize, i) as u64 * w as u64).sum::<u64>();
            // Stretched so that 31 is white.
            core::array::from_fn(|i| ((sum(i) * 255 + g.weight * 15) / (g.weight * 31)) as u8)
        };
        groups.iter().map(mean).collect()
    }
}

pub struct Palette {
    pub colours: [[u8; 3]; 256],
    count: usize,
    /// For each step of red, green and blue the nearest colour, and 256 if that has been worked out.
    near: Box<[u16]>,
}
impl Default for Palette {
    /// Even steps, for as long as nobody knows what is wanted.
    fn default() -> Self {
        let mut all = Wanted::default();
        for i in 0..216u32 {
            all.add([(i / 36 * 51) as u8, (i / 6 % 6 * 51) as u8, (i % 6 * 51) as u8], 1);
        }
        all.palette()
    }
}

impl Palette {
    #[inline]
    pub fn nearest(&mut self, c: [u8; 3]) -> u8 {
        let known = self.near[cell(c)];
        if known != 0 { known as u8 } else { self.search(c) }
    }
    #[cold]
    fn search(&mut self, c: [u8; 3]) -> u8 {
        let whole = |i: usize| (channel(cell(c), i) * 255 + 15) as i32 / 31;
        let [r, g, b] = [whole(0), whole(1), whole(2)];
        let apart = |p: &[u8; 3]| {
            let (r, g, b) = (r - p[0] as i32, g - p[1] as i32, b - p[2] as i32);
            3 * r * r + 5 * g * g + 2 * b * b
        };
        let best = self.colours[..self.count].iter().enumerate().min_by_key(|(_, p)| apart(p)).map_or(0, |(i, _)| i);
        self.near[cell(c)] = best as u16 | 256;
        best as u8
    }
}

#[test]
fn colours_that_are_wanted_are_there() {
    let mut w = Wanted::default();
    for i in 0..200u32 {
        w.add([(i * 37 % 256) as u8, (i * 91 % 256) as u8, (i * 13 % 256) as u8], 1 + i);
    }
    let mut p = w.palette();
    for i in 0..200u32 {
        let c = [(i * 37 % 256) as u8, (i * 91 % 256) as u8, (i * 13 % 256) as u8];
        let got = p.colours[p.nearest(c) as usize];
        assert!(c.iter().zip(got).all(|(a, b)| a.abs_diff(b) <= 8), "{c:?} {got:?}");
    }
    assert_eq!(Wanted::default().palette().colours[4], [255; 3]);
}
