//! The languages of a story for the DOS player: LANGS.BIN, written by dos/packstory beside WORDS.BIN and read by dos/player. A story
//! in one language has no LANGS.BIN. Both programs include this file (`#[path]`), so it uses `core` only.
//!
//! Layout, little endian:
//!   u8     the languages, 2 to MAX_LANGS: the language of the files first, then each other one in the story's order
//!   u8     the colours of the flags, up to MAX_COLOURS, then 3 bytes each: red, green, blue at 8 bits a gun
//!   then for each language: u8 the length of its name, the name (ASCII), then FLAG_W * FLAG_H bytes, a colour number for each dot
//!   then for each language: u32 the length of its words, then the words (a table as WORDS.BIN is). The first language has
//!          length 0: its words are WORDS.BIN.
//!
//! The page of flags (dos/player/src/page.rs) draws the flags at `place`, and `hit` tells which one a click is on.

/// A flag on the page of flags, in dots.
pub const FLAG_W: usize = 40;
pub const FLAG_H: usize = 26;
/// The most languages a story has on the DOS player (the Amiga's panel has the same).
pub const MAX_LANGS: usize = 4;
/// The most colours the flags use between them: palette indices FLAG_INK.. (the panel uses 32 to 36).
pub const MAX_COLOURS: usize = 16;
pub const FLAG_INK: u8 = 48;
/// The page: the top of the flags, and the room between two of them, in dots of the 320 wide screen.
pub const WIDE: i32 = 320;
pub const TOP: i32 = 44;
pub const GAP: i32 = 24;

/// Where flag `nr` of `count` stands on the page: its top left dot.
pub fn place(nr: usize, count: usize) -> (i32, i32) {
    let n = count as i32;
    let total = n * FLAG_W as i32 + (n - 1).max(0) * GAP;
    let x0 = (WIDE - total) / 2;
    (x0 + nr as i32 * (FLAG_W as i32 + GAP), TOP)
}

/// The flag (or its name, below it) under the point, if any: a few dots around a flag count as it.
pub fn hit(x: i32, y: i32, count: usize) -> Option<usize> {
    (0..count).find(|&nr| {
        let (px, py) = place(nr, count);
        (px - 6..px + FLAG_W as i32 + 6).contains(&x) && (py - 6..py + FLAG_H as i32 + 24).contains(&y)
    })
}

/// The languages of LANGS.BIN, read in place: every slice is of the file.
pub struct Langs<'a> {
    pub count: usize,
    pub colours: usize,
    pub rgb: [[u8; 3]; MAX_COLOURS],
    names: [&'a [u8]; MAX_LANGS],
    flags: [&'a [u8]; MAX_LANGS],
    words: [&'a [u8]; MAX_LANGS],
}

/// Takes `n` bytes at `*at` from `d`, and moves `*at` past them.
fn take<'a>(d: &'a [u8], at: &mut usize, n: usize) -> Option<&'a [u8]> {
    let end = at.checked_add(n)?;
    let s = d.get(*at..end)?;
    *at = end;
    Some(s)
}

/// LANGS.BIN, or None when it is not one (a wrong count, a colour that is not there, a file that is cut short or too long).
pub fn parse(d: &[u8]) -> Option<Langs<'_>> {
    let mut at = 0usize;
    let count = *take(d, &mut at, 1)?.first()? as usize;
    if !(2..=MAX_LANGS).contains(&count) {
        return None;
    }
    let colours = *take(d, &mut at, 1)?.first()? as usize;
    if colours > MAX_COLOURS {
        return None;
    }
    let mut rgb = [[0u8; 3]; MAX_COLOURS];
    for colour in rgb.iter_mut().take(colours) {
        let c = take(d, &mut at, 3)?;
        *colour = [c[0], c[1], c[2]];
    }
    let mut names: [&[u8]; MAX_LANGS] = [&[]; MAX_LANGS];
    let mut flags: [&[u8]; MAX_LANGS] = [&[]; MAX_LANGS];
    let mut words: [&[u8]; MAX_LANGS] = [&[]; MAX_LANGS];
    for nr in 0..count {
        let len = *take(d, &mut at, 1)?.first()? as usize;
        names[nr] = take(d, &mut at, len)?;
        let flag = take(d, &mut at, FLAG_W * FLAG_H)?;
        if flag.iter().any(|&k| k as usize >= colours) {
            return None;
        }
        flags[nr] = flag;
    }
    for nr in 0..count {
        let b = take(d, &mut at, 4)?;
        let len = u32::from_le_bytes([b[0], b[1], b[2], b[3]]) as usize;
        let w = take(d, &mut at, len)?;
        if (nr == 0) != w.is_empty() {
            return None;
        }
        words[nr] = w;
    }
    (at == d.len()).then_some(Langs { count, colours, rgb, names, flags, words })
}

impl<'a> Langs<'a> {
    /// The name of language `nr`, as its speakers write it.
    pub fn name(&self, nr: usize) -> &'a [u8] {
        self.names[nr]
    }

    /// The flag of language `nr`: FLAG_W * FLAG_H colour numbers, a row after a row.
    pub fn flag(&self, nr: usize) -> &'a [u8] {
        self.flags[nr]
    }

    /// The words of language `nr`, for a language after the first; None for the first (WORDS.BIN) and for none.
    pub fn words(&self, nr: usize) -> Option<&'a [u8]> {
        (nr > 0 && nr < self.count).then(|| self.words[nr])
    }
}
