use retro_draw::above::{Sheet, TILE_SIDES, Tile};

const TILES: [&[u8]; 3] = [
    include_bytes!("../art/baked/tiles32.bin"),
    include_bytes!("../art/baked/tiles26.bin"),
    include_bytes!("../art/baked/tiles22.bin"),
];

const fn part(bytes: &[u8], start: usize, len: usize) -> &[u8] {
    bytes.split_at(start).1.split_at(len).0
}

const fn tile(index: usize) -> Tile {
    let [near, cruise, fast] = TILE_SIDES;
    Tile([
        part(TILES[0], index * near * near, near * near),
        part(TILES[1], index * cruise * cruise, cruise * cruise),
        part(TILES[2], index * fast * fast, fast * fast),
    ])
}

include!("tile_index.rs");

const fn sheet(bytes: &'static [u8], sides: [usize; 3], directions: u8, poses: u8) -> Sheet {
    let [near, cruise, fast] = sides;
    let frames = directions as usize * poses as usize;
    let a = near * near * frames;
    let b = cruise * cruise * frames;
    let c = fast * fast * frames;
    assert!(a + b + c == bytes.len());
    Sheet {
        sides,
        directions,
        poses,
        pixels: [part(bytes, 0, a), part(bytes, a, b), part(bytes, a + b, c)],
    }
}

const CAR_BYTES: &[u8] = include_bytes!("../art/baked/car.bin");
const TRAFFIC_BYTES: &[u8] = include_bytes!("../art/baked/traffic.bin");
const WALK_BYTES: &[u8] = include_bytes!("../art/baked/walker.bin");
const TREE_BYTES: &[u8] = include_bytes!("../art/baked/tree.bin");
const LAMP_BYTES: &[u8] = include_bytes!("../art/baked/lamp.bin");
pub static CAR: Sheet = sheet(CAR_BYTES, [36, 30, 26], 64, 1);
pub static TRAFFIC: Sheet = sheet(TRAFFIC_BYTES, [32, 26, 22], 32, 1);
pub static WALKER: Sheet = sheet(WALK_BYTES, [14, 12, 10], 16, 5);
pub static TREE: Sheet = sheet(TREE_BYTES, [18, 14, 12], 1, 1);
pub static LAMP: Sheet = sheet(LAMP_BYTES, [12, 10, 8], 1, 1);

const PORTRAIT: usize = 48 * 48;
const SCREENS: &[u8] = include_bytes!("../art/baked/screens.bin");
pub const TITLE: &[u8] = part(SCREENS, 0, 64_000);
pub const DRIVER: &[u8] = part(SCREENS, 64_000, PORTRAIT);
pub const WALKER_PORTRAIT: &[u8] = part(SCREENS, 64_000 + PORTRAIT, PORTRAIT);
pub static PALETTE: &[[u8; 3]; 256] = include_bytes!("../art/baked/palette.bin")
    .as_chunks::<3>()
    .0
    .first_chunk::<256>()
    .unwrap();

pub const BYTES: usize = 768
    + TILES[0].len()
    + TILES[1].len()
    + TILES[2].len()
    + CAR_BYTES.len()
    + TRAFFIC_BYTES.len()
    + WALK_BYTES.len()
    + TREE_BYTES.len()
    + LAMP_BYTES.len()
    + SCREENS.len();
