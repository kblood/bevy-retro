//! The finer colours of the A1200. Behind each of the A500's 32 lie eight: its number is that of the A500 + 32 x (0 to 7). So both
//! machines have the same first five planes, and only the A1200 the three that say which of the eight it is.

use crate::palette::{Goal, Rgb, Shade, seen};
use ami_contract::{BLACK, POINTER, WORDS};
use std::collections::BTreeMap;

const BEHIND: usize = 8;

/// What became of the colours of a room on the A1200.
#[derive(Clone, Debug, Default)]
pub struct Finer {
    /// 256 for each palette.
    pub colours: Vec<Vec<Rgb>>,
    /// Of each shade.
    pub numbers: Vec<u8>,
}

/// One of the eight: its colour under each palette. None: nobody has asked for one there.
type Slot = Vec<Option<Rgb>>;

/// Twice as far is worse than two that are near.
fn far(a: Rgb, b: Rgb) -> f64 {
    let (a, b) = (seen(a), seen(b));
    if a == b { 0.0 } else { (0..3).map(|k| (a[k] - b[k]).powi(2)).sum() }
}
/// How far a dot is off in a slot. None: the slot has no colour yet where the dot has one.
fn off(slot: &Slot, goal: &Goal) -> Option<f64> {
    slot.iter().zip(goal).try_fold(0.0, |sum, (s, g)| match (s, g) {
        (_, None) => Some(sum),
        (Some(s), Some(g)) => Some(sum + far(*s, *g)),
        (None, Some(_)) => None,
    })
}

/// `base`: the A500's number of each shade. `fixed`: numbers of the A1200 whose colours are given.
pub fn finer(shades: &[Shade], base: &[u8], fixed: &[(u8, Rgb)], palettes: usize) -> Finer {
    let mut out = Finer { colours: vec![vec![[0; 3]; 32 * BEHIND]; palettes], numbers: vec![BLACK; shades.len()] };
    for nr in 0..32u8 {
        // The same colours in different pictures are one.
        let mut wanted: BTreeMap<&Goal, f64> = BTreeMap::new();
        for (s, _) in shades.iter().zip(base).filter(|s| *s.1 == nr) {
            *wanted.entry(&s.goal).or_default() += s.count;
        }
        let given: Vec<(u8, Rgb)> = fixed.iter().copied().filter(|f| f.0 % 32 == nr).collect();
        let slots = slots(&wanted, given.iter().map(|g| vec![Some(g.1); palettes]).collect());
        // Those that are given have their places, the others take the free ones; the first is used most, which packs best.
        let free = (0..BEHIND as u8).map(|k| nr + 32 * k).filter(|n| given.iter().all(|g| g.0 != *n));
        let places: Vec<u8> = given.iter().map(|g| g.0).chain(free).collect();
        for (slot, place) in slots.iter().zip(&places) {
            for (p, c) in slot.iter().enumerate() {
                out.colours[p][*place as usize] = c.unwrap_or_default();
            }
        }
        for (i, s) in shades.iter().enumerate().filter(|(i, _)| base[*i] == nr) {
            out.numbers[i] = places[best(&slots, &s.goal).0];
        }
    }
    for p in &mut out.colours {
        // `ami-screen` sets these two; until then they can be read.
        WORDS.iter().for_each(|w| p[*w as usize] = p[POINTER as usize + 1]);
    }
    out
}

fn best(slots: &[Slot], goal: &Goal) -> (usize, f64) {
    let all = slots.iter().enumerate().filter_map(|(i, s)| Some((i, off(s, goal)?)));
    all.min_by(|a, b| a.1.total_cmp(&b.1)).unwrap_or((0, f64::MAX))
}

/// At most eight, the given ones first. If there are more colours than places, the two groups of them that harm least share one,
/// and it gets the colour that most of its dots want.
fn slots(wanted: &BTreeMap<&Goal, f64>, given: Vec<Slot>) -> Vec<Slot> {
    let goals: Vec<(&Goal, f64)> = wanted.iter().map(|(g, n)| (*g, *n)).filter(|w| given.is_empty() || best(&given, w.0).1 > 0.0).collect();
    let palettes = goals.first().map_or(0, |g| g.0.len());
    // From each to each, under each palette.
    let from = |p: usize, a: usize, b: usize| Some(far(goals[a].0[p]?, goals[b].0[p]?));
    let all = 0..goals.len();
    let ways: Vec<Vec<Vec<Option<f64>>>> =
        (0..palettes).map(|p| all.clone().map(|a| all.clone().map(|b| from(p, a, b)).collect()).collect()).collect();
    // The one of them whose colour all of them take with the least harm, and that harm.
    let middle = |p: usize, h: &[usize]| {
        let harm = |c: usize| h.iter().map(|o| ways[p][c][*o].unwrap_or(0.0) * goals[*o].1).sum::<f64>();
        h.iter().filter(|c| goals[**c].0[p].is_some()).map(|c| (*c, harm(*c))).min_by(|a, b| a.1.total_cmp(&b.1))
    };
    let harm = |h: &[usize]| (0..palettes).filter_map(|p| middle(p, h)).map(|m| m.1).sum::<f64>();
    let taken = |h: &[usize]| {
        let one = |s: &Slot| h.iter().map(|g| off(s, goals[*g].0).unwrap_or(0.0) * goals[*g].1).sum::<f64>();
        given.iter().map(one).fold(f64::MAX, f64::min)
    };

    /// Some that share a slot.
    struct Heap {
        of: Vec<usize>,
        harm: f64,
        /// The harm if a given one takes them, and that together with each of the heaps before this.
        taken: f64,
        with: Vec<f64>,
    }
    let heap = |of: Vec<usize>| Heap { harm: harm(&of), taken: taken(&of), of, with: vec![] };
    let mut heaps: Vec<Heap> = all.map(|g| heap(vec![g])).collect();
    let both = |a: &Heap, b: &Heap| harm(&[&a.of[..], &b.of[..]].concat());
    for i in 0..heaps.len() {
        heaps[i].with = (0..i).map(|j| both(&heaps[i], &heaps[j])).collect();
    }
    loop {
        // Joined as long as it costs nothing, and further while there are too many.
        let mut least = (f64::MAX, 0, None);
        for (i, h) in heaps.iter().enumerate() {
            let pairs = h.with.iter().enumerate().map(|(j, w)| (w - heaps[j].harm - h.harm, i, Some(j)));
            for l in pairs.chain([(h.taken - h.harm, i, None)]) {
                if l.0 < least.0 {
                    least = l;
                }
            }
        }
        if heaps.is_empty() || least.0 > 0.0 && heaps.len() + given.len() <= BEHIND {
            break;
        }
        let gone = heaps.remove(least.1);
        for h in &mut heaps[least.1..] {
            h.with.remove(least.1);
        }
        let Some(j) = least.2 else { continue };
        let new = heap([&heaps[j].of[..], &gone.of[..]].concat());
        heaps[j] = new;
        for i in 0..heaps.len() {
            let cost = both(&heaps[i], &heaps[j]);
            if i < j {
                heaps[j].with.push(cost);
            } else if i > j {
                heaps[i].with[j] = cost;
            }
        }
    }
    let count = |h: &Heap| h.of.iter().map(|g| goals[*g].1).sum::<f64>();
    heaps.sort_by(|a, b| count(b).total_cmp(&count(a)));
    let slot = |h: &Heap| (0..palettes).map(|p| goals[middle(p, &h.of)?.0].0[p]).collect();
    let own: Vec<Slot> = heaps.iter().map(slot).collect();
    given.into_iter().chain(own).collect()
}
