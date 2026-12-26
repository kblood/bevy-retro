//! All pictures of an actor at size 1, in the colours of one room; the hero's fit in every room.
//!
//! | bytes | |
//! |---|---|
//! | 0, 1 | number of clips, 0 |
//! | 2..4 | number of frames |
//! | 4, 5 | width and height of the standing figure in dots |
//! | 6..8 | where the order of the frames begins |
//! | 8..10 | where the frames begin |
//! | 10..12 | 0 |
//! | 12..16 | where the dots begin |
//! | 16.. | clips, 8 bytes each, see [`Clip`] |
//! | order | numbers of frames, a byte each |
//! | frames | 8 bytes each: where its dots begin (long), left and top seen from the foot (signed), words, rows |
//! | dots | see [`Cut`] |
//!
//! The finer part of it, for the A1200, has only the finer dots in the same order.

use crate::{Machine, long, room::Cut, word};

pub const CLIP: usize = 8;
pub const FRAME: usize = 8;

/// How the figure is seen. Who faces left is the side view in a mirror.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum View {
    Front = 0,
    Back = 1,
    Side = 2,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Clip {
    /// 0: number of the name, see [`crate::story::CLIPS`].
    pub clip: u8,
    /// 1: a [`View`].
    pub view: u8,
    /// 2: how many pictures.
    pub count: u8,
    /// 3: 1 begins again at the end, 0 stays on the last one.
    pub again: u8,
    /// 4..6: first one in the order.
    pub first: u16,
    /// 6..8: pictures a tick in 1/65536, rounded up; of `walk`: pictures for each dot of the way (`ActorNow::stride`).
    pub rate: u16,
}

impl Clip {
    pub fn write(&self) -> [u8; CLIP] {
        let mut b = [self.clip, self.view, self.count, self.again, 0, 0, 0, 0];
        b[4..6].copy_from_slice(&self.first.to_be_bytes());
        b[6..8].copy_from_slice(&self.rate.to_be_bytes());
        b
    }
    /// Which picture of the clip is shown. `since`: ticks, or for `walk` the way in 1/256 dots.
    pub fn step(&self, since: u32, walk: bool) -> usize {
        let step = if walk { (since >> 4).wrapping_mul(self.rate as u32) >> 20 } else { since.wrapping_mul(self.rate as u32) >> 16 };
        let count = self.count.max(1) as u32;
        (if self.again != 0 { step % count } else { step.min(count - 1) }) as usize
    }
}

#[derive(Clone, Copy)]
pub struct Figure<'a> {
    pub shared: &'a [u8],
    /// Empty on the A500.
    pub finer: &'a [u8],
}

impl<'a> Figure<'a> {
    pub fn clips(&self) -> usize {
        self.shared[0] as usize
    }
    /// Width and height of the standing figure.
    pub fn size(&self) -> (usize, usize) {
        (self.shared[4] as usize, self.shared[5] as usize)
    }
    pub fn clip(&self, nr: usize) -> Clip {
        let b = &self.shared[16 + nr * CLIP..][..CLIP];
        Clip { clip: b[0], view: b[1], count: b[2], again: b[3], first: word(b, 4), rate: word(b, 6) }
    }
    pub fn find(&self, clip: u8, view: View) -> Option<Clip> {
        (0..self.clips()).map(|i| self.clip(i)).find(|c| c.clip == clip && c.view == view as u8)
    }
    /// Number of the frame at a place of a clip.
    pub fn frame_at(&self, clip: &Clip, step: usize) -> usize {
        self.shared[word(self.shared, 6) as usize + clip.first as usize + step] as usize
    }
    /// A frame, and where its left top corner lies, seen from the foot.
    pub fn frame(&self, nr: usize, machine: Machine) -> (Cut<'a>, i32, i32) {
        let b = &self.shared[word(self.shared, 8) as usize + nr * FRAME..][..FRAME];
        let dots = &self.shared[long(self.shared, 12) as usize..];
        let cut = Cut::new((b[6] as usize, b[7] as usize), dots, self.finer, long(b, 0) as usize, machine);
        (cut, b[4] as i8 as i32, b[5] as i8 as i32)
    }
}
