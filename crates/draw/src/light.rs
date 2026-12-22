//! How bright a face is. Whoever draws with a card that knows no light can use it too.
use crate::{gl::{Face, Lights, Mesh, Paint, Place}, num::*};
use alloc::vec::Vec;

/// The colour of each face, lit, for a card or library that takes colours with the corners. Texture times colour comes after.
/// Seen from behind, a face of a paint with both sides has the light of its front.
pub fn faces(mesh: &Mesh, place: &Place, lights: &Lit, paint: &Paint, out: &mut Vec<[u8; 3]>) {
    let mut seen = Seen::default();
    let corners = || mesh.places.iter().map(|&p| metres(p));
    let end = |f: fn(i32, i32) -> i32| -> [Fx; 3] { core::array::from_fn(|i| corners().map(|p| p[i]).reduce(f).unwrap_or(0)) };
    let (low, high) = (end(i32::min), end(i32::max));
    let long = place.axes.map(|a| length(a.map(|v| fixed(v, 20)))).into_iter().max().unwrap_or(0);
    let radius = mul_dir(length(core::array::from_fn(|i| high[i].saturating_sub(low[i]))) / 2, long);
    let (axes, middle) = (place.axes.map(|a| a.map(|v| fixed(v, 20))), metres(place.middle));
    let half: [Fx; 3] = core::array::from_fn(|i| ((low[i] as i64 + high[i] as i64) / 2) as i32);
    let centre = core::array::from_fn(|i| middle[i].saturating_add(dot([axes[0][i], axes[1][i], axes[2][i]], half)));
    lights.at(place, centre, radius, &mut seen);
    out.clear();
    out.extend(mesh.faces.iter().map(|f| {
        let four = f.at.map(|a| metres(mesh.places[a as usize]));
        let middle = core::array::from_fn(|i| (four.iter().map(|p| p[i] as i64).sum::<i64>() / 4) as i32);
        let light = if paint.bright { 255 } else { seen.on(f.normal.map(|v| fixed(v, 20)), middle, false) };
        lit(tinted(paint.colour, f), light)
    }));
}
/// A paint's colour on a face with one of its own.
pub fn tinted(colour: [u8; 3], face: &Face) -> [u8; 3] {
    times(colour, face.colour)
}
pub fn times(a: [u8; 3], b: [u8; 3]) -> [u8; 3] {
    if b == [255; 3] { a } else { core::array::from_fn(|i| ((a[i] as u32 * b[i] as u32 + 127) / 255) as u8) }
}
pub fn lit(colour: [u8; 3], light: u8) -> [u8; 3] {
    times(colour, [light; 3])
}

/// 0 to 255 for a sum of light, 16.16, and never more, so that nothing gets brighter than its own colour: what a camera with film of three times white makes of it, and then the screen's curve.
pub fn shown(light: i32) -> u8 {
    let x = light.clamp(0, 64 * ONE) as u64;
    let bent = ((x + (x * x >> 16) / 9 << 16) / (x + ONE as u64)).min(ONE as u64);
    ((bent << 16).isqrt() * 255 >> 16) as u8
}

/// Lights in whole numbers.
#[derive(Default)]
pub struct Lit {
    ambient: i32,
    suns: Vec<([Dir; 3], i32)>,
    /// Place, strength, reach.
    lamps: Vec<([Fx; 3], i32, Fx)>,
}
/// The same as one mesh sees them: along its own axes, but in metres.
#[derive(Default)]
pub struct Seen {
    ambient: i32,
    suns: Vec<([Dir; 3], i32)>,
    lamps: Vec<([Fx; 3], i32, Fx)>,
    /// How long the mesh's axes are, 12.20, and whether they are equal.
    long: [Dir; 3],
    even: bool,
}

