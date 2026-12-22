//! Bevy's meshes and images as the renderer wants them.
use bevy::{
    color::{ColorToPacked, LinearRgba, Srgba},
    mesh::{Indices, Mesh, PrimitiveTopology, VertexAttributeValues},
    platform::collections::HashMap,
    prelude::*,
};
use retro_draw::gl;

struct Triangle {
    at: [u32; 3],
    uv: [[f32; 2]; 3],
    normal: Vec3,
    colour: [u8; 3],
    /// The other half of a rectangle, or done.
    used: bool,
}

/// Corners at the same place become one, triangles that lie flat side by side become rectangles, and each face gets one normal and
/// one colour. More than 65,535 corners make several meshes. `None` if there are no triangles in it, or none that are left in memory.
pub fn mesh(mesh: &Mesh) -> Option<Vec<gl::Mesh>> {
    let places = mesh.try_attribute(Mesh::ATTRIBUTE_POSITION).ok()?.as_float3()?;
    let uvs = match mesh.try_attribute(Mesh::ATTRIBUTE_UV_0) {
        Ok(VertexAttributeValues::Float32x2(uv)) => Some(uv),
        _ => None,
    };
    let colours: Option<Vec<[f32; 4]>> = match mesh.try_attribute(Mesh::ATTRIBUTE_COLOR) {
        Ok(VertexAttributeValues::Float32x4(c)) => Some(c.clone()),
        Ok(VertexAttributeValues::Unorm8x4(c)) => Some(c.iter().map(|c| c.map(|v| v as f32 / 255.0)).collect()),
        _ => None,
    };
    let order: Vec<u32> = match mesh.try_indices() {
        Ok(Indices::U16(i)) => i.iter().map(|&i| i as u32).collect(),
        Ok(Indices::U32(i)) => i.clone(),
        Err(_) => (0..places.len() as u32).collect(),
    };
    let threes: Vec<[u32; 3]> = match mesh.primitive_topology() {
        PrimitiveTopology::TriangleList => order.chunks_exact(3).map(|t| [t[0], t[1], t[2]]).collect(),
        PrimitiveTopology::TriangleStrip => {
            order.windows(3).enumerate().map(|(i, t)| if i % 2 == 0 { [t[0], t[1], t[2]] } else { [t[1], t[0], t[2]] }).collect()
        }
        _ => return None,
    };
    let mut known = HashMap::new();
    let mut corners: Vec<Vec3> = Vec::new();
    let of: Vec<u32> = places
        .iter()
        .map(|p| {
            // 0 and -0 are the same place.
            *known.entry(p.map(|v| (v + 0.0).to_bits())).or_insert_with(|| {
                corners.push(Vec3::from(*p));
                corners.len() as u32 - 1
            })
        })
        .collect();
    let mut triangles: Vec<Triangle> = Vec::new();
    for t in threes {
        if t.iter().any(|&i| i as usize >= of.len()) {
            continue;
        }
        let at = t.map(|i| of[i as usize]);
        let [a, b, c] = at.map(|i| corners[i as usize]);
        let Some(normal) = (b - a).cross(c - a).try_normalize() else { continue };
        let uv = uvs.map_or([[0.0; 2]; 3], |uv| t.map(|i| uv[i as usize]));
        let colour = colours.as_ref().map_or([255; 3], |all| {
            let sum = t.iter().fold(Vec4::ZERO, |s, &i| s + Vec4::from(all[i as usize])) / 3.0;
            Srgba::from(LinearRgba::new(sum.x, sum.y, sum.z, 1.0)).to_u8_array_no_alpha()
        });
        triangles.push(Triangle { at, uv, normal, colour, used: false });
    }
    let edges: HashMap<(u32, u32), usize> =
        triangles.iter().enumerate().flat_map(|(n, t)| (0..3).map(move |k| ((t.at[k], t.at[(k + 1) % 3]), n))).collect();
    let mut out = vec![gl::Mesh::default()];
    let mut placed: HashMap<u32, u16> = HashMap::new();
    for n in 0..triangles.len() {
        if triangles[n].used {
            continue;
        }
        triangles[n].used = true;
        let t = &triangles[n];
        // Along its longest edge that has a partner there.
        let best = (0..3)
            .filter_map(|k| {
                let other = *edges.get(&(t.at[(k + 1) % 3], t.at[k]))?;
                let found = pair(t, k, &triangles[other], &corners)?;
                let long = corners[t.at[k] as usize].distance_squared(corners[t.at[(k + 1) % 3] as usize]);
                Some((long, other, found))
            })
            .max_by(|a, b| a.0.total_cmp(&b.0));
        let (at, uv) = match best {
            Some((_, _, found)) => found,
            None => ([t.at[0], t.at[1], t.at[2], t.at[2]], [t.uv[0], t.uv[1], t.uv[2], t.uv[2]]),
        };
        let (normal, colour) = (t.normal.to_array(), t.colour);
        if let Some((_, other, _)) = best {
            triangles[other].used = true;
        }
        if placed.len() + 4 > u16::MAX as usize {
            placed.clear();
            out.push(gl::Mesh::default());
        }
        let mesh = out.last_mut()?;
        let at = at.map(|c| {
            *placed.entry(c).or_insert_with(|| {
                mesh.places.push(corners[c as usize].to_array());
                mesh.places.len() as u16 - 1
            })
        });
        mesh.faces.push(gl::Face { at, uv, normal, colour });
    }
    (!out[0].faces.is_empty()).then_some(out)
}

