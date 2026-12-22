//! Turns, lights and cuts meshes for whatever can fill polygons.
use crate::{gl::*, light, num::*};
use alloc::vec::Vec;

/// A corner on the screen.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Point {
    /// Sixteenths of a pixel from the left and from the top, never outside the picture.
    pub x: i32,
    pub y: i32,
    /// The camera's `near` over the distance: 2^30 at the near plane, a hundredth of that a hundred times as far.
    pub near: i32,
    /// 65536 is once across the texture.
    pub uv: [i32; 2],
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Style {
    /// The paint's colour, not lit yet.
    pub colour: [u8; 3],
    /// 0 is none.
    pub texture: u16,
    /// 255 leaves the colour as it is.
    pub light: u8,
    /// 255 hides what is behind.
    pub cover: u8,
    pub fog: bool,
}
/// Fog, in metres.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Haze {
    pub colour: [u8; 3],
    pub start: Fx,
    pub end: Fx,
}

/// Something that fills polygons on a screen.
pub trait Fill {
    fn size(&self) -> (i32, i32);
    fn texture(&mut self, id: u16, texture: Option<&Texture>);
    /// `near` metres is how far away a [`Point::near`] of 2^30 is. `sky` gives the colour of each row from the top.
    fn begin(&mut self, near: Fx, sky: &mut dyn FnMut(i32) -> [u8; 3], haze: Option<&Haze>);
    /// Flat, convex, 3 to 10 corners, either way round. Depth decides what is seen; of equals the later one.
    fn polygon(&mut self, corners: &[Point], style: &Style);
    fn flat(&mut self, id: u16, x: i32, y: i32, pixels: Option<&[u16]>);
    fn end(&mut self);
    fn read(&mut self) -> Option<Vec<u16>> {
        None
    }
    fn told(&self) -> Vec<(&'static str, u32)> {
        Vec::new()
    }
}

struct KeptFace {
    at: [u16; 4],
    uv: [[Fx; 2]; 4],
    normal: [Dir; 3],
    middle: [Fx; 3],
    colour: [u8; 3],
}
struct Kept {
    places: Vec<[Fx; 3]>,
    faces: Vec<KeptFace>,
    middle: [Fx; 3],
    radius: Fx,
}

/// A corner as the camera sees it: right, up and ahead, stretched so that the picture ends where the first two reach the third.
#[derive(Clone, Copy, Default)]
struct Corner {
    at: [Fx; 3],
    /// The edges of the picture it is beyond.
    beyond: u8,
    x: i32,
    y: i32,
    near: i32,
}
#[derive(Clone, Copy, Default)]
struct Cut {
    at: [Fx; 3],
    uv: [Fx; 2],
}

/// What was done for one picture.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Work {
    pub meshes: u32,
    /// Meshes that were not in the picture at all.
    pub outside: u32,
    pub corners: u32,
    pub faces: u32,
    pub cut: u32,
    /// Faces too small to meet the middle of a pixel.
    pub tiny: u32,
    pub polygons: u32,
}

pub struct Turn<F> {
    pub fill: F,
    pub work: Work,
    meshes: Vec<Option<Kept>>,
    lit: light::Lit,
    seen: light::Seen,
    corners: Vec<Corner>,
    /// The camera's place; its axes right, up and ahead; the same stretched to the edges of the picture.
    eye: [Fx; 3],
    axes: [[Dir; 3]; 3],
    wide: [[Dir; 3]; 3],
    /// How far outside the left and right, and the top and bottom edge a ball of radius 1 still shows.
    slack: [Dir; 2],
    near: Fx,
    far: Fx,
    /// The mesh at hand is mirrored.
    mirrored: bool,
}

impl<F: Fill> Turn<F> {
    pub fn new(fill: F) -> Turn<F> {
        Turn {
            fill,
            work: Work::default(),
            meshes: Vec::new(),
            lit: Default::default(),
            seen: Default::default(),
            corners: Vec::new(),
            eye: [0; 3],
            axes: [[0; 3]; 3],
            wide: [[0; 3]; 3],
            slack: [0; 2],
            near: ONE,
            far: ONE,
            mirrored: false,
        }
    }

