//! People as sprites.

use crate::{
    Bytes, Res, Told,
    cart::{Banks, Place},
    fine::{self, CHANGES},
    hand::grid,
    look::{self, STYLE, Sprites},
    preview,
};
use adv_contract::{Sheet, Story};
use adv_view::{
    art::{Art, Figure, read_sheet},
    pixels::{Pic, ink},
};
use ami_pack::{pictures::acts, story::Names};
use retro_c64_picture::figures::{self, Clip, Zones};
use std::{
    collections::{BTreeSet, HashMap},
    path::Path,
    sync::Arc,
};

/// A folder `c64` beside an actor's pictures (`actors/<folder>/c64`), with its own `sheet.json` and `sheet.png`, is used for the C64 in
/// place of them: drawn by hand. Nothing else is read from it. Cells of 48 x 42 (fine, with their zones) and of
/// 24 x 42 (wide dots) are the six sprites themselves and are taken dot for dot (docs/work/C64-FIGURE-SPEC.md); others are made smaller as
/// the PC's pictures are. Gives the zones too.
fn hand_made(assets: &Path, name: &str) -> Res<Option<(Figure, Zones)>> {
    let dir = assets.join("actors").join(name).join("c64");
    if !dir.join("sheet.json").is_file() {
        return Ok(None);
    }
    let json = std::fs::read(dir.join("sheet.json"))?;
    let sheet = read_sheet(&json).map_err(|e| format!("{}: {e}", dir.display()))?;
    let (exact, foot) = (plain(&sheet).is_exact(), plain(&sheet).right_foot());
    if exact && sheet.foot != foot {
        return Err(format!("{}: with cells of {} x {} `foot` must be {foot:?}", dir.display(), sheet.w, sheet.h).into());
    }
    let zones = fine::zones(&json).map_err(|e| format!("{}: {e}", dir.display()))?;
    let mut pic = Pic::load(&dir.join("sheet.png"))?;
    let grid = grid(&pic).0;
    pic.dots.iter_mut().zip(grid.dots).for_each(|(d, c)| *d = c.map_or([0; 4], |c| ink(look::COLOURS[c as usize & 15])));
    Ok(Some((Figure { pic, sheet, ..Figure::default() }, zones)))
}

/// The same sheet for `retro-c64-picture`.
pub fn plain(sheet: &Sheet) -> figures::Sheet {
    let clip = |(name, c): (&adv_contract::Name, &adv_contract::SheetClip)| (name.to_string(), Clip { frames: c.frames.clone(), fps: c.fps });
    figures::Sheet { w: sheet.w, h: sheet.h, columns: sheet.columns, foot: sheet.foot, clips: sheet.clips.iter().map(clip).collect() }
}

/// Somebody with the colours that they have on the C64.
pub struct Person {
    pub figure: Arc<Figure>,
    /// Drawn for the C64.
    pub hand: bool,
    /// Drawn dot for dot.
    pub exact: bool,
    made: figures::Figure,
}
impl Person {
    pub fn new(story: &Story, art: &mut Art, assets: &Path, actor: &str) -> Res<Person> {
        let pcs = art.figure(story, actor);
        let Some((figure, zones)) = hand_made(assets, &pcs.name)? else { return Ok(Person::of(pcs)) };
        let made = figures::Figure::drawn(figure.pic.clone(), plain(&figure.sheet), &zones, STYLE).map_err(|e| format!("{actor}: {e}"))?;
        Ok(Person { figure: Arc::new(figure), hand: true, exact: made.exact, made })
    }
    /// The PC's pictures converted, whether or not there are others for the C64.
    pub fn converted(story: &Story, art: &mut Art, actor: &str) -> Person {
        Person::of(art.figure(story, actor))
    }
    fn of(figure: Arc<Figure>) -> Person {
        let made = figures::Figure::converted(figure.pic.clone(), plain(&figure.sheet), STYLE);
        Person { figure, hand: false, exact: false, made }
    }
    /// One picture of the sheet, and where the foot is in it.
    pub fn picture(&self, nr: u32, mirror: bool) -> (Pic, (f32, f32)) {
        self.made.picture(nr, mirror)
    }
    pub fn sprites(&self, nr: u32, mirror: bool) -> Sprites {
        self.made.sprites(nr, mirror)
    }
}

pub use retro_c64_picture::figures::{cell, single};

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
