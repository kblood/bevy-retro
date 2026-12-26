//! The live screen's composition and its formats, shared by the DOS player (32-bit, `no_std`) and the packer's check
//! (`dos/packstory`, std). It uses only `core`, so both crates include this file with `#[path]`.
//!
//! The files (written by `dos/packstory/src/live.rs`; all numbers little-endian):
//! - RMnn.BIN: 0..2 width, 2..4 grounds, 4..6 layers, 6..8 palettes; 8..12 where the palettes begin (32), 12..16 where the grounds
//!   begin (the table), 16..20 where the dots begin. Palettes: 96 bytes each (32 colours of 6-bit DAC values). Grounds: object,
//!   state, palette, 0. Layers: 20 bytes each: object, state, x i16, y i16, key i16 (0 becomes -32768), width u16, rows u16, the
//!   offset of its dots from the dots' start u32, frames u16, ticks of each frame u16; the frames lie one behind the other. Dots: chunky palette indices, colour 0 a hole.
//! - GRnn_gg.BIN: the ground, width x 180 chunky dots (no holes).
//! - FGnn_aa.BIN: 0..2 clips, 2..4 width, 4..6 height, 6..8 length of the orders, 8..10 frames, 12..16 where the dots begin.
//!   Then the clips (8 bytes: clip, view, count, again, first u16, rate u16), the orders (a byte each), the frames (12 bytes:
//!   left i16, top i16, width u16, rows u16, the offset of its dots u32), the dots (chunky, colour 0 a hole).
//!
//! The record of a step (256 bytes): 0 room, 1 hero, 2 actors (up to 4), 3 items (up to 32), 4 palette of the frame,
//! 8..72 the states, 72..104 the items, 104..168 the actors (16 bytes: id, facing, clip, 0, x i16, y i16, size u16 (256 is size 1), ticks u16,
//! stride u32), HASH_AT the hash of the window.
//!
//! The composition, in a window of 320 x 180 dots; `cam` is the room's x of its left edge:
//! 1. The ground is the first of the room's grounds whose object is ANY or stands in its state; else ground 0, palette 0.
//! 2. `cam` is the hero's x minus 160, kept between 0 and the room's width minus 320 (0 for a narrower room). Live play gives its own,
//!    which follows the hero slowly.
//! 3. Actors are sorted by the y of their feet (a stable sort). Layers are in the room's order (sorted by key). A layer is drawn
//!    before an actor when its key is not above the actor's y.
//! 4. An actor's frame: the clip of its number and view, else the stand of the view, else the front stand, else the side stand,
//!    else the first clip. A walk uses the way gone (`stride`), other clips the ticks. A figure facing left is mirrored. It is as
//!    small as its size says.
//! 5. The hash is h = h * 31 + dot over the window, as a 32-bit number.
//! The planes: a Mode X frame of 77,568 bytes: the palette (768 bytes), then four planes of 19,200 bytes (80 bytes a row, 240 rows).

pub const WIN_W: usize = 320;
pub const WIN_H: usize = 180;
pub const ANY: u8 = 255;
pub const STAND: u8 = 0;
pub const WALK: u8 = 1;
pub const LEFT: u8 = 2;
pub const REC: usize = 256;
pub const HASH_AT: usize = 176;
pub const PLANE_BYTES: usize = 19200;
pub const FRAME_BYTES: usize = 768 + 4 * PLANE_BYTES;

fn le16(b: &[u8], at: usize) -> usize {
    (b[at] as usize) | ((b[at + 1] as usize) << 8)
}

fn le32(b: &[u8], at: usize) -> usize {
    le16(b, at) | (le16(b, at + 2) << 16)
}

fn s16(b: &[u8], at: usize) -> i32 {
    le16(b, at) as u16 as i16 as i32
}

/// Whether an object stands in a state: an object of ANY always does; a hidden object (state 255) stands in none.
pub fn stands(states: &[u8; 64], object: u8, state: u8) -> bool {
    if object == ANY {
        return true;
    }
    match states.get(object as usize) {
        Some(&now) => now != ANY && (state == ANY || state == now),
        None => false,
    }
}

/// The hash of a window: h = h * 31 + dot, in 32 bits.
pub fn hash(window: &[u8]) -> u32 {
    let mut h: u32 = 0;
    for &b in window {
        h = h.wrapping_mul(31).wrapping_add(b as u32);
    }
    h
}

