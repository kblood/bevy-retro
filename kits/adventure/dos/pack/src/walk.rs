//! The states of the rooms, as the walkthrough reaches them. The walkthrough is played with the rules of the PC, as the Amiga packer
//! plays it: before each step the game is let to settle, the step is done, the game settles again, and then the room the hero is in
//! is drawn, unless that picture of that room is drawn already.

use crate::palette::{KEY_INDEX, index_of, pack, palette_for};
use crate::{ROOM_HIGH, ROOM_W, Res, WIDE};
use adv_contract::{Facing, Input, Layer, Room, Scene, Spot, Story};
use adv_core::{Game, walk::Floor};
use adv_script::{Step, parse_steps};
use adv_view::{
    art::Art,
    flat::{self, Eye},
    pixels::{Ink, Pic, ink},
};
use std::{path::Path, sync::Arc};

/// Longest rest between two steps, in ticks: a cutscene, or a walk through a wide room. As in the Amiga packer.
const REST: u32 = 6000;
/// Seconds of one tick.
const TICK: f32 = 0.02;

/// One state of a room: its name, the line of the walkthrough where it was first seen, the packed room (`ROOM.BIN`, see `pack`) and
/// its panel (`PANEL.BIN`).
pub struct State {
    pub room: String,
    pub line: usize,
    pub bin: Vec<u8>,
    pub panel: Vec<u8>,
}

/// The states in the order the walkthrough reaches them; the first is the room the story begins in. Every room of the story must be
/// reached, or the walkthrough does not show the whole story.
pub fn states(story: Story, assets: &Path, walkthrough: &str) -> Res<Vec<State>> {
    Ok(walk(story, assets, walkthrough)?.0)
}

/// The states and, one for each step of the walkthrough (each input), the frame the game shows after it (see `frame`).
pub fn walk(story: Story, assets: &Path, walkthrough: &str) -> Res<(Vec<State>, Vec<Vec<u8>>)> {
    let story = Arc::new(story);
    let mut game = Game::new(story.clone(), 1);
    let mut art = Art::new(assets);
    let mut out = vec![];
    let mut frames = vec![];
    record(&mut out, &story, &game, &mut art, 0)?;
    for (nr, text) in walkthrough.lines().enumerate() {
        let line = nr + 1;
        let parsed = parse_steps(text).map_err(|f| format!("line {line}: {f:?}"))?;
        let Some((_, step)) = parsed.into_iter().next() else { continue };
        settle(&mut game, &mut |_: &Game| {});
        let input = match step {
            Step::Act { verb, target, with } => Some(Input::Act { verb, target, with }),
            Step::Choose(text) => {
                let all = game.scene().choices;
                let at =
                    all.iter().position(|c| c.text.starts_with(&text)).ok_or(format!("line {line}: no choice begins with `{text}`"))?;
                Some(Input::Choose(at))
            }
            Step::Go(at) => Some(Input::Go(at)),
            Step::Expect(e) if !game.holds(&e) => return Err(format!("line {line}: `{}` does not hold on the PC", text.trim()).into()),
            Step::Expect(_) | Step::Shot(_) => None,
            Step::Wait(seconds) => {
                let mut left = seconds;
                while left > 0.0 {
                    game.tick(TICK);
                    left -= TICK;
                }
                None
            }
            Step::Next => Some(Input::NextLine),
            Step::Skip => Some(Input::SkipScene),
            Step::Settings | Step::Set { .. } => return Err(format!("line {line}: the packer plays no settings").into()),
        };
        let stepped = input.is_some();
        if let Some(input) = input
            && !game.try_input(input)
        {
            return Err(format!("line {line}: `{}` can not be done now", text.trim()).into());
        }
        // While the game speaks, the picture with the sentence in the panel is recorded too: the picture after the speech has no sentence.
        let mut failed = None;
        settle(&mut game, &mut |g: &Game| {
            if let Err(e) = record(&mut out, &story, g, &mut art, line) {
                if failed.is_none() {
                    failed = Some(e);
                }
            }
        });
        if let Some(e) = failed {
            return Err(e);
        }
        record(&mut out, &story, &game, &mut art, line)?;
        if stepped {
            frames.push(frame(&story, &mut art, &game)?);
        }
    }
    for name in story.rooms.keys() {
        if !out.iter().any(|s| s.room == name.to_string()) {
            return Err(format!("the walkthrough never reaches room `{name}`").into());
        }
    }
    Ok((out, frames))
}