/// The rectangle, or whatever flat thing with four corners, that `a` makes with `b` across its edge `k`.
fn pair(a: &Triangle, k: usize, b: &Triangle, corners: &[Vec3]) -> Option<([u32; 4], [[f32; 2]; 4])> {
    if b.used || a.colour != b.colour || a.normal.dot(b.normal) < 0.9999 {
        return None;
    }
    let (i, j, tip) = (k, (k + 1) % 3, (k + 2) % 3);
    let there = (0..3).find(|&m| b.at[m] == a.at[j] && b.at[(m + 1) % 3] == a.at[i])?;
    let far = (there + 2) % 3;
    let alike = |p: [f32; 2], q: [f32; 2]| (p[0] - q[0]).abs() < 1e-3 && (p[1] - q[1]).abs() < 1e-3;
    if !alike(b.uv[there], a.uv[j]) || !alike(b.uv[(there + 1) % 3], a.uv[i]) {
        return None;
    }
    let at = [a.at[i], b.at[far], a.at[j], a.at[tip]];
    let uv = [a.uv[i], b.uv[far], a.uv[j], a.uv[tip]];
    let p = at.map(|c| corners[c as usize]);
    // Every corner turns the same way.
    let turns = |m: usize| (p[(m + 1) % 4] - p[m]).cross(p[(m + 2) % 4] - p[(m + 1) % 4]).dot(a.normal);
    if (0..4).any(|m| turns(m) <= 0.0) {
        return None;
    }
    // The texture goes on straight: the far corner has the coordinates it would have in the first triangle's plane.
    let (u, v, w) = (p[2] - p[0], p[3] - p[0], p[1] - p[0]);
    let (uu, uv_, vv, wu, wv) = (u.dot(u), u.dot(v), v.dot(v), w.dot(u), w.dot(v));
    let d = uu * vv - uv_ * uv_;
    let (s, t) = ((vv * wu - uv_ * wv) / d, (uu * wv - uv_ * wu) / d);
    let straight = |c: usize| uv[0][c] + s * (uv[2][c] - uv[0][c]) + t * (uv[3][c] - uv[0][c]);
    alike([straight(0), straight(1)], uv[1]).then_some((at, uv))
}

/// Square, with an edge of 8 to 256 texels, and all its halvings. `holes`: texels with less cover than this are left out.
pub fn texture(image: &Image, holes: Option<f32>) -> Option<gl::Texture> {
    let (w, h) = (image.width() as usize, image.height() as usize);
    if w == 0 || h == 0 {
        return None;
    }
    let mut from: Vec<[u8; 4]> = Vec::with_capacity(w * h);
    for y in 0..h as u32 {
        for x in 0..w as u32 {
            from.push(Srgba::from(image.get_color_at(x, y).ok()?).to_u8_array());
        }
    }
    let size = w.max(h).next_power_of_two().clamp(8, 256);
    // Each texel is the mean of the pixels under it.
    let range = |i: usize, all: usize| (i * all / size, ((i + 1) * all).div_ceil(size).max(i * all / size + 1));
    let mut now: Vec<[u8; 4]> = Vec::with_capacity(size * size);
    for y in 0..size {
        let (y0, y1) = range(y, h);
        for x in 0..size {
            let (x0, x1) = range(x, w);
            now.push(mean((y0..y1).flat_map(|y| (x0..x1).map(move |x| (x, y))).map(|(x, y)| from[y * w + x])));
        }
    }
    let least = holes.map(|h| (h * 255.0) as u8);
    let mut levels = Vec::new();
    let mut n = size;
    loop {
        let bits = now.iter().map(|&[r, g, b, a]| {
            if least.is_some_and(|l| a < l) {
                return 0;
            }
            let c = (r as u16 >> 3) << 11 | (g as u16 >> 2) << 5 | b as u16 >> 3;
            if holes.is_some() { c.max(0x20) } else { c }
        });
        levels.push(bits.collect());
        if n == 4 {
            break;
        }
        n /= 2;
        let (old, wide) = (now, n * 2);
        now = (0..n * n).map(|i| (i % n * 2, i / n * 2)).map(|(x, y)| mean([(0, 0), (1, 0), (0, 1), (1, 1)].map(|(a, b)| old[(y + b) * wide + x + a]).into_iter())).collect();
    }
    Some(gl::Texture { size: size as u16, holes: holes.is_some(), levels })
}

/// Colours count by their cover.
fn mean(all: impl Iterator<Item = [u8; 4]>) -> [u8; 4] {
    let (mut sum, mut count) = ([0u32; 4], 0);
    for [r, g, b, a] in all {
        for (s, v) in sum.iter_mut().zip([r, g, b]) {
            *s += v as u32 * a as u32;
        }
        sum[3] += a as u32;
        count += 1;
    }
    let cover = sum[3].max(1);
    [(sum[0] / cover) as u8, (sum[1] / cover) as u8, (sum[2] / cover) as u8, (sum[3] / count.max(1)) as u8]
}

#[test]
fn a_cube_has_six_faces() {
    let cube = mesh(&Mesh::from(Cuboid::new(1.0, 2.0, 3.0))).unwrap();
    assert_eq!((cube.len(), cube[0].places.len(), cube[0].faces.len()), (1, 8, 6));
    let up = cube[0].faces.iter().find(|f| f.normal == [0.0, 1.0, 0.0]).unwrap();
    assert!(up.at.iter().all(|&c| cube[0].places[c as usize][1] == 1.0));
    let ground = mesh(&Plane3d::default().mesh().size(4.0, 4.0).subdivisions(3).build()).unwrap();
    assert_eq!((ground[0].places.len(), ground[0].faces.len()), (25, 16));
}
