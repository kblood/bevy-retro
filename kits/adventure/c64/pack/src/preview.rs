//! Reads a finished cartridge as the player on the C64 does, for whoever wants to see its pictures without one.

use crate::{
    Res,
    fine::Change,
    cart::{BANK, HALF, HEADS, HOME},
    look::{self, CELLS, COLUMNS, FINE, HIGH, Sprites, WIDE},
    people::{ENTRY, SET},
    rooms::{ANY, SCROLLS, SEEN, States},
    scroll, sheet,
};
use adv_contract::Story;
use adv_view::pixels::{Pic, ink};
use ami_pack::story::Names;
use std::path::Path;

pub struct Console(Vec<u8>);
/// Its number, facing and pictures.
pub type Clip = (u8, u8, Vec<Sprites>);
/// Its bank, left edge, and the objects and states for which it is there.
type Whole = (usize, i32, [(u8, u8); 3]);

impl Console {
    pub fn new(crt: &[u8]) -> Res<Console> {
        let broken = "this is no cartridge of an adventure for the C64";
        let mut all = vec![0xff; 64 * BANK];
        let mut at = 0x40;
        while at < crt.len() {
            let head = crt.get(at..at + 16).filter(|h| h.starts_with(b"CHIP")).ok_or(broken)?;
            let word = |i: usize| u16::from_be_bytes([head[i], head[i + 1]]) as usize;
            let to = word(10) * BANK + (word(12) & 0x3fff);
            let from = crt.get(at + 16..at + 16 + word(14)).ok_or(broken)?;
            all.get_mut(to..to + from.len()).ok_or(broken)?.copy_from_slice(from);
            at += 16 + from.len();
        }
        Ok(Console(all))
    }
    /// What an empty part of a cartridge holds is read where there is nothing, so nothing of a strange cartridge stops this.
    fn b(&self, bank: usize, at: usize) -> usize {
        self.0.get(bank * BANK + (at & 0x3fff)).copied().unwrap_or(0xff) as usize
    }
    fn w(&self, bank: usize, at: usize) -> usize {
        self.b(bank, at) | self.b(bank, at + 1) << 8
    }
    /// The table of that number in the home bank.
    fn head(&self, nr: usize) -> usize {
        self.w(HOME, HALF - HEADS + nr * 2)
    }
    /// The bank with the table of a room that scrolls.
    fn scrolls(&self, room: usize) -> Option<usize> {
        let rooms = self.head(3);
        let list = rooms + self.w(HOME, rooms + room * 2);
        (self.b(HOME, list + 2) == SCROLLS as usize).then(|| self.b(HOME, list + 3))
    }
    /// The pictures of a room.
    fn pictures(&self, room: usize) -> Vec<Whole> {
        let rooms = self.head(3);
        let list = rooms + self.w(HOME, rooms + room * 2);
        if self.scrolls(room).is_some() {
            return vec![];
        }
        (0..self.b(HOME, list + 2))
            .map(|i| list + 3 + i * 9)
            .map(|at| {
                (
                    self.b(HOME, at + 2),
                    self.w(HOME, at) as i32,
                    [3, 5, 7].map(|o| (self.b(HOME, at + o) as u8, self.b(HOME, at + o + 1) as u8)),
                )
            })
            .collect()
    }
    fn base(&self, bank: usize) -> Vec<u8> {
        let mut out = vec![0; WIDE * HIGH];
        (0..CELLS).for_each(|c| self.cell(&mut out, bank, c, c * 8, 5760 + c, 6480 + c));
        out
    }
    /// Lays the first picture of a part over it.
    fn part(&self, out: &mut [u8], bank: usize, part: usize) {
        let at = self.w(bank, 7202 + part * 6 + 4);
        for at in (0..self.w(bank, at)).map(|i| at + 2 + i * 12) {
            self.cell(out, bank, self.w(bank, at), at + 2, at + 10, at + 11);
        }
    }
    fn cell(&self, out: &mut [u8], bank: usize, nr: usize, dots: usize, two: usize, third: usize) {
        let two = self.b(bank, two);
        let four = [self.b(bank, 7200) & 15, two >> 4, two & 15, self.b(bank, third) & 15];
        for (y, x) in (0..8).flat_map(|y| (0..4).map(move |x| (y, x))) {
            if let Some(d) = out.get_mut((nr / COLUMNS * 8 + y) * WIDE + nr % COLUMNS * 4 + x) {
                *d = four[self.b(bank, dots + y) >> (6 - 2 * x) & 3] as u8;
            }
        }
    }
    /// What is seen of a room, 160 x 144 of the sixteen colours.
    pub fn room(&self, names: &Names, room: &str, left: i32, states: &States) -> Option<Vec<u8>> {
        let is = |object: u8, state: u8| {
            let now = names.objects.get(object as usize).and_then(|o| states.iter().find(|s| s.0 == *o));
            object == ANY || now.is_some_and(|n| state == SEEN || names.states.get(state as usize) == Some(&n.1))
        };
        let nr = names.rooms.iter().position(|r| r == room)?;
        if let Some(table) = self.scrolls(nr) {
            let wide = Wide { crt: self, table };
            let at = 4..4 + 24;
            let on: Vec<(u8, u8)> = at.step_by(2).map(|i| (self.b(table, i) as u8, self.b(table, i + 1) as u8)).collect();
            let variant = on.chunks(3).take(self.b(table, 2)).position(|v| v.iter().all(|(o, s)| is(*o, *s)))?;
            let column = left as usize / 8;
            return Some(wide.shown(&wide.whole(variant, column, 1), column, &|o, s| is(o, s)));
        }
        let pictures = self.pictures(nr);
        let (bank, ..) = pictures.into_iter().find(|p| p.1 == left && p.2.iter().all(|(o, s)| is(*o, *s)))?;
        let mut out = self.base(bank);
        for part in 0..self.b(bank, 7201) {
            let head = 7202 + part * 6;
            if is(self.b(bank, head) as u8, self.b(bank, head + 1) as u8) {
                self.part(&mut out, bank, part);
            }
        }
        Some(out)
    }
    /// Walks a room that scrolls from end to end and back with the programs that the player runs, in each of its variants, and compares
    /// every column with one that is drawn anew. Gives how many were compared.
    pub fn walk(&self, names: &Names, room: &str) -> Res<usize> {
        let nr = names.rooms.iter().position(|r| r == room).ok_or("no such room")?;
        let table = self.scrolls(nr).ok_or("it does not scroll")?;
        let wide = Wide { crt: self, table };
        let last = self.b(table, 1);
        let mut compared = 0;
        for variant in 0..self.b(table, 2) {
            let mut now = wide.whole(variant, 0, 1);
            // Something else than what will lie there.
            now[0xa000..0xa000 + 5760].fill(0x55);
            now[0x8c00..0x8c00 + CELLS].fill(0x55);
            let mut other = 1;
            for (column, old) in (1..=last).map(|c| (c, c - 1)).chain((0..last).rev().map(|c| (c, c + 1))) {
                let back = old > column;
                // The first time nothing that is known lies on the other screen.
                if other == 1 && !back {
                    let fresh = wide.whole(variant, 1, 0);
                    now[0x8c00..0xc000].copy_from_slice(&fresh[0x8c00..0xc000]);
                }
                other += 1;
                let first = if back { 1 } else { 0 };
                wide.step(&mut now, variant, column, back, first)?;
                for phase in [first, 1 - first] {
                    if phase != first {
                        wide.run(&mut now, variant, column, if phase == 1 { 2 } else { 3 })?;
                    }
                    let nothing = |_: u8, _: u8| false;
                    if wide.shown(&now, column, &nothing) != wide.shown(&wide.whole(variant, column, phase), column, &nothing) {
                        return Err(format!("variant {variant}, column {column}, place {phase}: not as it is when drawn anew").into());
                    }
                    compared += 1;
                }
            }
        }
        Ok(compared)
    }
    /// The first room that scrolls as the chip should show it, for `test/scroll.py`: the number of its pictures of the far layer and of its
    /// columns, then for each of these, for each column and both places of the far layer 160 x 144 colours. Without what changes.
    pub fn columns(&self, names: &Names) -> Option<Vec<u8>> {
        let table = (0..names.rooms.len()).find_map(|r| self.scrolls(r))?;
        let wide = Wide { crt: self, table };
        let (last, variants) = (self.b(table, 1), self.b(table, 2));
        let mut out = vec![variants as u8, last as u8 + 1];
        for (v, c, phase) in (0..variants).flat_map(|v| (0..=last).flat_map(move |c| [(v, c, 0), (v, c, 1)])) {
            out.extend(wide.shown(&wide.whole(v, c, phase), c, &|_, _| false));
        }
        Some(out)
    }
    /// All pictures of all people as the chip should show them, for `test/fine.py`: how many people; for each their name and number of clips;
    /// for each clip its number, facing, number of pictures, whether it goes round, rate; and for each picture 48 x 42 colours, 255 is none.
    pub fn people(&self, names: &Names) -> Vec<u8> {
        let people = self.head(2);
        let mut out = vec![names.actors.len() as u8];
        for (nr, actor) in names.actors.iter().enumerate() {
            let clips = self.clips(nr);
            out.push(actor.len() as u8);
            out.extend(actor.bytes());
            out.push(clips.len() as u8);
            let mut head = people + self.w(HOME, people + 2 + nr * 2);
            for (_, _, pictures) in &clips {
                out.extend((0..6).map(|i| self.b(HOME, head + i) as u8));
                head += 8;
                out.extend(pictures.iter().flat_map(person).map(|d| d.unwrap_or(255)));
            }
        }
        out
    }
    /// All that a person does.
    pub fn clips(&self, actor: usize) -> Vec<Clip> {
        let people = self.head(2);
        let mut clip = people + self.w(HOME, people + 2 + actor * 2);
        let mut out = vec![];
        while self.b(HOME, clip) != 255 && out.len() < 255 {
            let first = people + self.w(HOME, clip + 6);
            let picture = |i: usize| {
                let entry = first + i * ENTRY;
                let b = |i: usize| self.b(HOME, entry + i);
                let (bank, from) = (b(0), self.w(HOME, entry + 1));
                let dots = std::array::from_fn(|i| self.b(bank, from + i) as u8);
                let set = people + self.w(HOME, people) + b(5) * SET;
                let change = |at: usize| {
                    let [may, must, what] = [0, 1, 2].map(|i| self.b(HOME, at + i) as u8);
                    Change { sprite: what >> 4, colour: what & 15, may, must }
                };
                let changes = (set..set + SET).step_by(3).map(change).filter(|c| c.may != 255).collect();
                Sprites { dots, corner: (b(3) as i8, b(4) as i8), changes }
            };
            out.push((self.b(HOME, clip) as u8, self.b(HOME, clip + 1) as u8, (0..self.b(HOME, clip + 2)).map(picture).collect()));
            clip += 8;
        }
        out
    }
}

