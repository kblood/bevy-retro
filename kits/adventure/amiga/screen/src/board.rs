//! The panel. Only what looks different than at the last time is drawn, and of that no more than a picture has time for: the rest
//! comes with the next one.

use crate::{
    MORE, Screen,
    blit::{self, Stamp},
};
use ami_contract::{
    PANEL_HIGH, WIDE,
    letters::Face,
    panel::{self, BACK, Box, CELLS, DIM, FORTH, ICON, ICON_BYTES, LINE, MENU, NIGHT, PALE, Place, ROWS, SENTENCE, WARM},
};
use ami_machine::{chips::address, time};

/// What the panel shows. Its places are in `ami_contract::panel`.
pub enum Board<'a> {
    Play {
        /// "Use lantern with ..."
        sentence: &'a [u8],
        verbs: [&'a [u8]; 4],
        /// The verb that was chosen.
        verb: Option<u8>,
        /// The satchel from the first cell on; `more`: there are things before and behind them.
        items: &'a [u8],
        more: [bool; 2],
        /// The item that waits for a second thing.
        held: Option<u8>,
    },
    /// Lines to say or the menu, at most six rows; a row with `false` can not be chosen. A row that begins with a space belongs to
    /// the one above it, see [`crate::text::fit`].
    Rows { rows: &'a [(&'a [u8], bool)], more: [bool; 2] },
    /// The languages of the story: `heading` in the first row, then one row for each of the first `count` languages with its
    /// flag and its name, as `Pictures::language` has them.
    Languages { heading: &'a [u8], count: usize },
    /// There is only something to watch.
    Quiet,
}

/// What is on the panel now.
pub(crate) struct Seen {
    kind: u8,
    pub quiet: bool,
    /// A sum of what each part of the panel looks like; 0: empty.
    parts: [u32; PARTS],
}
impl Seen {
    pub const NOTHING: Seen = Seen { kind: 0, quiet: false, parts: [0; PARTS] };
}

/// Parts by number: menu, back, forth, then the sentence, verbs and cells, or the rows.
const FIRST: usize = 3;
const PARTS: usize = FIRST + 1 + 4 + CELLS;
/// Lines of the beam after which the rest has to wait.
const TIME: u32 = 200;

impl Screen {
    /// Draws what is not there yet. `over`: what lies under the pointer is lit up.
    pub fn board(&mut self, board: &Board, over: Place) {
        let kind = match board {
            Board::Play { .. } => 1,
            Board::Rows { .. } => 2,
            Board::Languages { .. } => 3,
            Board::Quiet if self.seen.kind == 1 => 1,
            Board::Quiet => 0,
        };
        self.seen.quiet = matches!(board, Board::Quiet);
        blit::own();
        if kind != self.seen.kind {
            self.panel.fill(0, 0, WIDE, PANEL_HIGH, 0);
            (self.seen.kind, self.seen.parts) = (kind, [0; PARTS]);
        }
        let end = time::lines() + TIME;
        match *board {
            Board::Play { sentence, verbs, verb, items, more, held } => {
                self.buttons(more, over, end);
                if self.other(FIRST, sum(sentence), end) {
                    let b = SENTENCE;
                    self.fill(b, 0);
                    let x = (WIDE - self.letters.width(Face::Big, sentence).min(WIDE)) / 2;
                    self.text(Face::Big, x, b.y as usize + 2, sentence, WARM);
                }
                for (nr, word) in verbs.into_iter().enumerate() {
                    let (chosen, lit) = (verb == Some(nr as u8), over == Place::Verb(nr as u8));
                    if self.other(FIRST + 1 + nr, sum(word) ^ (chosen as u32) << 30 ^ (lit as u32) << 29, end) {
                        let b = panel::verb(nr);
                        self.fill(b, if chosen { WARM } else { ground(lit) });
                        self.text(Face::Small, b.x as usize + 4, b.y as usize + 4, word, if chosen { NIGHT } else { PALE });
                    }
                }
                for nr in 0..CELLS {
                    let item = items.get(nr).copied();
                    let (waits, lit) = (item.is_some() && item == held, item.is_some() && over == Place::Cell(nr as u8));
                    let look = item.map_or(0, |i| 0x100 | i as u32) | (waits as u32) << 9 | (lit as u32) << 10;
                    if self.other(FIRST + 5 + nr, look, end) {
                        self.cell(panel::cell(nr), item, waits, lit);
                    }
                }
            }
            Board::Rows { rows, more } => {
                self.buttons(more, over, end);
                // Rows that belong together are lit together.
                let mut lit = false;
                for nr in 0..ROWS {
                    let (words, free) = rows.get(nr).copied().unwrap_or((b"", false));
                    if words.first() != Some(&b' ') {
                        let on = |n: usize| over == Place::Row(n as u8);
                        let more = (nr + 1..rows.len().min(ROWS)).take_while(|n| rows[*n].0.first() == Some(&b' '));
                        lit = free && (on(nr) || more.into_iter().any(on));
                    }
                    if self.other(FIRST + nr, sum(words) ^ (free as u32) << 30 ^ (lit as u32) << 29, end) {
                        let b = panel::row(nr);
                        self.fill(b, if lit { NIGHT } else { 0 });
                        let colour = if lit {
                            WARM
                        } else if free {
                            PALE
                        } else {
                            DIM
                        };
                        self.text(Face::Big, b.x as usize + 2, b.y as usize + 2, words, colour);
                    }
                }
            }
            Board::Languages { heading, count } => {
                for nr in 0..=count.min(ROWS - 1) {
                    let lit = nr > 0 && over == Place::Row(nr as u8);
                    let words: &[u8] = if nr == 0 { heading } else { self.pictures.language(nr - 1) };
                    if self.other(FIRST + nr, sum(words) ^ (lit as u32) << 29, end) {
                        let b = panel::row(nr);
                        self.fill(b, if lit { NIGHT } else { 0 });
                        if nr == 0 {
                            self.text(Face::Big, b.x as usize + 2, b.y as usize + 2, words, DIM);
                        } else {
                            // The flag is 16 by 10 dots in its icon, at (2, 5): so the icon begins 5 dots above the row.
                            let flag = self.pictures.flag(nr - 1);
                            self.icon(flag, b.x + 2, b.y - 5);
                            self.text(Face::Big, b.x as usize + 24, b.y as usize + 2, words, if lit { WARM } else { PALE });
                        }
                    }
                }
            }
            Board::Quiet => {}
        }
        blit::give();
    }

