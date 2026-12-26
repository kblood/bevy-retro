//! Which of the sixteen colours stands for which colour of a picture.
//!
//! Dot by dot the nearest colour is a poor choice: brown wood comes out pink, a dark green tree grey, and two walls of different colours
//! the same. So the colours of a whole picture are put into groups, and each group gets one of the sixteen. What counts is how near it
//! is, whether its hue stays, and whether groups that lie side by side can still be told apart. Areas of one colour stay areas of one
//! colour: there is no pattern of dots unless somebody asks for it.

use crate::look::{Costs, Lab, palette};
use serde::{Deserialize, Serialize};

/// What a game maker can choose for a room: `settings.json` in its folder `c64`.
#[derive(Clone, Copy, Debug, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Settings {
    /// 0: as dark as on the PC, 1: night becomes dusk.
    pub light: f32,
    /// 0: clean areas, 1: shades are mixed from dots of two colours.
    pub dots: f32,
}
impl Default for Settings {
    fn default() -> Self {
        Settings { light: 0.5, dots: 0.0 }
    }
}
impl Settings {
    pub fn checked(self) -> Result<Settings, String> {
        let fits = |v: f32| (0.0..=1.0).contains(&v);
        if fits(self.light) && fits(self.dots) { Ok(self) } else { Err("`light` and `dots` go from 0 to 1".into()) }
    }
}

const GROUPS: usize = 24;
/// Rows of dots that a person's head takes.
pub const HEAD: usize = 12;
/// Hues weigh more than light when colours are put into groups.
const WEIGHT: Lab = [1.0, 1.6, 1.6];

fn far(a: Lab, b: Lab) -> f32 {
    (0..3).map(|i| (a[i] - b[i]).powi(2)).sum()
}
fn weighed(l: Lab) -> Lab {
    [l[0] * WEIGHT[0], l[1] * WEIGHT[1], l[2] * WEIGHT[2]]
}
fn ramp(v: f32, from: f32, to: f32) -> f32 {
    ((v - from) / (to - from)).clamp(0.0, 1.0)
}
fn chroma(l: Lab) -> f32 {
    l[1].hypot(l[2])
}
fn hue(l: Lab) -> f32 {
    l[2].atan2(l[1]).to_degrees().rem_euclid(360.0)
}

