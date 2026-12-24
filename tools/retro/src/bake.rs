//! `retro bake`: a ring of pictures around a model, for each way of looking and each distance, drawn by the kit's own renderer at four
//! times the size and made small again.
use retro_draw::{
    gl::{Camera, Face, Gl, Lights, Mesh, Paint, Place, Sky},
    obj::{self, Model},
    palette::Wanted,
    soft::Soft,
    sprite::{INKS, Level, Sheet, View},
    turn::Turn,
};
use std::collections::BTreeSet;

const USAGE: &str = "usage: retro bake MODEL.obj [STEP2.obj ...] --out FILE.sheet [options]
More than one model: the steps of a movement, all the same way of looking at them. Beside each lies its .mtl.
  --turns 32           directions in the whole ring; half of them are kept if the model's left and right are the same
  --view 2.6,12,7      metres of the eye above the ground, degrees it looks down, metres to the nearest picture; as often as you like
  --far 45             metres to the last picture; there is one for each time the thing gets smaller by a third
  --inside X,Y,Z       one picture as large as the screen, seen from this place in the model: a cockpit
  --size 320x200       the screen
  --fov 1.0            the camera's, in radians, from top to bottom
  --show FILE.BMP      also draws the nearest pictures of the first view side by side";

/// Subpixels in a pixel, each way.
const FINE: usize = 4;

struct Wish {
    models: Vec<String>,
    out: String,
    turns: u16,
    views: Vec<[f32; 3]>,
    far: f32,
    inside: Option<[f32; 3]>,
    size: [usize; 2],
    fov: f32,
    show: Option<String>,
}

fn numbers<const N: usize>(text: &str) -> Option<[f32; N]> {
    text.split([',', 'x']).map(|n| n.parse().ok()).collect::<Option<Vec<f32>>>()?.try_into().ok()
}

fn wish(words: &[String]) -> Option<Wish> {
    let mut w = Wish { models: Vec::new(), out: String::new(), turns: 32, views: Vec::new(), far: 45.0, inside: None, size: [320, 200], fov: 1.0, show: None };
    let mut words = words.iter();
    while let Some(word) = words.next() {
        if !word.starts_with("--") {
            w.models.push(word.clone());
            continue;
        }
        let value = words.next()?;
        match word.as_str() {
            "--out" => w.out = value.clone(),
            "--turns" => w.turns = value.parse().ok().filter(|n| (1..=1024).contains(n))?,
            "--view" => w.views.push(numbers(value).filter(|v: &[f32; 3]| v[2] > 0.3)?),
            "--far" => [w.far] = numbers(value)?,
            "--inside" => w.inside = Some(numbers(value)?),
            "--size" => w.size = numbers::<2>(value)?.map(|v| v as usize),
            "--fov" => [w.fov] = numbers(value).filter(|v: &[f32; 1]| v[0] > 0.1 && v[0] < 2.5)?,
            "--show" => w.show = Some(value.clone()),
            _ => return None,
        }
    }
    if w.views.is_empty() {
        w.views.push([2.6, 12.0, 7.0]);
    }
    (!w.models.is_empty() && !w.out.is_empty()).then_some(w)
}

pub fn go(words: &[String]) -> Result<(), String> {
    let w = wish(words).ok_or(USAGE)?;
    let mut models = Vec::new();
    for file in &w.models {
        let text = |file: &str| std::fs::read_to_string(file).map_err(|e| format!("{file}: {e}"));
        let mtl = std::path::Path::new(file).with_extension("mtl");
        models.push(obj::read(&text(file)?, &text(&mtl.to_string_lossy())?).ok_or(format!("{file}: not a model I can read"))?);
    }
    let sheet = bake(&models, &w);
    let bytes = sheet.write();
    std::fs::write(&w.out, &bytes).map_err(|e| format!("{}: {e}", w.out))?;
    if let Some(file) = &w.show {
        std::fs::write(file, show(&sheet)).map_err(|e| format!("{file}: {e}"))?;
    }
    println!(
        "{}: {} directions{}, {} steps, {} pictures, {} colours; {} bytes on disk, {} in memory",
        w.out,
        sheet.turns,
        if sheet.mirrored { " (half of them kept)" } else { "" },
        sheet.steps,
        sheet.frames.len(),
        sheet.inks.len(),
        bytes.len(),
        sheet.size()
    );
    Ok(())
}