impl Lit {
    pub fn new(l: &Lights) -> Lit {
        Lit {
            ambient: fixed(l.ambient, 16),
            suns: l.suns.iter().map(|s| (s.0.map(|v| fixed(v, 20)), fixed(s.1, 16))).collect(),
            lamps: l.lamps.iter().map(|l| (metres(l.at), fixed(l.strength, 16), fixed(l.reach, 16))).collect(),
        }
    }
    /// For a mesh that lies at `place` and fills a ball around `centre` of `radius` metres.
    pub fn at(&self, place: &Place, centre: [Fx; 3], radius: Fx, out: &mut Seen) {
        let axes = place.axes.map(|a| a.map(|v| fixed(v, 20)));
        let middle = metres(place.middle);
        out.long = axes.map(|a| {
            let square = a.iter().map(|&v| v as i64 * v as i64).sum::<i64>();
            // Mostly they are 1.
            if (square - (1 << 40)).abs() < 1 << 28 { UNIT } else { length(a).max(1) }
        });
        let [x, y, z] = out.long;
        out.even = (x - y).abs() < x >> 6 && (x - z).abs() < x >> 6;
        let units: [[Dir; 3]; 3] = core::array::from_fn(|i| {
            if out.long[i] == UNIT { axes[i] } else { axes[i].map(|v| (((v as i64) << 20) / out.long[i] as i64) as i32) }
        });
        out.ambient = self.ambient;
        out.suns.clear();
        out.suns.extend(self.suns.iter().map(|(to, strength)| (units.map(|u| dot(u, *to)), *strength)));
        out.lamps.clear();
        for &(at, strength, reach) in &self.lamps {
            let away: [Fx; 3] = core::array::from_fn(|i| at[i].saturating_sub(centre[i]));
            if length(away) < reach.saturating_add(radius) {
                let from: [Fx; 3] = core::array::from_fn(|i| at[i].saturating_sub(middle[i]));
                out.lamps.push((units.map(|u| dot(u, from)), strength, reach));
            }
        }
    }
}

impl Seen {
    /// The light on a face with this normal (12.20) and middle, both along the mesh's axes. `back`: on its other side.
    pub fn on(&self, normal: [Dir; 3], middle: [Fx; 3], back: bool) -> u8 {
        let mut n = normal;
        if !self.even {
            n = core::array::from_fn(|i| (((n[i] as i64) << 20) / self.long[i] as i64) as i32);
            let long = length(n).max(1);
            n = n.map(|v| (((v as i64) << 20) / long as i64) as i32);
        }
        if back {
            n = n.map(|v| -v);
        }
        let mut sum = self.ambient as i64;
        for (to, strength) in &self.suns {
            sum += mul_dir(*strength, dot(n, *to).max(0)) as i64;
        }
        for (at, strength, reach) in &self.lamps {
            let to: [Fx; 3] = core::array::from_fn(|i| at[i] - mul_dir(middle[i], self.long[i]));
            let slant = dot(n, to);
            if slant <= 0 {
                continue;
            }
            let far = length(to).max(ONE / 16);
            if far < *reach {
                // Strength times the cosine over the square of the distance.
                let cosine = ((slant as i64) << 16) / far as i64;
                let square = far as i64 * far as i64 >> 16;
                sum += *strength as i64 * cosine / square;
            }
        }
        shown(sum.min(64 << 16) as i32)
    }
}

#[test]
fn light_falls_as_it_should() {
    assert_eq!((shown(0), shown(ONE), shown(3 * ONE), shown(i32::MAX)), (0, 190, 255, 255));
    let level = |x: f32| Place { axes: [[x, 0.0, 0.0], [0.0, x, 0.0], [0.0, 0.0, x]], middle: [10.0, 0.0, 0.0] };
    let lights = Lights {
        ambient: 0.0,
        suns: alloc::vec![([0.0, 1.0, 0.0], 0.5)],
        lamps: alloc::vec![crate::gl::Lamp { at: [10.0, 2.0, 0.0], strength: 2.0, reach: 9.0 }],
    };
    let (lit, mut seen) = (Lit::new(&lights), Seen::default());
    for long in [1.0, 2.0] {
        lit.at(&level(long), [10 * ONE, 0, 0], ONE, &mut seen);
        // Two metres under the lamp: 2 / 4, and the sun's half.
        assert!(seen.on([0, UNIT, 0], [0; 3], false).abs_diff(shown(ONE)) <= 1);
        assert_eq!(seen.on([0, -UNIT, 0], [0; 3], false), 0);
        assert!(seen.on([0, -UNIT, 0], [0; 3], true).abs_diff(shown(ONE)) <= 1);
    }
    lit.at(&level(1.0), [100 * ONE, 0, 0], ONE, &mut seen);
    assert_eq!(seen.on([0, UNIT, 0], [0; 3], false), shown(ONE / 2));
}
