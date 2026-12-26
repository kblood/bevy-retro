//! Whole screens as a machine will show them, put together from the packed parts with the Amiga's own readers, to look at on the PC.

use crate::{Made, Res, read_big};
use adv_pack::story::Names;
use adv_contract::{Facing, Name, Spot, Stmt, Story};
use adv_view::pixels::Pic;
use adv_parts::{
    BLACK, Machine, PANEL_HIGH, PANEL_TOP, POINTER, ROOM_HIGH, WIDE, WORDS,
    disk::Kind,
    figure::{Figure, View},
    letters::{ABOVE, Face, Letters},
    long,
    panel::{self, CELLS, DIM, ICON, LINE, NIGHT, PALE, Pictures, WARM},
    room::{ANY, Cut, Room},
    story::{NEW_ROW, STAND, TALK},
    word,
};

/// What is on the screen, dot by dot, before it has colours.
struct Page {
    wide: usize,
    dots: Vec<u8>,
}

impl Page {
    fn new(wide: usize, high: usize) -> Page {
        Page { wide, dots: vec![0; wide * high] }
    }
    fn dot(&mut self, x: i32, y: i32, c: u8) {
        if x >= 0 && (x as usize) < self.wide && y >= 0 && (y as usize) < self.dots.len() / self.wide {
            self.dots[y as usize * self.wide + x as usize] = c;
        }
    }
    fn cut(&mut self, c: &Cut, x: i32, y: i32, mirror: bool) {
        let row = c.words * 2;
        for (i, j) in (0..c.rows).flat_map(|j| (0..row * 8).map(move |i| (i, j))) {
            let number = |dots: &[u8]| {
                let planes = dots.len() / (row * c.rows);
                (0..planes).map(|p| (dots[(j * planes + p) * row + i / 8] >> (7 - i % 8) & 1) << p).sum::<u8>()
            };
            let colour = number(c.dots) + number(c.finer) * 32;
            if colour != 0 {
                self.dot(if mirror { x - i as i32 - 1 } else { x + i as i32 }, y + j as i32, colour);
            }
        }
    }
    fn text(&mut self, l: &Letters, face: Face, text: &[u8], mut x: i32, y: i32, colour: u8) {
        for c in text {
            let (wide, rows) = l.letter(face, *c);
            for (j, row) in rows.iter().enumerate() {
                (0..8).filter(|i| row >> (7 - i) & 1 != 0).for_each(|i| self.dot(x + i, y + (j - ABOVE.min(j)) as i32, colour));
            }
            x += wide as i32 + 1;
        }
    }
    fn rect(&mut self, b: panel::Box, colour: u8) {
        let edge = |i: i16, j: i16| i == 0 || j == 0 || i == b.w - 1 || j == b.h - 1;
        for (i, j) in (0..b.h).flat_map(|j| (0..b.w).map(move |i| (i, j))).filter(|(i, j)| edge(*i, *j)) {
            self.dot((b.x + i) as i32, (b.y + j) as i32, colour);
        }
    }
    /// As `amiga-screen` draws it: every other dot of a flat round thing.
    fn shadow(&mut self, x: i32, y: i32, wide: i32) {
        for (j, part) in [10, 14, 16, 14, 10].into_iter().enumerate() {
            let half = (wide * part) >> 5;
            (-half..=half).filter(|i| (i + j as i32) & 1 != 0).for_each(|i| self.dot(x + i, y - 2 + j as i32, POINTER));
        }
    }
    fn show(&self, palette: &[u8], machine: Machine, pic: &mut Pic, top: usize) {
        for (i, d) in self.dots.iter().enumerate() {
            let [r, g, b] = colour(palette, *d as usize, machine);
            pic.dots[top * self.wide + i] = [r, g, b, 255];
        }
    }
}

fn colour(palette: &[u8], nr: usize, machine: Machine) -> [u8; 3] {
    match machine {
        Machine::A500 => [8, 4, 0].map(|s| (word(palette, nr * 2) >> s & 15) as u8 * 17),
        Machine::Aga => [16, 8, 0].map(|s| (long(palette, nr * 4) >> s) as u8),
    }
}

/// Somebody at a place of the room.
struct Person<'a> {
    who: &'a Name,
    at: Spot,
    facing: Facing,
}

