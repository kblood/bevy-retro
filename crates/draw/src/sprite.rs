//! Pictures of a thing from all sides, drawn beforehand, that take the place of its mesh.
//!
//! The camera's height and tilt are fixed, so one ring of pictures around the thing is enough for each distance: from nearby one looks
//! down on it, from far away along the ground. Small ones for far away take next to no memory.
use alloc::vec::Vec;

/// Most colours of a sheet, the hole not counted.
pub const INKS: usize = 64;

/// Pixels of a row that lie next to each other, none of them a hole.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Run {
    pub from: u16,
    pub to: u16,
    /// Where the first one lies in [`Sheet::texels`].
    pub at: u32,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Frame {
    pub wide: u16,
    pub high: u16,
    /// Where the thing's origin is, from the upper left corner. It may lie outside.
    pub foot: [i16; 2],
    /// The first of its `high + 1` numbers in [`Sheet::rows`].
    pub rows: u32,
}
/// All pictures made from one distance.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Level {
    /// Metres from the eye to the origin, measured straight ahead.
    pub away: f32,
    /// Texels to a metre that is one metre ahead, across and down.
    pub focal: [f32; 2],
    /// All steps of the first direction, then those of the next.
    pub frames: u32,
}
/// All pictures for one way of looking, such as over the shoulder.
#[derive(Clone, Debug, PartialEq)]
pub struct View {
    /// Metres of the eye above the origin.
    pub height: f32,
    /// The nearest first.
    pub levels: Vec<Level>,
}

#[derive(Clone, Debug, Default, PartialEq)]
pub struct Sheet {
    pub inks: Vec<[u8; 3]>,
    /// From this ink on they are multiplied with a colour of the thing's own.
    pub paint: u16,
    /// Directions in a whole ring. In the first one sees the thing from behind; then it turns to the left.
    pub turns: u16,
    /// Only the first half of the ring is there; the others are the same the other way round, half the steps later.
    pub mirrored: bool,
    /// Pictures of a movement.
    pub steps: u16,
    /// Of a ball around the origin with everything in it.
    pub radius: f32,
    pub views: Vec<View>,
    pub frames: Vec<Frame>,
    /// For each row of each picture its first run; the next number is the end.
    pub rows: Vec<u32>,
    pub runs: Vec<Run>,
    pub texels: Vec<u8>,
}

const MAGIC: &[u8; 8] = b"RETROSP1";

impl Sheet {
    /// How many of its directions are there.
    pub fn kept(&self) -> u16 {
        if self.mirrored { self.turns / 2 + 1 } else { self.turns }
    }

    /// Adds a picture; 0 is a hole, everything else the number of an ink and one more.
    pub fn add(&mut self, wide: usize, foot: [i16; 2], pixels: &[u8]) {
        let first = self.rows.len() as u32;
        for row in pixels.chunks_exact(wide.max(1)) {
            self.rows.push(self.runs.len() as u32);
            let mut x = 0;
            while let Some(gap) = row[x..].iter().position(|&p| p != 0) {
                let from = x + gap;
                x = row[from..].iter().position(|&p| p == 0).map_or(wide, |n| from + n);
                self.runs.push(Run { from: from as u16, to: x as u16, at: self.texels.len() as u32 });
                self.texels.extend(row[from..x].iter().map(|p| p - 1));
            }
        }
        self.rows.push(self.runs.len() as u32);
        self.frames.push(Frame { wide: wide as u16, high: (pixels.len() / wide.max(1)) as u16, foot, rows: first });
    }

    /// The picture for a direction and a step, and whether it is to be turned over.
    pub fn frame(&self, level: &Level, turn: u16, step: u16) -> (u32, bool) {
        let (turns, steps) = (self.turns.max(1), self.steps.max(1));
        let (mut turn, mut step) = (turn % turns, step % steps);
        let over = self.mirrored && turn > turns / 2;
        if over {
            turn = turns - turn;
            step = (step + steps / 2) % steps;
        }
        (level.frames + turn as u32 * steps as u32 + step as u32, over)
    }