    fn corner(&self, at: [Fx; 3]) -> Corner {
        let [x, y, w] = at;
        let beyond = (w < self.near) as u8
            | ((w.saturating_add(x) < 0) as u8) << 1
            | ((w.saturating_sub(x) < 0) as u8) << 2
            | ((w.saturating_add(y) < 0) as u8) << 3
            | ((w.saturating_sub(y) < 0) as u8) << 4;
        let mut c = Corner { at, beyond, x: 0, y: 0, near: 0 };
        if beyond == 0 {
            (c.x, c.y, c.near) = self.project(at);
        }
        c
    }
    fn project(&self, [x, y, w]: [Fx; 3]) -> (i32, i32, i32) {
        let near = over((self.near as u64) << 30, w.max(self.near) as u32) as i32;
        // x / w, 2.30, by way of 1 / w.
        let one = over(1 << 46, w.max(self.near) as u32) as i64;
        let (width, height) = self.fill.size();
        let pixel = |v: Fx, half: i64| (((v as i64 * one >> 16) * half + (1 << 29) >> 30) as i32).clamp(-half as i32, half as i32);
        let (half_x, half_y) = (width as i64 * 8, height as i64 * 8);
        (half_x as i32 + pixel(x, half_x), half_y as i32 - pixel(y, half_y), near)
    }
}

fn cut(all: &mut [Cut; 10], count: usize, edge: usize, near: Fx) -> usize {
    let inside = |c: &Cut| -> i64 {
        let [x, y, w] = c.at.map(|v| v as i64);
        match edge {
            0 => w - near as i64,
            1 => w + x,
            2 => w - x,
            3 => w + y,
            _ => w - y,
        }
    };
    let old = *all;
    let mut n = 0;
    for i in 0..count {
        let (a, b) = (&old[i], &old[if i + 1 == count { 0 } else { i + 1 }]);
        let (da, db) = (inside(a), inside(b));
        if da >= 0 {
            all[n] = *a;
            n += 1;
        }
        if (da < 0) != (db < 0) {
            // Always from the inside out, so that two faces with this edge get the same corner.
            let (a, b, da, db) = if da >= 0 { (a, b, da, db) } else { (b, a, db, da) };
            let part = (da << 28) / (da - db);
            let mix = |a: Fx, b: Fx| a + ((b as i64 - a as i64) * part >> 28) as Fx;
            all[n] = Cut { at: core::array::from_fn(|i| mix(a.at[i], b.at[i])), uv: core::array::from_fn(|i| mix(a.uv[i], b.uv[i])) };
            n += 1;
        }
    }
    n
}

impl<F: Fill> Gl for Turn<F> {
    fn texture(&mut self, id: u16, texture: Option<&Texture>) {
        self.fill.texture(id, texture);
    }

    fn mesh(&mut self, id: u16, mesh: Option<&Mesh>) {
        let id = id as usize;
        if self.meshes.len() <= id {
            self.meshes.resize_with(id + 1, || None);
        }
        self.meshes[id] = mesh.map(|m| {
            let places: Vec<[Fx; 3]> = m.places.iter().map(|&p| metres(p)).collect();
            let end = |f: fn(i32, i32) -> i32| -> [Fx; 3] {
                core::array::from_fn(|i| places.iter().map(|p| p[i]).reduce(f).unwrap_or(0))
            };
            let (low, high) = (end(i32::min), end(i32::max));
            let middle = core::array::from_fn(|i| ((low[i] as i64 + high[i] as i64) / 2) as i32);
            let radius = places.iter().map(|p| length(core::array::from_fn(|i| p[i].saturating_sub(middle[i])))).max().unwrap_or(0);
            let faces = m.faces.iter().filter(|f| f.at.iter().all(|&a| (a as usize) < places.len()));
            let faces = faces.map(|f| KeptFace {
                at: f.at,
                uv: f.uv.map(|uv| uv.map(|v| fixed(v, 16))),
                normal: f.normal.map(|v| fixed(v, 20)),
                middle: core::array::from_fn(|i| (f.at.iter().map(|&a| places[a as usize][i] as i64).sum::<i64>() / 4) as i32),
                colour: f.colour,
            });
            Kept { faces: faces.collect(), places, middle, radius }
        });
    }