/// The screen after a step, for the DOS player's VGA Mode X (320 x 240, see `crate::frame_planar`): the room, then the panel under it,
/// with one palette, as the PC draws them.
fn frame(story: &Story, art: &mut Art, game: &Game) -> Res<Vec<u8>> {
    let scene = game.scene();
    let room = story.rooms.get(&scene.room).ok_or_else(|| format!("no room `{}`", scene.room))?;
    let mut picture = Pic::new(WIDE as i32, ROOM_HIGH as i32);
    let eye = Eye { x: flat::wanted_x(room, &scene), clock: 0.0, zoom: 1 };
    flat::draw(&mut picture, story, &scene, art, eye);
    let panel = crate::panel::draw(story, &scene);
    let (bin, panel) = pack(&picture, &panel);
    crate::frame_planar(&bin, &panel)
}

/// Lets the game run until it stands still, or for `REST` ticks.
/// `on_speech` is called at the first tick each time a sentence is up.
fn settle(game: &mut Game, on_speech: &mut dyn FnMut(&Game)) {
    let mut left = REST;
    let mut talking = false;
    while game.busy() && left > 0 {
        game.tick(TICK);
        left -= 1;
        let now = !game.scene().saying.is_empty();
        if now && !talking {
            on_speech(game);
        }
        talking = now;
    }
}

/// Draws the room the hero is in and its panel, as the PC draws them, and keeps them unless the same pair of the same room is kept
/// already.
fn record(out: &mut Vec<State>, story: &Story, game: &Game, art: &mut Art, line: usize) -> Res<()> {
    let scene = game.scene();
    let room = story.rooms.get(&scene.room).ok_or_else(|| format!("line {line}: no room `{}`", scene.room))?;
    let mut picture = Pic::new(WIDE as i32, ROOM_HIGH as i32);
    let eye = Eye { x: flat::wanted_x(room, &scene), clock: 0.0, zoom: 1 };
    flat::draw(&mut picture, story, &scene, art, eye);
    let frame = crate::panel::draw(story, &scene);
    let name = scene.room.to_string();
    let (bin, panel) = pack(&picture, &frame);
    if !out.iter().any(|s| s.room == name && s.bin == bin && s.panel == panel) {
        out.push(State { room: name, line, bin, panel });
    }
    Ok(())
}

/// The hero's cell in a sprite: 64 dots across and 96 down, its feet at (32, 84) in it. The hero is drawn with its feet at
/// (100, 100) and reaches two dots below them, so the cell must reach down past the feet as well as up over the head.
pub const CELL_W: usize = 64;
pub const CELL_H: usize = 96;
const FOOT: (i32, i32) = (32, 84);
/// Poses for each facing: the stand, then eight of the walk.
pub const POSES: usize = 9;
/// The colour `flat::draw_more` starts every picture with: where the hero is not, the cell has the key.
const BACK: Ink = ink(0x05050c);

/// What the DOS player needs of a room and its hero: the room without the hero, its panel, the hero's cells (facing right, then
/// left; each the stand and then the walk; index `facing * POSES + pose`; key where no hero), and the walk area with the hero's start:
/// `[x0, y0, x1, y1, hero x, hero y, the room's width]`. The room is `ROOM_W` dots wide at most, and the floor, the corners and the
/// layers are in its dots: the DOS player's camera moves over the room with the hero.
pub struct Parts {
    pub room: Pic,
    pub panel: Pic,
    pub cells: Vec<u8>,
    pub area: [u16; 7],
    /// The floor: one bit a dot (see `mask_at`), where the hero may stand: inside a walk polygon, not inside a hole.
    pub floor: Vec<u8>,
    /// The corners of the floor at which a way can turn, in dots, and which pairs see each other (`see[i * n + j]`, 1 or 0).
    pub corners: Vec<(u16, u16)>,
    pub see: Vec<u8>,
    /// The layers that can be in front of the hero: their baseline, rounded up, and their dots (one bit each, as the floor).
    /// The hero's feet above the baseline put the hero behind the layer.
    pub layers: Vec<(u16, Vec<u8>)>,
}