    /// The same with fewer directions, for a machine with little memory: every second one, every fourth and so on, as long as there
    /// are more than `most`.
    pub fn thinned(&self, most: u16) -> Sheet {
        let mut every = 1;
        while self.turns / every > most.max(1) && self.turns.is_multiple_of(every * 2) {
            every *= 2;
        }
        let mut s = Sheet { turns: self.turns / every, texels: Vec::new(), runs: Vec::new(), rows: Vec::new(), frames: Vec::new(), ..self.clone() };
        let mut views = core::mem::take(&mut s.views);
        for level in views.iter_mut().flat_map(|v| &mut v.levels) {
            let old = core::mem::replace(&mut level.frames, s.frames.len() as u32);
            for (turn, step) in (0..s.kept() as u32).flat_map(|t| (0..s.steps as u32).map(move |p| (t, p))) {
                let f = self.frames[(old + turn * every as u32 * s.steps as u32 + step) as usize];
                let first = s.rows.len() as u32;
                for row in self.rows[f.rows as usize..][..f.high as usize + 1].windows(2) {
                    s.rows.push(s.runs.len() as u32);
                    for run in &self.runs[row[0] as usize..row[1] as usize] {
                        s.runs.push(Run { at: s.texels.len() as u32, ..*run });
                        s.texels.extend(&self.texels[run.at as usize..][..(run.to - run.from) as usize]);
                    }
                }
                s.rows.push(s.runs.len() as u32);
                s.frames.push(Frame { rows: first, ..f });
            }
        }
        s.views = views;
        s
    }

    /// What it takes in memory.
    pub fn size(&self) -> usize {
        self.texels.len() + self.runs.len() * size_of::<Run>() + self.rows.len() * 4 + self.frames.len() * size_of::<Frame>() + self.inks.len() * 3
    }

    /// For a file, the same on every machine.
    pub fn write(&self) -> Vec<u8> {
        let mut out = MAGIC.to_vec();
        let short = |out: &mut Vec<u8>, v: u16| out.extend(v.to_le_bytes());
        let long = |out: &mut Vec<u8>, v: u32| out.extend(v.to_le_bytes());
        for v in [self.inks.len() as u16, self.paint, self.turns, self.mirrored as u16, self.steps, self.views.len() as u16] {
            short(&mut out, v);
        }
        long(&mut out, self.radius.to_bits());
        out.extend(self.inks.as_flattened());
        for v in &self.views {
            long(&mut out, v.height.to_bits());
            short(&mut out, v.levels.len() as u16);
            for l in &v.levels {
                [l.away.to_bits(), l.focal[0].to_bits(), l.focal[1].to_bits(), l.frames].iter().for_each(|&v| long(&mut out, v));
            }
        }
        long(&mut out, self.frames.len() as u32);
        for f in &self.frames {
            [f.wide, f.high, f.foot[0] as u16, f.foot[1] as u16].iter().for_each(|&v| short(&mut out, v));
            // Where a run's texels lie follows from the runs before it.
            for row in self.rows[f.rows as usize..][..f.high as usize + 1].windows(2) {
                let runs = &self.runs[row[0] as usize..row[1] as usize];
                short(&mut out, runs.len() as u16);
                runs.iter().for_each(|r| [r.from, r.to].into_iter().for_each(|v| short(&mut out, v)));
            }
        }
        long(&mut out, self.texels.len() as u32);
        out.extend(&self.texels);
        out
    }