/// Every room with everybody whom the story puts there, once for each of its grounds, with the panel below it.
/// `parts`: those of the machine.
pub fn all(story: &Story, parts: &[Made], machine: Machine) -> Res<Vec<(String, Pic)>> {
    let names = Names::new(story);
    let find = |kind: Kind, id: u8, sub: u8| {
        let part = parts.iter().find(|p: &&Made| p.kind == kind && p.id == id && (p.sub == sub || p.sub == ANY));
        part.map(|p| p.bytes.as_slice()).ok_or_else(|| format!("no part {kind:?} {id} {sub}"))
    };
    let finer = |kind: Kind, id: u8, sub: u8| if machine.finer() > 0 { find(kind, id, sub) } else { Ok(&[][..]) };
    let letters = Letters(find(Kind::Letters, 0, 0)?);
    let mut out = vec![];
    for (nr, id) in names.rooms.iter().enumerate() {
        let nr = nr as u8;
        let room = Room { shared: find(Kind::Room, nr, 0)?, finer: finer(Kind::FinerRoom, nr, 0)? };
        let mut people: Vec<Person> = vec![];
        adv_pack::story::every(story, &mut |s| {
            if let Stmt::Put { who, room, at, facing } = s
                && room == id
                && people.iter().all(|p| p.who != who)
            {
                people.push(Person { who, at: *at, facing: *facing });
            }
        });
        let exits = story.rooms.values().flat_map(|r| r.objects.values()).filter_map(|o| o.exit.as_ref());
        for e in exits.filter(|e| e.room == *id) {
            if people.iter().all(|p| *p.who != story.hero) {
                people.push(Person { who: &story.hero, at: e.at, facing: e.facing });
            }
        }
        people.sort_by(|a, b| a.at.y.total_cmp(&b.at.y));
        // Once as the story begins, and once for each other ground, with all things in their other state.
        let objects: Vec<(&Name, &adv_contract::Object)> = story.rooms.values().flat_map(|r| &r.objects).collect();
        let grounds: Vec<Option<(u8, u8)>> = std::iter::once(None)
            .chain(
                (0..room.shared[2])
                    .map(|g| (room.shared[16 + g as usize * 4], room.shared[17 + g as usize * 4]))
                    .filter(|g| g.0 != ANY)
                    .map(Some),
            )
            .collect();
        for (turn, other) in grounds.iter().enumerate() {
            let first = |o: u8| names.states.iter().position(|s| *s == objects[o as usize].1.state).unwrap_or(0) as u8;
            let now = |o: u8| other.filter(|g| g.0 == o).map_or(first(o), |g| g.1);
            let is = |o: u8, s: u8| o == ANY || s == ANY || now(o) == s;
            let (ground, palette) = room.ground(is);
            let wide = room.width();
            let mut page = Page::new(wide, ROOM_HIGH);
            let bytes = find(Kind::Ground, nr, ground)?;
            let whole =
                Cut { words: Machine::A500.row(wide) / 2, rows: ROOM_HIGH, dots: bytes, finer: finer(Kind::FinerGround, nr, ground)? };
            page.cut(&whole, 0, 0, false);
            let layers: Vec<_> = (0..room.layers()).map(|i| room.layer(i)).filter(|l| is(l.object, l.state)).collect();
            let lay = |page: &mut Page, l: &adv_parts::room::Layer| {
                page.cut(&room.cut(l, turn % l.frames as usize, machine), l.x as i32, l.y as i32, false)
            };
            layers.iter().filter(|l| l.baseline == 0).for_each(|l| lay(&mut page, l));
            for (i, p) in people.iter().enumerate() {
                let who = Names::nr(&names.actors, p.who)?;
                let figure = Figure { shared: find(Kind::Figure, who, nr)?, finer: finer(Kind::FinerFigure, who, nr)? };
                let view = match p.facing {
                    Facing::Front => View::Front,
                    Facing::Back => View::Back,
                    _ => View::Side,
                };
                let clip = figure.find(if i == 0 { TALK } else { STAND }, view).ok_or("nobody stands like that")?;
                let (cut, left, top) = figure.frame(figure.frame_at(&clip, 0), machine);
                let (x, y) = (p.at.x.round() as i32, p.at.y.round() as i32);
                let mirror = p.facing == Facing::Left;
                page.shadow(x, y, (figure.size().0.min(30) as i32 * 27) >> 5);
                page.cut(&cut, if mirror { x - left } else { x + left }, y + top, mirror);
                for l in layers.iter().filter(|l| l.baseline as i32 > y) {
                    lay(&mut page, l);
                }
                if i == 0 {
                    // What they say, with a dark edge, as the screen part will write it.
                    let text = if turn == 0 { b"There is no light\nin this lamp." as &[u8] } else { b"There. That is better." };
                    let rows: Vec<&[u8]> = text.split(|b| *b == NEW_ROW).collect();
                    let above = y - figure.size().1 as i32 - 6 - rows.len() as i32 * Face::Big.line() as i32;
                    for (j, row) in rows.iter().enumerate() {
                        let x = (x - letters.width(Face::Big, row) as i32 / 2).max(2);
                        let y = above + (j * Face::Big.line()) as i32;
                        for (dx, dy) in [(-1, 0), (1, 0), (0, -1), (0, 1), (1, 1)] {
                            page.text(&letters, Face::Big, row, x + dx, y + dy, BLACK);
                        }
                        page.text(&letters, Face::Big, row, x, y, WORDS[0]);
                    }
                }
            }
            let mut pic = Pic::new(wide as i32, (PANEL_TOP + PANEL_HIGH) as i32);
            pic.fill([0, 0, 0, 255]);
            let mut colours = room.palette(palette, machine).to_vec();
            // The colour of who speaks.
            if let Some(p) = people.first() {
                let c = retro_amiga_picture::palette::shown(crate::colours::of(machine), read_big(story.actors[p.who].color));
                let at = WORDS[0] as usize * machine.colour_bytes();
                match machine {
                    Machine::A500 => colours[at..at + 2].copy_from_slice(&[c[0] >> 4, (c[1] & 0xf0) | c[2] >> 4]),
                    Machine::Aga => colours[at + 1..at + 4].copy_from_slice(&c),
                }
            }
            page.show(&colours, machine, &mut pic, 0);
            let pictures = Pictures::new(find(Kind::Panel, 0, 0)?, machine);
            let below = board(story, &pictures, &letters);
            for (i, d) in below.dots.iter().enumerate() {
                let [r, g, b] = colour(pictures.palette(), *d as usize, machine);
                pic.dot((i % WIDE) as i32, (PANEL_TOP + i / WIDE) as i32, [r, g, b, 255]);
            }
            out.push((if turn == 0 { id.clone() } else { format!("{id}-{turn}") }, pic));
        }
    }
    Ok(out)
}