/// A room that scrolls, see `Scroll::put`.
struct Wide<'a> {
    crt: &'a Console,
    table: usize,
}
impl Wide<'_> {
    fn b(&self, at: usize) -> usize {
        self.crt.b(self.table, at)
    }
    fn w(&self, at: usize) -> usize {
        self.crt.w(self.table, at)
    }
    fn screens(column: usize) -> (usize, usize) {
        if column % 2 == 1 { (0xa000, 0x8c00) } else { (0xe000, 0xcc00) }
    }
    fn record(&self, variant: usize, column: usize) -> usize {
        self.w(50) + (variant * (self.b(1) + 1) + column) * 64
    }
    /// The memory with this column on its screen, without the patch, as it is drawn when the room is entered.
    fn whole(&self, variant: usize, column: usize, phase: usize) -> Vec<u8> {
        let mut out = vec![0; 0x10000];
        let (dots, colours) = Wide::screens(column);
        let (record, stride, wide) = (self.record(variant, column), self.w(52), self.b(3));
        let (bank, from) = (self.b(record + 32), self.w(record + 51));
        for (r, i) in (0..18).flat_map(|r| (0..320).map(move |i| (r, i))) {
            out[dots + r * 320 + i] = self.crt.b(bank, from + r * stride + i) as u8;
        }
        let map = self.w(44) + variant * wide * 18 * 2;
        for (r, c) in (0..18).flat_map(|r| (0..40).map(move |c| (r, c))) {
            out[colours + r * 40 + c] = self.b(map + r * wide + column + c) as u8;
            out[0xd800 + r * 40 + c] = self.b(map + wide * 18 + r * wide + column + c) as u8;
        }
        let list = self.w(self.w(46) + (variant * (self.b(1) + 1) + column) * 2);
        for at in (0..self.w(list)).map(|i| list + 2 + i * 4) {
            out[colours + self.w(at)] = self.b(at + 2) as u8;
            out[0xd800 + self.w(at)] = self.b(at + 3) as u8;
        }
        let _ = self.run(&mut out, variant, column, phase);
        out
    }
    /// Runs one of the six programs of a column.
    fn run(&self, memory: &mut [u8], variant: usize, column: usize, which: usize) -> Res<usize> {
        let at = self.record(variant, column) + 33 + which * 3;
        self.program(memory, self.b(at), self.w(at + 1))
    }
    fn program(&self, memory: &mut [u8], bank: usize, at: usize) -> Res<usize> {
        let rom = self.crt.0.get(bank * BANK..(bank + 1) * BANK).ok_or("no such bank")?;
        Ok(scroll::run(rom, at & 0x3fff, memory, rom).ok_or("a program is broken")?)
    }
    /// From the column before, or with `back` from the one behind.
    fn step(&self, memory: &mut [u8], variant: usize, column: usize, back: bool, phase: usize) -> Res<()> {
        let record = self.record(variant, column);
        let bank = self.b(record + 32);
        for at in (0..8).map(|i| self.w(record + if back { 16 } else { 0 } + i * 2)).take_while(|a| *a != 0) {
            self.program(memory, bank, at)?;
        }
        for which in [phase, 4, 5] {
            self.run(memory, variant, column, which)?;
        }
        Ok(())
    }
    /// What the chip shows of a memory, with the patch over it.
    fn shown(&self, memory: &[u8], column: usize, is: &dyn Fn(u8, u8) -> bool) -> Vec<u8> {
        let mut memory = memory.to_vec();
        let (dots, colours) = Wide::screens(column);
        let (row, col, high, wide) = (self.b(28), self.b(29), self.b(30), self.b(31));
        let cells = high * wide;
        let mut patch: Vec<Vec<u8>> = (0..cells)
            .map(|i| {
                let mut cell: Vec<u8> = (0..8).map(|b| self.b(self.w(42) + i * 8 + b) as u8).collect();
                cell.extend([8, 9].map(|k| self.b(self.w(42) + cells * k + i) as u8));
                cell
            })
            .collect();
        for part in (0..self.b(40)).map(|p| self.w(48) + p * 8).filter(|p| is(self.b(*p) as u8, self.b(p + 1) as u8)) {
            let list = self.w(part + 4);
            for at in (0..self.w(list)).map(|i| list + 2 + i * 12) {
                patch[self.w(at)] = (0..10).map(|b| self.b(at + 2 + b) as u8).collect();
            }
        }
        for (i, cell) in patch.iter().enumerate().filter(|(i, _)| (column..column + 40).contains(&(col + i % wide))) {
            let to = (row + i / wide) * 40 + col + i % wide - column;
            memory[dots + to * 8..][..8].copy_from_slice(&cell[..8]);
            memory[colours + to] = cell[8];
            memory[0xd800 + to] = cell[9];
        }
        let mut out = vec![0; WIDE * HIGH];
        for (i, d) in out.iter_mut().enumerate() {
            let (x, y) = (i % WIDE, i / WIDE);
            let cell = y / 8 * 40 + x / 4;
            let two = memory[colours + cell];
            let four = [self.b(0) as u8, two >> 4, two & 15, memory[0xd800 + cell] & 15];
            *d = four[(memory[dots + cell * 8 + y % 8] >> (6 - 2 * (x % 4)) & 3) as usize];
        }
        out
    }
}