/// Whether the model is the other one with left and right changed.
fn is_mirror(a: &Model, b: &Model) -> bool {
    // The corners of its faces with their colours, to the millimetre: how a face is cut up does not matter.
    let corners = |m: &Model, sign: f32| -> BTreeSet<([i32; 3], [u8; 3], bool)> {
        let place = |i: u16| {
            let [x, y, z] = m.mesh.places[i as usize];
            [x * sign, y, z].map(|v| (v * 1000.0).round() as i32)
        };
        m.mesh.faces.iter().zip(&m.paint).flat_map(|(f, &paint)| f.at.map(|i| (place(i), f.colour, paint))).collect()
    };
    corners(a, 1.0) == corners(b, -1.0)
}

/// A picture before its colours are settled: for each pixel nothing, or its colour and whether it is paint.
struct Raw {
    wide: usize,
    foot: [i16; 2],
    pixels: Vec<Option<([u8; 3], bool)>>,
}

fn bake(models: &[Model], w: &Wish) -> Sheet {
    let mut sheet = Sheet { steps: models.len() as u16, turns: w.turns, ..Default::default() };
    let half_steps = models.len() / 2;
    sheet.mirrored = w.inside.is_none()
        && w.turns > 1
        && w.turns.is_multiple_of(2)
        && (models.len() == 1 || models.len().is_multiple_of(2))
        && (0..models.len()).all(|i| is_mirror(&models[i], &models[(i + half_steps) % models.len()]));
    let places = || models.iter().flat_map(|m| &m.mesh.places);
    sheet.radius = places().map(|p| p.iter().map(|v| v * v).sum::<f32>()).fold(0.0, f32::max).sqrt();
    let mut raws = Vec::new();
    // Texels to a metre one metre ahead: the pixels of the screen it is made for, which is 4 to 3 whatever its dots.
    let half_y = (w.fov / 2.0).tan();
    let focal = [w.size[0] as f32 / (2.0 * half_y * 4.0 / 3.0), w.size[1] as f32 / (2.0 * half_y)];
    if let Some(eye) = w.inside {
        sheet.turns = 1;
        let mut painter = Painter::new(models, w.size, focal);
        raws.push(painter.picture(0, 0.0, 0.0, eye.map(|v| -v), w.size[1] as f32 / 2.0));
        sheet.views.push(View { height: eye[1], levels: vec![Level { away: 1.0, focal, frames: 0 }] });
    } else {
        // Half as large again as the screen, so that what is near fits into it.
        let mut painter = Painter::new(models, w.size.map(|s| s * 3 / 2), focal);
        for &[height, down, nearest] in &w.views {
            let (sin, cos) = down.to_radians().sin_cos();
            let mut levels = Vec::new();
            let mut away = nearest;
            loop {
                levels.push(Level { away, focal, frames: raws.len() as u32 });
                // Straight ahead of the eye by so much, and on the ground.
                let ahead = (away - height * sin) / cos;
                let foot = painter.size[1] as f32 / 2.0 + (height * cos - ahead * sin) / away * focal[1];
                for turn in 0..sheet.kept() {
                    let turned = turn as f32 / sheet.turns as f32 * std::f32::consts::TAU;
                    raws.extend((0..models.len()).map(|step| painter.picture(step, turned, down.to_radians(), [0.0, -height, -ahead], foot)));
                }
                away *= std::f32::consts::SQRT_2;
                if away > w.far * 1.1 {
                    break;
                }
            }
            sheet.views.push(View { height, levels });
        }
    }
    settle(&mut sheet, &raws);
    sheet
}

struct Painter {
    gl: Turn<Soft>,
    size: [usize; 2],
    focal: [f32; 2],
}
impl Painter {
    /// Each model twice: as it is, with white paint, and once more white where it is paint and black elsewhere.
    fn new(models: &[Model], size: [usize; 2], focal: [f32; 2]) -> Painter {
        let mut gl = Turn::new(Soft::new((size[0] * FINE) as i32, (size[1] * FINE) as i32));
        for (i, m) in models.iter().enumerate() {
            gl.mesh(i as u16 * 2 + 1, Some(&m.mesh));
            let faces = m.mesh.faces.iter().zip(&m.paint).map(|(f, p)| Face { colour: [*p as u8 * 255; 3], ..*f }).collect();
            gl.mesh(i as u16 * 2 + 2, Some(&Mesh { places: m.mesh.places.clone(), faces }));
        }
        Painter { gl, size, focal }
    }

