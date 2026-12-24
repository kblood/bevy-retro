use super::*;

const fn flat<const C: u8>() -> Tile {
    Tile([&[C; 32 * 32], &[C; 26 * 26], &[C; 22 * 22]])
}

#[test]
fn projection_stays_north_up_and_aligned_across_zero() {
    let camera = Camera {
        at: Point::new(-1, -257),
        zoom: Zoom::Cruise,
    };
    assert_eq!(camera.project(camera.at), Point::new(160, 100));
    assert_eq!(camera.project(Point::new(-257, -1)), Point::new(134, 126));
    assert_eq!(camera.project(Point::new(0, -256)), Point::new(161, 101));
    let camera = Camera {
        at: Point::new(i32::MIN, i32::MAX),
        zoom: Zoom::Fast,
    };
    assert_eq!(camera.project(camera.at), Point::new(160, 100));
}

#[test]
fn direction_rounds_and_wraps() {
    assert_eq!(
        [0, 1, 2, 4, 64, 128, 192, 254, 255].map(|a| direction(a, 64)),
        [0, 0, 1, 1, 16, 32, 48, 0, 0]
    );
    assert_eq!(direction(4, 32), 1);
    assert_eq!(direction(8, 16), 1);
}

#[test]
fn ground_has_no_gaps_at_tile_boundaries() {
    let mut draw = Renderer::default();
    for zoom in [Zoom::Near, Zoom::Cruise, Zoom::Fast] {
        let camera = Camera {
            at: Point::new(-73, 201),
            zoom,
        };
        draw.draw(camera, |x, y| if (x + y) % 2 == 0 { flat::<1>() } else { flat::<2>() }, &[], &[], true);
        let origin = camera.project(Point::new(0, 0));
        let side = zoom.side() as i32;
        for (i, &pixel) in draw.pixels().iter().enumerate() {
            let x = (i % WIDTH) as i32;
            let y = (i / WIDTH) as i32;
            let parity = ((x - origin.x).div_euclid(side) + (y - origin.y).div_euclid(side)).rem_euclid(2);
            assert_eq!(pixel, 1 + parity as u8);
        }
    }
}

#[test]
fn walls_face_the_camera_and_roof_moves_outward() {
    let camera = Camera::default();
    let house = Building {
        tile: Point::new(1, 1),
        wide: 1,
        deep: 1,
        rise: 64,
        roof: flat::<2>(),
        wall_x: flat::<3>(),
        wall_y: flat::<4>(),
    };
    let mut draw = Renderer::default();
    draw.draw(camera, |_, _| flat::<1>(), &[house], &[], true);
    let at = |x, y| draw.pixels()[y * WIDTH + x];
    assert_eq!(at(204, 144), 2);
    assert_eq!(at(193, 145), 3);
    assert_eq!(at(205, 132), 4);
    assert_eq!(at(190, 145), 1);
    assert_eq!(at(207, 176), 1);
    draw.draw(camera, |_, _| flat::<1>(), &[house], &[], false);
    assert_eq!(draw.pixels()[132 * WIDTH + 193], 2);

    let distant = Building {
        tile: Point::new(i32::MAX, i32::MIN),
        ..house
    };
    draw.draw(camera, |_, _| flat::<1>(), &[distant], &[], true);
    assert!(draw.pixels().iter().all(|&index| index == 1));
}

#[test]
fn sprite_clips_and_only_paint_indices_change() {
    const PIXELS: [u8; 9] = [0, 0, 0, PAINT_FIRST + 1, 252, 9, 0, 0, 0];
    let sheet = Sheet {
        sides: [3; 3],
        directions: 1,
        poses: 1,
        pixels: [&PIXELS; 3],
    };
    let mut draw = Renderer::default();
    let at = Point::new(-160 * 8, 0);
    draw.draw(
        Camera::default(),
        |_, _| flat::<1>(),
        &[],
        &[Sprite {
            at,
            sheet: &sheet,
            heading: 255,
            pose: 0,
            paint: 2,
        }],
        true,
    );
    let start = 100 * WIDTH;
    assert_eq!(&draw.pixels()[start..start + 3], &[252, 9, 1]);
    let at = Point::new(0, 0);
    draw.draw(
        Camera::default(),
        |_, _| flat::<1>(),
        &[],
        &[Sprite {
            at,
            sheet: &sheet,
            heading: 0,
            pose: 0,
            paint: 2,
        }],
        true,
    );
    assert_eq!(&draw.pixels()[start + 158..start + 163], &[1, 233, 252, 9, 1]);
}
