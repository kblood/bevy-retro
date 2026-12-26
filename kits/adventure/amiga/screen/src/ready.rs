//! Pictures and words made ready for the blitter: in chip memory, turned to the left, smaller, with a mask. They lie in a ring and
//! stay until their place is needed again; most steps of a walk are made only once.

use crate::{
    MACHINE, MORE,
    blit::{self, Stamp},
    text,
};
use ami_contract::{
    Machine, SHARED,
    letters::{Face, Letters, ROWS},
    room::Cut,
    story::NEW_ROW,
};
use ami_machine::{chips::address, memory::Pool};

unsafe extern "C" {
    /// In `start.s`: every row turned round.
    fn mirror(to: *mut u8, from: *const u8, bytes: usize, rows: usize);
}

/// Sizes go in sixteenths; `FULL` is size 1. Nobody gets larger, and nobody smaller than half.
pub const FULL: i16 = 16;
pub fn level(size: u16) -> i16 {
    (((size + 8) >> 4) as i16).clamp(FULL / 2, FULL)
}
/// Where a dot comes to lie when a picture gets smaller; both count from the foot.
#[inline]
pub fn small(at: i16, level: i16) -> i16 {
    (at * level) >> 4
}

/// How a picture is wanted.
#[derive(Clone, Copy, PartialEq, Eq)]
pub struct Shape {
    pub mirror: bool,
    pub level: i16,
    /// Its left top corner seen from the foot, at size 1 and as it is wanted: turned already.
    pub left: i16,
    pub top: i16,
}

impl Shape {
    pub const PLAIN: Shape = Shape { mirror: false, level: FULL, left: 0, top: 0 };
    /// Words and rows of a picture in this shape. Two words at least: see [`blit::columns`].
    pub fn size(&self, words: usize, rows: usize) -> (usize, usize) {
        if self.level == FULL {
            return (words, rows);
        }
        let long = |at: i16, n: usize| (small(at + n as i16 - 1, self.level) - small(at, self.level) + 1) as usize;
        (long(self.left, words * 16).div_ceil(16).max(2), long(self.top, rows))
    }
}

/// The largest picture that can be made smaller.
const MOST: (usize, usize) = (6, 72);
const KEPT: usize = 32;
const NONE: Stamp = Stamp { dots: 0, finer: [0; MORE], mask: 0, words: 0, rows: 0 };

#[derive(Clone, Copy)]
struct Kept {
    from: *const u8,
    shape: Shape,
    /// Its piece of the ring.
    at: usize,
    end: usize,
    stamp: Stamp,
}

pub struct Ready {
    ring: *mut u8,
    size: usize,
    next: usize,
    kept: &'static mut [Kept; KEPT],
    last: usize,
    /// Rows on their way into a smaller picture.
    rows: *mut u8,
    /// How many were made: for measuring.
    pub made: usize,
}

const ROWS_BYTES: usize = MOST.0 * 2 * SHARED * MOST.1;

/// Pieces of 4 KB that the ring has at most: 28 KB, `aga` 56.
const PIECES: usize = if matches!(MACHINE, Machine::Aga) { 14 } else { 7 };

impl Ready {
    pub const BYTES: usize = ROWS_BYTES + size_of::<[Kept; KEPT]>() + PIECES * 4096;
    /// Takes less than `BYTES` if there is not so much.
    pub fn new(chip: &mut Pool) -> Option<Ready> {
        let rows = chip.take(ROWS_BYTES)?.as_mut_ptr();
        let kept = chip.place::<[Kept; KEPT]>()?;
        let ring = (2..=PIECES).rev().find_map(|n| chip.take(n * 4096))?;
        let none = Kept { from: core::ptr::null(), shape: Shape::PLAIN, at: 0, end: 0, stamp: NONE };
        let first = kept.as_mut_ptr().cast::<Kept>();
        for i in 0..KEPT {
            // SAFETY: inside of the array, all of which is written before it is used.
            unsafe { first.add(i).write(none) }
        }
        // SAFETY: as above.
        let kept = unsafe { kept.assume_init_mut() };
        Some(Ready { size: ring.len(), ring: ring.as_mut_ptr(), next: 0, kept, last: 0, rows, made: 0 })
    }