/// How well each of the sixteen stands for one colour by itself.
pub struct Judge {
    all: [Lab; 16],
    hues: [f32; 16],
    light: f32,
    skin: bool,
}
impl Judge {
    /// `skin`: for people. Rose is in every sprite and is the colour of skin.
    pub fn new(set: Settings, skin: bool) -> Judge {
        let all = palette();
        let mut hues = all.map(hue);
        // Red and rose are seen as red, orange and brown as wood, yellow as gold, whatever the measure says.
        for (c, h) in [(2, 17.0), (10, 15.0), (8, 52.0), (9, 60.0), (7, 90.0)] {
            hues[c] = h;
        }
        Judge { all, hues, light: set.light, skin }
    }
    /// `face`: it is seen where a person has the head.
    pub fn costs(&self, c: Lab, face: bool) -> Costs {
        let (l, much, h) = (c[0], chroma(c), hue(c));
        let toe = 0.13 - 0.1 * self.light;
        let light = ((l - toe) / (1.0 - toe)).clamp(0.0, 1.0).powf(1.15 - 0.5 * self.light);
        // How much of a colour it is at all. There is no dark green among the sixteen: a tree has to be bright or lose its green. Dark
        // violet is what painters use for shade, and grey does as well.
        let green = (125.0..225.0).contains(&h);
        let mut is = if green { ramp(much, 0.015, 0.04) } else { ramp(much / l.max(0.1), 0.05, 0.12) * ramp(much, 0.02, 0.05) };
        if (270.0..345.0).contains(&h) {
            is *= 1.0 - 0.8 * ramp(h, 291.0, 299.0);
        }
        // A night that is blue has to be so, however dark it is.
        let blue = (245.0..293.0).contains(&h) && much > 0.045;
        let dark = match (blue, self.skin) {
            (true, _) => (0.16, 0.3),
            (_, true) => (0.2, 0.34),
            _ => (0.28, 0.42),
        };
        let mut out = [0.0; 16];
        for (p, out) in out.iter_mut().enumerate() {
            let its = chroma(self.all[p]);
            let mut e = (light - self.all[p][0]).powi(2) + 0.5 * (much * 1.2 - its).powi(2);
            if p == 0 {
                e += 0.1 * is * ramp(l, 0.2, 0.4) + 0.06 * ramp(much, 0.07, 0.1);
            } else if its < 0.02 {
                e += 0.1 * is * ramp(l, dark.0, dark.1);
            } else {
                let off = ((h - self.hues[p] + 180.0).rem_euclid(360.0) - 180.0).abs();
                e += 0.12 * (off / 60.0).min(1.6).powi(2) * (is + 0.15).min(1.0) + (1.0 - is) * its * its * 1.5;
            }
            // Violet cries, and a weak red is a brown.
            if p == 4 {
                e += 0.04 * if (300.0..345.0).contains(&h) { ramp(0.12 - much, 0.0, 0.06) } else { 1.0 };
            }
            if p == 2 || p == 10 {
                e += 0.03 * ramp(0.1 - much, 0.0, 0.04);
            }
            // The only green there is.
            if p == 5 && green && (l > 0.4 || !self.skin) {
                e *= 1.0 - 0.5 * is;
            }
            // Rose is no gold.
            if p == 10 {
                e += 0.06 * is * ramp(h, 42.0, 56.0) * if h < 120.0 { 1.0 } else { 0.0 };
            }
            *out = e;
        }
        if self.skin && face && (30.0..85.0).contains(&h) && (0.6..0.93).contains(&l) && (0.05..0.134).contains(&much) {
            out[10] = out[10].min(0.002);
            out[7] += 0.04;
        } else if self.skin && face && (30.0..58.0).contains(&h) && l > 0.54 && l < 0.7 {
            // The shaded side of a face.
            out[10] = out[10].min(0.012);
        } else if self.skin && (60.0..95.0).contains(&h) && l > 0.62 && much > 0.11 {
            // A yellow coat.
            out[7] = out[7].min(0.01);
        }
        out
    }
}

/// How far the sixteen are from one another, squared.
pub fn between() -> [Costs; 16] {
    let all = palette();
    all.map(|a| all.map(|b| far(a, b)))
}

/// Rows of dots; `None`: nothing is there.
pub struct Sheet {
    pub wide: usize,
    pub dots: Vec<Option<Lab>>,
}

/// The groups of colours of some pictures that belong together, and what each became.
pub struct Scheme {
    middles: Vec<Lab>,
    pub to: Vec<u8>,
    costs: Vec<Costs>,
    judge: Judge,
    pub mix: f32,
}

impl Scheme {
    pub fn new(sheets: &[Sheet], set: Settings, skin: bool) -> Scheme {
        let judge = Judge::new(set, skin);
        let middles = groups(sheets);
        let n = middles.len();
        // Who lies beside whom, and how often.
        let (mut beside, mut area, mut head) = (vec![vec![0.0f32; n]; n], vec![0.0f32; n], vec![0.0f32; n]);
        for s in sheets {
            let is: Vec<Option<usize>> = s.dots.iter().map(|d| d.map(|d| nearest(&middles, d))).collect();
            let top = is.iter().position(Option::is_some).unwrap_or(0) / s.wide;
            for (i, a) in is.iter().enumerate() {
                let Some(a) = *a else { continue };
                area[a] += 1.0;
                head[a] += f32::from(i / s.wide < top + HEAD);
                let right = ((i + 1) % s.wide != 0).then(|| is.get(i + 1)).flatten();
                for b in [right, is.get(i + s.wide)].into_iter().flatten().flatten().filter(|b| **b != a) {
                    beside[a][*b] += 1.0;
                    beside[*b][a] += 1.0;
                }
            }
        }
        let single: Vec<Costs> = (0..n).map(|i| judge.costs(middles[i], head[i] > 0.4 * area[i])).collect();
        // People are small: what counts is that a coat is one coat.
        let to = assign(&middles, &single, &beside, &area, if skin { 0.3 } else { 0.7 });
        let far = between();
        // In a cell without room for the colour that was meant: one that is like it, and like the original.
        let costs = to.iter().zip(&single).map(|(t, s)| std::array::from_fn(|p| far[*t as usize][p] + 0.15 * s[p])).collect();
        Scheme { middles: middles.into_iter().map(weighed).collect(), to, costs, judge, mix: set.dots }
    }
    /// What each of the sixteen costs in place of this colour. `pattern`: -0.5 to 0.5, by the place of the dot.
    pub fn costs(&self, l: Lab, pattern: f32) -> Costs {
        let w = weighed(l);
        let i = (0..self.middles.len()).min_by(|a, b| far(self.middles[*a], w).total_cmp(&far(self.middles[*b], w))).unwrap_or(0);
        let flat = self.costs.get(i).copied().unwrap_or_default();
        if self.mix <= 0.0 {
            return flat;
        }
        let own = self.judge.costs([(l[0] + pattern * 0.22 * self.mix).clamp(0.0, 1.0), l[1], l[2]], false);
        std::array::from_fn(|p| flat[p] * (1.0 - self.mix) + own[p] * self.mix)
    }
}

