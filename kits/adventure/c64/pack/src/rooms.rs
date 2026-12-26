//! Rooms as pictures of 40 x 18 cells.
//!
//! What a room shows depends on the states of its objects. Objects with layers that cover much of the picture (a light that goes on) have a
//! whole picture for each of their states; the layers of all others are lists of cells that are laid over it. A room wider than the
//! screen scrolls if it is drawn for the C64 (`retro-c64-scroll` of bevy-retro), else it has several such views side by side.

use crate::{
    Bytes, Res, Told,
    cart::Banks,
    hand::{self, Hand, plain},
    look::{self, CELLS, COLUMNS, Cell, Dot, HIGH, View, WIDE},
};
use adv_contract::{Layer, ObjectNow, Room, RoomKind, Scene, Stmt, Story};
use adv_view::{
    art::Art,
    flat::{self, Eye, owner},
    pixels::Pic,
};
use adv_pack::story::Names;
use retro_c64_cart::Full;
use retro_c64_picture::choose::{Scheme, Settings};
use retro_c64_scroll::{Numbers, Scroll, Thing};
use std::{
    collections::{BTreeMap, BTreeSet},
    path::Path,
};

/// Every state, or any in which it can be seen at all.
pub use retro_c64_scroll::{ANY, SEEN};
/// In place of the number of pictures: the bank of what [`Scroll::put`] made comes next.
pub const SCROLLS: u8 = 128;
/// The widest room that scrolls, in dots of the PC: the player has room for the 21 columns of it.
const WIDEST: i32 = 480;
/// From one view of a room to the next.
const STEP: i32 = 160;
/// The same as in player/player.h.
pub const PARTS: usize = 32;
/// So many cells of a layer make whole pictures of it.
const LARGE: usize = 240;
const MOST: usize = 12;

/// Objects and the states in which they are seen. Who is not in it can not be seen.
pub type States = Vec<(String, String)>;

/// A room as the C64 shows it.
pub struct RoomArt {
    pub id: String,
    pub look: String,
    /// Width of the room in floor units.
    pub wide: i32,
    /// Its base is drawn for the C64.
    pub hand: bool,
    pub settings: Settings,
    /// The pictures that can be drawn for it.
    pub files: Vec<File>,
    pub pictures: Vec<Picture>,
    /// It scrolls, and has no whole pictures.
    pub scroll: Option<Scroll>,
    /// What there is to see: the room at the start, then each other state of each thing.
    pub shots: Vec<Shot>,
}
/// A picture that can lie in `assets/rooms/<look>/c64`.
#[derive(Clone, Debug, serde::Serialize)]
pub struct File {
    /// Without `.png`; one that moves can have a picture for each step as well, `<name>-1.png` and on.
    pub name: String,
    pub frames: usize,
    /// Object and state that it is for; the base has neither.
    pub of: Option<String>,
    pub state: Option<String>,
    pub there: bool,
    /// The files that are taken for it, without `.png`, `_` as `-`.
    pub drawn: Vec<String>,
}
/// One whole picture, with what changes in it.
pub struct Picture {
    pub left: i32,
    /// Which objects must be in which states; `None`: any other.
    pub on: Vec<(String, Option<String>)>,
    pub ground: u8,
    cells: Vec<Cell>,
    broken: Broken,
    pub parts: Vec<PartArt>,
}
/// Cells with more colours than they can have, and those colours.
pub type Broken = BTreeMap<usize, Vec<u8>>;
pub struct PartArt {
    pub of: Option<String>,
    pub state: Option<String>,
    ticks: u8,
    frames: Vec<(Vec<(usize, Cell)>, Broken)>,
}
pub struct Shot {
    /// `bakery`, `bakery-oven-lit`, for a wide room with the left edge: `quay-160-crates-open`.
    pub name: String,
    pub left: i32,
    pub states: States,
    /// What is not as it is at the start of the game.
    pub other: Option<(String, String)>,
    pub pc: Pic,
    /// 160 x 144 of the sixteen colours.
    pub c64: Vec<u8>,
    pub broken: Broken,
}