/// Bits of a mask over the room: one bit a dot, `ROOM_W` dots a row, the first bit the first dot.
pub const MASK_BYTES: usize = ROOM_W * ROOM_HIGH / 8;
/// The most corners of the floor, and layers in front of the hero, that the DOS player holds (its layers' masks fill its block).
pub const CORNERS_MAX: usize = 24;
pub const LAYERS_MAX: usize = 5;

/// Whether the mask has the dot (x, y) of the room. Outside the room: no.
pub fn mask_at(mask: &[u8], x: i32, y: i32) -> bool {
    if x < 0 || y < 0 || x >= ROOM_W as i32 || y >= ROOM_HIGH as i32 {
        return false;
    }
    let i = y as usize * ROOM_W + x as usize;
    mask[i / 8] & (0x80 >> (i % 8)) != 0
}

fn set_mask(mask: &mut [u8], x: i32, y: i32) {
    let i = y as usize * ROOM_W + x as usize;
    mask[i / 8] |= 0x80 >> (i % 8);
}

/// Whether the point is inside the polygon, by the even-odd rule.
fn inside(poly: &[Spot], x: f32, y: f32) -> bool {
    let n = poly.len();
    let mut inside = false;
    for i in 0..n {
        let (a, b) = (poly[i], poly[(i + 1) % n]);
        if (a.y > y) != (b.y > y) && x < a.x + (y - a.y) / (b.y - a.y) * (b.x - a.x) {
            inside = !inside;
        }
    }
    inside
}

/// Whether the point is within `reach` dots of an edge of the polygon.
fn near_edge(poly: &[Spot], x: f32, y: f32, reach: f32) -> bool {
    let n = poly.len();
    (0..n).any(|i| {
        let (a, b) = (poly[i], poly[(i + 1) % n]);
        let (dx, dy) = (b.x - a.x, b.y - a.y);
        let d2 = dx * dx + dy * dy;
        let t = if d2 == 0.0 { 0.0 } else { (((x - a.x) * dx + (y - a.y) * dy) / d2).clamp(0.0, 1.0) };
        let (px, py) = (a.x + dx * t - x, a.y + dy * t - y);
        px * px + py * py <= reach * reach
    })
}

/// Whether the floor of the room has the point (x, y): inside a walk polygon or on its edge, and not inside a hole. A hole's own
/// edge is floor, so that one can walk along it, as `adv-core` does.
pub fn on_floor(room: &Room, x: f32, y: f32) -> bool {
    let walk = room.walk.iter().filter(|p| p.len() > 2).any(|p| inside(p, x, y) || near_edge(p, x, y, 0.5));
    walk && !room.holes.iter().filter(|h| h.len() > 2).any(|h| inside(h, x, y) && !near_edge(h, x, y, 0.5))
}

/// The floor of the room as a mask: every dot that `on_floor` says is floor.
pub fn floor_mask(room: &Room) -> Vec<u8> {
    let mut mask = vec![0u8; MASK_BYTES];
    for y in 0..ROOM_HIGH as i32 {
        for x in 0..ROOM_W as i32 {
            if on_floor(room, x as f32, y as f32) {
                set_mask(&mut mask, x, y);
            }
        }
    }
    mask
}

/// The way from `a` to `b` as the DOS player walks it, dot by dot: along the longer side one dot a step, and the shorter side
/// at `shorter * k / longer` (rounded towards zero). Whether every dot of it is floor. This is the player's own test (`seg_ok`
/// in walk.asm): the see table and the way the hero takes are the same dots.
pub fn line_on_floor(floor: &[u8], a: (i32, i32), b: (i32, i32)) -> bool {
    let (dx, dy) = (b.0 - a.0, b.1 - a.1);
    let major = dx.abs().max(dy.abs());
    if major == 0 {
        return mask_at(floor, a.0, a.1);
    }
    let xmaj = dx.abs() >= dy.abs();
    let (along, across) = if xmaj { (dx, dy) } else { (dy, dx) };
    let sgn = if along < 0 { -1 } else { 1 };
    (0..=major).all(|k| {
        let minor = across * k / major;
        let (x, y) = if xmaj { (a.0 + sgn * k, a.1 + minor) } else { (a.0 + minor, a.1 + sgn * k) };
        mask_at(floor, x, y)
    })
}