/// Dots that stand alone in a colour that is not far from the others around them become like those: a picture of 160 x 144 dots has no
/// room for them. Lines stay. `None` has no colour; `fixed` says which dots keep theirs.
pub fn calm(dots: &mut [Option<Costs>], wide: usize, much: f32, fixed: &dyn Fn(usize) -> bool) {
    let cheapest = |c: &Costs| (0..16).min_by(|a, b| c[*a].total_cmp(&c[*b])).unwrap_or(0);
    let mut is: Vec<Option<usize>> = dots.iter().map(|d| d.as_ref().map(cheapest)).collect();
    let first = is.clone();
    for _ in 0..3 {
        let before = is.clone();
        for (i, d) in dots.iter().enumerate() {
            let Some(d) = d.as_ref().filter(|_| !fixed(i)) else { continue };
            let (x, y) = ((i % wide) as i32, (i / wide) as i32);
            let mut near = [0.0f32; 16];
            for (dx, dy) in (-1..2).flat_map(|dy| (-1..2).map(move |dx| (dx, dy))).filter(|d| *d != (0, 0)) {
                let (nx, ny) = (x + dx, y + dy);
                if !(0..wide as i32).contains(&nx) || ny < 0 {
                    continue;
                }
                if let Some(c) = before.get(ny as usize * wide + nx as usize).copied().flatten() {
                    near[c] += if dx == 0 || dy == 0 { 1.0 } else { 0.5 };
                }
            }
            is[i] = (0..16).min_by(|a, b| (d[*a] - much * near[*a]).total_cmp(&(d[*b] - much * near[*b])));
        }
    }
    for ((d, is), first) in dots.iter_mut().zip(is).zip(first) {
        let (Some(d), Some(is)) = (d, is) else { continue };
        if Some(is) != first {
            // It wants what the others have, and then what is like it.
            let (own, far) = (*d, between()[is]);
            *d = std::array::from_fn(|p| far[p] + 0.15 * own[p]);
        }
    }
}
/// How strongly dots follow the ones around them, see [`calm`].
pub const CALM: f32 = 0.008;

fn nearest(middles: &[Lab], l: Lab) -> usize {
    let w = weighed(l);
    (0..middles.len()).min_by(|a, b| far(weighed(middles[*a]), w).total_cmp(&far(weighed(middles[*b]), w))).unwrap_or(0)
}