impl RoomArt {
    /// So many things change in one picture of it.
    pub fn changes(&self) -> usize {
        self.pictures.iter().map(|p| p.parts.len()).chain(self.scroll.iter().map(Scroll::parts)).max().unwrap_or(0)
    }
    /// What the player shows of the room, dot by dot.
    pub fn seen(&self, left: i32, states: &States) -> (Vec<u8>, Broken) {
        if let Some(s) = &self.scroll {
            return s.seen(left, states);
        }
        let is = |o: &str| states.iter().find(|s| s.0 == o).map(|s| s.1.as_str());
        let fits = |p: &&Picture| {
            p.left == left && p.on.iter().all(|(o, s)| s.as_ref().is_none_or(|s| is(o).is_some_and(|now| s.is_empty() || now == s)))
        };
        let Some(p) = self.pictures.iter().find(fits) else { return (vec![0; WIDE * HIGH], Broken::new()) };
        let (mut cells, mut broken) = (p.cells.clone(), p.broken.clone());
        for part in &p.parts {
            let shows = part.of.as_ref().is_none_or(|o| is(o).is_some_and(|now| part.state.as_ref().is_none_or(|s| s == now)));
            let Some((over, wrong)) = part.frames.first().filter(|_| shows) else { continue };
            for (c, cell) in over {
                cells[*c] = *cell;
                broken.remove(c);
            }
            broken.extend(wrong.clone());
        }
        let mut dots = vec![0; WIDE * HIGH];
        for (nr, cell) in cells.iter().enumerate() {
            for (i, c) in cell.colours(p.ground).into_iter().enumerate() {
                dots[(nr / COLUMNS * 8 + i / 4) * WIDE + nr % COLUMNS * 4 + i % 4] = c;
            }
        }
        (dots, broken)
    }
}

/// One layer that belongs to an object, or that moves by itself.
struct Part {
    layer: Layer,
    of: Option<String>,
    /// Its picture is drawn for the C64: the names of the files, one for each frame.
    drawn: Vec<String>,
    /// The base that is drawn for the C64 shows it.
    in_base: bool,
}

struct Painter<'a> {
    story: &'a Story,
    names: &'a Names,
    art: &'a mut Art,
    id: &'a str,
    room: &'a Room,
    hand: Hand,
}

/// A name for what a layer is, as they have none that is theirs alone.
fn same(a: &Layer, b: &Layer) -> bool {
    a.file == b.file && a.at == b.at && a.state == b.state && a.of == b.of
}
fn plain_layer(parts: &[Part], l: &Layer) -> bool {
    !parts.iter().any(|p| same(&p.layer, l))
}

