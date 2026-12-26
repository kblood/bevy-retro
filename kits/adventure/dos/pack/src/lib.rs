//! The packer for DOS. It starts a story as the PC does and draws rooms as the DOS player shows them: the room (320 x 180 dots) and
//! the panel under it (320 x 60). `ROOM.BIN` is the room: 768 bytes of palette (the 6-bit values of the VGA DAC), then one byte a dot,
//! row by row. `PANEL.BIN` is the panel: one byte a dot, row by row, in the same palette.
//!
//! Each room has a palette of its own, 256 colours by median cut (`palette`). The test card uses the 3-3-2 palette (`dac`).

pub mod dpmi;
pub mod palette;
pub mod panel;
pub mod survey;
pub mod walk;

pub use palette::pack;

use adv_contract::Story;
use adv_core::Game;
use adv_view::{
    art::Art,
    flat::{self, Eye},
    pixels::Pic,
};
use std::{error::Error, fmt::Write as _, path::Path, sync::Arc};
use walk::State;

pub const WIDE: usize = 320;
pub const ROOM_HIGH: usize = 180;
pub const ROOM_BYTES: usize = WIDE * ROOM_HIGH;
pub const BIN_SIZE: usize = 768 + ROOM_BYTES;
/// The room of the walk, as the DOS player's camera moves over it: at most this wide, a multiple of 4.
pub const ROOM_W: usize = 480;
/// The walk's `ROOM.BIN`: the palette, then the room's four planes (`planar`).
pub const WALK_BIN_SIZE: usize = 768 + ROOM_W * ROOM_HIGH;
pub const PANEL_HIGH: usize = 60;
pub const PANEL_BYTES: usize = WIDE * PANEL_HIGH;

pub type Res<T> = Result<T, Box<dyn Error>>;

/// The 6-bit DAC values of colour `i` in the 3-3-2 palette.
pub fn dac(i: u8) -> [u8; 3] {
    [(i >> 5) * 9, ((i >> 2) & 7) * 9, (i & 3) * 21]
}

/// The files of a folder with `.adv` extension, read as one story.
pub fn read_story(folder: &Path) -> Res<Story> {
    let mut files = vec![];
    for f in std::fs::read_dir(folder)? {
        let path = f?.path();
        if path.extension().is_some_and(|e| e == "adv") {
            files.push((path.file_name().unwrap_or_default().to_string_lossy().into_owned(), std::fs::read_to_string(&path)?));
        }
    }
    files.sort();
    adv_script::parse(&files).map_err(|faults| faults.iter().map(|f| f.to_string()).collect::<Vec<_>>().join("\n").into())
}

/// The start of a story as the PC draws it: the name of its room, the room and the panel.
pub struct Shot {
    pub room: String,
    pub picture: Pic,
    pub panel: Pic,
}

/// The room the story begins in, drawn as the PC draws it, from the left edge the hero's place wants, and its panel.
pub fn draw_start(story: Story, assets: &Path) -> Res<Shot> {
    let story = Arc::new(story);
    let game = Game::new(story.clone(), 1);
    let scene = game.scene();
    let room = story.rooms.get(&scene.room).ok_or("the story begins in no room")?;
    let x = flat::wanted_x(room, &scene);
    let mut art = Art::new(assets);
    let mut picture = Pic::new(WIDE as i32, ROOM_HIGH as i32);
    flat::draw(&mut picture, &story, &scene, &mut art, Eye { x, clock: 0.0, zoom: 1 });
    let panel = panel::draw(&story, &scene);
    Ok(Shot { room: scene.room.to_string(), picture, panel })
}

/// The dots of a packed room or panel as 8-bit RGB, appended to `rgb`.
fn rgb_of(palette: &[u8], indices: &[u8], rgb: &mut Vec<u8>) {
    for &i in indices {
        for k in 0..3 {
            rgb.push((palette[3 * i as usize + k] as u32 * 255 / 63) as u8);
        }
    }
}

