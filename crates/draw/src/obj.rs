//! Models from text files, `.obj` and `.mtl`, as most programs for modelling write them: places, faces and one plain colour (`Kd`) for each
//! material. A material whose name begins with `paint` takes the thing's own colour. Textures and normals are left out.
//!
//! Metres, y up, the front looks to -z, the origin stands on the ground.
use crate::gl::{Face, Mesh};
use alloc::{collections::BTreeMap, vec::Vec};

#[derive(Clone, Debug, Default)]
pub struct Model {
    pub mesh: Mesh,
    /// Which faces are paint.
    pub paint: Vec<bool>,
}

/// `None` if a line cannot be read or there is no face in it.
pub fn read(obj: &str, mtl: &str) -> Option<Model> {
    let numbers = |words: &mut dyn Iterator<Item = &str>| -> Option<[f32; 3]> {
        let mut one = || words.next()?.parse().ok();
        Some([one()?, one()?, one()?])
    };
    let (mut materials, mut name) = (BTreeMap::new(), "");
    for line in mtl.lines() {
        let mut words = line.split_whitespace();
        match words.next() {
            Some("newmtl") => name = words.next()?,
            Some("Kd") => _ = materials.insert(name, numbers(&mut words)?.map(|v| (v.clamp(0.0, 1.0) * 255.0 + 0.5) as u8)),
            _ => {}
        }
    }
    let mut m = Model::default();
    let (mut colour, mut paint) = ([255; 3], false);
    for line in obj.lines() {
        let mut words = line.split_whitespace();
        match words.next() {
            Some("v") => m.mesh.places.push(numbers(&mut words)?),
            Some("usemtl") => {
                let name = words.next()?;
                (colour, paint) = (*materials.get(name)?, name.starts_with("paint"));
            }
            Some("f") => {
                let count = m.mesh.places.len();
                // From 1 on, or backwards from the last one; what follows a slash is texture and normal.
                let one = |w: &str| -> Option<u16> {
                    let i: i64 = w.split('/').next()?.parse().ok()?;
                    let i = if i < 0 { count as i64 + i } else { i - 1 };
                    (0..count as i64).contains(&i).then_some(i)?.try_into().ok()
                };
                let corners: Vec<u16> = words.map(one).collect::<Option<_>>()?;
                let mut from = 1;
                while from + 1 < corners.len() {
                    let last = (from + 2).min(corners.len() - 1);
                    let at = [corners[0], corners[from], corners[from + 1], corners[last]];
                    from += 2;
                    let Some(normal) = normal(at.map(|i| m.mesh.places[i as usize])) else { continue };
                    m.mesh.faces.push(Face { at, uv: [[0.0; 2]; 4], normal, colour });
                    m.paint.push(paint);
                }
            }
            _ => {}
        }
    }
    (!m.paint.is_empty()).then_some(m)
}

/// Across the two diagonals, so that a face that is not quite flat gets the mean.
fn normal([a, b, c, d]: [[f32; 3]; 4]) -> Option<[f32; 3]> {
    let less = |a: [f32; 3], b: [f32; 3]| -> [f32; 3] { core::array::from_fn(|i| a[i] - b[i]) };
    // Of a triangle c and d are the same corner.
    let (u, v) = if c == d { (less(b, a), less(c, a)) } else { (less(c, a), less(d, b)) };
    let n = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]];
    // The root in whole numbers: there is none in `core`.
    let most = n.iter().fold(0.0f32, |m, v| m.max(v.max(-v)));
    if most < 1e-9 {
        return None;
    }
    let n = n.map(|v| v / most);
    let long = (n.iter().map(|v| (v * 1048576.0) as i64).map(|v| (v * v) as u64).sum::<u64>().isqrt()) as f32 / 1048576.0;
    Some(n.map(|v| v / long))
}

#[test]
fn a_model_is_read() {
    let mtl = "newmtl paint_1\nKd 1 1 1\nnewmtl glass\nKd 0 0.5 1.0\n";
    let obj = "v 0 0 0\nv 2 0 0\nv 2 1 0\nv 1 2 0\nv 0 1 0\nusemtl glass\nf 1/1 2/2 3/3 4/4 5/5\nusemtl paint_1\nf -3 -4 -5\n";
    let m = read(obj, mtl).unwrap();
    assert_eq!(m.mesh.faces.iter().map(|f| f.at).collect::<Vec<_>>(), [[0, 1, 2, 3], [0, 3, 4, 4], [2, 1, 0, 0]]);
    assert_eq!((m.mesh.faces[0].normal, m.mesh.faces[2].normal), ([0.0, 0.0, 1.0], [0.0, 0.0, -1.0]));
    assert_eq!((m.mesh.faces[0].colour, &m.paint[..]), ([0, 128, 255], &[false, false, true][..]));
    assert!(read("v 0 0 0\nf 1 2 3\n", "").is_none());
}
