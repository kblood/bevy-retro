//! Pictures of a small scene. Their checksums are the same on every machine; `RETRO_PICTURES=<folder>` writes them as BMP.
mod scene;
use retro_draw::{gl::Gl, soft::Soft, turn::Turn};
use scene::{keep, load, scene};

#[test]
fn pictures() {
    let mut gl = Turn::new(Soft::new(320, 200));
    load(&mut gl);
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
