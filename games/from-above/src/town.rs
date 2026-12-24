use crate::art::*;
use retro_draw::above::{Building, Point, TILE, Tile};

pub const SHORE: i32 = 26;
pub const MIN: Point = Point::new(2 * TILE, 2 * TILE);
pub const MAX: Point = Point::new(SHORE * TILE, 18 * TILE);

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
    let vertical = if (3..17).contains(&y) { band(x, [5, 13, 21]) } else { None };
    let horizontal = if (3..25).contains(&x) { band(y, [5, 13]) } else { None };
    match (vertical, horizontal) {
        (Some(a), Some(b)) => [CROSS_0, CROSS_1, CROSS_2, CROSS_3][a + 2 * b],
        (Some(a), None) => [ROAD_W, ROAD_E][a],
        (None, Some(b)) => [ROAD_N, ROAD_S][b],
        _ if x == 24 && [4, 8, 9, 15].contains(&y) => ASPHALT,
        _ if ((x == 8 || x == 11) && (y == 8 || y == 11)) || ((x == 17 || x == 19) && y == 11) || (x == 24 && y % 3 == 1) => GARDEN,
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
    house(23, 3, 1, 1, 33, ROOF_CREAM),
    house(3, 8, 1, 2, 37, ROOF),
    house(3, 11, 1, 1, 27, ROOF_TEAL),
    house(16, 8, 2, 2, 45, ROOF),
    house(19, 8, 1, 2, 34, ROOF_CREAM),
    house(23, 8, 1, 2, 31, ROOF_TEAL),
    house(23, 11, 2, 1, 36, ROOF),
    house(3, 15, 1, 2, 29, ROOF_CREAM),
    house(8, 16, 2, 1, 31, ROOF_CREAM),
    house(11, 16, 1, 2, 32, ROOF_TEAL),
    house(16, 16, 2, 1, 35, ROOF),
    house(19, 16, 1, 1, 32, ROOF_TEAL),
    house(23, 16, 2, 1, 42, ROOF_CREAM),
];