/// A layer of a room, as the file has it.
#[derive(Clone, Copy)]
pub struct Lay {
    pub object: u8,
    pub state: u8,
    pub x: i32,
    pub y: i32,
    pub key: i32,
    pub w: usize,
    pub h: usize,
    /// Where the dots of its first frame begin in the room's file.
    pub at: usize,
    pub frames: u32,
    /// How long each frame is seen.
    pub ticks: u32,
}

impl Lay {
    /// The frame that is seen at this time.
    pub fn frame(&self, clock: u32) -> u32 {
        if self.frames > 1 { clock / self.ticks.max(1) % self.frames } else { 0 }
    }
}

/// A room's file.
pub struct Room<'a> {
    pub d: &'a [u8],
}

impl<'a> Room<'a> {
    pub fn width(&self) -> usize {
        le16(self.d, 0)
    }

    pub fn grounds(&self) -> usize {
        le16(self.d, 2)
    }

    pub fn layers(&self) -> usize {
        le16(self.d, 4)
    }

    /// The ground to show in these states, and its palette (the first whose object stands; else ground 0, palette 0).
    pub fn ground_of(&self, states: &[u8; 64]) -> (usize, u8) {
        let table = le32(self.d, 12);
        for g in 0..self.grounds() {
            let at = table + g * 4;
            if self.d[at] == ANY || stands(states, self.d[at], self.d[at + 1]) {
                return (g, self.d[at + 2]);
            }
        }
        (0, 0)
    }

    /// The 96 bytes of a palette, as the DAC has them.
    pub fn palette(&self, p: u8) -> &'a [u8] {
        let at = le32(self.d, 8) + p as usize * 96;
        &self.d[at..at + 96]
    }

    pub fn layer(&self, l: usize) -> Lay {
        let at = le32(self.d, 12) + self.grounds() * 4 + l * 20;
        let d = self.d;
        Lay {
            object: d[at],
            state: d[at + 1],
            x: s16(d, at + 2),
            y: s16(d, at + 4),
            key: s16(d, at + 6),
            w: le16(d, at + 8),
            h: le16(d, at + 10),
            at: le32(d, 16) + le32(d, at + 12),
            frames: le16(d, at + 16) as u32,
            ticks: le16(d, at + 18) as u32,
        }
    }
}

/// A figure's file.
pub struct Figure<'a> {
    pub d: &'a [u8],
}

/// One picture of a figure: its first dot from the feet, its size, and where its dots begin.
#[derive(Clone, Copy)]
pub struct Cut {
    pub left: i32,
    pub top: i32,
    pub w: usize,
    pub h: usize,
    pub dots: usize,
}

impl<'a> Figure<'a> {
    pub fn high(&self) -> i32 {
        le16(self.d, 4) as i32
    }

    pub fn clips(&self) -> usize {
        le16(self.d, 0)
    }

    /// (clip, view, count, again, first, rate) of clip `c`.
    fn clip(&self, c: usize) -> (u8, u8, u8, u8, usize, u32) {
        let at = 16 + c * 8;
        let d = self.d;
        (d[at], d[at + 1], d[at + 2], d[at + 3], le16(d, at + 4), le16(d, at + 6) as u32)
    }

    fn find(&self, clip: u8, view: u8) -> Option<(u8, u8, u8, u8, usize, u32)> {
        (0..self.clips()).map(|c| self.clip(c)).find(|c| c.0 == clip && c.1 == view)
    }

    /// The picture of an actor now, facing 0 front, 1 back, 2 left, 3 right.
    pub fn cut(&self, a: &Act) -> Option<Cut> {
        let clips = self.clips();
        if clips == 0 {
            return None;
        }
        let view = if a.facing < 2 { a.facing } else { 2 };
        let chosen = self
            .find(a.clip, view)
            .or_else(|| self.find(STAND, view))
            .or_else(|| self.find(STAND, 0))
            .or_else(|| self.find(STAND, 2))
            .unwrap_or_else(|| self.clip(0));
        let (cl, _, count, again, first, rate) = chosen;
        let walk = cl == WALK;
        let since = if walk { a.stride } else { a.ticks as u32 };
        let step = if walk { (since >> 4).wrapping_mul(rate) >> 20 } else { since.wrapping_mul(rate) >> 16 };
        let count = (count as u32).max(1);
        let step = (if again != 0 { step % count } else { step.min(count - 1) }) as usize;
        let d = self.d;
        let orders_at = 16 + clips * 8;
        let table = orders_at + le16(d, 6);
        let at = table + d[orders_at + first + step] as usize * 12;
        Some(Cut { left: s16(d, at), top: s16(d, at + 2), w: le16(d, at + 4), h: le16(d, at + 6), dots: le32(d, 12) + le32(d, at + 8) })
    }

