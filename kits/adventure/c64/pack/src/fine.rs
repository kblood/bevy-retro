//! People drawn in single dots: two multicolour sprites with a hires one in front, each where it is needed, and colours that change on
//! the way down (docs/work/C64-FINE-FIGURES.md).

use crate::{
    Res,
    look::{FINE, FRAME, SHARED, Sprites},
    paint::name,
};
use std::collections::BTreeMap;

/// From which line on which colours: line, first multicolour sprite, second, hires sprite.
pub type Zone = [u8; 4];
/// In byte 63 of the first's lower half: its colour is needed from the first line on.
pub const EARLY: u8 = 128;
/// Lines that must lie between two colours of the same sprite, for the change.
pub const SLACK: u8 = 3;
/// Changes of colour in one picture, beside those between its halves.
pub const CHANGES: usize = 2;
const HALF: usize = FINE.1 / 2;
const WHO: [&str; 3] = ["hires", "first", "second"];

/// One colour of one sprite (0 to 2) that becomes another inside a half: on any line from `may` to `must`, counted from the top of the picture.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Change {
    pub sprite: u8,
    pub colour: u8,
    pub may: u8,
    pub must: u8,
}

/// The zones of each cell, from `fine` in its `sheet.json`. Nothing there: the sheet is of another kind.
pub fn zones(json: &[u8]) -> Res<BTreeMap<u32, Vec<Zone>>> {
    let all: serde_json::Value = serde_json::from_slice(json.strip_prefix(b"\xef\xbb\xbf").unwrap_or(json))?;
    let Some(fine) = all.get("fine") else { return Ok(BTreeMap::new()) };
    let fine: BTreeMap<u32, Vec<Zone>> = serde_json::from_value(fine.clone()).map_err(|e| format!("fine: {e}"))?;
    for (nr, list) in &fine {
        let rising = list.windows(2).all(|z| z[0][0] < z[1][0]);
        let good = list.iter().all(|z| (z[0] as usize) < FINE.1 && z[1..].iter().all(|c| *c < 16));
        if list.first().is_none_or(|z| z[0] != 0) || !rising || !good {
            return Err(format!("fine: the zones of frame {nr} must begin with line 0 and go down, with colours 0 to 15").into());
        }
        if let Some(z) = list.iter().find(|z| SHARED.contains(&z[3]) || z[1..3].contains(&z[3])) {
            return Err(format!("fine: frame {nr}, from line {}: the hires sprite must have a colour of its own", z[0]).into());
        }
    }
    Ok(fine)
}

/// Lets the pictures of a person change their colours in the same lines wherever they can: the player works its lines out anew only when
/// something is different, and nobody hops by a line in the middle of a walk.
pub fn agree<'a>(all: impl Iterator<Item = &'a mut Sprites>) {
    let mut groups: Vec<(Vec<Change>, Vec<&mut Sprites>)> = vec![];
    for one in all.filter(|s| !s.changes.is_empty()) {
        let shared = |have: &[Change]| {
            let both = have.iter().zip(&one.changes).map(|(a, b)| Change { may: a.may.max(b.may), must: a.must.min(b.must), ..*a });
            let alike = have.len() == one.changes.len() && have.iter().zip(&one.changes).all(|(a, b)| (a.sprite, a.colour) == (b.sprite, b.colour));
            let both: Vec<Change> = both.filter(|c| c.must >= c.may + SLACK).collect();
            (alike && both.len() == have.len()).then_some(both)
        };
        match groups.iter_mut().find_map(|g| shared(&g.0).map(|both| (both, g))) {
            Some((both, group)) => {
                group.0 = both;
                group.1.push(one);
            }
            None => groups.push((one.changes.clone(), vec![one])),
        }
    }
    for (changes, group) in groups {
        group.into_iter().for_each(|s| s.changes.clone_from(&changes));
    }
}