/// The corners of the floor at which a shortest way can turn, as `adv-core` finds them (its `Floor::corners`), in dots (those on
/// the floor); and which pairs of them see each other on the floor (`see[i * n + j]`, 1 or 0, from corner i to corner j).
pub fn corners_of(room: &Room, floor: &[u8]) -> Res<(Vec<(u16, u16)>, Vec<u8>)> {
    let adv = Floor::new(&room.walk, &room.holes);
    let mut corners: Vec<(u16, u16)> = vec![];
    for c in adv.corners() {
        let (x, y) = (c.x.round() as i32, c.y.round() as i32);
        if mask_at(floor, x, y) && !corners.contains(&(x as u16, y as u16)) {
            corners.push((x as u16, y as u16));
        }
    }
    if corners.len() > CORNERS_MAX {
        return Err(format!("{} corners in the floor, the player holds {CORNERS_MAX}", corners.len()).into());
    }
    let n = corners.len();
    let at = |c: (u16, u16)| (c.0 as i32, c.1 as i32);
    let mut see = vec![0u8; n * n];
    for i in 0..n {
        for j in 0..n {
            if i != j {
                see[i * n + j] = u8::from(line_on_floor(floor, at(corners[i]), at(corners[j])));
            }
        }
    }
    Ok((corners, see))
}

/// The layers of the room that are shown and have a baseline, with their dots: the ones that can stand in front of the hero.
pub fn layers_in_front(story: &Story, art: &mut Art, scene: &Scene, room: &Room) -> Res<Vec<(u16, Vec<u8>)>> {
    let look: &str = if room.look.is_empty() { &scene.room } else { &room.look };
    let backdrop = art.backdrop(look);
    let mut alone = scene.clone();
    alone.actors.clear();
    let mut out = vec![];
    for (layer, _) in &backdrop.layers {
        let Some(baseline) = layer.baseline else { continue };
        if flat::layer_shows(layer, room, scene) != Some(true) {
            continue;
        }
        let (file, at) = (layer.file.clone(), layer.at);
        // The whole room with this one layer alone, on the back colour: the dots that differ from it are the layer's. The room is
        // drawn from its left edge, as the DOS player keeps it.
        let mut pic = Pic::new(ROOM_W as i32, ROOM_HIGH as i32);
        flat::draw_more(&mut pic, story, &alone, art, Eye { x: 0.0, clock: 0.0, zoom: 1 }, 0.0, &|l: &Layer| l.file == file && l.at == at);
        let mut mask = vec![0u8; MASK_BYTES];
        for y in 0..ROOM_HIGH as i32 {
            for x in 0..ROOM_W as i32 {
                if pic.at(x, y) != BACK {
                    set_mask(&mut mask, x, y);
                }
            }
        }
        out.push((baseline.ceil() as u16, mask));
    }
    if out.len() > LAYERS_MAX {
        return Err(format!("{} layers in front of the hero, the player holds {LAYERS_MAX}", out.len()).into());
    }
    Ok(out)
}

