//! People as sprites.

use crate::{
    Bytes, Res, Told,
    cart::{Banks, Place},
    choose::Scheme,
    fine::{self, CHANGES},
    hand::grid,
    look::{self, FINE, PERSON, Sprites},
    preview,
};
use adv_contract::{Sheet, Story};
use adv_view::{
    art::{Art, Figure, frame, read_sheet},
    pixels::{Pic, ink},
};
use ami_pack::{pictures::acts, story::Names};
use std::{
    collections::{BTreeMap, BTreeSet, HashMap},
    path::Path,
    sync::Arc,
};

/// A folder `c64` beside an actor's pictures (`actors/<folder>/c64`), with its own `sheet.json` and `sheet.png`, is used for the C64 in
/// place of them: drawn by hand. Nothing else is read from it. Cells of 48 x 42 (fine, with their zones) and of
/// 24 x 42 (wide dots) are the six sprites themselves and are taken dot for dot (docs/work/C64-FIGURE-SPEC.md); others are made smaller as
/// the PC's pictures are. Gives the zones too.
fn hand_made(assets: &Path, name: &str) -> Res<Option<(Figure, BTreeMap<u32, Vec<fine::Zone>>)>> {
    let dir = assets.join("actors").join(name).join("c64");
    if !dir.join("sheet.json").is_file() {
        return Ok(None);
    }
    let json = std::fs::read(dir.join("sheet.json"))?;
    let sheet = read_sheet(&json).map_err(|e| format!("{}: {e}", dir.display()))?;
    if is_exact(&sheet) && sheet.foot != foot(&sheet) {
        return Err(format!("{}: with cells of {} x {} `foot` must be {:?}", dir.display(), sheet.w, sheet.h, foot(&sheet)).into());
    }
    let zones = fine::zones(&json).map_err(|e| format!("{}: {e}", dir.display()))?;
    let mut pic = Pic::load(&dir.join("sheet.png"))?;
    let grid = grid(&pic).0;
    pic.dots.iter_mut().zip(grid.dots).for_each(|(d, c)| *d = c.map_or([0; 4], |c| ink(look::COLOURS[c as usize & 15])));
    Ok(Some((Figure { pic, sheet, ..Figure::default() }, zones)))
}

/// Where the foot must be in a cell that is drawn dot for dot: between the middle dots, below the last line.
pub fn foot(sheet: &Sheet) -> [f32; 2] {
    [sheet.w as f32 / 2.0, PERSON.1 as f32]
}
/// Its cells are the sprites, dot for dot.
pub fn is_exact(sheet: &Sheet) -> bool {
    is_fine(sheet) || (sheet.w as usize, sheet.h as usize) == PERSON
}
/// The same in single dots.
pub fn is_fine(sheet: &Sheet) -> bool {
    (sheet.w as usize, sheet.h as usize) == FINE
}
/// The dots of a cell drawn dot for dot, 48 in a line.
pub fn single(dots: &[Option<u8>]) -> Vec<Option<u8>> {
    let each = FINE.0 * FINE.1 / dots.len().max(1);
    dots.iter().flat_map(|d| std::iter::repeat_n(*d, each)).collect()
}
/// One cell of a sheet drawn dot for dot.
pub fn cell(pic: &Pic) -> Vec<Option<u8>> {
    grid(pic).0.dots
}