    fn find(&self, from: *const u8, shape: &Shape) -> Option<Stamp> {
        self.kept.iter().find(|k| k.from == from && k.shape == *shape).map(|k| k.stamp)
    }
    /// A piece of the ring, in place of the oldest ones. None: it is larger than the whole ring.
    fn place(&mut self, bytes: usize) -> Option<*mut u8> {
        if bytes > self.size {
            return None;
        }
        if self.next + bytes > self.size {
            self.next = 0;
        }
        let (at, end) = (self.next, self.next + bytes);
        for k in self.kept.iter_mut() {
            if k.at < end && k.end > at {
                k.from = core::ptr::null();
            }
        }
        self.last = (self.last + 1) % KEPT;
        (self.kept[self.last].at, self.kept[self.last].end) = (at, end);
        self.next = end;
        self.made += 1;
        // The blitter may still read what lay there.
        blit::wait();
        // SAFETY: inside of the ring.
        Some(unsafe { self.ring.add(at) })
    }
    fn keep(&mut self, from: *const u8, shape: Shape, stamp: Stamp) -> Stamp {
        let k = &mut self.kept[self.last];
        (k.from, k.shape, k.stamp) = (from, shape, stamp);
        stamp
    }

    /// A small picture of a room, or a frame of a figure.
    pub fn picture(&mut self, cut: &Cut, shape: Shape) -> Option<Stamp> {
        let from = cut.dots.as_ptr();
        if let Some(stamp) = self.find(from, &shape) {
            return Some(stamp);
        }
        let (words, rows) = shape.size(cut.words, cut.rows);
        let (row, plane) = (words * 2, words * 2 * rows);
        let all = plane * MACHINE.planes();
        let plain = !shape.mirror && shape.level == FULL;
        // What the blitter can read where it is needs only a mask.
        let seen = |p: *const u8| address(p) < 0x20_0000;
        let there = plain && seen(from) && (MORE == 0 || seen(cut.finer.as_ptr()));
        let to = self.place(plane + if there { 0 } else { all })?;
        let mask = address(to) + if there { 0 } else { all as u32 };
        let mut stamp = Stamp { dots: address(from), finer: [address(cut.finer.as_ptr()); MORE], mask, words, rows };
        if !there {
            stamp.dots = address(to);
            stamp.finer = [address(to) + (plane * SHARED) as u32; MORE];
            if shape.level != FULL {
                if cut.words > MOST.0 || cut.rows > MOST.1 {
                    return None;
                }
                // SAFETY: the place is so large.
                unsafe { to.write_bytes(0, all) }
            }
            self.half(cut.dots, SHARED, cut, shape, to, row);
            if MORE > 0 {
                // SAFETY: the first half is so long.
                self.half(cut.finer, MACHINE.finer(), cut, shape, unsafe { to.add(plane * SHARED) }, row);
            }
        }
        blit::mask(&stamp);
        Some(self.keep(from, shape, stamp))
    }

    /// Some of the planes of a picture in their new shape.
    #[inline(always)]
    fn half(&mut self, dots: &[u8], planes: usize, cut: &Cut, shape: Shape, to: *mut u8, row: usize) {
        // SAFETY: the sizes were worked out in `picture`, and the frames are as long as they say.
        unsafe {
            if shape.level != FULL {
                self.smaller(dots, planes, cut, shape, to, row);
            } else if shape.mirror {
                mirror(to, dots.as_ptr(), row, cut.rows * planes);
            } else {
                to.copy_from_nonoverlapping(dots.as_ptr(), row * cut.rows * planes);
            }
        }
    }

