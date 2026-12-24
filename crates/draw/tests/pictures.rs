//! Pictures of a small scene. Their checksums are the same on every machine; `RETRO_PICTURES=<folder>` writes them as BMP.
mod scene;
use retro_draw::{
    gl::Gl,
    soft::Soft,
    tape::{Player, Tape},
    turn::{Fill, Turn},
};
use scene::{keep, load, scene};

fn sum(picture: &[u16]) -> u32 {
    picture.iter().fold(0x811C_9DC5u32, |h, p| [p >> 8, p & 255].iter().fold(h, |h, b| (h ^ *b as u32).wrapping_mul(0x0100_0193)))
}

#[test]
fn a_tape_plays_the_same_pictures() {
    let mut tape = Tape::new(Box::new(Turn::new(Soft::new(160, 100))));
    load(&mut tape);
    let mut draw = |turned| {
        scene(&mut tape, turned);
        let picture = tape.read().unwrap();
        tape.end();
        sum(&picture)
    };
    let sums = [0.0, 0.3, -0.5].map(&mut draw);
    let (mut player, mut gl) = (Player::new(&tape.words), Turn::new(Soft::new(160, 100)));
    assert_eq!(player.left(), 3);
    for known in sums {
        assert!(player.picture(Some(&mut gl), true));
        assert_eq!(sum(&gl.read().unwrap()), known);
        gl.end();
    }
    assert!(!player.picture(Some(&mut gl), true));
}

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
        sums.push(sum(&picture));
    }
    assert_eq!(format!("{sums:08x?}"), "[0c947195, 917c16a9, e5e33f9c, 56590874, c8c46676]");
}

/// Coarse pixels are drawn once and shown on two dots or four; what is laid flat on them stays fine.
#[test]
fn coarse() {
    for (dots, size) in [([2, 1], (33, 8)), ([1, 2], (32, 9)), ([2, 2], (37, 11))] {
        let mut soft = Soft::coarse(size.0, size.1, dots);
        let (small, _) = soft.size();
        assert_eq!(small, (size.0 + dots[0] - 1) / dots[0]);
        soft.begin(1 << 16, &mut |_| [255; 3], None);
        for (i, p) in soft.pixels.iter_mut().enumerate() {
            *p = i as u8;
        }
        let mut tile = vec![0u16; 64 * 64];
        tile[1] = 0xFFFF;
        soft.flat(1, 0, 0, Some(&tile));
        soft.end();
        for (i, p) in soft.shown().iter().enumerate().filter(|(i, _)| *i != 1) {
            let (x, y) = (i as i32 % size.0, i as i32 / size.0);
            assert_eq!(*p, (y / dots[1] * small + x / dots[0]) as u8, "{dots:?} {x} {y}");
        }
        assert_eq!(soft.colours()[soft.shown()[1] as usize], [255; 3]);
    }
}