/// The sprites that show these 48 x 42 dots exactly, or all that is in the way of it.
pub fn sprites(dots: &[Option<u8>], zones: &[Zone]) -> Result<Sprites, Vec<String>> {
    let (w, h) = FINE;
    let mut faults = vec![];
    let colours = |y: usize| zones.iter().rev().find(|z| z[0] as usize <= y).map_or([0; 3], |z| [z[3], z[1], z[2]]);
    // For each pair of dots what the multicolour sprites have there, and for each dot whether the hires sprite has it.
    let mut pairs = vec![None; w / 2 * h];
    let mut front = vec![false; w * h];
    for (y, x) in (0..h).flat_map(|y| (0..w).step_by(2).map(move |x| (y, x))) {
        let [hires, first, second] = colours(y);
        let two = [dots[y * w + x], dots[y * w + x + 1]];
        two.iter().enumerate().for_each(|(i, d)| front[y * w + x + i] = *d == Some(hires));
        let mut rest = two.iter().filter(|d| **d != Some(hires));
        let below = rest.next().copied().flatten();
        if rest.next().is_some_and(|d| *d != below) {
            faults.push(format!("line {y}, dots {x} and {}: they belong together, but are not alike and neither is hires", x + 1));
        } else if let Some(c) = below.filter(|c| !SHARED.contains(c) && ![first, second].contains(c)) {
            faults.push(format!("line {y}, dot {x}: {} is no colour of that line (first {}, second {})", name(c), name(first), name(second)));
        }
        pairs[y * w / 2 + x / 2] = below;
    }
    if !faults.is_empty() {
        return Err(faults);
    }
    // Whose a pair is: 1 the first's, 2 the second's, 0 black or light red, which either can show.
    let whose = |y: usize, c: u8| if SHARED.contains(&c) { 0 } else { 1 + (colours(y)[1] != c) as usize };
    // The columns that each must cover: from, to.
    let mut need = [(w, 0); 3];
    let mut wide = |who: usize, x: usize, to: usize| need[who] = (need[who].0.min(x), need[who].1.max(to));
    let mut both = vec![];
    for (y, x) in (0..h).flat_map(|y| (0..w).map(move |x| (y, x))) {
        if front[y * w + x] {
            wide(0, x, x + 1);
        }
        match pairs[y * w / 2 + x / 2].map(|c| whose(y, c)) {
            Some(0) => both.push(x),
            Some(who) => wide(who, x, x + 1),
            None => {}
        }
    }
    let middle = |o: usize| o.abs_diff(12);
    let can: Vec<Vec<usize>> = need.iter().map(|(l, r)| (0..=w - 24).step_by(2).filter(|o| l >= r || (o <= l && *r <= o + 24)).collect()).collect();
    for ((who, (l, r)), _) in WHO.iter().zip(need).zip(&can).filter(|n| n.1.is_empty()) {
        faults.push(format!("the {who} sprite would reach from dot {l} to {}: 24 dots from an even one are the most", r - 1));
    }
    if !faults.is_empty() {
        return Err(faults);
    }
    let covers = |o: usize, x: usize| (o..o + 24).contains(&x);
    let at = can[1]
        .iter()
        .flat_map(|a| can[2].iter().map(move |b| (*a, *b)))
        .filter(|(a, b)| both.iter().all(|x| covers(*a, *x) || covers(*b, *x)))
        .min_by_key(|(a, b)| (middle(*a) + middle(*b), *a, *b));
    let (Some((a, b)), Some(front_at)) = (at, can[0].iter().copied().min_by_key(|o| middle(*o))) else {
        return Err(vec!["black and light red reach farther than both multicolour sprites".into()]);
    };
    let at = [front_at, a, b];
    let corner = at.into_iter().min().unwrap_or(0);

    let mut out = Sprites { dots: [0; FRAME], corner: (corner as i8 - 24, -(h as i8)), changes: vec![] };
    for (y, x) in (0..h).flat_map(|y| (0..w).map(move |x| (y, x))) {
        let mut put = |who: usize, bits: u8| {
            let i = x - at[who];
            out.dots[(y / HALF * 3 + who) * 64 + y % HALF * 3 + i / 8] |= bits << (7 - i % 8);
        };
        if front[y * w + x] {
            put(0, 1);
        }
        if let Some(c) = pairs[y * w / 2 + x / 2] {
            // 01 black, 10 its own, 11 light red.
            let bits = if c == SHARED[0] { 1 } else if c == SHARED[1] { 3 } else { 2 };
            let who = match whose(y, c) {
                0 => 1 + !covers(a, x) as usize,
                who => who,
            };
            put(who, bits >> (1 - x % 2) & 1);
        }
    }
    // What counts is where a colour is seen.
    for who in 0..3 {
        let mut have = colours(0)[who];
        let mut waist = None;
        for half in 0..2 {
            let mut last = None;
            for y in half * HALF..(half + 1) * HALF {
                let c = colours(y)[who];
                let seen = if who == 0 { front[y * w..][..w].contains(&true) } else { pairs[y * w / 2..][..w / 2].iter().any(|p| *p == Some(c) && whose(y, c) == who) };
                if !seen {
                    continue;
                }
                match last {
                    None => {
                        out.dots[(half * 3 + who) * 64 + 63] = c;
                        // The player writes the colours of the lower half while its first line is drawn, or if it must the first's at
                        // the end of the line before.
                        if let Some(l) = waist.filter(|_| half == 1 && c != have && y == HALF) {
                            if who == 1 && l < HALF - 1 {
                                out.dots[(half * 3 + who) * 64 + 63] |= EARLY;
                            } else {
                                faults.push(format!(
                                    "the {} sprite is {} until line {l} and {} from line {y}: at the waist the new colour can be there from line {}{}",
                                    WHO[who],
                                    name(have),
                                    name(c),
                                    HALF + 1,
                                    if who == 1 { format!(", or if the old one ends before line {}", HALF - 1) } else { String::new() }
                                ));
                            }
                        }
                    }
                    Some(l) if c != have => {
                        if y - l - 1 < SLACK as usize {
                            faults.push(format!(
                                "the {} sprite is {} until line {l} and {} from line {y}: at least {SLACK} lines must lie between",
                                WHO[who],
                                name(have),
                                name(c)
                            ));
                        }
                        out.changes.push(Change { sprite: who as u8, colour: c, may: l as u8 + 1, must: y as u8 });
                    }
                    _ => {}
                }
                (have, last) = (c, Some(y));
            }
            waist = waist.or(last);
            if last.is_none() {
                out.dots[(half * 3 + who) * 64 + 63] = have;
            }
        }
        out.dots[who * 64 + 63] |= ((at[who] - corner) as u8 / 2) << 4;
    }
    out.changes.sort_by_key(|c| (c.must, c.may));
    if out.changes.len() > CHANGES {
        faults.push(format!("{} changes of colour beside the one in the middle, {CHANGES} are the most", out.changes.len()));
    }
    if faults.is_empty() { Ok(out) } else { Err(faults) }
}
