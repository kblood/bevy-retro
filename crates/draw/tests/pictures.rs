//! Pictures of a small scene. Their checksums are the same on every machine; `RETRO_PICTURES=<folder>` writes them as BMP.
use retro_draw::{gl::*, panel::*, soft::Soft, turn::Turn};

fn texture(size: u16, holes: bool, texel: impl Fn(usize, usize) -> u16) -> Texture {
    let n = size as usize;
    let levels = (0..=n.ilog2() - 2).map(|l| (0..n >> l).flat_map(|y| (0..n >> l).map(move |x| (x << l, y << l))).map(|(x, y)| texel(x, y)).collect());
    Texture { size, holes, levels: levels.collect() }
}

fn cuboid(half: [f32; 3], repeat: f32) -> Mesh {
    let mut m = Mesh::default();
    for axis in 0..3 {
        for side in [-1.0f32, 1.0] {
            let (a, b) = ((axis + 1) % 3, (axis + 2) % 3);
            let first = m.places.len() as u16;
            for (u, v) in [(-1.0, -1.0), (side, -side), (1.0, 1.0), (-side, side)] {
                let mut p = [0.0; 3];
                (p[axis], p[a], p[b]) = (side * half[axis], u * half[a], v * half[b]);
                m.places.push(p);
            }
            let mut normal = [0.0; 3];
            normal[axis] = side;
            let uv = [[0.0, repeat], [repeat, repeat], [repeat, 0.0], [0.0, 0.0]];
            m.faces.push(Face { at: [first, first + 1, first + 2, first + 3], uv, normal, colour: [255; 3] });
        }
    }
    m
}

fn level(at: [f32; 3], size: [f32; 3]) -> Place {
    Place { axes: [[size[0], 0.0, 0.0], [0.0, size[1], 0.0], [0.0, 0.0, size[2]]], middle: at }
}

const PLAIN: Paint = Paint { colour: [255; 3], texture: 0, bright: false, both_sides: false, cover: 255, fog: true };

fn scene(gl: &mut dyn Gl, turned: f32) {
    let fog = Fog { colour: [150, 170, 200], start: 10.0, end: 60.0 };
    let lights = Lights {
        ambient: 0.25,
        suns: vec![([0.48, 0.8, 0.36], 1.2)],
        lamps: vec![Lamp { at: [-2.0, 1.5, -6.0], strength: 6.0, reach: 12.0 }],
    };
    let sky = Sky { level: fog.colour, above: [40, 80, 170] };
    let (s, c) = (turned.sin(), turned.cos());
    let place = Place { axes: [[c, 0.0, -s], [0.0, 1.0, 0.0], [s, 0.0, c]], middle: [0.0, 1.7, 0.0] };
    gl.begin(&Camera { place, half: [0.8, 0.6], near: 0.2, far: 60.0 }, &lights, &sky, Some(&fog));
    gl.draw(1, &level([0.0; 3], [1.0; 3]), &Paint { texture: 1, ..PLAIN }, 1);
    gl.draw(2, &level([2.0, 1.0, -6.0], [1.0; 3]), &Paint { texture: 2, ..PLAIN }, 2);
    // Mirrored and stretched: must look like a common box.
    gl.draw(2, &level([-3.0, 1.5, -8.0], [-1.0, 1.5, 1.0]), &Paint { colour: [220, 60, 40], ..PLAIN }, 3);
    gl.draw(2, &level([6.0, 4.0, -25.0], [2.0, 4.0, 2.0]), &Paint { texture: 2, colour: [120, 220, 130], ..PLAIN }, 4);
    gl.draw(2, &level([-14.0, 5.0, -44.0], [3.0, 5.0, 3.0]), &Paint { colour: [250, 240, 80], ..PLAIN }, 5);
    gl.draw(3, &level([0.0, 1.0, -4.0], [1.0; 3]), &Paint { texture: 3, both_sides: true, ..PLAIN }, 6);
    gl.draw(2, &level([-1.2, 0.6, -4.5], [0.4; 3]), &Paint { colour: [60, 220, 255], cover: 128, ..PLAIN }, 0);
    let mut panel = Panel::new(320, 200);
    panel.rect(Area::new(4, 4, 150, 24), [0, 0, 40, 130]);
    panel.text(8, 7, "Hello, old machine! 0123456789", 1, [255, 255, 255, 255], 0, panel.whole());
    panel.text(8, 17, "the quick brown fox jumps (over) {it}", 1, [255, 220, 0, 255], 0, panel.whole());
    panel.tiles(|id, x, y, pixels| gl.flat(id, x, y, pixels));
}