impl Painter<'_> {
    fn scene(&self, states: &States) -> Scene {
        let objects = self.room.objects.keys().map(|o| {
            let state = states.iter().find(|s| s.0 == *o);
            ObjectNow { id: o.clone(), state: state.map(|s| s.1.clone()).unwrap_or_default(), visible: state.is_some() }
        });
        Scene { room: self.id.into(), objects: objects.collect(), ..Scene::default() }
    }
    fn pc(&mut self, left: i32, states: &States, clock: f32, with: &dyn Fn(&Layer) -> bool) -> Pic {
        let mut pic = Pic::new(adv_view::WIDE, adv_view::HIGH);
        let scene = self.scene(states);
        flat::draw_more(&mut pic, self.story, &scene, self.art, Eye { x: left as f32, clock, zoom: 1 }, left as f32, with);
        pic
    }
    /// The room with those layers that `with` takes, seen from `left`, the objects in these states.
    fn seen(&mut self, left: i32, states: &States, clock: f32, parts: &[Part], with: &dyn Fn(&Layer) -> bool) -> View {
        if self.hand.base.is_none() {
            return look::view(&self.pc(left, states, clock, with));
        }
        let crop = |g: &hand::Grid, x: usize, y: usize| g.dots.get(y * g.wide + x + left as usize / 2).copied().flatten();
        let at = |i: usize| (i % WIDE, i / WIDE);
        let base = self.hand.base.as_ref();
        let mut out: Vec<Dot> = (0..WIDE * HIGH).map(|i| Dot::Is(base.and_then(|b| crop(b, at(i).0, at(i).1)).unwrap_or(0))).collect();
        for part in parts.iter().filter(|p| with(&p.layer)) {
            let now = part.of.as_ref().map(|o| states.iter().find(|s| s.0 == *o).map(|s| &s.1));
            let shows = now.is_none_or(|now| now.is_some_and(|now| part.layer.state.as_ref().is_none_or(|s| s == now)));
            if !shows {
                continue;
            }
            if !part.drawn.is_empty() {
                let nr = (clock * part.layer.fps.max(0.0)) as usize % part.drawn.len();
                if let Some(g) = self.hand.states.get(&part.drawn[nr]) {
                    out.iter_mut().enumerate().for_each(|(i, d)| *d = crop(g, at(i).0, at(i).1).map_or(*d, Dot::Is));
                }
            } else if !part.in_base {
                let without = look::view(&self.pc(left, states, clock, &|l| plain_layer(parts, l)));
                let alone = look::view(&self.pc(left, states, clock, &|l| plain_layer(parts, l) || same(l, &part.layer)));
                out.iter_mut().zip(without.dots.iter().zip(&alone.dots)).filter(|(_, (a, b))| a != b).for_each(|(d, (_, b))| *d = *b);
            }
        }
        View { wide: WIDE, dots: out }
    }
    /// The room as one that scrolls, if it is wide enough and drawn for the C64.
    fn scroll(&self, parts: &[Part], wide: i32) -> Option<Res<Scroll>> {
        let base = self.hand.base.as_ref().filter(|_| wide > 320)?;
        if wide % 8 != 0 {
            return Some(Err("its width is no multiple of 8".into()));
        }
        if wide > WIDEST {
            return Some(Err(format!("it is {wide} dots wide, and {WIDEST} are the most").into()));
        }
        let mut things = vec![];
        for part in parts.iter().filter(|p| !p.in_base) {
            let frames: Vec<_> = part.drawn.iter().filter_map(|d| self.hand.states.get(d).cloned()).collect();
            if frames.is_empty() {
                return Some(Err(format!("{} is not drawn for the C64", part.layer.file).into()));
            }
            let moves = part.layer.fps > 0.0 && frames.len() > 1;
            let ticks = if moves { (50.0 / part.layer.fps).round().clamp(1.0, 255.0) as u8 } else { 0 };
            let far = part.layer.drift != 1.0 && self.hand.far.is_some();
            things.push(Thing { of: part.of.clone(), state: part.layer.state.clone(), ticks, far, frames });
        }
        // What stands still on the far layer moves with it, too.
        let on_far = parts.iter().filter(|p| p.layer.drift != 1.0 && self.hand.far.is_some()).filter_map(|p| p.of.clone()).collect();
        Some(Scroll::new(base, self.hand.far.as_ref(), &things, on_far))
    }
    fn state(&self, name: &str) -> Res<u8> {
        Names::nr(&self.names.states, name)
    }
    /// At the start of the game.
    fn start(&self) -> States {
        self.room.objects.iter().filter(|(_, o)| !o.hidden).map(|(id, o)| (id.clone(), o.state.clone())).collect()
    }
    /// Everything that changes in the picture of the room.
    fn parts(&mut self, look: &str) -> Vec<Part> {
        let backdrop = self.art.backdrop(look);
        let start = self.start();
        let drawn_room = self.hand.base.is_some();
        let mut used: BTreeSet<String> = BTreeSet::new();
        let mut parts = vec![];
        for (layer, pic) in &backdrop.layers {
            let of = owner(layer, self.room).cloned();
            if pic.is_none() || !(of.is_some() || (layer.of.is_none() && layer.frames > 1 && layer.fps > 0.0)) {
                continue;
            }
            // The story never gives it that state.
            if of.is_some() && layer.state.as_ref().is_some_and(|s| self.state(s).is_err()) {
                continue;
            }
            let stem = plain(layer.file.rsplit('/').next().unwrap_or_default().trim_end_matches(".png"));
            let thing = |o: &str| plain(&layer.state.as_ref().map_or(o.to_owned(), |s| format!("{o}-{s}")));
            let mut names = vec![stem];
            names.extend(of.iter().chain(&layer.of).map(|o| thing(o)));
            let drawn = self.frames(&names, layer.frames.max(1) as usize);
            used.extend(drawn.iter().cloned());
            let at_start = of.as_ref().is_some_and(|o| start.iter().any(|s| s.0 == *o && layer.state.as_ref().is_none_or(|l| *l == s.1)));
            if drawn_room && drawn.is_empty() && !at_start {
                self.art
                    .warnings
                    .push(format!("room {}: rooms/{look}/c64 has no picture {}.png, the one of the PC is converted", self.id, names[0]));
            }
            parts.push(Part { layer: layer.clone(), of, in_base: drawn_room && drawn.is_empty() && at_start, drawn });
        }
        // A thing may change on the C64 where nothing is seen of it on the PC.
        for (id, o) in &self.room.objects {
            for state in self.names.states.clone() {
                let names: Vec<String> =
                    [Some(id), o.look.as_ref()].into_iter().flatten().map(|n| plain(&format!("{n}-{state}"))).collect();
                let drawn: Vec<String> = self.frames(&names, 1).into_iter().filter(|d| !used.contains(d)).collect();
                if !drawn.is_empty() {
                    used.extend(drawn.iter().cloned());
                    let layer = Layer {
                        file: format!("c64/{}.png", drawn[0]),
                        of: Some(id.clone()),
                        state: Some(state.clone()),
                        frames: 1,
                        ..Layer::default()
                    };
                    parts.push(Part { layer, of: Some(id.clone()), drawn, in_base: false });
                }
            }
        }
        for name in self.hand.states.keys().filter(|n| !used.contains(*n)) {
            self.art.warnings.push(format!("rooms/{look}/c64/{name}.png is not used: nothing in room {} has that name, or the story never gives it that state", self.id));
        }
        parts
    }
    /// Every picture that can be drawn for this room: its base, what moves in it, and each state that an object is ever given.
    fn files(&self, parts: &[Part]) -> Vec<File> {
        let there = self.hand.base.is_some();
        let base = there.then(|| "base".to_owned());
        let mut out = vec![File { name: "base".into(), frames: 1, of: None, state: None, there, drawn: base.into_iter().collect() }];
        for part in parts {
            let state = part.layer.state.clone();
            let name = match (&part.of, &state) {
                (Some(of), Some(state)) => format!("{of}-{state}"),
                (Some(of), None) => of.clone(),
                _ => part.layer.file.rsplit('/').next().unwrap_or_default().trim_end_matches(".png").to_owned(),
            };
            out.push(File {
                name: plain(&name),
                frames: part.layer.frames.max(1) as usize,
                of: part.of.clone(),
                state,
                there: !part.drawn.is_empty(),
                drawn: part.drawn.clone(),
            });
        }
        let mut given: Vec<(&String, &String)> = self.room.objects.iter().map(|(id, o)| (id, &o.state)).collect();
        adv_pack::story::every(self.story, &mut |s| {
            if let Stmt::State { object, to } = s {
                given.extend(self.room.objects.get_key_value(object).map(|o| (o.0, to)));
            }
        });
        given.sort();
        given.dedup();
        for (of, state) in given.into_iter().filter(|g| !g.1.is_empty()) {
            if !out.iter().any(|f| f.of.as_ref() == Some(of) && f.state.as_ref().is_none_or(|s| s == state)) {
                out.push(File {
                    name: plain(&format!("{of}-{state}")),
                    frames: 1,
                    of: Some(of.clone()),
                    state: Some(state.clone()),
                    there: false,
                    drawn: vec![],
                });
            }
        }
        out
    }
    /// The files of the first of these names that is there: one for all frames, or `name-1`, `name-2` ...
    fn frames(&self, names: &[String], frames: usize) -> Vec<String> {
        let has = |n: &String| self.hand.states.contains_key(n);
        for name in names {
            let each: Vec<String> = (1..=frames).map(|f| format!("{name}-{f}")).collect();
            if frames > 1 && each.iter().all(has) {
                return each;
            }
            if has(name) {
                return vec![name.clone(); frames];
            }
        }
        vec![]
    }
}