    fn begin(&mut self, camera: &Camera, lights: &Lights, sky: &Sky, fog: Option<&Fog>) {
        self.work = Work::default();
        self.lit = light::Lit::new(lights);
        self.eye = metres(camera.place.middle);
        let [right, up, back] = camera.place.axes.map(|a| a.map(|v| fixed(v, 20)));
        self.axes = [right, up, back.map(|v| -v)];
        let half = camera.half.map(|h| fixed(h, 20).max(1));
        let stretch = |axis: [Dir; 3], half: Dir| axis.map(|v| (((v as i64) << 20) / half as i64) as i32);
        self.wide = [stretch(right, half[0]), stretch(up, half[1]), self.axes[2]];
        // A ball touches the edge plane when its middle is its radius times this beyond it, measured along the stretched axis.
        self.slack = half.map(|h| ((((1u64 << 40) + h as u64 * h as u64).isqrt() << 20) / h as u64) as i32);
        self.near = fixed(camera.near, 16).max(ONE / 64);
        self.far = fixed(camera.far, 16);
        // The sky's colour in a row follows from how steeply the ray through its middle climbs.
        let (_, height) = self.fill.size();
        let (climb, step) = (self.axes[2][1], mul_dir(up[1], half[1]) as i64);
        let (level, above) = (sky.level, sky.above);
        let mut row = |y: i32| -> [u8; 3] {
            let slope = climb as i64 + step * (height - 1 - 2 * y) as i64 / height as i64;
            // Straight above it would be infinite; one up for one ahead is as good as above.
            let part = slope.clamp(0, UNIT as i64) as i32;
            core::array::from_fn(|i| (level[i] as i32 + mul_dir(above[i] as i32 - level[i] as i32, part)) as u8)
        };
        let haze = fog.map(|f| Haze { colour: f.colour, start: fixed(f.start, 16).max(0), end: fixed(f.end, 16).max(1) });
        self.fill.begin(self.near, &mut row, haze.as_ref());
    }

    fn draw(&mut self, mesh: u16, place: &Place, paint: &Paint, _: u32) {
        let Some(m) = self.meshes.get_mut(mesh as usize).and_then(Option::take) else { return };
        self.work.meshes += 1;
        self.one(&m, place, paint);
        self.meshes[mesh as usize] = Some(m);
    }

    fn flat(&mut self, id: u16, x: i32, y: i32, pixels: Option<&[u16]>) {
        self.fill.flat(id, x, y, pixels);
    }
    fn end(&mut self) {
        self.fill.end();
    }
    fn read(&mut self) -> Option<Vec<u16>> {
        self.fill.read()
    }
    fn told(&self) -> Vec<(&'static str, u32)> {
        let w = &self.work;
        let mut all = alloc::vec![
            ("meshes", w.meshes),
            ("meshes_outside", w.outside),
            ("corners", w.corners),
            ("faces", w.faces),
            ("faces_cut", w.cut),
            ("faces_tiny", w.tiny),
            ("polygons", w.polygons),
        ];
        all.extend(self.fill.told());
        all
    }
}

impl<F: Fill> Turn<F> {
    fn one(&mut self, m: &Kept, place: &Place, paint: &Paint) {
        // Of the mesh's axes: how far each goes along the camera's stretched ones.
        let axes = place.axes.map(|a| a.map(|v| fixed(v, 20)));
        let from = |p: [Fx; 3]| -> [Fx; 3] { core::array::from_fn(|i| p[i].saturating_sub(self.eye[i])) };
        let turn: [[Dir; 3]; 3] = self.wide.map(|w| axes.map(|a| dot(w, a)));
        let shift = from(metres(place.middle));
        let shift = self.wide.map(|w| dot(w, shift));
        let to = |p: [Fx; 3]| -> [Fx; 3] { core::array::from_fn(|i| dot(turn[i], p).saturating_add(shift[i])) };
        // The ball around it against the edges of the picture.
        let long = axes.map(length).into_iter().max().unwrap_or(0);
        let radius = mul_dir(m.radius, long);
        let [x, y, w] = to(m.middle);
        let out = |v: Fx, slack: Dir| v.saturating_abs().saturating_sub(w.max(0)) > mul_dir(radius, slack);
        if w.saturating_add(radius) < self.near || w.saturating_sub(radius) > self.far || out(x, self.slack[0]) || out(y, self.slack[1]) {
            self.work.outside += 1;
            return;
        }
        let [a, b, c] = axes;
        let across = |i: usize, j: usize| a[i] as i64 * b[j] as i64 - a[j] as i64 * b[i] as i64 >> 20;
        self.mirrored = across(1, 2) * c[0] as i64 + across(2, 0) * c[1] as i64 + across(0, 1) * (c[2] as i64) < 0;
        if !paint.bright {
            let mut seen = core::mem::take(&mut self.seen);
            // The middle in the world: `m.middle` along the axes.
            let o = metres(place.middle);
            let middle = core::array::from_fn(|i| o[i].saturating_add(dot([axes[0][i], axes[1][i], axes[2][i]], m.middle)));
            self.lit.at(place, middle, radius, &mut seen);
            self.seen = seen;
        }
        let mut corners = core::mem::take(&mut self.corners);
        corners.clear();
        corners.extend(m.places.iter().map(|&p| self.corner(to(p))));
        self.work.corners += corners.len() as u32;
        for f in &m.faces {
            self.face(f, &corners, paint);
        }
        self.corners = corners;
    }