    /// The model with its origin at `at`, seen from the middle of the world. `turned` is to the left; `foot` is the
    /// pixel, from the top, in which the origin lies.
    fn picture(&mut self, step: usize, turned: f32, down: f32, at: [f32; 3], foot: f32) -> Raw {
        let [wide, high] = self.size;
        let (sin, cos) = down.sin_cos();
        let axes = [[1.0, 0.0, 0.0], [0.0, cos, -sin], [0.0, sin, cos]];
        let camera = Camera {
            place: Place { axes, middle: [0.0; 3] },
            half: [wide as f32 / 2.0 / self.focal[0], high as f32 / 2.0 / self.focal[1]],
            near: 0.2,
            far: 1000.0,
        };
        // The same from the left as from the right, so that a picture turned over is right too: from above and from behind the eye.
        let lights = Lights { ambient: 0.6, suns: vec![([0.0, 1.0, 0.0], 1.0), ([0.0, 0.316, 0.949], 1.0)], lamps: Vec::new() };
        let place = {
            let (sin, cos) = turned.sin_cos();
            Place { axes: [[cos, 0.0, -sin], [0.0, 1.0, 0.0], [sin, 0.0, cos]], middle: at }
        };
        let mut shot = |mesh: usize, bright: bool| {
            let paint = Paint { colour: [255; 3], texture: 0, bright, both_sides: false, cover: 255, fog: false };
            self.gl.begin(&camera, &lights, &Sky { level: [0; 3], above: [0; 3] }, None);
            self.gl.draw(mesh as u16, &place, &paint, 0);
            // A paint seen for the first time gets its place in the palette with the next picture.
            self.gl.begin(&camera, &lights, &Sky { level: [0; 3], above: [0; 3] }, None);
            self.gl.draw(mesh as u16, &place, &paint, 0);
            let colours = *self.gl.fill.colours();
            self.gl.fill.pixels.iter().zip(self.gl.fill.depths()).map(|(&p, &d)| (d > 0).then(|| colours[p as usize])).collect::<Vec<_>>()
        };
        let (fine, mask) = (shot(step * 2 + 1, false), shot(step * 2 + 2, true));
        // The grid is shifted so that the origin lies on the edge of a whole pixel.
        let shift = (foot * FINE as f32).round() as i64;
        let (down_to, shift) = (shift.div_euclid(FINE as i64), shift.rem_euclid(FINE as i64) as usize);
        let fine_wide = wide * FINE;
        let mut pixels = Vec::with_capacity(wide * high);
        for (y, x) in (0..high).flat_map(|y| (0..wide).map(move |x| (y, x))) {
            let (mut sum, mut seen, mut paint) = ([0u32; 3], 0, 0);
            for i in 0..FINE * FINE {
                let at = (y * FINE + shift + i / FINE) * fine_wide + x * FINE + i % FINE;
                if let Some(Some(c)) = fine.get(at) {
                    (0..3).for_each(|k| sum[k] += c[k] as u32);
                    seen += 1;
                    paint += mask[at].is_some_and(|m| m[0] > 127) as u32;
                }
            }
            // Half of it is enough; a little less, so that a thin post does not go to pieces.
            pixels.push((seen * 16 >= FINE * FINE * 7).then(|| (sum.map(|s| (s / seen as u32) as u8), paint * 2 > seen as u32)));
        }
        crop(wide, [wide as i64 / 2, down_to], &pixels)
    }
}

/// Without the empty edges.
fn crop(wide: usize, foot: [i64; 2], pixels: &[Option<([u8; 3], bool)>]) -> Raw {
    let there = || pixels.iter().enumerate().filter(|(_, p)| p.is_some()).map(|(i, _)| [i % wide, i / wide]);
    let end = |k: usize| (there().map(|p| p[k]).min().unwrap_or(0), there().map(|p| p[k]).max().unwrap_or(0));
    let ((left, right), (top, bottom)) = (end(0), end(1));
    let rows = (top..=bottom).flat_map(|y| &pixels[y * wide + left..=y * wide + right]);
    Raw { wide: right - left + 1, foot: [(foot[0] - left as i64) as i16, (foot[1] - top as i64) as i16], pixels: rows.copied().collect() }
}