/// All rooms as pictures. What does not fit is told, and the others are made all the same. `only`: this room alone.
pub fn paint(story: &Story, names: &Names, art: &mut Art, assets: &Path, only: Option<&str>, told: &mut Told) -> Vec<RoomArt> {
    let mut out = vec![];
    for id in names.rooms.iter().filter(|r| only.is_none_or(|o| o == r.as_str())) {
        match paint_room(story, names, art, assets, id, told) {
            Ok(room) => out.push(room),
            Err(e) => told.faults.push(format!("room {id}: {e}")),
        }
    }
    out
}

fn paint_room(story: &Story, names: &Names, art: &mut Art, assets: &Path, id: &str, told: &mut Told) -> Res<RoomArt> {
    let room = &story.rooms[id];
    if room.kind == RoomKind::Space {
        return Err("it is a room in space (3D), and a C64 shows only flat rooms".into());
    }
    let look = if room.look.is_empty() { id } else { &room.look }.to_owned();
    let wide = (room.width.round() as i32).max(320);
    let mut hand = hand::read(assets, &look, (wide as usize).div_ceil(2))?;
    told.warnings.append(&mut hand.warnings);
    let settings = hand.settings;
    let mut p = Painter { story, names, art, id, room, hand };
    let parts = p.parts(&look);
    match p.scroll(&parts, wide) {
        Some(Ok(scroll)) => {
            told.warnings.extend(scroll.warnings.iter().map(|w| format!("room {id}: {w}")));
            let files = p.files(&parts);
            let mut out = RoomArt { id: id.into(), look, wide, hand: true, settings, files, pictures: vec![], scroll: Some(scroll), shots: vec![] };
            out.shots = shots(&mut p, &out, &parts, &[0, (wide - 320) / 16 * 8, wide - 320]);
            return Ok(out);
        }
        Some(Err(e)) => told.warnings.push(format!("room {id} does not scroll and is shown as several screens: {e}")),
        None => {}
    }
    let lefts: Vec<i32> = (0..).map(|v| v * STEP).take_while(|l| l - STEP < wide - 320).map(|l| l.min(wide - 320)).collect();
    // Objects with a picture for each of their states, and the colours of the room in all states together.
    let nothing = |l: &Layer| plain_layer(&parts, l);
    let mut large: BTreeSet<&String> = BTreeSet::new();
    let mut sheets = vec![];
    for left in &lefts {
        let bare = p.seen(*left, &vec![], 0.0, &parts, &nothing);
        for part in &parts {
            let states: States = part.of.iter().map(|o| (o.clone(), part.layer.state.clone().unwrap_or_default())).collect();
            let with = |l: &Layer| nothing(l) || same(l, &part.layer);
            let seen = p.seen(*left, &states, 0.0, &parts, &with);
            if let Some(of) = part.of.as_ref().filter(|_| bare.differs(&seen).len() > LARGE) {
                large.insert(of);
            }
            let mut sheet = seen.sheet();
            sheet.dots.iter_mut().zip(seen.dots.iter().zip(&bare.dots)).filter(|(_, (a, b))| a == b).for_each(|(d, _)| *d = None);
            sheets.push(sheet);
        }
        sheets.push(bare.sheet());
    }
    let scheme = Scheme::new(&sheets, settings, false);
    // All that they can be together, the most special first.
    let mut whole: Vec<Vec<(String, Option<String>)>> = vec![vec![]];
    for of in &large {
        let mut can: Vec<Option<String>> = vec![];
        for part in parts.iter().filter(|p| p.of.as_ref() == Some(*of)) {
            let one = Some(part.layer.state.clone().unwrap_or_default());
            if !can.contains(&one) {
                can.push(one);
            }
        }
        can.sort_by_key(|c| c.as_ref().map(|s| if s.is_empty() { SEEN } else { p.state(s).unwrap_or(253) }));
        can.push(None);
        whole = whole.iter().flat_map(|w| can.iter().map(|c| [w.clone(), vec![((*of).clone(), c.clone())]].concat())).collect();
    }
    if whole.len() > MOST || large.len() > 3 {
        let which = large.iter().map(|l| l.as_str()).collect::<Vec<_>>().join(", ");
        return Err(format!(
            "too many things that cover much of the picture ({which}): each needs a whole picture for each state, that would be {} and {MOST} are the most. Make their pictures smaller",
            whole.len()
        )
        .into());
    }
    let mut pictures = vec![];
    for left in &lefts {
        for on in &whole {
            pictures.push(picture(&mut p, *left, on, &parts, &large, &scheme));
        }
    }
    let mut out =
        RoomArt { id: id.into(), look, wide, hand: p.hand.base.is_some(), settings, files: p.files(&parts), pictures, scroll: None, shots: vec![] };
    out.shots = shots(&mut p, &out, &parts, &lefts);
    Ok(out)
}

