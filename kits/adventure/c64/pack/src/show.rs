//! `c64-pack look` and `c64-pack sheet`: what a game looks like on the C64, for eyes and for programs.

use crate::{
    Res, Told,
    look::{self, COLUMNS, FINE, HIGH, WIDE},
    paint,
    people::Person,
    preview::{self, Clip, Console},
    rooms::{self, File, PARTS, RoomArt, Shot},
    sheet::{self, BOX},
};
use adv_contract::Story;
use adv_view::{
    art::Art,
    flat,
    pixels::{Pic, Rect, ink},
};
use ami_pack::story::Names;
use retro_c64_picture::choose::Settings;
use serde::Serialize;
use std::{collections::BTreeMap, path::Path};

/// What `report.json` says.
#[derive(Serialize)]
pub struct Report {
    /// The sixteen by number, as `colours` and `ground` have them.
    pub names: Vec<&'static str>,
    /// Below this, something can hardly be made out: see [`ShotReport::clear`].
    pub hard: f32,
    pub faults: Vec<String>,
    pub warnings: Vec<String>,
    pub rooms: Vec<RoomReport>,
}
#[derive(Serialize)]
pub struct RoomReport {
    pub id: String,
    /// The folder below `assets/rooms`.
    pub look: String,
    /// How wide a picture for the C64 has to be; they are all 144 high.
    pub wide: usize,
    /// Its base is drawn for the C64.
    pub hand: bool,
    pub settings: Settings,
    pub whole_pictures: usize,
    /// How many things change in the picture that has the most of them, and how many can.
    pub parts: usize,
    pub parts_most: usize,
    /// The names that pictures in `assets/rooms/<look>/c64` can have.
    pub files: Vec<File>,
    pub shots: Vec<ShotReport>,
}
#[derive(Serialize)]
pub struct ShotReport {
    /// `<name>-pc.png`, `<name>-c64.png`, `<name>-marked.png` and `<name>-things.png` lie beside the report.
    pub name: String,
    pub left: i32,
    /// The object and state that differ from the start of the game.
    pub other: Option<(String, String)>,
    pub broken: Vec<Broken>,
    /// Of each object that is seen: how much of its shapes is left, from 0 to 1; below [`HARD`] it can hardly be told from what is around it.
    /// Empty when the room is drawn for the C64: its shapes are others on purpose.
    pub clear: BTreeMap<String, f32>,
    /// How much of what changes is seen to change.
    pub change: Option<f32>,
    /// How many dots of the C64's picture change.
    pub dots: Option<usize>,
    /// Where each object that is seen can be clicked: x, y, width, height in this picture, in dots of the PC (320 x 180).
    pub things: BTreeMap<String, [i32; 4]>,
    /// The same as `clear`, of the cartridge that was given to compare with.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub before: Option<BTreeMap<String, f32>>,
}
#[derive(Serialize)]
pub struct Broken {
    pub column: usize,
    pub row: usize,
    pub colours: Vec<u8>,
}
/// See [`ShotReport::clear`].
pub const HARD: f32 = 0.65;

/// A line is where two dots side by side differ that much.
const LINE: f32 = 0.11;