/// Checks the sizes of a packed room and its panel.
fn check_sizes(bin: &[u8], panel: &[u8]) -> Res<()> {
    if bin.len() != BIN_SIZE {
        return Err(format!("a room is {BIN_SIZE} bytes, this is {}", bin.len()).into());
    }
    if panel.len() != PANEL_BYTES {
        return Err(format!("a panel is {PANEL_BYTES} bytes, this is {}", panel.len()).into());
    }
    Ok(())
}

fn write_png(path: &Path, width: usize, height: usize, rgb: &[u8]) -> Res<()> {
    let mut encoder = png::Encoder::new(std::io::BufWriter::new(std::fs::File::create(path)?), width as u32, height as u32);
    encoder.set_color(png::ColorType::Rgb);
    encoder.set_depth(png::BitDepth::Eight);
    encoder.write_header()?.write_image_data(rgb)?;
    Ok(())
}

/// A PNG of a packed room with its panel under it, to look at.
pub fn preview(bin: &[u8], panel: &[u8], path: &Path) -> Res<()> {
    check_sizes(bin, panel)?;
    let mut rgb = Vec::with_capacity((ROOM_BYTES + PANEL_BYTES) * 3);
    rgb_of(&bin[..768], &bin[768..], &mut rgb);
    rgb_of(&bin[..768], panel, &mut rgb);
    write_png(path, WIDE, ROOM_HIGH + PANEL_HIGH, &rgb)
}

/// The room states of a walkthrough, one a pair of files: `R000.BIN` and `P000.BIN` (the room and its panel), `R001.BIN`, ..., and
/// `ROOMS.TXT` with a line each: the number, the room and the line of the walkthrough where it was first seen. The DOS names have
/// eight letters at most, so a story has at most 1000.
pub fn write_states(states: &[State], folder: &Path) -> Res<()> {
    if states.len() > 1000 {
        return Err(format!("{} room states, 1000 at most", states.len()).into());
    }
    std::fs::create_dir_all(folder)?;
    let mut index = String::new();
    for (n, state) in states.iter().enumerate() {
        std::fs::write(folder.join(format!("R{n:03}.BIN")), &state.bin)?;
        std::fs::write(folder.join(format!("P{n:03}.BIN")), &state.panel)?;
        writeln!(index, "{n:03} {} line {}", state.room, state.line)?;
    }
    std::fs::write(folder.join("ROOMS.TXT"), index)?;
    Ok(())
}

/// A screen for the DOS player's VGA Mode X at 320 x 240: 768 bytes of palette (6-bit DAC values), then four planes of 19,200 bytes
/// each. Plane `q` holds the dots `4 * b + q` of each row (80 bytes a row), as the VGA's unchained Mode X reads them.
pub const FRAME_BYTES: usize = 768 + 4 * 80 * 240;

/// The screen of the room and its panel (`bin` is the packed room with its palette, `panel` the packed panel), as `FRAME_BYTES` of
/// Mode X planes.
pub fn frame_planar(bin: &[u8], panel: &[u8]) -> Res<Vec<u8>> {
    if bin.len() != BIN_SIZE || panel.len() != PANEL_BYTES {
        return Err(format!(
            "a frame is a room of {BIN_SIZE} and a panel of {PANEL_BYTES} bytes, this is {} and {}",
            bin.len(),
            panel.len()
        )
        .into());
    }
    let (palette, room) = bin.split_at(768);
    let mut chunky = Vec::with_capacity(WIDE * (ROOM_HIGH + PANEL_HIGH));
    chunky.extend_from_slice(room);
    chunky.extend_from_slice(panel);
    let mut out = palette.to_vec();
    out.resize(FRAME_BYTES, 0);
    for y in 0..(ROOM_HIGH + PANEL_HIGH) {
        for x in 0..WIDE {
            let plane = x & 3;
            out[768 + plane * 80 * 240 + y * 80 + x / 4] = chunky[y * WIDE + x];
        }
    }
    Ok(out)
}