fn shots(p: &mut Painter, room: &RoomArt, parts: &[Part], lefts: &[i32]) -> Vec<Shot> {
    let start = p.start();
    let mut out: Vec<Shot> = vec![];
    for left in lefts {
        let place = if lefts.len() > 1 { format!("{}-{left}", room.id) } else { room.id.clone() };
        let mut one = |name: String, states: States, other| {
            let (c64, broken) = room.seen(*left, &states);
            Shot { name, left: *left, pc: p.pc(*left, &states, 0.0, &|_| true), states, other, c64, broken }
        };
        let first = one(place.clone(), start.clone(), None);
        let mut known: BTreeSet<(String, String)> = start.iter().cloned().collect();
        let mut more = vec![];
        for part in parts {
            let Some(of) = &part.of else { continue };
            let other = (of.clone(), part.layer.state.clone().unwrap_or_default());
            if known.iter().any(|k| k.0 == other.0 && (other.1.is_empty() || k.1 == other.1)) {
                continue;
            }
            known.insert(other.clone());
            let states: States = start.iter().filter(|s| s.0 != *of).cloned().chain([other.clone()]).collect();
            let name = plain(&format!("{place}-{of}-{}", other.1)).trim_end_matches('-').to_owned();
            let shot = one(name, states, Some(other));
            // Out of sight from here.
            if shot.pc != first.pc || shot.c64 != first.c64 {
                more.push(shot);
            }
        }
        out.push(first);
        out.append(&mut more);
    }
    out
}