    /// Rows and columns that would fall on the same place as the one before are left out: rows by the processor, columns by the
    /// blitter, as many at a time as stay together.
    unsafe fn smaller(&mut self, dots: &[u8], planes: usize, cut: &Cut, shape: Shape, to: *mut u8, to_row: usize) {
        // The rows of the other half may still be read.
        blit::wait();
        let row = cut.words * 2;
        let at = |n: i16| small(n, shape.level);
        let mut rows = 0;
        for y in 0..cut.rows {
            let line = shape.top + y as i16;
            if y > 0 && at(line) == at(line - 1) {
                continue;
            }
            // SAFETY: at most as many rows as the picture has.
            unsafe {
                let to = self.rows.add(rows * row * planes);
                let from = dots.as_ptr().add(y * row * planes);
                if shape.mirror { mirror(to, from, row, planes) } else { to.copy_from_nonoverlapping(from, row * planes) }
            }
            rows += 1;
        }
        let first = at(shape.left);
        let (mut x, wide) = (0, cut.words as i16 * 16);
        while x < wide {
            let from = x;
            let mut last = at(shape.left + x);
            let to_x = last - first;
            // To the end of the word, or until two fall on one place.
            loop {
                x += 1;
                let now = at(shape.left + x);
                if now == last || x & 15 == 0 {
                    break;
                }
                last = now;
            }
            blit::columns(address(self.rows), row, from as usize, (x - from) as usize, address(to), to_row, to_x as usize, rows * planes);
            while x < wide && at(shape.left + x) == at(shape.left + x - 1) {
                x += 1;
            }
        }
    }

    /// Words of one or more rows, each in the middle: dots and edge of one plane, see [`paint`].
    pub fn words(&mut self, letters: &Letters, face: Face, words: &[u8]) -> Option<Stamp> {
        let shape = Shape { left: face as i16 + 1, top: words.len() as i16, ..Shape::PLAIN };
        if let Some(stamp) = self.find(words.as_ptr(), &shape) {
            return Some(stamp);
        }
        let lines = || words.split(|b| *b == NEW_ROW);
        let wide = lines().map(|l| letters.width(face, l)).max()?;
        // Two rows above, two below and two columns on the right are for the edge.
        let rows = (lines().count() - 1) * face.line() + ROWS + 4;
        let row = (wide + 2).div_ceil(16) * 2;
        let to = self.place(row * rows * 2 + 2)?;
        let dots = Stamp { dots: address(to), mask: address(to) + (row * rows) as u32, words: row / 2, rows, ..NONE };
        // SAFETY: inside of the place; the letters may reach two bytes beyond their rows.
        unsafe {
            to.write_bytes(0, row * rows);
            for (i, line) in lines().enumerate() {
                let x = (wide - letters.width(face, line)) / 2;
                text::draw(to.add((2 + i * face.line()) * row), row, letters, face, x, wide, line);
            }
        }
        blit::edge(&dots);
        Some(self.keep(words.as_ptr(), shape, Stamp { dots: dots.dots + row as u32, rows: rows - 2, ..dots }))
    }

    /// The shadow of somebody so wide: every other dot of a flat round thing.
    pub fn shadow(&mut self, wide: i16) -> Option<Stamp> {
        const PARTS: [u32; SHADOW] = [10, 14, 16, 14, 10];
        let shape = Shape { left: wide, ..Shape::PLAIN };
        let from = PARTS.as_ptr().cast();
        if let Some(stamp) = self.find(from, &shape) {
            return Some(stamp);
        }
        let to = self.place(SHADOW * 4)?.cast::<u32>();
        for (y, part) in PARTS.iter().enumerate() {
            let half = (wide as u32 * part) >> 5;
            let row = (0xffff_ffffu32 >> (16 - half)) & !(0xffff_ffffu32 >> (15 + half));
            // SAFETY: inside of the place.
            unsafe { to.add(y).write_volatile(row & (0x5555_5555 << (y & 1))) }
        }
        Some(self.keep(from, shape, Stamp { dots: address(to), mask: address(to), words: 2, rows: SHADOW, ..NONE }))
    }
}
/// Rows of a shadow.
pub const SHADOW: usize = 5;
