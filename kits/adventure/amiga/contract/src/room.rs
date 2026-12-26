//! Palettes and small pictures of a room. Its whole pictures ("grounds") are parts of their own.
//!
//! | bytes | |
//! |---|---|
//! | 0..2 | width in dots |
//! | 2, 3, 4, 5 | number of grounds, palettes, layers; 0 |
//! | 6..8, 8..10 | where the palettes and the layers begin |
//! | 10..12 | 0 |
//! | 12..16 | where the dots begin |
//! | 16.. | grounds, 4 bytes each: object, state, palette, 0 |
//! | palettes | 32 words 0x0RGB in each |
//! | layers | 16 bytes each, see [`Layer`] |
//! | dots | see [`Cut`] |
//!
//! The finer part of it, for the A1200: as many palettes of 256 longs 0x00RRGGBB, then the finer dots in the same order.

use crate::{Machine, ROOM_HIGH, SHARED, long, word};

/// In place of an object: always. In place of a state: any.
pub const ANY: u8 = 255;

/// A small picture with holes. Its rows lie one after another; a row has all its planes one after another, each `words` words
/// long. A dot of colour 0 is a hole.
#[derive(Clone, Copy, Debug)]
pub struct Cut<'a> {
    pub words: usize,
    pub rows: usize,
    /// The planes that both machines have. They alone say what is a hole.
    pub dots: &'a [u8],
    /// The others in the same way; empty on the A500.
    pub finer: &'a [u8],
}

impl<'a> Cut<'a> {
    /// `at`: where it begins among the dots of its part.
    pub fn new((words, rows): (usize, usize), dots: &'a [u8], finer: &'a [u8], at: usize, machine: Machine) -> Cut<'a> {
        let plane = words * 2 * rows;
        let finer = if machine.finer() > 0 { &finer[at / SHARED * machine.finer()..][..plane * machine.finer()] } else { &[] };
        Cut { words, rows, dots: &dots[at..][..plane * SHARED], finer }
    }
}

/// Puts the two parts of a ground together for the screen of the A1200, whose rows are longer. False: a part is too short.
pub fn join(shared: &[u8], finer: &[u8], width: usize, to: &mut [u8]) -> bool {
    let (row, long) = (Machine::A500.row(width), Machine::Aga.row(width));
    let more = Machine::Aga.finer();
    if shared.len() < row * SHARED * ROOM_HIGH || finer.len() < row * more * ROOM_HIGH || to.len() < Machine::Aga.ground(width) {
        return false;
    }
    let mut to = to.chunks_exact_mut(long);
    for (a, b) in shared.chunks_exact(row * SHARED).zip(finer.chunks_exact(row * more)) {
        for (from, to) in a.chunks_exact(row).chain(b.chunks_exact(row)).zip(&mut to) {
            to[..row].copy_from_slice(from);
            to[row..].fill(0);
        }
    }
    true
}

/// One picture that lies in the room while an object is in a state.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Layer {
    /// 0: number of the object, or [`ANY`].
    pub object: u8,
    /// 1: number of the state, or [`ANY`]. In both cases the object must be visible.
    pub state: u8,
    /// 2, 3: pictures that follow each other, and ticks for each.
    pub frames: u8,
    pub ticks: u8,
    /// 4..6, 6..8: the left top corner in the room.
    pub x: i16,
    pub y: i16,
    /// 8..10: 0: lies on the ground. Else it hides who stands further back than this line.
    pub baseline: i16,
    /// 10, 11
    pub words: u8,
    pub rows: u8,
    /// 12..16: from the beginning of the dots; the frames follow each other.
    pub at: u32,
}
pub const LAYER: usize = 16;

impl Layer {
    pub fn write(&self) -> [u8; LAYER] {
        let mut b = [0; LAYER];
        b[..4].copy_from_slice(&[self.object, self.state, self.frames, self.ticks]);
        b[4..6].copy_from_slice(&self.x.to_be_bytes());
        b[6..8].copy_from_slice(&self.y.to_be_bytes());
        b[8..10].copy_from_slice(&self.baseline.to_be_bytes());
        b[10..12].copy_from_slice(&[self.words, self.rows]);
        b[12..].copy_from_slice(&self.at.to_be_bytes());
        b
    }
}

#[derive(Clone, Copy)]
pub struct Room<'a> {
    pub shared: &'a [u8],
    /// Empty on the A500.
    pub finer: &'a [u8],
}

impl<'a> Room<'a> {
    pub fn width(&self) -> usize {
        word(self.shared, 0) as usize
    }
    /// Number and palette of the ground to show: the first one whose object is in its state; the last one always is.
    pub fn ground(&self, is: impl Fn(u8, u8) -> bool) -> (u8, u8) {
        for i in 0..self.shared[2] {
            let b = &self.shared[16 + i as usize * 4..];
            if b[0] == ANY || is(b[0], b[1]) {
                return (i, b[2]);
            }
        }
        (0, 0)
    }
    /// The colours of a palette as they lie in the file.
    pub fn palette(&self, nr: u8, machine: Machine) -> &'a [u8] {
        let bytes = machine.colours() * machine.colour_bytes();
        let (from, at) = if machine.finer() > 0 { (self.finer, 0) } else { (self.shared, word(self.shared, 6) as usize) };
        &from[at + nr as usize * bytes..][..bytes]
    }
    pub fn layers(&self) -> usize {
        self.shared[4] as usize
    }
    pub fn layer(&self, nr: usize) -> Layer {
        let b = &self.shared[word(self.shared, 8) as usize + nr * LAYER..][..LAYER];
        let int = |at| word(b, at) as i16;
        Layer {
            object: b[0],
            state: b[1],
            frames: b[2],
            ticks: b[3],
            x: int(4),
            y: int(6),
            baseline: int(8),
            words: b[10],
            rows: b[11],
            at: long(b, 12),
        }
    }
    pub fn cut(&self, layer: &Layer, frame: usize, machine: Machine) -> Cut<'a> {
        let (words, rows) = (layer.words as usize, layer.rows as usize);
        let at = layer.at as usize + frame * words * 2 * rows * SHARED;
        let finer = if machine.finer() > 0 { &self.finer[self.shared[3] as usize * 1024..] } else { &[] };
        Cut::new((words, rows), &self.shared[long(self.shared, 12) as usize..], finer, at, machine)
    }
}

const _: () = assert!(ROOM_HIGH < 256);

#[cfg(test)]
mod tests {
    use super::*;

    /// 304 dots: 38 bytes on the disk, 40 on the screen.
    #[test]
    fn a_ground_of_two_parts() {
        let row = Machine::A500.row(304);
        assert_eq!((row, Machine::Aga.row(304)), (38, 40));
        let part = |planes: usize, first: usize| -> Vec<u8> {
            (0..ROOM_HIGH * planes * row).map(|i| ((i / row / planes) ^ ((first + i / row % planes) << 5) ^ (i % row)) as u8).collect()
        };
        let (shared, finer) = (part(SHARED, 0), part(3, SHARED));
        let mut to = vec![0xff; Machine::Aga.ground(304)];
        assert!(join(&shared, &finer, 304, &mut to));
        for (i, b) in to.iter().enumerate() {
            let (y, plane, x) = (i / 320, i / 40 % 8, i % 40);
            assert_eq!(*b, if x < row { (y ^ (plane << 5) ^ x) as u8 } else { 0 }, "{y} {plane} {x}");
        }
        assert!(!join(&shared[1..], &finer, 304, &mut to) && !join(&shared, &finer, 304, &mut to[1..]));
    }
}