/// A room that scrolls into the cartridge; gives the bank with its table.
fn put_scroll(scroll: &Scroll, names: &Names, id: &str, banks: &mut Banks, told: &mut Told) -> Res<u8> {
    let numbers = Numbers { thing: &|n| Names::nr(&names.objects, n), state: &|n| Names::nr(&names.states, n) };
    let size = scroll.put(&numbers, banks).map_err(|e| if e.is::<Full>() { e } else { format!("room {id}: {e}").into() })?;
    let (columns, steps, writes) = (size.columns, size.steps, size.writes);
    let text = format!("{id}, which scrolls: {columns} columns, {} steps of the processor for one, at most {}; bytes written over it {writes:?}", steps.0, steps.1);
    told.sizes.push((text, size.bytes));
    Ok(size.bank)
}

/// The table: for each room a word with the place of its list from the table's beginning; the list: width of the room, number of pictures, then for each its
/// left edge, bank, and three pairs of an object and its state. The first that fits is shown. A room that scrolls: [`SCROLLS`] and a bank.
///
/// Each picture has a bank of its own: dots of 720 cells; their first two colours; their third; the ground colour; the number of
/// parts; for each part: object (255: none), state, pictures, ticks for each (0: it stands still), and where the list of the first picture lies
/// ($8000 on; the others behind it, all of the same length); a list is the number of cells, then for each the cell, its 8 dots and 2 colours.
pub fn make(names: &Names, all: &[RoomArt], banks: &mut Banks, told: &mut Told) -> Res<Vec<u8>> {
    let parts = all.iter().map(RoomArt::changes).max().unwrap_or(0);
    told.limit("things that change in one picture", parts, PARTS, "");
    let (pictures, free) = (all.iter().map(|r| r.pictures.len()).sum::<usize>(), banks.empty());
    if !told.limit("whole pictures of rooms", pictures, free, "") {
        let each = all.iter().map(|r| format!("{} {}", r.id, r.pictures.len())).collect::<Vec<_>>().join(", ");
        return Err(format!(
            "the rooms need {pictures} whole pictures ({each}), and the cartridge has room for {free}. A room needs one for each screen that it is wide, times the states of what covers much of it: make rooms narrower, or what changes smaller"
        )
        .into());
    }
    let mut heads = Bytes::default();
    let mut rest = Bytes::default();
    let mut largest = 0;
    let base = names.rooms.len() * 2;
    for id in &names.rooms {
        let room = all.iter().find(|r| r.id == *id).ok_or_else(|| format!("room {id} has no picture"))?;
        let mut list = Bytes::default();
        if let Some(scroll) = &room.scroll {
            let table = put_scroll(scroll, names, id, banks, told)?;
            list.w(room.wide as u16).b(SCROLLS).b(table);
        } else {
            list.w(room.wide as u16).b(room.pictures.len() as u8);
        }
        for picture in &room.pictures {
            let bytes = pack(names, id, picture)?;
            largest = largest.max(bytes.len());
            told.sizes.push((format!("{id} from {}, {:?}", picture.left, picture.on), bytes.len()));
            let place = banks.put(&{
                let mut b = bytes;
                b.resize(crate::cart::BANK, 0xff);
                b
            })?;
            list.w(picture.left as u16).b(place.bank);
            for i in 0..3 {
                match picture.on.get(i) {
                    Some((o, Some(s))) => {
                        let state = if s.is_empty() { SEEN } else { Names::nr(&names.states, s).unwrap_or(253) };
                        list.b(Names::nr(&names.objects, o)?).b(state)
                    }
                    _ => list.b(ANY).b(ANY),
                };
            }
        }
        heads.w((base + rest.0.len()) as u16);
        rest.all(&list.0);
    }
    told.limit("the largest picture with what changes in it", largest, crate::cart::BANK, "bytes");
    Ok([heads.0, rest.0].concat())
}