    /// `None` if it is no sheet or a damaged one.
    pub fn read(bytes: &[u8]) -> Option<Sheet> {
        let mut r = Reader(bytes.strip_prefix(MAGIC)?);
        let [inks, paint, turns, mirrored, steps, views] = [r.short()?, r.short()?, r.short()?, r.short()?, r.short()?, r.short()?];
        let mut s = Sheet { paint, turns, mirrored: mirrored != 0, steps, radius: r.float()?, ..Default::default() };
        if inks as usize > INKS || inks == 0 || turns == 0 || steps == 0 {
            return None;
        }
        s.inks = r.take(inks as usize * 3)?.as_chunks::<3>().0.to_vec();
        for _ in 0..views {
            let (height, count) = (r.float()?, r.short()?);
            let mut levels = Vec::new();
            for _ in 0..count {
                levels.push(Level { away: r.float()?, focal: [r.float()?, r.float()?], frames: r.long()? });
            }
            s.views.push(View { height, levels });
        }
        let mut at = 0;
        for _ in 0..r.long()? {
            let (wide, high) = (r.short()?, r.short()?);
            let foot = [r.short()? as i16, r.short()? as i16];
            s.frames.push(Frame { wide, high, foot, rows: s.rows.len() as u32 });
            for _ in 0..high {
                s.rows.push(s.runs.len() as u32);
                let mut end = 0;
                for _ in 0..r.short()? {
                    let (from, to) = (r.short()?, r.short()?);
                    if from < end || to <= from || to > wide {
                        return None;
                    }
                    s.runs.push(Run { from, to, at });
                    at += (to - from) as u32;
                    end = to;
                }
            }
            s.rows.push(s.runs.len() as u32);
        }
        let texels = r.long()?;
        s.texels = r.take(texels as usize)?.to_vec();
        let all = s.kept() as u64 * steps as u64;
        let whole = |l: &Level| l.frames as u64 + all <= s.frames.len() as u64 && l.away > 0.0 && l.focal.iter().all(|f| *f > 0.0);
        let right = texels == at && s.texels.iter().all(|&t| (t as u16) < inks) && s.views.iter().all(|v| !v.levels.is_empty() && v.levels.iter().all(whole));
        right.then_some(s)
    }
}

struct Reader<'a>(&'a [u8]);
impl<'a> Reader<'a> {
    fn take(&mut self, n: usize) -> Option<&'a [u8]> {
        let (first, rest) = self.0.split_at_checked(n)?;
        self.0 = rest;
        Some(first)
    }
    fn short(&mut self) -> Option<u16> {
        self.take(2).map(|b| u16::from_le_bytes([b[0], b[1]]))
    }
    fn long(&mut self) -> Option<u32> {
        self.take(4).map(|b| u32::from_le_bytes([b[0], b[1], b[2], b[3]]))
    }
    fn float(&mut self) -> Option<f32> {
        self.long().map(f32::from_bits)
    }
}

#[test]
fn a_sheet_goes_to_a_file_and_back() {
    let mut s = Sheet { inks: alloc::vec![[1, 2, 3], [4, 5, 6]], paint: 1, turns: 4, mirrored: true, steps: 2, radius: 2.5, ..Default::default() };
    s.views.push(View { height: 1.5, levels: alloc::vec![Level { away: 7.0, focal: [2.0, 3.0], frames: 0 }] });
    for i in 0..6 {
        s.add(4, [i, -1], &[0, 1, 2, 0, 0, 0, 0, 0, 1, 0, 0, 2]);
    }
    let file = s.write();
    assert_eq!(Sheet::read(&file).as_ref(), Some(&s));
    assert_eq!((s.runs.len(), s.texels.len(), s.kept()), (18, 24, 3));
    // Cut short anywhere or with an ink that is not there it is none.
    assert!((0..file.len()).all(|n| Sheet::read(&file[..n]).is_none()));
    let mut wrong = file;
    *wrong.last_mut().unwrap() = 2;
    assert!(Sheet::read(&wrong).is_none());
    let level = s.views[0].levels[0];
    assert_eq!([0, 1, 2, 3, 4].map(|t| s.frame(&level, t, 0)), [(0, false), (2, false), (4, false), (3, true), (0, false)]);
}

#[test]
fn every_second_direction_stays() {
    let mut s = Sheet { inks: alloc::vec![[1; 3]], paint: 1, turns: 8, mirrored: true, steps: 2, radius: 1.0, ..Default::default() };
    for i in 0..2 {
        s.views.push(View { height: i as f32, levels: alloc::vec![Level { away: 7.0, focal: [2.0, 3.0], frames: i * 10 }] });
    }
    // Each is as wide as its number, so that it can be told.
    (1..=20).for_each(|n| s.add(n, [0; 2], &alloc::vec![1; n * 2]));
    let few = s.thinned(5);
    assert_eq!((few.turns, few.frames.len(), few.views[1].levels[0].frames), (4, 12, 6));
    assert_eq!(few.frames.iter().map(|f| f.wide).collect::<Vec<_>>(), [1, 2, 5, 6, 9, 10, 11, 12, 15, 16, 19, 20]);
    assert_eq!(Sheet::read(&few.write()).as_ref(), Some(&few));
    assert_eq!(s.thinned(8), s);
}
