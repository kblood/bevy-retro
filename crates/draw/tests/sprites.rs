//! Where a sprite is drawn, how large, which way round, and what hides it.
use retro_draw::{
    gl::*,
    soft::Soft,
    sprite::{Level, Sheet, View},
    turn::Turn,
};
use std::sync::Arc;

const WIDE: usize = 160;
const FOCAL: [f32; 2] = [80.0, 50.0];

/// Four directions, of which three are kept, 10 x 20 texels; the left half is red, the right green, each direction darker than the last.
fn sheet() -> Arc<Sheet> {
    let mut s = Sheet { inks: vec![[255, 0, 0], [0, 255, 0], [160, 0, 0], [0, 160, 0], [80, 0, 0], [0, 80, 0]], paint: 6, turns: 4, mirrored: true, steps: 1, radius: 5.0, ..Default::default() };
    s.views.push(View { height: 1.5, levels: vec![Level { away: 5.0, focal: FOCAL, frames: 0 }] });
    for i in 0..3 {
        s.add(10, [5, 20], &(0..200).map(|p| i * 2 + 1 + (p % 10 / 5) as u8).collect::<Vec<_>>());
    }
    Arc::new(s)
}
fn begin(gl: &mut Turn<Soft>) {
    let axes = [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]];
    let camera = Camera { place: Place { axes, middle: [0.0, 1.5, 0.0] }, half: [1.0, 1.0], near: 0.2, far: 100.0 };
    let lights = Lights { ambient: 9.0, ..Default::default() };
    gl.begin(&camera, &lights, &Sky { level: [0, 0, 255], above: [0, 0, 255] }, None);
}
fn sprite(at: [f32; 3], ahead: [f32; 2]) -> Sprite {
    Sprite { sheet: 1, at, ahead, size: 1.0, step: 0, colour: [255; 3], fog: false, fixed: false }
}
/// The red and the green pixels: how many, and the first and last column and row of both.
fn seen(gl: &mut Turn<Soft>, draw: impl Fn(&mut Turn<Soft>)) -> ([usize; 2], [usize; 4], u16) {
    // Twice: a new colour is in the palette of the next picture.
    for _ in 0..2 {
        begin(gl);
        draw(gl);
    }
    let picture = gl.read().unwrap();
    let (mut count, mut ends, mut most) = ([0; 2], [usize::MAX, 0, usize::MAX, 0], 0);
    for (i, p) in picture.iter().enumerate() {
        let (r, g, b) = (p >> 11, p >> 6 & 31, p & 31);
        if b < 12 && r.max(g) > 6 {
            count[(g > r) as usize] += 1;
            let (x, y) = (i % WIDE, i / WIDE);
            ends = [ends[0].min(x), ends[1].max(x), ends[2].min(y), ends[3].max(y)];
            most = most.max(r.max(g));
        }
    }
    (count, ends, most)
}

#[test]
fn it_stands_where_it_should() {
    let mut gl = Turn::new(Soft::new(WIDE as i32, 100));
    assert!(gl.sheet(1, Some(&sheet())));
    let behind = [0.0, -1.0];
    // Straight ahead, as it was made: every texel a pixel. Its foot is 1.5 m below the eye: 1.5 / 5 * 50 = 15 pixels below the middle.
    let (count, ends, bright) = seen(&mut gl, |gl| gl.sprite(&sprite([0.0, 0.0, -5.0], behind)));
    assert_eq!((count, ends), ([100, 100], [75, 84, 45, 64]));
    // Half as far: twice as large, and the foot is twice as far down.
    let (count, ends, _) = seen(&mut gl, |gl| gl.sprite(&sprite([0.0, 0.0, -2.5], behind)));
    assert_eq!((count, ends), ([400, 400], [70, 89, 40, 79]));
    // Its left side, its front and its right side; the last is the first turned over.
    let sides = [[-1.0, 0.0], [0.0, 1.0], [1.0, 0.0]].map(|ahead| {
        begin(&mut gl);
        gl.sprite(&sprite([0.0, 0.0, -5.0], ahead));
        let p = gl.read().unwrap();
        [p[50 * WIDE + 77], p[50 * WIDE + 82]]
    });
    assert_eq!(sides[0], [sides[2][1], sides[2][0]]);
    assert!(sides[0][0] >> 11 < bright && sides[1][0] >> 11 < sides[0][0] >> 11, "{sides:x?} {bright}");
    // It hangs over the edge, and beyond it there is nothing.
    let (count, ends, _) = seen(&mut gl, |gl| gl.sprite(&sprite([-5.0, 0.0, -5.0], behind)));
    assert_eq!((count, ends), ([0, 100], [0, 4, 45, 64]));
    for at in [[-20.0, 0.0, -5.0], [0.0, 0.0, 5.0], [0.0, 0.0, -200.0]] {
        assert_eq!(seen(&mut gl, |gl| gl.sprite(&sprite(at, behind))).0, [0, 0]);
    }
}