/// The panel with all things in the satchel.
fn board(story: &Story, pictures: &Pictures, letters: &Letters) -> Page {
    let mut page = Page::new(WIDE, PANEL_HIGH);
    page.dots.fill(NIGHT);
    let sentence = b"Look at the lantern";
    let x = (WIDE - letters.width(Face::Big, sentence)) as i32 / 2;
    page.text(letters, Face::Big, sentence, x, 2, WARM);
    for (i, v) in story.verbs.iter().take(4).enumerate() {
        let b = panel::verb(i);
        page.rect(b, LINE);
        page.text(letters, Face::Small, v.label.as_bytes(), b.x as i32 + 5, b.y as i32 + 4, if i == 0 { WARM } else { PALE });
    }
    for i in 0..CELLS {
        let b = panel::cell(i);
        page.rect(b, if i == 1 { WARM } else { LINE });
        if i < story.items.len() {
            let icon = pictures.icon(i);
            page.cut(&Cut { words: 2, rows: ICON, dots: icon, finer: &[] }, b.x as i32 + 4, b.y as i32 + 4, false);
        }
    }
    page.rect(panel::MENU, LINE);
    page.text(letters, Face::Small, b"...", panel::MENU.x as i32 + 6, panel::MENU.y as i32 + 10, DIM);
    // The pointer is a sprite; here it lies in the panel.
    let p = pictures.pointer(0);
    for (x, y) in (0..16).flat_map(|y| (0..16).map(move |x| (x, y))) {
        let bit = |plane: usize| word(p, 4 + y * 4 + plane * 2) >> (15 - x) & 1;
        let c = bit(0) + bit(1) * 2;
        if c != 0 {
            page.dot(100 + x, 24 + y as i32, POINTER - 1 + c as u8);
        }
    }
    page
}
