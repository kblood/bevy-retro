use crate::{art::*, motion::Body};
use retro_draw::above::{Building, Point, Sprite, TILE, Tile};

pub const SHORE: i32 = 26;
pub const MIN: Point = Point::new(2 * TILE, 2 * TILE);
pub const MAX: Point = Point::new(SHORE * TILE, 18 * TILE);
pub const NORTH_SOUTH: [i32; 3] = [5, 13, 21];
pub const EAST_WEST: [i32; 2] = [5, 13];
pub const ZEBRA_COLUMNS: [i32; 2] = [7, 12];

const fn middle(x: i32, y: i32) -> Point {
    Point::new(x * TILE + TILE / 2, y * TILE + TILE / 2)
}

pub const PARKED: [(Body, u8); 3] = [
    (
        Body {
            at: middle(24, 4),
            heading: 0,
        },
        3,
    ),
    (
        Body {
            at: middle(24, 8),
            heading: 128,
        },
        2,
    ),
    (
        Body {
            at: middle(24, 15),
            heading: 0,
        },
        1,
    ),
];

pub fn props() -> impl Iterator<Item = Sprite<'static>> {
    let trees = [(8, 8), (11, 8), (8, 11), (11, 11), (17, 11), (19, 11), (24, 10), (24, 13)];
    let lamps = [
        (7, 4),
        (7, 7),
        (12, 4),
        (12, 7),
        (15, 7),
        (20, 7),
        (23, 4),
        (23, 7),
        (25, 5),
        (25, 9),
        (25, 13),
    ];
    trees
        .into_iter()
        .map(|(x, y)| Sprite {
            at: middle(x, y),
            sheet: &TREE,
            heading: 0,
            pose: 0,
            paint: 0,
        })
        .chain(lamps.into_iter().map(|(x, y)| Sprite {
            at: Point::new(x * TILE + 38, y * TILE + if y == 4 { 220 } else { 27 }),
            sheet: &LAMP,
            heading: 0,
            pose: 0,
            paint: 0,
        }))
}

fn band<const N: usize>(value: i32, starts: [i32; N]) -> Option<usize> {
    starts.iter().find_map(|&start| match value - start {
        0 => Some(0),
        1 => Some(1),
        _ => None,
    })
}

pub fn ground(x: i32, y: i32) -> Tile {
    if x >= SHORE {
        return WATER;
    }
    if x == SHORE - 1 {
        return QUAY;
    }
    let vertical = if (3..17).contains(&y) { band(x, NORTH_SOUTH) } else { None };
    let horizontal = if (3..25).contains(&x) { band(y, EAST_WEST) } else { None };
    match (vertical, horizontal) {
        (Some(a), Some(b)) => [CROSS_0, CROSS_1, CROSS_2, CROSS_3][a + 2 * b],
        (Some(a), None) => [ROAD_W, ROAD_E][a],
        (None, Some(b)) if y < 7 && ZEBRA_COLUMNS.contains(&x) => [ZEBRA_N, ZEBRA_S][b],
        (None, Some(b)) => [ROAD_N, ROAD_S][b],
        _ if x == 24 && [4, 8, 9, 15].contains(&y) => PARKING,
        _ if (8..12).contains(&x) && (8..12).contains(&y) && x != 9 && y != 10 => GRASS,
        _ if (3..25).contains(&x) && (3..17).contains(&y) => PAVING,
        _ => GRASS,
    }
}

const fn house(x: i32, y: i32, wide: u8, deep: u8, rise: u8, roof: Tile) -> Building {
    Building {
        tile: Point::new(x, y),
        wide,
        deep,
        rise,
        roof,
        wall_x: WALL_X,
        wall_y: WALL_Y,
    }
}

pub static HOUSES: &[Building] = &[
    house(3, 3, 1, 1, 28, ROOF_CREAM),
    house(8, 2, 2, 2, 41, ROOF),
    house(11, 3, 1, 1, 30, ROOF_TEAL),
    house(15, 3, 2, 2, 38, ROOF_TEAL),
    house(18, 3, 2, 2, 31, ROOF),
    house(23, 3, 1, 1, 33, ROOF_VENT),
    house(3, 8, 1, 2, 37, ROOF),
    house(3, 11, 1, 1, 27, ROOF_TEAL),
    house(16, 8, 2, 2, 45, ROOF),
    house(19, 8, 1, 2, 34, ROOF_CREAM),
    house(23, 8, 1, 1, 31, ROOF_VENT),
    house(23, 11, 2, 1, 36, ROOF),
    house(3, 15, 1, 2, 29, ROOF_CREAM),
    house(8, 16, 2, 1, 31, ROOF_CREAM),
    house(11, 16, 1, 2, 32, ROOF_TEAL),
    house(16, 16, 2, 1, 35, ROOF),
    house(19, 16, 1, 1, 32, ROOF_VENT),
    house(23, 16, 2, 1, 42, ROOF_CREAM),
];
