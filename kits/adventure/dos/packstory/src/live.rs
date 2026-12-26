//! The live screen of the DOS player: the room data it composes on each step, and the reference composition that checks it.
//!
//! `write` takes the Amiga's packed parts (`amiga_pack::make`) and writes, for each room, `RMnn.BIN` (its size, palettes, grounds
//! and layers), `GRnn_gg.BIN` (ground `gg` of room `nn`: its width x 180 dots, chunky) and `FGnn_aa.BIN` (the figure of actor `aa`
//! in room `nn`). Dots are palette indices; 0 is a hole where a layer or a figure is see-through. Palettes are 6-bit DAC values.
//!
//! `check` reads `SCENE.BIN`: one record of 256 bytes per step, written by the player and the loader (see [`Rec`]), where the
//! loader also wrote the hash of the window it composed. It composes each record here, in the same order, and compares.
//!
//! The composition, in the window of 320 x 180 dots (`cam` is the room's x of its left edge):
//! 1. The ground is the first of the room's grounds whose object is ANY or stands in its state (`stands`); else ground 0 and
//!    palette 0. The palette of the ground is the palette of the frame.
//! 2. `cam` is the hero's x minus 160, kept between 0 and the room's width minus 320 (0 for a narrower room).
//! 3. Actors are sorted by the y of their feet (a stable sort). Layers are in the order of the room's table: sorted by key
//!    (baseline, with 0 as the lowest), stable. A layer is drawn before an actor when its key is not above the actor's y.
//! 4. An actor's frame: the clip of its number and view, else the stand of the view, else the stand facing the front, else the
//!    stand from the side, else the first clip. A walk uses the way gone; other clips the ticks. A figure facing left is mirrored.
//! 5. The hash is `h = h * 31 + dot` over the window's 57,600 dots, as a 32-bit number, row after row.
//!
//! Not yet in the composition: the animation of layers (each shows its first frame), the size of actors (all at size 1).

use adv_parts::{Machine, disk::Kind, figure::Figure, room::Room};
use std::{error::Error, path::Path};

type Res<T> = Result<T, Box<dyn Error>>;

pub const WIN_W: usize = 320;
pub const WIN_H: usize = 180;
/// The height of a room's grounds and layers.
const ROOM_H: usize = adv_parts::ROOM_HIGH;
/// The record of a step in SCENE.BIN.
pub const REC: usize = 256;
pub const HASH_AT: usize = 176;
/// The sizes the DOS player has room for (see docs/work/DOS.md).
pub const ROOM_MAX: usize = 0x18000;
pub const FIG_MAX: usize = 0x20000;
pub const GROUND_MAX: usize = 480;
const STAND: u8 = 0;
const WALK: u8 = 1;
const ANY: u8 = 255;
/// The facings, as the rules number them.
const LEFT: u8 = 2;

/// The part of the packed story of a kind, id and sub (255 in `sub` matches any sub).
fn find<'a>(parts: &'a [amiga_pack::Made], kind: Kind, id: u8, sub: u8) -> Option<&'a [u8]> {
    parts.iter().find(|p| p.kind == kind && p.id == id && (p.sub == sub || p.sub == ANY)).map(|p| p.bytes.as_slice())
}

/// The chunky dots of a picture of `words` words and `rows` rows, from its planes: a row is each plane of `words` words in turn.
/// Dot `i` of a row is bit `7 - i % 8` of byte `i / 8` of each plane.
fn decode(words: usize, rows: usize, dots: &[u8]) -> Vec<u8> {
    let row = words * 2;
    let planes = if row * rows == 0 { 0 } else { dots.len() / (row * rows) };
    let width = words * 16;
    let mut out = vec![0u8; width * rows];
    for j in 0..rows {
        for i in 0..width {
            let mut colour = 0u8;
            for p in 0..planes {
                colour |= ((dots[(j * planes + p) * row + i / 8] >> (7 - i % 8)) & 1) << p;
            }
            out[j * width + i] = colour;
        }
    }
    out
}

/// The palette as the DAC has it: 32 words 0x0RGB, each channel 4 bits, to 6 bits a channel.
fn dac(palette: &[u8]) -> Vec<u8> {
    let mut out = Vec::with_capacity(palette.len() / 2 * 3);
    for word in palette.chunks_exact(2) {
        let w = u16::from_be_bytes([word[0], word[1]]);
        for v in [(w >> 8) & 15, (w >> 4) & 15, w & 15] {
            out.push((v as u32 * 63 / 15) as u8);
        }
    }
    out
}