/// The frames of a walkthrough, one file each: `F000.BIN`, `F001.BIN`, ... in the out folder (see `frame_planar`).
pub fn write_frames(frames: &[Vec<u8>], folder: &Path) -> Res<()> {
    if frames.len() > 1000 {
        return Err(format!("{} frames, 1000 at most", frames.len()).into());
    }
    std::fs::create_dir_all(folder)?;
    for (n, frame) in frames.iter().enumerate() {
        std::fs::write(folder.join(format!("F{n:03}.BIN")), frame)?;
    }
    Ok(())
}

/// The room of the walk as the DOS player keeps it: the palette (768 bytes), then the four planes of the room, each a byte every fourth
/// dot, row by row: plane `q` holds the dots `4 * b + q` of each row, `ROOM_W / 4` bytes a row.
pub fn planar(bin: &[u8]) -> Res<Vec<u8>> {
    if bin.len() != WALK_BIN_SIZE {
        return Err(format!("a walk room is {WALK_BIN_SIZE} bytes, this is {}", bin.len()).into());
    }
    let (palette, chunky) = bin.split_at(768);
    let mut out = palette.to_vec();
    for q in 0..4 {
        for row in chunky.chunks(ROOM_W) {
            out.extend(row.iter().skip(q).step_by(4));
        }
    }
    Ok(out)
}

/// The files of the walk for the DOS player: `ROOM.BIN` (the room, 480 dots wide, as `planar` writes it) and `PANEL.BIN` (as `room`
/// writes them), `SPRITE.BIN` (the hero's cells, as `walk::parts` makes them) and `AREA.BIN` (the walk area, the hero's start and the
/// room's width: seven little-endian words).
pub fn write_parts(parts: &walk::Parts, folder: &Path) -> Res<()> {
    let expected = 2 * walk::POSES * walk::CELL_W * walk::CELL_H;
    if parts.cells.len() != expected {
        return Err(format!("{} dots of hero cells, {expected} expected", parts.cells.len()).into());
    }
    std::fs::create_dir_all(folder)?;
    let (bin, panel) = pack(&parts.room, &parts.panel);
    let bin = planar(&bin)?;
    std::fs::write(folder.join("ROOM.BIN"), &bin)?;
    std::fs::write(folder.join("PANEL.BIN"), &panel)?;
    std::fs::write(folder.join("SPRITE.BIN"), &parts.cells)?;
    let area: Vec<u8> = parts.area.iter().flat_map(|w| w.to_le_bytes()).collect();
    std::fs::write(folder.join("AREA.BIN"), area)?;
    // FLOOR.BIN: the floor's mask, then the number of corners (a word), each corner's x and y (words), and the see table (a byte
    // a pair of corners, row by row).
    let mut floor = parts.floor.clone();
    floor.extend((parts.corners.len() as u16).to_le_bytes());
    for (x, y) in &parts.corners {
        floor.extend(x.to_le_bytes());
        floor.extend(y.to_le_bytes());
    }
    floor.extend(&parts.see);
    std::fs::write(folder.join("FLOOR.BIN"), floor)?;
    // LAYERS.BIN: the number of layers in front (a word), then each: its baseline (a word) and its mask.
    let mut layers = (parts.layers.len() as u16).to_le_bytes().to_vec();
    for (baseline, mask) in &parts.layers {
        layers.extend(baseline.to_le_bytes());
        layers.extend(mask);
    }
    std::fs::write(folder.join("LAYERS.BIN"), layers)?;
    Ok(())
}