    /// Draws the actor with its feet at (x, y) in the window.
    pub fn draw(&self, window: &mut [u8], x: i32, y: i32, a: &Act) {
        let Some(cut) = self.cut(a) else { return };
        let size = a.size as i32;
        let (w, h) = (small(cut.w as i32, a.size), small(cut.h as i32, a.size));
        let (left, top) = (small(cut.left, a.size), small(cut.top, a.size));
        for j in 0..h {
            let py = y + top + j;
            if !(0..WIN_H as i32).contains(&py) {
                continue;
            }
            let row = &mut window[py as usize * WIN_W..][..WIN_W];
            let from = if size == 256 { j } else { (j * 256 + 128) / size } as usize;
            let dots = &self.d[cut.dots + from.min(cut.h - 1) * cut.w..][..cut.w];
            for i in 0..w {
                let from = if size == 256 { i } else { (i * 256 + 128) / size } as usize;
                let colour = dots[from.min(cut.w - 1)];
                let px = if a.facing == LEFT { x - left - i - 1 } else { x + left + i };
                if colour != 0 && (0..WIN_W as i32).contains(&px) {
                    row[px as usize] = colour;
                }
            }
        }
    }
}

/// A length at the size of an actor.
pub fn small(n: i32, size: u16) -> i32 {
    (n * size as i32) >> 8
}

/// An actor of a record.
#[derive(Clone, Copy)]
pub struct Act {
    pub id: u8,
    pub facing: u8,
    pub clip: u8,
    pub x: i16,
    pub y: i16,
    /// 256 is size 1.
    pub size: u16,
    pub ticks: u16,
    pub stride: u32,
}

/// One step's record.
#[derive(Clone, Copy)]
pub struct Rec {
    pub room: u8,
    pub hero: u8,
    pub palette: u8,
    pub states: [u8; 64],
    pub items: [u8; 32],
    pub n_items: usize,
    pub actors: [Act; 4],
    pub n_actors: usize,
    pub hash: u32,
}

impl Rec {
    pub const EMPTY_ACT: Act = Act { id: 0, facing: 0, clip: 0, x: 0, y: 0, size: 256, ticks: 0, stride: 0 };

    pub fn new() -> Rec {
        Rec {
            room: 0,
            hero: 0,
            palette: 0,
            states: [0; 64],
            items: [0; 32],
            n_items: 0,
            actors: [Self::EMPTY_ACT; 4],
            n_actors: 0,
            hash: 0,
        }
    }

    pub fn read(b: &[u8]) -> Rec {
        let mut r = Rec::new();
        r.room = b[0];
        r.hero = b[1];
        r.n_actors = (b[2] as usize).min(4);
        r.n_items = (b[3] as usize).min(32);
        r.palette = b[4];
        r.states.copy_from_slice(&b[8..72]);
        r.items.copy_from_slice(&b[72..104]);
        for i in 0..r.n_actors {
            let a = &b[104 + i * 16..];
            r.actors[i] = Act {
                id: a[0],
                facing: a[1],
                clip: a[2],
                x: s16(a, 4) as i16,
                y: s16(a, 6) as i16,
                size: le16(a, 8) as u16,
                ticks: le16(a, 10) as u16,
                stride: le32(a, 12) as u32,
            };
        }
        r.hash = le32(b, HASH_AT) as u32;
        r
    }

    pub fn write(&self, b: &mut [u8]) {
        for v in b[..REC].iter_mut() {
            *v = 0;
        }
        b[0] = self.room;
        b[1] = self.hero;
        b[2] = self.n_actors as u8;
        b[3] = self.n_items as u8;
        b[4] = self.palette;
        b[8..72].copy_from_slice(&self.states);
        b[72..104].copy_from_slice(&self.items);
        for i in 0..self.n_actors {
            let a = self.actors[i];
            let at = 104 + i * 16;
            b[at] = a.id;
            b[at + 1] = a.facing;
            b[at + 2] = a.clip;
            b[at + 4..at + 6].copy_from_slice(&a.x.to_le_bytes());
            b[at + 6..at + 8].copy_from_slice(&a.y.to_le_bytes());
            b[at + 8..at + 10].copy_from_slice(&a.size.to_le_bytes());
            b[at + 10..at + 12].copy_from_slice(&a.ticks.to_le_bytes());
            b[at + 12..at + 16].copy_from_slice(&a.stride.to_le_bytes());
        }
        b[HASH_AT..HASH_AT + 4].copy_from_slice(&self.hash.to_le_bytes());
    }
}