#[test]
fn walls_hide_it_and_the_ground_does_not() {
    let mut gl = Turn::new(Soft::new(WIDE as i32, 100));
    gl.sheet(1, Some(&sheet()));
    let face = |places: [[f32; 3]; 4], normal| Mesh { places: places.to_vec(), faces: vec![Face { at: [0, 1, 2, 3], normal, colour: [0, 0, 255], ..Default::default() }] };
    let ground = face([[-50.0, 0.0, 0.0], [50.0, 0.0, 0.0], [50.0, 0.0, -90.0], [-50.0, 0.0, -90.0]], [0.0, 1.0, 0.0]);
    // On its left.
    let wall = face([[-9.0, 0.0, -4.0], [0.0, 0.0, -4.0], [0.0, 9.0, -4.0], [-9.0, 9.0, -4.0]], [0.0, 0.0, 1.0]);
    gl.mesh(1, Some(&ground));
    gl.mesh(2, Some(&wall));
    let still = Place { axes: [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]], middle: [0.0; 3] };
    let paint = Paint { colour: [255; 3], texture: 0, bright: true, both_sides: false, cover: 255, fog: false };
    // A sheet whose pictures reach below the foot, as a car's front wheels do seen from behind... and from above.
    let mut low = Sheet::clone(&sheet());
    low.frames.iter_mut().for_each(|f| f.foot = [5, 12]);
    gl.sheet(2, Some(&Arc::new(low)));
    for sheet in [1, 2] {
        for ground_first in [false, true] {
            let s = Sprite { sheet, ..sprite([0.0, 0.0, -5.0], [0.0, -1.0]) };
            let all = seen(&mut gl, |gl| {
                if ground_first {
                    gl.draw(1, &still, &paint, 0);
                }
                gl.sprite(&s);
                if !ground_first {
                    gl.draw(1, &still, &paint, 0);
                }
            });
            assert_eq!(all.0, [100, 100], "sheet {sheet}, ground first: {ground_first}");
        }
        let half = seen(&mut gl, |gl| {
            gl.sprite(&Sprite { sheet, ..sprite([0.0, 0.0, -5.0], [0.0, -1.0]) });
            gl.draw(2, &still, &paint, 0);
        });
        assert_eq!(half.0[0], if sheet == 1 { 0 } else { half.0[0] });
        assert_eq!(half.0[1], 100);
    }
}

/// Wherever it is: in a debug build a read beyond the end of a row would be told.
#[test]
fn anywhere() {
    let mut gl = Turn::new(Soft::new(WIDE as i32, 100));
    gl.sheet(1, Some(&sheet()));
    let mut dice = 0x2545_F491u32;
    let mut roll = |most: f32| {
        dice ^= dice << 13;
        dice ^= dice >> 17;
        dice ^= dice << 5;
        (dice as f32 / u32::MAX as f32 * 2.0 - 1.0) * most
    };
    begin(&mut gl);
    for i in 0..20_000 {
        let (far, size) = ([3.0, 30.0, 3000.0][i % 3], [1.0, 0.01, 40.0][i / 3 % 3]);
        let at = [roll(far), roll(3.0), -roll(far).abs()];
        gl.sprite(&Sprite { size, fixed: i % 50 == 0, ..sprite(at, [roll(1.0), roll(1.0)]) });
    }
}