    fn face(&mut self, f: &KeptFace, corners: &[Corner], paint: &Paint) {
        self.work.faces += 1;
        let mut four = f.at.map(|a| corners[a as usize]);
        let count = if f.at[3] == f.at[2] { 3 } else { 4 };
        let (any, all) = four[..count].iter().fold((0, !0), |(any, all), c| (any | c.beyond, all & c.beyond));
        if all != 0 {
            return;
        }
        let mut points = [Point::default(); 10];
        let mut n = count;
        if any == 0 {
            // Seen from outside the corners go round against the clock, and rows count down.
            let across = |a: usize, b: usize| ((four[b].x - four[a].x) as i64, (four[b].y - four[a].y) as i64);
            let ((ax, ay), (bx, by)) = if count == 4 { (across(0, 2), across(1, 3)) } else { (across(0, 1), across(0, 2)) };
            let area = ax * by - ay * bx;
            let back = (area > 0) != self.mirrored;
            if area == 0 || back && !paint.both_sides {
                return;
            }
            for ((p, c), uv) in points.iter_mut().zip(&mut four).zip(f.uv) {
                *p = Point { x: c.x, y: c.y, near: c.near, uv };
            }
            self.send(&points[..n], f, paint, back);
            return;
        }
        self.work.cut += 1;
        let mut all = [Cut::default(); 10];
        for i in 0..count {
            all[i] = Cut { at: four[i].at, uv: f.uv[i] };
        }
        for edge in (0..5).filter(|e| any >> e & 1 != 0) {
            n = cut(&mut all, n, edge, self.near);
            if n < 3 {
                return;
            }
        }
        for (p, c) in points.iter_mut().zip(&all[..n]) {
            let (x, y, near) = self.project(c.at);
            *p = Point { x, y, near, uv: c.uv };
        }
        let o = points[0];
        let area: i64 = points[1..n].windows(2).map(|w| {
            (w[0].x - o.x) as i64 * (w[1].y - o.y) as i64 - (w[0].y - o.y) as i64 * (w[1].x - o.x) as i64
        }).sum();
        let back = (area > 0) != self.mirrored;
        if area == 0 || back && !paint.both_sides {
            return;
        }
        self.send(&points[..n], f, paint, back);
    }

    fn send(&mut self, points: &[Point], f: &KeptFace, paint: &Paint, back: bool) {
        // Without the middle of a pixel between its edges it leaves nothing.
        let ends = |get: fn(&Point) -> i32| {
            let (low, high) = points.iter().fold((i32::MAX, i32::MIN), |(l, h), p| (l.min(get(p)), h.max(get(p))));
            (low + 7 >> 4, high + 7 >> 4)
        };
        let ((x0, x1), (y0, y1)) = (ends(|p| p.x), ends(|p| p.y));
        if x0 >= x1 || y0 >= y1 {
            self.work.tiny += 1;
            return;
        }
        let light = if paint.bright { 255 } else { self.seen.on(f.normal, f.middle, back) };
        let colour = light::times(paint.colour, f.colour);
        self.work.polygons += 1;
        self.fill.polygon(points, &Style { colour, texture: paint.texture, light, cover: paint.cover, fog: paint.fog });
    }
}