/// Somebody with the colours that they have on the C64.
pub struct Person {
    pub figure: Arc<Figure>,
    /// Drawn for the C64.
    pub hand: bool,
    /// Drawn dot for dot: see [`is_exact`].
    pub exact: bool,
    scheme: Option<Scheme>,
    can: u16,
    /// By the number of the picture.
    habits: BTreeMap<u32, look::Habit>,
    /// Those drawn in single dots, by the number of the picture and whether it is the mirrored one.
    fine: BTreeMap<(u32, bool), Sprites>,
}
impl Person {
    pub fn new(story: &Story, art: &mut Art, assets: &Path, actor: &str) -> Res<Person> {
        let made = art.figure(story, actor);
        let Some((figure, zones)) = hand_made(assets, &made.name)? else { return Ok(Person::dressed(false, made)) };
        let mut out = Person::dressed(true, Arc::new(figure));
        if !is_fine(&out.figure.sheet) {
            return Ok(out);
        }
        let all: BTreeSet<u32> = out.figure.sheet.clips.values().flat_map(|c| c.frames.iter().copied()).collect();
        for (nr, mirror) in all.into_iter().flat_map(|n| [(n, false), (n, true)]) {
            let zones = zones.get(&nr).ok_or_else(|| format!("{actor}: the sheet for the C64 has no zones for frame {nr} in `fine`"))?;
            let made = fine::sprites(&cell(&out.picture(nr, mirror).0), zones);
            let made = made.map_err(|e| format!("{actor}: frame {nr} of the sheet for the C64: {}", e.join("; ")))?;
            out.fine.insert((nr, mirror), made);
        }
        fine::agree(out.fine.values_mut());
        Ok(out)
    }
    /// The PC's pictures converted, whether or not there are others for the C64.
    pub fn converted(story: &Story, art: &mut Art, actor: &str) -> Person {
        Person::dressed(false, art.figure(story, actor))
    }
    fn dressed(hand: bool, figure: Arc<Figure>) -> Person {
        let exact = hand && is_exact(&figure.sheet);
        let mut out = Person { hand, exact, figure, scheme: None, can: u16::MAX, habits: BTreeMap::new(), fine: BTreeMap::new() };
        if exact {
            return out;
        }
        let mut all: Vec<u32> = out.figure.sheet.clips.values().flat_map(|c| c.frames.iter().copied()).collect();
        all.sort_unstable();
        all.dedup();
        let pictures: Vec<_> = all.iter().map(|n| out.picture(*n, false)).collect();
        // Pictures by hand have their colours.
        out.scheme = (!out.hand).then(|| look::dress(&pictures));
        let first: Vec<_> = all.iter().map(|n| out.sprites(*n, false).dots).collect();
        out.can = look::usual(&first);
        let mut views: BTreeMap<&str, BTreeSet<u32>> = BTreeMap::new();
        for (name, clip) in &out.figure.sheet.clips {
            views.entry(name.rsplit('_').next().unwrap_or_default()).or_default().extend(&clip.frames);
        }
        let mut habits = BTreeMap::new();
        for frames in views.values().filter(|_| !out.hand) {
            let some: Vec<_> = all.iter().zip(&pictures).filter(|(n, _)| frames.contains(n)).map(|p| p.1).collect();
            let habit = look::habit(&some, out.scheme.as_ref(), out.can);
            habits.extend(frames.iter().map(|n| (*n, habit)));
        }
        out.habits = habits;
        out
    }
    /// One picture of the sheet, and where the foot is in it.
    pub fn picture(&self, nr: u32, mirror: bool) -> (Pic, (f32, f32)) {
        let sheet = &self.figure.sheet;
        let r = frame(sheet, nr);
        let mut pic = Pic::new(r.w, r.h);
        pic.stretch(&self.figure.pic, r, 0.0, 0.0, r.w as f32, r.h as f32, mirror);
        (pic, (if mirror { r.w as f32 - sheet.foot[0] } else { sheet.foot[0] }, sheet.foot[1]))
    }
    pub fn sprites(&self, nr: u32, mirror: bool) -> Sprites {
        if let Some(made) = self.fine.get(&(nr, mirror)) {
            return made.clone();
        }
        let (pic, foot) = self.picture(nr, mirror);
        if self.exact {
            return look::exact(&cell(&pic));
        }
        look::person(&pic, foot, self.scheme.as_ref(), self.can, self.habits.get(&nr).copied())
    }
}

/// Bytes that the order has for a picture.
pub const ENTRY: usize = 6;
/// And for the changes of colour that pictures have in common.
pub const SET: usize = CHANGES * 3;