/// What the chip shows of a person, 48 x 42 single dots with the foot in the middle below them.
pub fn person(sprites: &Sprites) -> Vec<Option<u8>> {
    moved(sprites, sprites.corner.0 as i32 + FINE.0 as i32 / 2)
}
/// The same with the corner at this dot of the 48, wherever the foot is then.
pub fn moved(sprites: &Sprites, corner: i32) -> Vec<Option<u8>> {
    let mut out = vec![None; FINE.0 * FINE.1];
    for (half, who) in [0, 1].into_iter().flat_map(|half| [2, 1, 0].map(|who| (half, who))) {
        let data = &sprites.dots[(half * 3 + who) * 64..][..64];
        let left = corner + (sprites.dots[who * 64 + 63] >> 4) as i32 * 2;
        for (y, x) in (0..21).flat_map(|y| (0..24).map(move |x| (y, x))) {
            let line = half * 21 + y;
            let new = sprites.changes.iter().rfind(|c| c.sprite as usize == who && (half * 21..=line).contains(&(c.may as usize)));
            let own = new.map_or(data[63] & 15, |c| c.colour);
            let bits = data[y * 3 + x / 8];
            let colour = match who {
                0 => (bits >> (7 - x % 8) & 1 == 1).then_some(own),
                _ => [None, Some(look::SHARED[0]), Some(own), Some(look::SHARED[1])][(bits >> (6 - x % 8 / 2 * 2) & 3) as usize],
            };
            let x = left + x as i32;
            if colour.is_some() && (0..FINE.0 as i32).contains(&x) {
                out[line * FINE.0 + x as usize] = colour;
            }
        }
    }
    out
}