fn be16(b: &[u8], at: usize) -> usize {
    u16::from_be_bytes([b[at], b[at + 1]]) as usize
}

fn le16(b: &[u8], at: usize) -> usize {
    u16::from_le_bytes([b[at], b[at + 1]]) as usize
}

fn le32(b: &[u8], at: usize) -> usize {
    u32::from_le_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]]) as usize
}

/// Writes the live data of every room and figure into `out`. Returns a line for the log.
pub fn write(parts: &[amiga_pack::Made], rooms: usize, actors: usize, out: &Path) -> Res<String> {
    let mut files: Vec<(String, Vec<u8>)> = vec![];
    for nr in 0..rooms {
        let nr8 = nr as u8;
        let shared = find(parts, Kind::Room, nr8, 0).ok_or_else(|| format!("no room {nr}"))?;
        let room = Room { shared, finer: &[] };
        let width = room.width();
        if width == 0 || width > GROUND_MAX {
            return Err(format!("room {nr} is {width} dots wide: the DOS player takes 1 to {GROUND_MAX}").into());
        }
        let grounds = shared[2] as usize;
        let palettes = shared[3] as usize;
        let layers = room.layers();
        let stride = width.div_ceil(16) * 16;

        // Grounds: width x 180 dots, chunky, without the padding of the planes.
        for g in 0..grounds {
            let part = find(parts, Kind::Ground, nr8, g as u8).ok_or_else(|| format!("no ground {g} of room {nr}"))?;
            let cut = decode(stride / 16, ROOM_H, part);
            let mut picture = Vec::with_capacity(width * ROOM_H);
            for y in 0..ROOM_H {
                picture.extend_from_slice(&cut[y * stride..y * stride + width]);
            }
            files.push((format!("GR{nr:02}_{g:02}.BIN"), picture));
        }

        // Palettes: 32 colours of 3 DAC bytes each, all in one run.
        let mut palette_bytes = vec![];
        for p in 0..palettes {
            palette_bytes.extend(dac(room.palette(p as u8, Machine::A500)));
        }
        // The ground table: object, state, palette, 0 for each ground.
        let mut ground_table = vec![];
        for g in 0..grounds {
            let at = 16 + g * 4;
            ground_table.extend_from_slice(&[shared[at], shared[at + 1], shared[at + 2], 0]);
        }
        // The layers in drawing order: by key, the stable sort keeps the room's order for equal keys.
        let mut order: Vec<(i16, usize)> = (0..layers)
            .map(|l| {
                let layer = room.layer(l);
                (if layer.baseline == 0 { i16::MIN } else { layer.baseline }, l)
            })
            .collect();
        order.sort_by_key(|(key, _)| *key);
        let mut dots: Vec<u8> = vec![];
        let mut entries: Vec<u8> = vec![];
        for (key, l) in &order {
            let layer = room.layer(*l);
            let cut = room.cut(&layer, 0, Machine::A500);
            let chunky = decode(cut.words, cut.rows, cut.dots);
            entries.extend([layer.object, layer.state]);
            entries.extend(layer.x.to_le_bytes());
            entries.extend(layer.y.to_le_bytes());
            entries.extend(key.to_le_bytes());
            entries.extend(((cut.words * 16) as u16).to_le_bytes());
            entries.extend((cut.rows as u16).to_le_bytes());
            entries.extend((dots.len() as u32).to_le_bytes());
            dots.extend(chunky);
        }
        let palettes_at = 32;
        let table_at = palettes_at + palette_bytes.len();
        let entries_at = table_at + ground_table.len();
        let dots_at = entries_at + entries.len();
        let mut file = vec![];
        for n in [width, grounds, layers, palettes] {
            file.extend((n as u16).to_le_bytes());
        }
        for n in [palettes_at, table_at, dots_at, dots_at + dots.len()] {
            file.extend((n as u32).to_le_bytes());
        }
        file.resize(palettes_at, 0);
        file.extend(&palette_bytes);
        file.extend(&ground_table);
        file.extend(&entries);
        file.extend(&dots);
        if file.len() > ROOM_MAX {
            return Err(format!("room {nr} takes {} bytes: the DOS player has {ROOM_MAX}", file.len()).into());
        }
        files.push((format!("RM{nr:02}.BIN"), file));
    }

    // Figures: a file for each actor in each room where it has a figure (the hero's serves every room).
    for nr in 0..rooms {
        for a in 0..actors {
            let Some(shared) = find(parts, Kind::Figure, a as u8, nr as u8) else { continue };
            let figure = Figure { shared, finer: &[] };
            let clips = figure.clips();
            let (w, h) = figure.size();
            let frames = be16(shared, 2);
            let orders = &shared[be16(shared, 6)..be16(shared, 8)];
            let dots_at = 16 + clips * 8 + orders.len() + frames * 12;
            let mut file = vec![];
            for n in [clips, w, h, orders.len(), frames] {
                file.extend((n as u16).to_le_bytes());
            }
            file.extend([0u8; 2]);
            file.extend((dots_at as u32).to_le_bytes());
            for c in 0..clips {
                let clip = figure.clip(c);
                file.extend([clip.clip, clip.view, clip.count, clip.again]);
                file.extend(clip.first.to_le_bytes());
                file.extend(clip.rate.to_le_bytes());
            }
            file.extend(orders);
            let mut table = vec![];
            let mut dots: Vec<u8> = vec![];
            for f in 0..frames {
                let (cut, left, top) = figure.frame(f, Machine::A500);
                let chunky = decode(cut.words, cut.rows, cut.dots);
                table.extend((left as i16).to_le_bytes());
                table.extend((top as i16).to_le_bytes());
                table.extend(((cut.words * 16) as u16).to_le_bytes());
                table.extend((cut.rows as u16).to_le_bytes());
                table.extend((dots.len() as u32).to_le_bytes());
                dots.extend(chunky);
            }
            file.extend(table);
            file.extend(dots);
            if file.len() > FIG_MAX {
                return Err(format!("figure {a} in room {nr} takes {} bytes: the DOS player has {FIG_MAX}", file.len()).into());
            }
            files.push((format!("FG{nr:02}_{a:02}.BIN"), file));
        }
    }

    let mut bytes = 0;
    for (name, data) in &files {
        std::fs::write(out.join(name), data)?;
        bytes += data.len();
    }
    Ok(format!("{} live files, {bytes} bytes, {rooms} rooms, {actors} actors", files.len()))
}