fn far(a: [f32; 3], b: [f32; 3]) -> f32 {
    a.iter().zip(b).map(|(a, b)| (a - b).powi(2)).sum::<f32>().sqrt()
}
struct Seen {
    pc: Vec<[f32; 3]>,
    c64: Vec<[f32; 3]>,
    dots: Vec<u8>,
}
impl Seen {
    fn new(pc: &Pic, c64: &[u8]) -> Seen {
        let all = look::palette();
        Seen { pc: look::view(pc).labs(), c64: c64.iter().map(|c| all[*c as usize & 15]).collect(), dots: c64.to_vec() }
    }
    /// How much of the shapes that the PC has in this box are there on the C64, window by window: 1 is all, 0 nothing.
    fn clear(&self, area: &Rect) -> Option<f32> {
        const SIDE: usize = 7;
        let k = HIGH as f32 / adv_view::HIGH as f32;
        let (l, r) = ((area.x / 2 - 1).max(0) as usize, ((area.x + area.w) / 2 + 1).clamp(0, WIDE as i32) as usize);
        let (t, b) = (((area.y as f32 * k) as i32 - 1).max(0) as usize, (((area.y + area.h) as f32 * k) as usize + 1).min(HIGH));
        let (mut all, mut kept) = (0.0, 0.0);
        for (y, x) in (t..b.saturating_sub(SIDE - 1).max(t + 1))
            .step_by(2)
            .flat_map(|y| (l..r.saturating_sub(SIDE - 1).max(l + 1)).step_by(2).map(move |x| (y, x)))
        {
            let dots: Vec<usize> = (y..(y + SIDE).min(b)).flat_map(|y| (x..(x + SIDE).min(r)).map(move |x| y * WIDE + x)).collect();
            let n = dots.len() as f32;
            let middle = |of: &[[f32; 3]]| -> [f32; 3] { std::array::from_fn(|c| dots.iter().map(|i| of[*i][c]).sum::<f32>() / n) };
            let (ma, mb) = (middle(&self.pc), middle(&self.c64));
            let (mut aa, mut bb, mut ab) = (0.0f32, 0.0f32, 0.0f32);
            for (i, c) in dots.iter().flat_map(|i| (0..3).map(move |c| (*i, c))) {
                let (a, b) = (self.pc[i][c] - ma[c], self.c64[i][c] - mb[c]);
                aa += a * a;
                bb += b * b;
                ab += a * b;
            }
            // Where the PC shows an even area there is nothing to lose.
            let much = (aa / n).sqrt();
            if much > 0.02 {
                all += much;
                kept += much * ab.max(0.0) / (aa * bb).sqrt().max(1e-6);
            }
        }
        (all > 0.0).then(|| kept / all)
    }
    /// Of the dots that are others than in `first` on the PC, how many are so on the C64.
    fn change(&self, first: &Seen) -> Option<f32> {
        let is: Vec<usize> = (0..self.pc.len()).filter(|i| far(self.pc[*i], first.pc[*i]) > LINE).collect();
        (!is.is_empty()).then(|| is.iter().filter(|i| far(self.c64[**i], first.c64[**i]) > LINE * 0.7).count() as f32 / is.len() as f32)
    }
}

/// The boxes of the things that are seen in this shot, in dots of the PC's picture.
fn areas(story: &Story, room: &str, shot: &Shot, drifts: &BTreeMap<String, f32>) -> Vec<(String, Rect)> {
    let is = |id: &str| shot.states.iter().any(|s| s.0 == id);
    let mut out = vec![];
    for (id, o) in story.rooms[room].objects.iter().filter(|o| is(o.0)) {
        let (l, t, r, b) = (o.area.x, o.area.y, o.area.x + o.area.w, o.area.y + o.area.h);
        let gone = shot.left as f32 * drifts.get(id).copied().unwrap_or(1.0);
        let (l, r) = ((l - gone).max(0.0), (r - gone).min(adv_view::WIDE as f32));
        if r - l > 4.0 && b > t {
            out.push((id.clone(), Rect::new(l as i32, t as i32, (r - l) as i32, (b - t) as i32)));
        }
    }
    out
}