fn picture(
    p: &mut Painter,
    left: i32,
    on: &[(String, Option<String>)],
    parts: &[Part],
    large: &BTreeSet<&String>,
    scheme: &Scheme,
) -> Picture {
    let states: States = on.iter().filter_map(|s| Some((s.0.clone(), s.1.clone()?))).collect();
    let is_large = |part: &Part| part.of.as_ref().is_some_and(|o| large.contains(o));
    let ground_has = |l: &Layer| parts.iter().find(|p| same(&p.layer, l)).is_none_or(is_large);
    let bare = p.seen(left, &states, 0.0, parts, &ground_has);
    struct Seen<'a> {
        part: &'a Part,
        ticks: u8,
        frames: Vec<View>,
        cells: BTreeSet<usize>,
    }
    let mut all: Vec<Seen> = vec![];
    for part in parts.iter().filter(|p| !is_large(p)) {
        let mut now = states.clone();
        now.extend(part.of.iter().map(|o| (o.clone(), part.layer.state.clone().unwrap_or_default())));
        let with = |l: &Layer| ground_has(l) || same(l, &part.layer);
        let fps = part.layer.fps;
        let moves = fps > 0.0 && part.layer.frames > 1;
        let count = if moves { part.layer.frames } else { 1 };
        let frames: Vec<View> =
            (0..count).map(|f| p.seen(left, &now, if moves { (f as f32 + 0.5) / fps } else { 0.0 }, parts, &with)).collect();
        let cells: BTreeSet<usize> = frames.iter().flat_map(|v| bare.differs(v)).collect();
        if !cells.is_empty() {
            all.push(Seen { part, ticks: if moves { (50.0 / fps).round().clamp(1.0, 255.0) as u8 } else { 0 }, frames, cells });
        }
    }
    let mut drawn: Vec<&View> = vec![&bare];
    drawn.extend(all.iter().flat_map(|s| &s.frames));
    let bare_costs = bare.costs(scheme);
    let ground = bare_costs.ground(&drawn);
    let wrong =
        |v: &View, cells: &mut dyn Iterator<Item = usize>| -> Broken { cells.filter_map(|c| Some((c, v.broken(c, ground)?))).collect() };
    let called = |of: &Option<String>| of.clone().unwrap_or("something of the room".into());
    let mut made = vec![];
    for (i, s) in all.iter().enumerate() {
        // Each part is drawn as if it were alone on the ground, so two in one cell hide each other. Parts of one object are never seen together.
        for other in &all[..i] {
            let both = s.cells.intersection(&other.cells).count();
            if both > 0 && (s.part.of.is_none() || other.part.of != s.part.of) {
                p.art.warnings.push(format!(
                    "room {}: {} and {} share {both} cells of the picture, one hides the other there",
                    p.id,
                    called(&s.part.of),
                    called(&other.part.of)
                ));
            }
        }
        let frame = |v: &View| {
            let costs = v.costs(scheme);
            (s.cells.iter().map(|c| (*c, costs.cell(*c, ground))).collect(), wrong(v, &mut s.cells.iter().copied()))
        };
        made.push(PartArt {
            of: s.part.of.clone(),
            state: s.part.layer.state.clone(),
            ticks: s.ticks,
            frames: s.frames.iter().map(frame).collect(),
        });
    }
    let cells = (0..CELLS).map(|c| bare_costs.cell(c, ground)).collect();
    Picture { left, on: on.to_vec(), ground, cells, broken: wrong(&bare, &mut (0..CELLS)), parts: made }
}