/// The colours that matter: common ones and those far from all others.
fn groups(sheets: &[Sheet]) -> Vec<Lab> {
    let mut count: std::collections::BTreeMap<[i16; 3], f32> = Default::default();
    for d in sheets.iter().flat_map(|s| &s.dots).flatten() {
        *count.entry(weighed(*d).map(|v| (v * 400.0).round() as i16)).or_default() += 1.0;
    }
    let all: Vec<(Lab, f32)> = count.into_iter().map(|(k, n)| (k.map(|v| v as f32 / 400.0), n)).collect();
    let Some(first) = all.iter().max_by(|a, b| a.1.total_cmp(&b.1)) else { return vec![[0.0; 3]] };
    let mut middles = vec![first.0];
    let mut off: Vec<f32> = all.iter().map(|a| far(a.0, first.0)).collect();
    while middles.len() < GROUPS {
        let worth = |i: usize| off[i] * all[i].1.sqrt();
        let Some(i) = (0..all.len()).max_by(|a, b| worth(*a).total_cmp(&worth(*b))) else { break };
        if off[i] < 0.0004 {
            break;
        }
        middles.push(all[i].0);
        all.iter().zip(&mut off).for_each(|(a, o)| *o = o.min(far(a.0, all[i].0)));
    }
    for _ in 0..12 {
        let mut sums = vec![([0.0f32; 3], 0.0f32); middles.len()];
        for (c, n) in &all {
            let i = (0..middles.len()).min_by(|a, b| far(middles[*a], *c).total_cmp(&far(middles[*b], *c))).unwrap_or(0);
            (0..3).for_each(|k| sums[i].0[k] += c[k] * n);
            sums[i].1 += n;
        }
        for (m, (sum, n)) in middles.iter_mut().zip(sums) {
            if n > 0.0 {
                *m = sum.map(|v| v / n);
            }
        }
    }
    middles.into_iter().map(|m| std::array::from_fn(|i| m[i] / WEIGHT[i])).collect()
}

/// Gives each group its colour: near by itself, and different from what lies beside it as far as the originals differ.
fn assign(middles: &[Lab], single: &[Costs], beside: &[Vec<f32>], area: &[f32], apart: f32) -> Vec<u8> {
    let n = middles.len();
    let all = palette();
    let off = between().map(|r| r.map(f32::sqrt));
    let pair = |i: usize, j: usize, p: usize, q: usize| {
        let (a, b) = (middles[i], middles[j]);
        let want = ((a[0] - b[0]).powi(2) + 1.5 * ((a[1] - b[1]).powi(2) + (a[2] - b[2]).powi(2))).sqrt().min(0.25);
        let lost = (want - off[p][q]).max(0.0).powi(2) / (want + 1e-6);
        // The lighter one stays the lighter one.
        let (light, now) = (a[0] - b[0], all[p][0] - all[q][0]);
        lost + if now.abs() > 0.04 && now * light < 0.0 { 0.5 * light.abs() } else { 0.0 }
    };
    let mut lost = vec![[[0.0f32; 16]; 16]; n * n];
    for (i, j) in (0..n).flat_map(|i| (0..n).map(move |j| (i, j))).filter(|(i, j)| beside[*i][*j] > 0.0) {
        for (p, q) in (0..16).flat_map(|p| (0..16).map(move |q| (p, q))) {
            lost[i * n + j][p][q] = apart * beside[i][j] * pair(i, j, p, q);
        }
    }
    let mut dice = 1u32;
    let mut roll = |sides: usize| {
        dice = dice.wrapping_mul(1_664_525).wrapping_add(1_013_904_223);
        (dice >> 16) as usize % sides
    };
    let order: Vec<Vec<usize>> = single
        .iter()
        .map(|s| {
            let mut o: Vec<usize> = (0..16).collect();
            o.sort_by(|a, b| s[*a].total_cmp(&s[*b]));
            o
        })
        .collect();
    let mut found = (f32::MAX, vec![0usize; n]);
    for go in 0..24 {
        let mut x: Vec<usize> = order.iter().map(|o| if go == 0 { o[0] } else { o[roll(4)] }).collect();
        for _ in 0..40 {
            let mut moved = false;
            for i in 0..n {
                let cost = |p: usize| area[i] * single[i][p] + (0..n).map(|j| lost[i * n + j][p][x[j]]).sum::<f32>();
                let to = (0..16).min_by(|a, b| cost(*a).total_cmp(&cost(*b))).unwrap_or(0);
                moved |= to != x[i];
                x[i] = to;
            }
            if !moved {
                break;
            }
        }
        let sum: f32 = (0..n).map(|i| area[i] * single[i][x[i]] + 0.5 * (0..n).map(|j| lost[i * n + j][x[i]][x[j]]).sum::<f32>()).sum();
        if sum < found.0 {
            found = (sum, x);
        }
    }
    found.1.into_iter().map(|c| c as u8).collect()
}