/// A PNG with the states side by side, three to a row, with a gap between: to look at them in one picture.
pub fn sheet(states: &[State], path: &Path) -> Res<()> {
    const COLUMNS: usize = 3;
    const GAP: usize = 8;
    const TILE: usize = ROOM_HIGH + PANEL_HIGH;
    let rows = states.len().div_ceil(COLUMNS).max(1);
    let (width, height) = (COLUMNS * WIDE + (COLUMNS + 1) * GAP, rows * TILE + (rows + 1) * GAP);
    let mut rgb = vec![40u8; width * height * 3];
    for (n, state) in states.iter().enumerate() {
        check_sizes(&state.bin, &state.panel)?;
        let mut tile = Vec::with_capacity(WIDE * TILE * 3);
        rgb_of(&state.bin[..768], &state.bin[768..], &mut tile);
        rgb_of(&state.bin[..768], &state.panel, &mut tile);
        let (left, top) = (GAP + (n % COLUMNS) * (WIDE + GAP), GAP + (n / COLUMNS) * (TILE + GAP));
        for y in 0..TILE {
            let from = y * WIDE * 3;
            let to = ((top + y) * width + left) * 3;
            rgb[to..to + WIDE * 3].copy_from_slice(&tile[from..from + WIDE * 3]);
        }
    }
    write_png(path, width, height, &rgb)
}