/// The bytes of one picture in its bank.
fn pack(names: &Names, id: &str, picture: &Picture) -> Res<Vec<u8>> {
    let mut out = Bytes::default();
    let cells = &picture.cells;
    cells.iter().for_each(|c| _ = out.all(&c.dots));
    cells.iter().for_each(|c| _ = out.b(c.two));
    cells.iter().for_each(|c| _ = out.b(c.third));
    let mut heads = Bytes::default();
    let mut lists: Vec<Vec<u8>> = vec![];
    if picture.parts.len() > PARTS {
        return Err(format!("room {id}: {} things change in the picture, a C64 can have {PARTS} at most", picture.parts.len()).into());
    }
    for part in &picture.parts {
        let of = part.of.as_ref().map_or(Ok(ANY), |o| Names::nr(&names.objects, o))?;
        let state = match &part.state {
            _ if part.of.is_none() => ANY,
            Some(s) => Names::nr(&names.states, s)?,
            None => SEEN,
        };
        heads.b(of).b(state).b(part.frames.len() as u8).b(part.ticks).w(lists.iter().map(Vec::len).sum::<usize>() as u16);
        for (cells, _) in &part.frames {
            let mut list = Bytes::default();
            list.w(cells.len() as u16);
            for (c, cell) in cells {
                list.w(*c as u16).all(&cell.dots).b(cell.two).b(cell.third);
            }
            lists.push(list.0);
        }
    }
    out.b(picture.ground).b(picture.parts.len() as u8);
    // Where the lists begin is known only now.
    let first = crate::cart::WINDOW as usize + out.0.len() + heads.0.len();
    for h in heads.0.chunks_mut(6) {
        let at = first + u16::from_le_bytes([h[4], h[5]]) as usize;
        h[4..].copy_from_slice(&(at as u16).to_le_bytes());
    }
    out.all(&heads.0).all(&lists.concat());
    if out.0.len() > crate::cart::BANK {
        return Err(format!(
            "room {id}: the things that change cover too much of the picture: {} bytes, {} are the most. Make their pictures smaller, or use fewer frames",
            out.0.len(),
            crate::cart::BANK
        )
        .into());
    }
    Ok(out.0)
}