/// Finds the colours that all pictures share, greys for the paint and others for the rest, and puts the pictures in.
fn settle(sheet: &mut Sheet, raws: &[Raw]) {
    let mut wanted = [Wanted::default(), Wanted::default()];
    let mut any = false;
    for &(mut colour, paint) in raws.iter().flat_map(|r| r.pixels.iter().flatten()) {
        if paint {
            colour = [colour[1]; 3];
            any = true;
        }
        wanted[paint as usize].add(colour, 1);
    }
    let greys = if any { 16 } else { 0 };
    sheet.inks = wanted[0].few(INKS - greys);
    sheet.paint = sheet.inks.len() as u16;
    let mut shades = wanted[1].few(greys);
    // A palette's grey may lean a little to one side.
    shades.iter_mut().for_each(|c| *c = [c[1]; 3]);
    sheet.inks.extend(shades);
    let (plain, paints) = sheet.inks.split_at(sheet.paint as usize);
    let find = |inks: &[[u8; 3]], c: [u8; 3]| {
        let apart = |i: &[u8; 3]| (0..3).map(|k| [3, 5, 2][k] * (i[k] as i32 - c[k] as i32).pow(2)).sum::<i32>();
        inks.iter().enumerate().min_by_key(|(_, i)| apart(i)).map_or(0, |(i, _)| i)
    };
    let of = |p: &Option<([u8; 3], bool)>| match p {
        None => 0,
        Some((c, false)) => find(plain, *c) as u8 + 1,
        Some((c, true)) => (find(paints, [c[1]; 3]) + plain.len()) as u8 + 1,
    };
    let numbers: Vec<Vec<u8>> = raws.iter().map(|r| r.pixels.iter().map(of).collect()).collect();
    for (raw, numbers) in raws.iter().zip(&numbers) {
        sheet.add(raw.wide, raw.foot, numbers);
    }
}

/// The first level of the first view on a grey ground, up to eight in a row.
fn show(sheet: &Sheet) -> Vec<u8> {
    let count = sheet.kept() as usize * sheet.steps as usize;
    let first = sheet.views[0].levels[0].frames as usize;
    let frames = &sheet.frames[first..first + count];
    let foot = [0, 1].map(|k| frames.iter().map(|f| f.foot[k]).max().unwrap_or(0) as usize);
    let cell = [foot[0] + frames.iter().map(|f| (f.wide as i16 - f.foot[0]).max(0)).max().unwrap_or(0) as usize + 4, foot[1] + frames.iter().map(|f| (f.high as i16 - f.foot[1]).max(0)).max().unwrap_or(0) as usize + 4];
    let across = count.min(8);
    let (wide, high) = (cell[0] * across, cell[1] * count.div_ceil(across));
    let mut out = vec![[150u8; 3]; wide * high];
    for (n, f) in frames.iter().enumerate() {
        let corner = [n % across * cell[0] + 2 + foot[0] - f.foot[0] as usize, n / across * cell[1] + 2 + foot[1] - f.foot[1] as usize];
        for y in 0..f.high as usize {
            let row = &sheet.rows[f.rows as usize + y..][..2];
            for run in &sheet.runs[row[0] as usize..row[1] as usize] {
                for x in run.from..run.to {
                    out[(corner[1] + y) * wide + corner[0] + x as usize] = sheet.inks[sheet.texels[(run.at + (x - run.from) as u32) as usize] as usize];
                }
            }
        }
    }
    let line = (wide * 3).next_multiple_of(4);
    let head = [(54 + line * high) as u32, 0, 54, 40, wide as u32, high as u32, 1 | 24 << 16, 0, (line * high) as u32, 2835, 2835, 0, 0];
    let mut file = b"BM".to_vec();
    file.extend(head.iter().flat_map(|w| w.to_le_bytes()));
    for row in out.chunks_exact(wide).rev() {
        let start = file.len();
        file.extend(row.iter().flat_map(|c| [c[2], c[1], c[0]]));
        file.resize(start + line, 0);
    }
    file
}
