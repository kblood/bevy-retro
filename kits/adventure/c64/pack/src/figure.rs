//! `c64-pack figure`: whether a sheet of a person drawn for the C64 will be seen as it is drawn, and sheets to begin with.
//! What a sheet must be like is in docs/work/C64-FIGURE-SPEC.md. The answer comes from what the cartridge is made with: a picture is
//! right when the sprites give every dot of it back.

use crate::{
    Res,
    fine,
    look::{self, Dots, FINE, PERSON, STYLE},
    people::{self, Person, single},
    preview, sheet,
};
use adv_contract::{Sheet, SheetClip, Story};
use adv_view::{
    art::{Art, frame, read_sheet},
    letters::{self, Face},
    pixels::{Pic, Rect, ink},
};
use ami_pack::pictures::acts;
use retro_c64_picture::figures::{self, Wanted, put};
use std::{
    collections::{BTreeMap, BTreeSet},
    path::Path,
};

/// How large a dot is in the pictures to look at.
const DOT: (i32, i32) = (4, 4);
const GAP: i32 = 12;
const TITLE: i32 = 20;
/// No colour of the C64, so that every one of them can be told from it.
const BEHIND: u32 = 0x5a7088;

/// What a sheet is like.
#[derive(Default)]
pub struct Verdict {
    /// The C64 would show something else than what is drawn, or lacks something.
    pub faults: Vec<String>,
    /// It is shown as it is drawn, but look at it.
    pub notes: Vec<String>,
    /// Large, as the C64 shows it; dots that come out different have a frame.
    pub view: Option<Pic>,
    /// The sheet as the C64 shows it, dot for dot: this one keeps the rules of the sprites.
    pub shown: Option<Pic>,
}

/// The clips that a story needs of somebody, as a sheet calls them.
pub fn needs(story: &Story, actor: &str) -> Vec<String> {
    acts(story, actor).into_iter().map(|(clip, view)| format!("{clip}_{view}")).collect()
}

/// `needs`: what [`needs`] says, if it is known who this is.
pub fn check(sheet_json: &[u8], pic: &Pic, needs: Option<&[String]>) -> Verdict {
    let sheet = match read_sheet(sheet_json) {
        Ok(s) => s,
        Err(e) => return Verdict { faults: vec![format!("sheet.json: {e}")], ..Verdict::default() },
    };
    let together = ["side", "front", "back"].map(|v| (v.to_owned(), ["stand", "walk", "talk"].map(|c| format!("{c}_{v}")).to_vec()));
    let wanted = Wanted { needs, together: together.to_vec() };
    let told = figures::check(&people::plain(&sheet), fine::read(sheet_json).map_err(|e| e.to_string()), pic, &wanted, &STYLE);
    let mut out = Verdict { faults: told.faults, notes: told.notes, view: None, shown: told.shown };
    if out.shown.is_some() {
        let rows = pic.h / sheet.h as i32;
        out.view = Some(view(&sheet, rows, |nr| told.drawn.get(&nr).map(|d| (single(&d.1), single(&d.0)))));
    }
    out
}

/// All cells of a sheet, large, with their numbers and clips. `of`: the dots to show, 48 in a line, and what they should have been.
fn view(sheet: &Sheet, rows: i32, of: impl Fn(u32) -> Option<(Dots, Dots)>) -> Pic {
    let mut out = board(sheet, rows);
    for nr in 0..sheet.columns * rows as u32 {
        let Some((now, was)) = of(nr) else { continue };
        let (x, y) = corner(sheet, nr);
        sheet::stand(&mut out, &now, x, y, DOT.0, DOT.1);
        for i in (0..now.len()).filter(|i| was[*i] != now[*i]) {
            let (dx, dy) = ((i % FINE.0) as i32 * DOT.0, (i / FINE.0) as i32 * DOT.1);
            out.frame(Rect::new(x + dx, y + dy, DOT.0, DOT.1), ink(0xff00ff));
        }
    }
    out
}
fn big() -> (i32, i32) {
    (FINE.0 as i32 * DOT.0, FINE.1 as i32 * DOT.1)
}
fn corner(sheet: &Sheet, nr: u32) -> (i32, i32) {
    let columns = sheet.columns.max(1);
    let (w, h) = big();
    (GAP + (nr % columns) as i32 * (w + GAP), GAP + TITLE + (nr / columns) as i32 * (h + GAP + TITLE))
}
/// The empty places, with marks where the sprites meet or usually begin and end: a quarter, the middle, three quarters, and line 21.
fn board(sheet: &Sheet, rows: i32) -> Pic {
    let (w, h) = big();
    let mut out = Pic::new(GAP + sheet.columns as i32 * (w + GAP), GAP + rows * (h + GAP + TITLE));
    out.fill(ink(0x24242c));
    let mut names: BTreeMap<u32, Vec<&str>> = BTreeMap::new();
    for (clip, c) in &sheet.clips {
        for n in c.frames.iter().collect::<BTreeSet<_>>() {
            names.entry(*n).or_default().push(clip);
        }
    }
    for (nr, clips) in names {
        let (x, y) = corner(sheet, nr);
        out.rect(Rect::new(x, y, w, h), ink(BEHIND));
        let first = clips.iter().find(|c| c.starts_with("stand")).unwrap_or(&clips[0]);
        let more = if clips.len() > 1 { format!(" and {} more", clips.len() - 1) } else { String::new() };
        letters::write(&mut out, Face::Big, x, y - TITLE + 2, &format!("{nr} {first}{more}"), ink(0xf0d080));
        for column in [12, 24, 36] {
            let high = if column == 24 { 6 } else { 3 };
            out.rect(Rect::new(x + column * DOT.0, y + h, 1, high), ink(0xffffff));
        }
        out.rect(Rect::new(x - 5, y + 21 * DOT.1, 5, 1), ink(0xffffff));
    }
    out
}