/// Composes the window of a record. `ground` is the ground chosen by `Room::ground_of`; `figs` holds (actor id, figure file)
/// for the actors that have one (an actor without one is not drawn). The window is 320 x 180 chunky dots. `cam`: None is the
/// middle of the hero, see above; `clock`: the ticks that moving layers go by, 0 for a record.
pub fn compose(room: &Room, ground: &[u8], figs: &[(u8, &[u8])], rec: &Rec, cam: Option<i32>, clock: u32, window: &mut [u8]) {
    let width = room.width();
    let mut hero_x = (width / 2) as i32;
    for i in 0..rec.n_actors {
        if rec.actors[i].id == rec.hero {
            hero_x = rec.actors[i].x as i32;
        }
    }
    let max_cam = (if width > WIN_W { width - WIN_W } else { 0 }) as i32;
    let cam = cam.unwrap_or(hero_x - 160).clamp(0, max_cam);
    let seen = width.min(WIN_W);
    for y in 0..WIN_H {
        let row = &mut window[y * WIN_W..][..WIN_W];
        row[..seen].copy_from_slice(&ground[y * width + cam as usize..][..seen]);
        row[seen..].fill(0);
    }
    // The actors, sorted by the y of their feet (insertion sort: stable).
    let mut order = [0usize; 4];
    for i in 0..rec.n_actors {
        order[i] = i;
        let mut j = i;
        while j > 0 && rec.actors[order[j - 1]].y > rec.actors[i].y {
            order[j] = order[j - 1];
            j -= 1;
        }
        order[j] = i;
    }
    let layers = room.layers();
    let mut next = 0;
    for k in 0..rec.n_actors {
        let a = rec.actors[order[k]];
        while next < layers {
            let l = room.layer(next);
            if l.key > a.y as i32 {
                break;
            }
            put_layer(window, room, &rec.states, l, cam, clock);
            next += 1;
        }
        for &(id, data) in figs {
            if id == a.id {
                Figure { d: data }.draw(window, a.x as i32 - cam, a.y as i32, &a);
                break;
            }
        }
    }
    while next < layers {
        put_layer(window, room, &rec.states, room.layer(next), cam, clock);
        next += 1;
    }
}

fn put_layer(window: &mut [u8], room: &Room, states: &[u8; 64], l: Lay, cam: i32, clock: u32) {
    if !stands(states, l.object, l.state) {
        return;
    }
    let dots = &room.d[l.at + l.frame(clock) as usize * l.w * l.h..][..l.w * l.h];
    let x = l.x - cam;
    // What is left or right of the window costs nothing.
    let (from, to) = ((-x).clamp(0, l.w as i32) as usize, (WIN_W as i32 - x).clamp(0, l.w as i32) as usize);
    for j in 0..l.h {
        let y = l.y + j as i32;
        if !(0..WIN_H as i32).contains(&y) || from >= to {
            continue;
        }
        let row = &mut window[y as usize * WIN_W + (x + from as i32) as usize..][..to - from];
        for (to, &colour) in row.iter_mut().zip(&dots[j * l.w + from..]) {
            if colour != 0 {
                *to = colour;
            }
        }
    }
}

/// The room's part of the Mode X frame of a window: the first 32 colours of the palette, then rows 0 to 179 of the four planes. The
/// rest of the frame (the panel) stays as it is.
pub fn planar(window: &[u8], palette: &[u8], frame: &mut [u8]) {
    frame[..96].copy_from_slice(&palette[..96]);
    dots(window, 0, frame);
}

/// Chunky rows of WIN_W dots into the four planes, from row `top` on.
pub fn dots(chunky: &[u8], top: usize, frame: &mut [u8]) {
    let (a, b) = frame[768..FRAME_BYTES].split_at_mut(2 * PLANE_BYTES);
    let ((p0, p1), (p2, p3)) = (a.split_at_mut(PLANE_BYTES), b.split_at_mut(PLANE_BYTES));
    let planes = p0[top * 80..].iter_mut().zip(&mut p1[top * 80..]).zip(&mut p2[top * 80..]).zip(&mut p3[top * 80..]);
    for (four, (((p0, p1), p2), p3)) in chunky.chunks_exact(4).zip(planes) {
        (*p0, *p1, *p2, *p3) = (four[0], four[1], four[2], four[3]);
    }
}