/// Where `story` and `assets` are for the tests: the folder in ADVENTURE_HOME, or the kit itself.
#[cfg(test)]
pub(crate) fn home() -> std::path::PathBuf {
    let kit = || Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    std::env::var_os("ADVENTURE_HOME").map_or_else(kit, std::path::PathBuf::from)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn palette_matches_the_card() {
        assert_eq!(dac(0), [0, 0, 0]);
        assert_eq!(dac(255), [63, 63, 63]);
        assert_eq!(dac(0b1110_0100), [63, 9, 0]);
    }

    #[test]
    fn the_story_begins_in_a_real_room() {
        let story = read_story(&home().join("story/first")).unwrap();
        let shot = draw_start(story, &home().join("assets")).unwrap();
        assert!(!shot.room.is_empty());
        let (bin, panel) = pack(&shot.picture, &shot.panel);
        assert_eq!(bin.len(), BIN_SIZE);
        assert_eq!(panel.len(), PANEL_BYTES);
        assert_eq!(&bin[..3], &dac(0));
        let mut seen = [false; 256];
        bin[768..].iter().for_each(|&i| seen[i as usize] = true);
        assert!(seen.iter().filter(|s| **s).count() > 8, "the room should have more than a few colours");
        // The panel is one background colour with letters on it: the letters are the dots that are not the background.
        let background = panel[0];
        let letters = panel.iter().filter(|&&i| i != background).count();
        assert!(letters > 40, "the panel should show the name of the room in letters, found {letters} dots");
    }

    #[test]
    fn the_hero_has_a_cell_for_each_pose() {
        let story = read_story(&home().join("story/first")).unwrap();
        let parts = walk::parts(story, &home().join("assets"), None).unwrap();
        assert_eq!(parts.cells.len(), 2 * walk::POSES * walk::CELL_W * walk::CELL_H);
        let key = palette::KEY_INDEX;
        assert!(parts.cells.iter().filter(|&&i| i == key).count() > parts.cells.len() / 2, "most of a cell is empty");
        assert!(parts.cells.iter().any(|&i| i != key), "the hero is drawn in its cells");
        assert!(parts.area[2] > parts.area[0] && parts.area[3] > parts.area[1], "the walk area has a width and a depth");
        let (bin, panel) = pack(&parts.room, &parts.panel);
        assert_eq!(bin.len(), WALK_BIN_SIZE);
        assert_eq!(planar(&bin).unwrap().len(), WALK_BIN_SIZE);
        assert_eq!(panel.len(), PANEL_BYTES);
        assert!(bin[768..].iter().all(|&i| i != key), "the room never uses the key");
    }

    #[test]
    fn the_floor_keeps_out_of_the_hole_and_the_bollard_is_in_front() {
        let story = read_story(&home().join("story/first")).unwrap();
        let stand = adv_contract::Spot { x: 238.0, y: 160.0 };
        let lamp = walk::parts(story, &home().join("assets"), Some(("lamproom", stand))).unwrap();
        let on = |x: i32, y: i32| walk::mask_at(&lamp.floor, x, y);
        assert!(!on(260, 155), "the stair hatch is a hole: no floor in it");
        assert!(on(260, 172), "below the hatch is floor");
        assert!(on(230, 155), "left of the hatch is floor");
        assert!(on(300, 176), "the far corner of the walk area is floor");
        assert!(!on(0, 0), "outside the walk area is no floor");
        assert!(lamp.corners.contains(&(242, 166)), "the hatch's corner is a turning point: {:?}", lamp.corners);
        let quay = walk::parts(read_story(&home().join("story/first")).unwrap(), &home().join("assets"), None).unwrap();
        assert_eq!(quay.area[6], 480, "the quay is 480 dots wide: the camera goes over it");
        assert_eq!(quay.layers.len(), 1, "the bollard is the one layer in front of the hero in the quay");
        assert_eq!(quay.layers[0].0, 175, "the bollard's baseline");
        assert!(quay.layers[0].1.iter().any(|&b| b != 0), "the bollard has dots");
        // The dots the orders click on, out of the first screen: the far end of the quay is floor, and so is the bollard's foot.
        assert!(walk::mask_at(&quay.floor, 452, 160), "the far end of the quay is floor");
        assert!(walk::mask_at(&quay.floor, 400, 176), "the quay's edge at the bollard is floor");
        let bollard = (160..178).any(|y| (430..470).any(|x| walk::mask_at(&quay.layers[0].1, x, y)));
        assert!(bollard, "the bollard's dots are at its place in the room, near (438, 166)");
    }

    #[test]
    fn the_planes_hold_every_fourth_dot() {
        let mut bin = vec![7u8; 768];
        bin.extend((0..ROOM_W * ROOM_HIGH).map(|i| (i % 251) as u8));
        let planes = planar(&bin).unwrap();
        assert_eq!(&planes[..768], &bin[..768], "the palette comes first");
        let plane = |q: usize| &planes[768 + q * ROOM_W * ROOM_HIGH / 4..768 + (q + 1) * ROOM_W * ROOM_HIGH / 4];
        // Row 2, dot 9 of the room is plane 1, byte 2 of its row (120 bytes a row).
        assert_eq!(plane(1)[2 * (ROOM_W / 4) + 2], bin[768 + 2 * ROOM_W + 9]);
        assert_eq!(plane(0)[0], bin[768]);
        assert_eq!(plane(3)[ROOM_W / 4 - 1], bin[768 + ROOM_W - 1]);
    }

    #[test]
    fn the_walkthrough_reaches_every_room() {
        let story = read_story(&home().join("story/first")).unwrap();
        let walkthrough = std::fs::read_to_string(home().join("story/first/walkthrough.txt")).unwrap();
        let states = walk::states(story, &home().join("assets"), &walkthrough).unwrap();
        assert!(states.len() >= 3, "the walkthrough shows a few states at least");
        assert!(states.iter().all(|s| s.bin.len() == BIN_SIZE && s.panel.len() == PANEL_BYTES));
        assert_eq!(states[0].line, 0);
    }

    #[test]
    fn the_rooms_have_palettes_of_their_own() {
        let story = read_story(&home().join("story/first")).unwrap();
        let walkthrough = std::fs::read_to_string(home().join("story/first/walkthrough.txt")).unwrap();
        let states = walk::states(story, &home().join("assets"), &walkthrough).unwrap();
        let palettes: std::collections::HashSet<&[u8]> = states.iter().map(|s| &s.bin[..768]).collect();
        assert!(palettes.len() > 1, "the rooms should not all share one palette");
    }
}
