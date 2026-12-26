//! Where one can walk, and all ways between the corners worked out by the PC's own floor. See `ami_contract::story::Floor`.

use crate::Res;
use adv_contract::Spot;
use adv_core::walk::Floor;
use ami_contract::story::NO;

/// 1/16 dots.
fn fine(s: Spot) -> Res<[u8; 4]> {
    let one = |v: f32| i16::try_from((v * 16.0).round() as i32).map_err(|_| "a floor is larger than 2047 dots");
    let ([a, b], [c, d]) = (one(s.x)?.to_be_bytes(), one(s.y)?.to_be_bytes());
    Ok([a, b, c, d])
}

pub fn pack(walk: &[Vec<Spot>], holes: &[Vec<Spot>]) -> Res<Vec<u8>> {
    let floor = Floor::new(walk, holes);
    let (corners, rims) = (floor.corners(), floor.rims());
    let n = corners.len();
    let far = |a: Spot, b: Spot| (a.x as f64 - b.x as f64).hypot(a.y as f64 - b.y as f64);
    // The way from each corner to each other one: how long it is, and where it goes first.
    let mut way = vec![vec![(f64::INFINITY, NO); n]; n];
    for (i, a) in corners.iter().enumerate() {
        for (j, b) in corners.iter().enumerate() {
            if i == j || floor.straight(*a, *b) {
                way[i][j] = (far(*a, *b), j as u8);
            }
        }
    }
    for over in 0..n {
        for i in 0..n {
            for j in 0..n {
                let long = way[i][over].0 + way[over][j].0;
                if long < way[i][j].0 - 1e-6 {
                    way[i][j] = (long, way[i][over].1);
                }
            }
        }
    }
    let count = |n: usize| u8::try_from(n).ok().filter(|n| *n < NO).ok_or("a floor has more than 254 corners or rims");
    let mut out = vec![count(walk.len())?, count(holes.len())?, count(n)?, count(rims.len())?];
    for poly in walk.iter().chain(holes) {
        out.extend([count(poly.len())?, 0]);
        for s in poly {
            out.extend(fine(*s)?);
        }
    }
    for s in &corners {
        out.extend(fine(*s)?);
    }
    out.extend(way.iter().flatten().map(|w| w.1));
    if n % 2 != 0 {
        out.push(0);
    }
    for (long, _) in way.iter().flatten() {
        out.extend(((long * 16.0).round().min(65535.0) as u16).to_be_bytes());
    }
    for (a, b) in &rims {
        out.extend(fine(*a)?);
        out.extend(fine(*b)?);
    }
    Ok(out)
}