/// All that `look` and `sheet` need of a game.
pub struct Game<'a> {
    pub story: &'a Story,
    pub assets: &'a Path,
    pub names: Names,
    art: Art,
    pub told: Told,
}
impl<'a> Game<'a> {
    pub fn new(story: &'a Story, assets: &'a Path) -> Game<'a> {
        Game { story, assets, names: Names::new(story), art: Art::new(assets), told: Told::default() }
    }
    pub fn rooms(&mut self, only: Option<&str>) -> Vec<RoomArt> {
        rooms::paint(self.story, &self.names, &mut self.art, self.assets, only, &mut self.told)
    }

    fn report(&mut self, all: &[RoomArt], old: Option<&Console>) -> Report {
        let rooms = all.iter().map(|room| {
            let layers = &self.art.backdrop(&room.look).layers;
            // A picture drawn for the C64 is one layer, so nothing in it drifts, unless it scrolls: then its far layer lags behind by half.
            let drifts = layers.iter().filter(|l| l.0.drift != 1.0 && !room.hand);
            let drifts = drifts.filter_map(|l| Some((flat::owner(&l.0, &self.story.rooms[&room.id])?.clone(), l.0.drift)));
            let far = room.scroll.iter().flat_map(|s| &s.far).map(|o| (o.clone(), 0.5));
            let drifts = drifts.chain(far).collect();
            let mut first: Option<(i32, Seen)> = None;
            let mut shots = vec![];
            for shot in &room.shots {
                let seen = Seen::new(&shot.pc, &shot.c64);
                let boxes = areas(self.story, &room.id, shot, &drifts);
                let measure = |s: &Seen| boxes.iter().filter_map(|(id, r)| Some((id.clone(), s.clear(r)?))).collect::<BTreeMap<_, _>>();
                let first_is = first.as_ref().filter(|f| f.0 == shot.left && shot.other.is_some());
                let change = first_is.filter(|_| !room.hand).and_then(|f| seen.change(&f.1));
                let dots = first_is.map(|f| seen.dots.iter().zip(&f.1.dots).filter(|(a, b)| a != b).count());
                let before =
                    old.and_then(|o| o.room(&self.names, &room.id, shot.left, &shot.states)).map(|c| measure(&Seen::new(&shot.pc, &c)));
                let broken = shot
                    .broken
                    .iter()
                    .map(|(c, colours)| Broken { column: c % COLUMNS, row: c / COLUMNS, colours: colours.clone() })
                    .collect();
                shots.push(ShotReport {
                    name: shot.name.clone(),
                    left: shot.left,
                    other: shot.other.clone(),
                    broken,
                    clear: if room.hand { BTreeMap::new() } else { measure(&seen) },
                    change,
                    dots,
                    things: boxes.iter().map(|(id, r)| (id.clone(), [r.x, r.y, r.w, r.h])).collect(),
                    before,
                });
                if shot.other.is_none() {
                    first = Some((shot.left, seen));
                }
            }
            RoomReport {
                id: room.id.clone(),
                look: room.look.clone(),
                wide: (room.wide as usize).div_ceil(2),
                hand: room.hand,
                settings: room.settings,
                whole_pictures: room.pictures.len(),
                parts: room.changes(),
                parts_most: PARTS,
                files: room.files.clone(),
                shots,
            }
        });
        let rooms = rooms.collect();
        self.told.warnings.append(&mut self.art.warnings);
        Report {
            names: (0..16).map(paint::name).collect(),
            hard: HARD,
            faults: self.told.faults.clone(),
            warnings: self.told.warnings.clone(),
            rooms,
        }
    }
}

/// Writes the pictures of all rooms, or of `only` one, and `report.json`.
pub fn look(story: &Story, assets: &Path, only: Option<&str>, to: &Path) -> Res<Report> {
    if let Some(room) = only.filter(|r| !story.rooms.contains_key(*r)) {
        return Err(format!("the story has no room {room}").into());
    }
    std::fs::create_dir_all(to)?;
    let mut game = Game::new(story, assets);
    let rooms = game.rooms(only);
    for shot in rooms.iter().flat_map(|r| &r.shots) {
        let file = |what: &str| to.join(format!("{}-{what}.png", shot.name));
        shot.pc.save(&file("pc"))?;
        let mut pic = sheet::fill(&sheet::shown(&shot.c64, WIDE), BOX.0, BOX.1);
        pic.save(&file("c64"))?;
        sheet::mark(&mut pic, shot.broken.keys().map(|c| (c % COLUMNS, c / COLUMNS)), COLUMNS);
        pic.save(&file("marked"))?;
    }
    let report = game.report(&rooms, None);
    for (shot, told) in rooms.iter().flat_map(|r| &r.shots).zip(report.rooms.iter().flat_map(|r| &r.shots)) {
        let mut pic = sheet::fill(&sheet::shown(&shot.c64, WIDE), BOX.0, BOX.1);
        sheet::name(&mut pic, &told.things);
        pic.save(&to.join(format!("{}-things.png", shot.name)))?;
    }
    std::fs::write(to.join("report.json"), serde_json::to_vec_pretty(&report)?)?;
    Ok(report)
}