/// A word: where the changes of colour are, from the beginning of this table. For each actor a word: where their clips are; then the clips, ended by 255, then the order of the
/// pictures. A clip: its number, facing (front, back, left, right), pictures, whether it goes round, rate (pictures a tick, or for
/// `walk` one dot of the way, in 1/65536), where its order begins. The order has for each picture its bank, address, and where its corner
/// lies, seen from the foot; then the number of its changes. Those are two each, with the first line that may have the colour, the last that
/// may be without it, and sprite and colour. 255: no change; number 0 has none.
pub fn make(story: &Story, names: &Names, art: &mut Art, banks: &mut Banks, told: &mut Told, assets: &Path) -> Res<Vec<u8>> {
    let mut heads = Bytes::default();
    let mut rest = Bytes::default();
    let base = 2 + names.actors.len() * 2;
    let mut sets: Vec<[u8; SET]> = vec![[255, 255, 0, 255, 255, 0]];
    let (mut known, mut bytes): (HashMap<Vec<u8>, Place>, _) = (HashMap::new(), 0);
    for actor in &names.actors {
        let who = Person::new(story, art, assets, actor)?;
        let sheet = &who.figure.sheet;
        if who.hand && !who.exact {
            told.warnings.push(format!(
                "{actor}: the sheet for the C64 has cells of {} x {}, not 48 x 42 or 24 x 42, so it is made smaller by machine",
                sheet.w, sheet.h
            ));
        }
        if who.exact {
            let all: BTreeSet<u32> = sheet.clips.values().flat_map(|c| c.frames.iter().copied()).collect();
            let wrong = all.iter().filter(|n| preview::person(&who.sprites(**n, false)) != single(&cell(&who.picture(**n, false).0)));
            let wrong: Vec<String> = wrong.map(u32::to_string).collect();
            if !wrong.is_empty() {
                told.warnings.push(format!(
                    "{actor}: the sprites can not show frame {} of the sheet for the C64 as drawn (see `c64-pack figure check`)",
                    wrong.join(", ")
                ));
            }
        }
        let mut clips = Bytes::default();
        let mut order = Bytes::default();
        let mut have = vec![];
        for (clip, view) in acts(story, actor) {
            // What the sheet does not have looks like standing.
            let Some(c) = sheet.clips.get(&format!("{clip}_{view}")).filter(|c| !c.frames.is_empty()) else { continue };
            let nr = names.clips.iter().position(|n| *n == clip).ok_or_else(|| format!("{actor}: a clip `{clip}`"))?;
            let rate = if clip == "walk" && sheet.pace > 0.0 { c.fps / sheet.pace } else { c.fps / 50.0 };
            let facings: &[(u8, bool)] = match view {
                "front" => &[(0, false)],
                "back" => &[(1, false)],
                _ => &[(2, true), (3, false)],
            };
            for (facing, mirror) in facings {
                have.push((
                    nr as u8,
                    *facing,
                    c.frames.len() as u8,
                    c.again as u8,
                    (rate as f64 * 65536.0).ceil().min(65535.0) as u16,
                    order.0.len(),
                ));
                for n in &c.frames {
                    let Sprites { dots, corner, changes } = who.sprites(*n, *mirror);
                    let place = match known.get(&dots[..]) {
                        Some(p) => *p,
                        None => {
                            // Not across the middle of the bank: nothing asks for that, but it costs nothing either.
                            let p = banks.put(&dots)?;
                            bytes += dots.len();
                            known.insert(dots.to_vec(), p);
                            p
                        }
                    };
                    let mut set = sets[0];
                    set.chunks_exact_mut(3).zip(&changes).for_each(|(s, c)| s.copy_from_slice(&[c.may, c.must, c.sprite << 4 | c.colour]));
                    let nr = sets.iter().position(|s| *s == set).unwrap_or(sets.len());
                    if nr == sets.len() {
                        sets.push(set);
                    }
                    let nr = u8::try_from(nr).map_err(|_| format!("{actor}: more than 255 ways to change the colours"))?;
                    order.at(place).b(corner.0 as u8).b(corner.1 as u8).b(nr);
                }
            }
        }
        let at = base + rest.0.len();
        let order_at = at + have.len() * 8 + 1;
        for (nr, facing, count, again, rate, first) in have {
            clips.b(nr).b(facing).b(count).b(again).w(rate).w((order_at + first) as u16);
        }
        clips.b(255);
        heads.w(at as u16);
        rest.all(&clips.0).all(&order.0);
    }
    told.sizes.push((format!("{} pictures of people", known.len()), bytes));
    let mut out = Bytes::default();
    out.w((base + rest.0.len()) as u16).all(&heads.0).all(&rest.0).all(&sets.concat());
    Ok(out.0)
}