/// The parts of a room with its hero: the story's first room by default, or the room and the place the hero stands in it (given
/// by `place`, which must be on that room's floor, else this fails).
pub fn parts(story: Story, assets: &Path, place: Option<(&str, Spot)>) -> Res<Parts> {
    let story = Arc::new(story);
    let game = Game::new(story.clone(), 1);
    let mut art = Art::new(assets);
    let mut scene = game.scene();
    if let Some((name, at)) = place {
        scene.room = name.into();
        let hero_id = scene.hero.clone();
        scene.actors.retain(|a| a.id == hero_id);
        for actor in &mut scene.actors {
            actor.at = at;
        }
    }
    let room = story.rooms.get(&scene.room).ok_or_else(|| format!("no room `{}`", scene.room))?;
    let hero =
        scene.actors.iter().find(|a| a.id == scene.hero).cloned().ok_or_else(|| format!("the hero `{}` is not in the room", scene.hero))?;

    let mut without = scene.clone();
    without.actors.retain(|a| a.id != scene.hero);
    // The whole room from its left edge: the DOS player's camera moves over it with the hero.
    let mut room_pic = Pic::new(ROOM_W as i32, ROOM_HIGH as i32);
    flat::draw(&mut room_pic, &story, &without, &mut art, Eye { x: 0.0, clock: 0.0, zoom: 1 });
    let panel = crate::panel::draw(&story, &scene);
    let palette = palette_for(&room_pic, &panel);

    // The hero alone, on the picture's back colour, with its feet at (100, 100): the cell is cut out round that.
    let pace = art.figure(&story, &hero.id).sheet.pace;
    let mut cells = Vec::with_capacity(2 * POSES * CELL_W * CELL_H);
    for facing in [Facing::Right, Facing::Left] {
        for pose in 0..POSES {
            let mut actor = hero.clone();
            actor.at = Spot { x: 100.0, y: 100.0 };
            actor.facing = facing;
            let t = (pose.max(1) - 1) as f32 * 0.1;
            if pose == 0 {
                actor.clip = "stand".into();
                actor.clip_time = 0.0;
                actor.stride = 0.0;
            } else {
                actor.clip = "walk".into();
                actor.clip_time = t;
                actor.stride = t * pace;
            }
            let mut alone = scene.clone();
            alone.actors = vec![actor];
            let mut pic = Pic::new(WIDE as i32, ROOM_HIGH as i32);
            flat::draw_more(&mut pic, &story, &alone, &mut art, Eye { x: 0.0, clock: 0.0, zoom: 1 }, 0.0, &|_: &Layer| false);
            cells.extend(cell_of(&pic, &palette)?);
        }
    }

    let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
    for p in room.walk.iter().flatten() {
        x0 = x0.min(p.x);
        y0 = y0.min(p.y);
        x1 = x1.max(p.x);
        y1 = y1.max(p.y);
    }
    if x0 > x1 {
        return Err(format!("the room `{}` has no walk area", scene.room).into());
    }
    if room.width > ROOM_W as f32 || room.width < WIDE as f32 || room.width as usize % 4 != 0 {
        return Err(
            format!("the room `{}` is {} dots wide: the player takes {WIDE} to {ROOM_W}, a multiple of 4", scene.room, room.width).into()
        );
    }
    if !on_floor(room, hero.at.x, hero.at.y) {
        return Err(format!("the hero starts at ({}, {}), off the floor of `{}`", hero.at.x, hero.at.y, scene.room).into());
    }
    let area = [x0 as u16, y0 as u16, x1 as u16, y1 as u16, hero.at.x.round() as u16, hero.at.y.round() as u16, room.width as u16];
    let floor = floor_mask(room);
    let (corners, see) = corners_of(room, &floor)?;
    let layers = layers_in_front(&story, &mut art, &scene, room)?;
    Ok(Parts { room: room_pic, panel, cells, area, floor, corners, see, layers })
}

/// One cell cut from a picture of the hero alone: its dots as indices of the palette, the key where the picture has the back colour.
/// Nothing of the hero may be outside the cell.
fn cell_of(pic: &Pic, palette: &[[u8; 3]]) -> Res<Vec<u8>> {
    let (x0, y0) = (100 - FOOT.0, 100 - FOOT.1);
    for y in 0..pic.h {
        for x in 0..pic.w {
            let inside = x >= x0 && x < x0 + CELL_W as i32 && y >= y0 && y < y0 + CELL_H as i32;
            if !inside && pic.at(x, y) != BACK {
                return Err(format!("the hero is larger than its cell (dot {x}, {y})").into());
            }
        }
    }
    let mut out = Vec::with_capacity(CELL_W * CELL_H);
    for cy in 0..CELL_H as i32 {
        for cx in 0..CELL_W as i32 {
            let px = pic.at(x0 + cx, y0 + cy);
            out.push(if px == BACK { KEY_INDEX } else { index_of(palette, [px[0], px[1], px[2]]) });
        }
    }
    Ok(out)
}