/// Composes each record of SCENE.BIN in `folder` with the shared composition (dos/shared/live_core.rs), and compares the hashes
/// and palettes with the ones the DOS player wrote.
pub fn check(folder: &Path) -> Res<String> {
    use crate::live_core::{Rec, Room as LiveRoom, compose, hash};
    let scene = std::fs::read(folder.join("SCENE.BIN"))?;
    if scene.is_empty() || scene.len() % REC != 0 {
        return Err(format!("SCENE.BIN is {} bytes: not a whole number of {REC}-byte records", scene.len()).into());
    }
    let mut bad = vec![];
    let count = scene.len() / REC;
    for (n, chunk) in scene.chunks_exact(REC).enumerate() {
        let rec = Rec::read(chunk);
        let room_file = std::fs::read(folder.join(format!("RM{:02}.BIN", rec.room)))?;
        let room = LiveRoom { d: &room_file };
        let (ground_nr, palette) = room.ground_of(&rec.states);
        let ground = std::fs::read(folder.join(format!("GR{:02}_{:02}.BIN", rec.room, ground_nr)))?;
        let mut figs_data: Vec<(u8, Vec<u8>)> = vec![];
        for a in rec.actors[..rec.n_actors].iter() {
            if let Ok(d) = std::fs::read(folder.join(format!("FG{:02}_{:02}.BIN", rec.room, a.id))) {
                figs_data.push((a.id, d));
            }
        }
        let figs: Vec<(u8, &[u8])> = figs_data.iter().map(|(id, d)| (*id, d.as_slice())).collect();
        let mut window = vec![0u8; WIN_W * WIN_H];
        compose(&room, &ground, &figs, &rec, &mut window);
        let h = hash(&window);
        if h != rec.hash || palette != rec.palette {
            bad.push(format!(
                "record {n} (room {}): the DOS window hashes to {:#010x} with palette {}, the reference to {h:#010x} with palette {palette}",
                rec.room, rec.hash, rec.palette
            ));
        }
    }
    if bad.is_empty() { Ok(format!("{count} records, all composed as the reference does")) } else { Err(bad.join("\n").into()) }
}