/// A sheet to begin with: the PC's pictures as they are converted, dot for dot in wide dots (24 x 42).
pub struct Start {
    pub json: Vec<u8>,
    pub sheet: Pic,
    /// The PC's own pictures in the same places, as large as those of the checker.
    pub pc: Pic,
}

/// How many different pictures a clip needs. More can be drawn, but they all have to fit each other.
fn enough(clip: &str) -> usize {
    match clip {
        "walk_side" => 8,
        c if c.starts_with("walk") => 4,
        c if c.starts_with("take") || c.starts_with("low") => 3,
        _ => 2,
    }
}

pub fn start(story: &Story, art: &mut Art, actor: &str) -> Res<Start> {
    const COLUMNS: u32 = 8;
    let who = Person::converted(story, art, actor);
    let from = &who.figure.sheet;
    let mut to = Sheet { w: PERSON.0 as u32, h: PERSON.1 as u32, columns: COLUMNS, foot: [12.0, 42.0], pace: from.pace, clips: BTreeMap::new() };
    // A row for each clip, those of one side below each other; what a clip borrows from an earlier one stays there.
    let mut clips = needs(story, actor);
    clips.retain(|c| from.clips.get(c.as_str()).is_some_and(|c| !c.frames.is_empty()));
    let place = |c: &String| {
        let (clip, side) = c.rsplit_once('_').unwrap_or((c, ""));
        let nr = |all: &[&str], is| all.iter().position(|a| *a == is).unwrap_or(all.len());
        (nr(&["side", "front", "back"], side), nr(&["stand", "talk", "walk", "take", "use", "low", "shrug"], clip))
    };
    clips.sort_by_key(place);
    let mut known: BTreeMap<u32, u32> = BTreeMap::new();
    // What does not go round begins with standing: that picture is not drawn once more.
    let mut stands: BTreeMap<u32, u32> = BTreeMap::new();
    for (clip, old) in clips.iter().filter_map(|c| Some((c, &from.clips[c.as_str()]))).filter(|c| !c.1.again) {
        let side = clip.rsplit('_').next().unwrap_or_default();
        let stand = from.clips.get(format!("stand_{side}").as_str()).and_then(|c| c.frames.first());
        if let (Some(a), Some(b)) = (old.frames.first(), stand)
            && old.frames.iter().any(|n| n != a)
            && alike(&placed(&who, *a), &placed(&who, *b)) > 0.75
        {
            stands.insert(*a, *b);
        }
    }
    let mut row = 0;
    for clip in &clips {
        let old = &from.clips[clip.as_str()];
        let mut all: Vec<u32> = vec![];
        old.frames.iter().for_each(|n| {
            if !all.contains(n) {
                all.push(*n)
            }
        });
        let count = enough(clip).min(all.len());
        let keep: Vec<usize> = (0..count).map(|i| i * all.len() / count).collect();
        let mut column = 0;
        let mut frames = vec![];
        for n in &old.frames {
            let at = all.iter().position(|a| a == n).unwrap_or(0);
            // The last picture that stays before this one.
            let is = if known.contains_key(n) { *n } else { all[keep.iter().rev().find(|k| **k <= at).copied().unwrap_or(0)] };
            let is = stands.get(&is).copied().unwrap_or(is);
            let new = *known.entry(is).or_insert_with(|| {
                column += 1;
                row * COLUMNS + column - 1
            });
            frames.push(new);
        }
        if column > 0 {
            row += 1;
        }
        to.clips.insert(clip.as_str().into(), SheetClip { frames, fps: old.fps, again: old.again });
    }
    let mut sheet = Pic::new((COLUMNS as usize * PERSON.0) as i32, (row as usize * PERSON.1) as i32);
    let mut pc = board(&to, row as i32);
    for (old, new) in &known {
        let dots = placed(&who, *old);
        let place = frame(&to, *new);
        let now: Dots = preview::person(&look::exact(&dots)).into_iter().step_by(2).collect();
        put(&mut sheet, &now, place.x, place.y);
        // A dot of the PC is as wide as one of these, and 0.8 as high.
        let (pic, foot) = who.picture(*old, false);
        let ((w, h), (x, y)) = (big(), corner(&to, *new));
        // Whoever is taller than the sprites is pressed into them.
        let tall = pic.seen(pic.whole()).map_or(1, |r| r.h) as f32;
        let (kx, ky) = (DOT.0 as f32, (DOT.1 as f32 * 0.8).min(h as f32 / tall));
        let mut small = Pic::new(w, h);
        let low = pic.seen(pic.whole()).map_or(foot.1, |r| ((r.y + r.h) as f32).max(foot.1));
        small.stretch(&pic, pic.whole(), w as f32 / 2.0 - foot.0 * kx, h as f32 - low * ky, pic.w as f32 * kx, pic.h as f32 * ky, false);
        pc.lay(&small, small.whole(), x, y);
    }
    Ok(Start { json: json(&to).into_bytes(), sheet, pc })
}
/// A converted picture in wide dots, standing still round the foot; the converter lays its sprites round the middle of each picture.
fn placed(who: &Person, nr: u32) -> Dots {
    let sprites = who.sprites(nr, false);
    let (dx, dy) = ((sprites.corner.0 as i32 + PERSON.0 as i32) / 2, (sprites.corner.1 as i32 + PERSON.1 as i32).min(0));
    let mut dots: Dots = vec![None; PERSON.0 * PERSON.1];
    for (i, c) in preview::moved(&sprites, 0).into_iter().step_by(2).enumerate() {
        let (x, y) = ((i % PERSON.0) as i32 + dx, (i / PERSON.0) as i32 + dy);
        if (0..PERSON.0 as i32).contains(&x) && (0..PERSON.1 as i32).contains(&y) {
            dots[y as usize * PERSON.0 + x as usize] = c;
        }
    }
    dots
}
/// How much of two outlines is the same, from 0 to 1.
fn alike(a: &Dots, b: &Dots) -> f32 {
    let count = |f: &dyn Fn(bool, bool) -> bool| a.iter().zip(b).filter(|(a, b)| f(a.is_some(), b.is_some())).count() as f32;
    count(&|a, b| a && b) / count(&|a, b| a || b).max(1.0)
}
/// A line for each clip, so that it can be read.
fn json(sheet: &Sheet) -> String {
    let clip = |(name, c): (&adv_contract::Name, &SheetClip)| {
        let frames = c.frames.iter().map(u32::to_string).collect::<Vec<_>>().join(", ");
        format!("    \"{name}\": {{ \"frames\": [{frames}], \"fps\": {}, \"loop\": {} }}", c.fps, c.again)
    };
    format!(
        "{{\n  \"w\": {}, \"h\": {}, \"columns\": {}, \"foot\": [{}, {}], \"pace\": {},\n  \"clips\": {{\n{}\n  }}\n}}\n",
        sheet.w,
        sheet.h,
        sheet.columns,
        sheet.foot[0],
        sheet.foot[1],
        sheet.pace,
        sheet.clips.iter().map(clip).collect::<Vec<_>>().join(",\n")
    )
}

/// Who a folder is of: the first name in its path, from the end, that somebody of these stories has.
pub fn owner<'a>(stories: &'a [Story], folder: &Path) -> Option<(&'a Story, String)> {
    let names = folder.components().rev().map(|c| c.as_os_str().to_string_lossy().into_owned());
    names.into_iter().find_map(|n| Some((stories.iter().find(|s| s.actors.contains_key(n.as_str()))?, n)))
}