fn keep(name: &str, wide: usize, pixels: &[u16]) {
    let Ok(folder) = std::env::var("RETRO_PICTURES") else { return };
    let high = pixels.len() / wide;
    let mut b = b"BM".to_vec();
    for v in [54 + pixels.len() as u32 * 3, 0, 54, 40, wide as u32, high as u32, 24 << 16 | 1, 0, 0, 0, 0, 0, 0] {
        b.extend(v.to_le_bytes());
    }
    for row in pixels.chunks_exact(wide).rev() {
        for p in row {
            b.extend([(p << 3) as u8, (p >> 5 << 2) as u8, (p >> 11 << 3) as u8]);
        }
    }
    std::fs::write(format!("{folder}/{name}.bmp"), b).unwrap();
}

#[test]
fn pictures() {
    let mut gl = Turn::new(Soft::new(320, 200));
    gl.texture(1, Some(&texture(64, false, |x, y| if (x / 32 + y / 32) % 2 == 0 { 0x4C88 } else { 0x3BE6 } + (x * 7 % 5 == y % 5) as u16 * 0x0841)));
    gl.texture(2, Some(&texture(64, false, |x, y| {
        let row = y / 8;
        if y % 8 == 0 || (x + row % 2 * 8) % 16 == 0 { 0xBDD7 } else { 0x9A46 + ((x / 16 + row * 3) % 4) as u16 * 0x1041 }
    })));
    gl.texture(3, Some(&texture(32, true, |x, y| if x % 8 < 2 || y % 16 < 2 { 0x6240 } else { 0 })));
    gl.mesh(1, Some(&Mesh {
        places: vec![[-100.0, 0.0, 100.0], [100.0, 0.0, 100.0], [100.0, 0.0, -100.0], [-100.0, 0.0, -100.0]],
        faces: vec![Face { at: [0, 1, 2, 3], uv: [[0.0, 100.0], [100.0, 100.0], [100.0, 0.0], [0.0, 0.0]], normal: [0.0, 1.0, 0.0], colour: [255; 3] }],
    }));
    gl.mesh(2, Some(&cuboid([1.0; 3], 1.0)));
    gl.mesh(3, Some(&Mesh {
        places: vec![[-1.0, -1.0, 0.0], [1.0, -1.0, 0.0], [1.0, 1.0, 0.0], [-1.0, 1.0, 0.0]],
        faces: vec![Face { at: [0, 1, 2, 3], uv: [[0.0, 1.0], [1.0, 1.0], [1.0, 0.0], [0.0, 0.0]], normal: [0.0, 0.0, 1.0], colour: [255; 3] }],
    }));
    let mut sums = Vec::new();
    for (i, turned) in [0.0, 0.0, 0.3, -0.5, 3.0].into_iter().enumerate() {
        scene(&mut gl, turned);
        let picture = gl.read().unwrap();
        gl.end();
        println!("{i}: {:?}", gl.told());
        keep(&format!("{i}"), 320, &picture);
        sums.push(picture.iter().fold(0x811C_9DC5u32, |h, p| [p >> 8, p & 255].iter().fold(h, |h, b| (h ^ *b as u32).wrapping_mul(0x0100_0193))));
    }
    assert_eq!(format!("{sums:08x?}"), "[6fdb9a95, 2255ba41, 8a3d020b, 985072a1, ac20330f]");
}
