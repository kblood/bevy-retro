//! Rows in place of the panel: what can be said, or a page of the program. What does not fit comes on the next page.

use ami_contract::{
    letters::{Face, Letters},
    panel::{ROWS, row},
};
use ami_screen::text;

/// In place of what a row does: nothing.
pub const NOTHING: u8 = 255;
const WIDE: usize = row(0).w as usize - 4;

pub struct Rows {
    text: [u8; 2000],
    used: usize,
    /// From, to, and what a click on it means.
    rows: [(u16, u16, u8); 40],
    count: usize,
    /// The first one that is seen.
    first: usize,
}

impl Rows {
    pub const fn new() -> Rows {
        Rows { text: [0; 2000], used: 0, rows: [(0, 0, 0); 40], count: 0, first: 0 }
    }
    pub fn clear(&mut self) {
        (self.used, self.count, self.first) = (0, 0, 0);
    }
    /// A line that is too wide takes more than one row: the others begin with a space.
    pub fn add(&mut self, letters: &Letters, line: &[u8], what: u8) {
        let from = self.used;
        for &b in line {
            if self.used < self.text.len() {
                self.text[self.used] = if b < b' ' { b' ' } else { b };
                self.used += 1;
            }
        }
        let mut at = from;
        while at < self.used && self.count < self.rows.len() {
            let long = text::fit(letters, Face::Big, &self.text[at..self.used], WIDE).max(1);
            self.rows[self.count] = (at as u16, (at + long) as u16, what);
            self.count += 1;
            at += long;
        }
    }
    fn text(&self, nr: usize) -> &[u8] {
        let (from, to, _) = self.rows[nr];
        &self.text[from as usize..to as usize]
    }
    /// Behind the last row of the page that begins there. No line goes on on the next page.
    fn end(&self, from: usize) -> usize {
        let mut end = (from + ROWS).min(self.count);
        while end < self.count && end > from + 1 && self.text(end)[0] == b' ' {
            end -= 1;
        }
        end
    }
    pub fn shown(&self) -> ([(&[u8], bool); ROWS], usize) {
        let (mut out, end) = ([(&b""[..], false); ROWS], self.end(self.first));
        for (o, nr) in out.iter_mut().zip(self.first..end) {
            *o = (self.text(nr), self.rows[nr].2 != NOTHING);
        }
        (out, end - self.first)
    }
    /// What a click on one of the six rows means.
    pub fn what(&self, row: usize) -> u8 {
        let nr = self.first + row;
        if nr < self.end(self.first) { self.rows[nr].2 } else { NOTHING }
    }
    pub fn more(&self) -> [bool; 2] {
        [self.first > 0, self.end(self.first) < self.count]
    }
    pub fn turn(&mut self, forth: bool) {
        if forth {
            let next = self.end(self.first);
            if next < self.count {
                self.first = next;
            }
        } else {
            let mut at = 0;
            while at < self.first && self.end(at) < self.first {
                at = self.end(at);
            }
            self.first = at;
        }
    }
}