/// Every picture of a cartridge as a PNG.
pub fn write(story: &Story, crt: &[u8], to: &Path) -> Res<()> {
    std::fs::create_dir_all(to)?;
    let names = Names::new(story);
    let console = Console::new(crt)?;
    let save = |dots: &[u8], name: String| -> Res<()> {
        let pic = sheet::shown(dots, WIDE);
        Ok(sheet::fill(&pic, WIDE as i32 * 4, HIGH as i32 * 2).save(&to.join(format!("{name}.png")))?)
    };
    for (nr, room) in names.rooms.iter().enumerate() {
        if let Some(table) = console.scrolls(nr) {
            let wide = Wide { crt: &console, table };
            for column in [0, console.b(table, 1) / 2, console.b(table, 1)] {
                let plain = console.b(table, 2) - 1;
                save(&wide.shown(&wide.whole(plain, column, 1), column, &|_, _| false), format!("{room}-{}", column * 8))?;
            }
        }
        for (i, (bank, ..)) in console.pictures(nr).into_iter().enumerate() {
            let base = console.base(bank);
            save(&base, format!("{room}-{i}"))?;
            // Every part over it, by itself.
            for part in 0..console.b(bank, 7201) {
                let mut with = base.clone();
                console.part(&mut with, bank, part);
                save(&with, format!("{room}-{i}-part{part}"))?;
            }
        }
    }
    for (nr, actor) in names.actors.iter().enumerate() {
        let clips = console.clips(nr);
        let mut pic = Pic::new(8 * 64, clips.len() as i32 * 48);
        pic.fill(ink(0x304050));
        for (y, (_, _, frames)) in clips.iter().enumerate() {
            for (x, frame) in frames.iter().enumerate().take(8) {
                sheet::stand(&mut pic, &person(frame), x as i32 * 64, y as i32 * 48, 1, 1);
            }
        }
        pic.enlarged(2).save(&to.join(format!("{actor}.png")))?;
    }
    Ok(())
}