    /// Whether a part looks other than it does now and must be drawn; then it counts as drawn.
    fn other(&mut self, part: usize, look: u32, end: u32) -> bool {
        let look = look | 0x8000_0000;
        if self.seen.parts[part] == look || time::lines() > end {
            return false;
        }
        self.seen.parts[part] = look;
        true
    }

    fn fill(&self, b: Box, colour: u8) {
        self.panel.fill(b.x as usize, b.y as usize, b.w as usize, b.h as usize, colour);
    }

    fn buttons(&mut self, more: [bool; 2], over: Place, end: u32) {
        let lit = over == Place::Menu;
        if self.other(0, lit as u32, end) {
            self.fill(MENU, ground(lit));
            for i in 0..3 {
                self.fill(Box::new(MENU.x + 5, MENU.y + 8 + i * 5, 10, 2), if lit { WARM } else { PALE });
            }
        }
        for (nr, b, sign, place) in [(1, BACK, b"<", Place::Back), (2, FORTH, b">", Place::Forth)] {
            let (there, lit) = (more[nr - 1], over == place);
            if self.other(nr, (there as u32) << 1 | (there && lit) as u32, end) {
                self.fill(b, if there { ground(lit) } else { 0 });
                if there {
                    self.text(Face::Big, b.x as usize + 8, b.y as usize + 4, sign, if lit { WARM } else { PALE });
                }
            }
        }
    }

    fn cell(&mut self, b: Box, item: Option<u8>, waits: bool, lit: bool) {
        self.fill(b, if waits { WARM } else { ground(lit) });
        if waits {
            self.fill(Box::new(b.x + 1, b.y + 1, b.w - 2, b.h - 2), NIGHT);
        }
        let Some(item) = item else { return };
        let icon = self.pictures.icon(item as usize);
        self.icon(icon, b.x + (b.w - ICON as i16) / 2, b.y + (b.h - ICON as i16) / 2);
    }

    /// An icon of the panel (`ICON` by `ICON` dots, see `Pictures::icon`) drawn with its top left at (x, y) of the panel.
    fn icon(&mut self, icon: &[u8], x: i16, y: i16) {
        blit::wait();
        // SAFETY: an icon and its mask fit into the small memory, and the blitter does not read it any more.
        unsafe { self.small.copy_from_nonoverlapping(icon.as_ptr(), ICON_BYTES) }
        let dots = address(self.small);
        let stamp = Stamp { dots, finer: [0; MORE], mask: dots + ICON_BYTES as u32, words: 2, rows: ICON };
        blit::mask(&stamp);
        blit::draw(&self.panel, &stamp, x, y);
    }
}

/// Behind something that can be clicked.
fn ground(lit: bool) -> u8 {
    if lit { LINE } else { NIGHT }
}

/// Tells one text from another.
fn sum(text: &[u8]) -> u32 {
    text.iter().fold(text.len() as u32, |h, b| h.rotate_left(5) ^ *b as u32)
}