/// PC, before, now. `old`: a cartridge of the same story.
pub fn sheet(story: &Story, assets: &Path, old: Option<&[u8]>, only: Option<&str>) -> Res<(Pic, Report)> {
    let old = old.map(Console::new).transpose()?;
    let mut game = Game::new(story, assets);
    let rooms = game.rooms(only);
    let report = game.report(&rooms, old.as_ref());
    let mut out = sheet::Sheet { heads: vec!["PC".into(), "C64 BEFORE".into(), "C64 NOW".into()], rows: vec![] };
    if old.is_none() {
        out.heads.remove(1);
    }
    let c64 = |dots: &[u8]| Some(sheet::fill(&sheet::shown(dots, WIDE), BOX.0, BOX.1));
    for (room, told) in rooms.iter().zip(&report.rooms) {
        for (shot, told) in room.shots.iter().zip(&told.shots) {
            let mut pics = vec![Some(sheet::fill(&shot.pc, BOX.0, BOX.1)), c64(&shot.c64)];
            if let Some(o) = &old {
                pics.insert(1, o.room(&game.names, &room.id, shot.left, &shot.states).and_then(|d| c64(&d)));
            }
            out.rows.push((shot.name.clone(), pics, vec![hard(told, room.hand)]));
        }
    }
    if only.is_none() {
        for (nr, actor) in game.names.actors.clone().iter().enumerate() {
            let who = Person::new(story, &mut game.art, assets, actor)?;
            out.rows.push((actor.clone(), poses(&who, &game.names, old.as_ref().map(|o| o.clips(nr))), vec![]));
        }
    }
    Ok((out.picture(), report))
}

fn hard(shot: &ShotReport, hand: bool) -> String {
    if hand {
        return format!("drawn for the C64{}", shot.dots.map(|d| format!("; {d} dots change")).unwrap_or_default());
    }
    let list = |all: &BTreeMap<String, f32>| {
        let names: Vec<&str> = all.iter().filter(|c| *c.1 < HARD).map(|c| c.0.as_str()).collect();
        if names.is_empty() { "nothing".into() } else { names.join(", ") }
    };
    let before = shot.before.as_ref().map(|b| format!("; before: {}", list(b))).unwrap_or_default();
    format!("hard to make out: {}{before}", list(&shot.clear))
}

/// Somebody from the front, from behind, from the side and walking.
fn poses(who: &Person, names: &Names, old: Option<Vec<Clip>>) -> Vec<Option<Pic>> {
    const K: i32 = 3;
    let (wide, high) = (BOX.0 / 5, 64 * K);
    let floor = high - 6 * K;
    let empty = || {
        let mut pic = Pic::new(BOX.0, high);
        pic.fill(ink(0x707070));
        pic
    };
    let (mut pc, mut before, mut now) = (empty(), empty(), empty());
    let sheet = &who.figure.sheet;
    let poses = [("stand", "front", 0u8), ("stand", "back", 1), ("stand", "side", 3), ("walk", "side", 3), ("talk", "front", 0)];
    for (i, (clip, view, facing)) in poses.into_iter().enumerate() {
        let Some(nr) = sheet.clips.get(&format!("{clip}_{view}")).and_then(|c| c.frames.first()) else { continue };
        let middle = wide * i as i32 + wide / 2;
        let (pic, foot) = who.picture(*nr, false);
        let k = K as f32;
        // Drawn dot for dot, all 48 single dots of a cell are as wide as those of the PC.
        let (kx, ky) = if who.exact { (k * 48.0 / sheet.w as f32, k * 1.25) } else { (k, k) };
        let (x, y) = (middle as f32 - foot.0 * kx, floor as f32 - foot.1 * ky);
        pc.stretch(&pic, pic.whole(), x, y, pic.w as f32 * kx, pic.h as f32 * ky, false);
        // Three dots of these are as high as 3.75 of the PC's.
        let stand = |to: &mut Pic, sprites: &look::Sprites| {
            let mut small = Pic::new(FINE.0 as i32, FINE.1 as i32);
            sheet::stand(&mut small, &preview::person(sprites), 0, 0, 1, 1);
            let (w, h) = (small.w as f32 * k, small.h as f32 * k * 1.25);
            to.stretch(&small, small.whole(), middle as f32 - w / 2.0, floor as f32 - h, w, h, false);
        };
        stand(&mut now, &who.sprites(*nr, false));
        let clip = names.clips.iter().position(|c| *c == clip).map(|c| c as u8);
        if let Some(f) = old.iter().flatten().find(|c| Some(c.0) == clip && c.1 == facing).and_then(|c| c.2.first()) {
            stand(&mut before, f);
        }
    }
    match old {
        Some(_) => vec![Some(pc), Some(before), Some(now)],
        None => vec![Some(pc), Some(now)],
    }
}
