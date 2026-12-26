//! `c64-pack figure`: whether a sheet of a person drawn for the C64 will be seen as it is drawn, and sheets to begin with.
//! What a sheet must be like is in docs/work/C64-FIGURE-SPEC.md. The answer comes from what the cartridge is made with: a picture is
//! right when the sprites give every dot of it back.

use crate::{
    Res,
    fine,
    look::{self, FINE, Inks, PERSON, SHARED},
    paint::name,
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

type Dots = Vec<Option<u8>>;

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

fn list(colours: &BTreeSet<u8>) -> String {
    if colours.is_empty() { "-".into() } else { colours.iter().map(|c| name(*c)).collect::<Vec<_>>().join("+") }
}
/// The colours of a part of a cell that the sprites do not all have anyway.
fn own(dots: &[Option<u8>], columns: std::ops::Range<usize>, band: usize) -> BTreeSet<u8> {
    let at = (band * 21..band * 21 + 21).flat_map(|y| columns.clone().map(move |x| y * (dots.len() / PERSON.1) + x));
    at.filter_map(|i| dots[i]).filter(|c| !SHARED.contains(c)).collect()
}
fn put(to: &mut Pic, dots: &[Option<u8>], x: i32, y: i32) {
    let wide = dots.len() / PERSON.1;
    for (i, d) in dots.iter().enumerate() {
        let c = d.map_or([0; 4], |c| ink(look::COLOURS[c as usize & 15]));
        to.dots[((y + (i / wide) as i32) * to.w + x + (i % wide) as i32) as usize] = c;
    }
}

/// `needs`: what [`needs`] says, if it is known who this is.
pub fn check(sheet_json: &[u8], pic: &Pic, needs: Option<&[String]>) -> Verdict {
    let mut out = Verdict::default();
    let sheet = match read_sheet(sheet_json) {
        Ok(s) => s,
        Err(e) => {
            out.faults.push(format!("sheet.json: {e}"));
            return out;
        }
    };
    let single_dots = people::is_fine(&sheet);
    let (w, h) = (if single_dots { FINE.0 } else { PERSON.0 } as i32, PERSON.1 as i32);
    if !people::is_exact(&sheet) {
        out.faults.push(format!(
            "sheet.json: cells are {} x {}, they must be 48 x 42 (fine) or 24 x 42 (wide dots); others are made smaller by machine",
            sheet.w, sheet.h
        ));
    } else if sheet.foot != people::foot(&sheet) {
        out.faults.push(format!("sheet.json: foot is {:?}, it must be {:?}", sheet.foot, people::foot(&sheet)));
    }
    let zones = fine::zones(sheet_json).unwrap_or_else(|e| {
        out.faults.push(format!("sheet.json: {e}"));
        BTreeMap::new()
    });
    let across = sheet.columns as i32;
    if across < 1 || pic.w != across * w || pic.h % h != 0 {
        out.faults.push(format!(
            "sheet.png is {} x {}, it must be {} wide ({across} columns of {w}) and a multiple of {h} high",
            pic.w,
            pic.h,
            across * w
        ));
    }
    if !out.faults.is_empty() {
        return out;
    }
    let cells = (across * (pic.h / h)) as u32;
    for need in needs.unwrap_or_default() {
        if sheet.clips.get(need.as_str()).is_none_or(|c| c.frames.is_empty()) {
            out.faults.push(format!("the story needs the clip {need}, sheet.json has none (the C64 would show standing)"));
        }
    }
    let mut used: BTreeMap<u32, Vec<&str>> = BTreeMap::new();
    for (clip, c) in &sheet.clips {
        for n in c.frames.iter().collect::<BTreeSet<_>>() {
            if *n < cells {
                used.entry(*n).or_default().push(clip);
            } else {
                out.faults.push(format!("{clip}: frame {n} is not in sheet.png, the last one is {}", cells - 1));
            }
        }
        if c.fps <= 0.0 {
            out.faults.push(format!("{clip}: fps must be more than 0"));
        }
        if needs.is_some_and(|all| !all.iter().any(|n| n == clip.as_str())) {
            out.notes.push(format!("{clip}: the story never uses it"));
        }
    }

    let inks = Inks::of(pic);
    if inks.list.is_some_and(|l| l != "build") {
        out.faults.push(inks.told().unwrap_or_default());
    }
    let whole = people::cell(pic);
    let mut drawn: BTreeMap<u32, (Dots, Dots)> = BTreeMap::new();
    for nr in 0..cells {
        let (x0, y0) = ((nr as i32 % across) * w, (nr as i32 / across) * h);
        let at = |i: i32| ((y0 + i / w) * pic.w + x0 + i % w) as usize;
        let dots: Dots = (0..w * h).map(|i| whole[at(i)]).collect();
        let Some(clips) = used.get(&nr) else {
            if dots.iter().any(Option::is_some) {
                out.notes.push(format!("frame {nr}: painted, but no clip shows it"));
            }
            continue;
        };
        let clips = clips.join(", ");
        let place = |i: i32| format!("dot {},{}", i % w, i / w);
        let soft: Vec<i32> = (0..w * h).filter(|i| !matches!(pic.dots[at(*i)][3], 0 | 255)).collect();
        if let Some(i) = soft.first() {
            out.faults.push(format!("frame {nr} ({clips}): {} dots are half transparent, the first is {}", soft.len(), place(*i)));
        }
        let known = |c: [u8; 4]| look::COLOURS.iter().any(|k| ink(*k)[..3] == c[..3]);
        let strange: Vec<i32> = (0..w * h).filter(|i| whole[at(*i)].is_some() && !known(pic.dots[at(*i)])).collect();
        if let Some(i) = strange.first() {
            let [r, g, b, _] = pic.dots[at(*i)];
            let n = strange.len();
            out.faults.push(format!(
                "frame {nr} ({clips}): {n} dots have a colour that is not in the table, the first is {} #{r:02X}{g:02X}{b:02X}",
                place(*i)
            ));
        }
        if dots.iter().all(Option::is_none) {
            out.faults.push(format!("frame {nr} ({clips}): it is empty"));
            continue;
        }
        if single_dots {
            let Some(zones) = zones.get(&nr) else {
                out.faults.push(format!("frame {nr} ({clips}): `fine` in sheet.json has no zones for it"));
                continue;
            };
            // Whoever looks left has the same sprites in other places.
            let turned: Dots = dots.chunks(FINE.0).flat_map(|r| r.iter().rev().copied()).collect();
            match fine::sprites(&dots, zones).and_then(|s| fine::sprites(&turned, zones).map(|_| s)) {
                Ok(s) => _ = drawn.insert(nr, (dots, preview::person(&s))),
                Err(faults) => out.faults.extend(faults.into_iter().map(|f| format!("frame {nr} ({clips}): {f}"))),
            }
            continue;
        }
        let now: Dots = preview::person(&look::exact(&dots)).into_iter().step_by(2).collect();
        for (band, half) in ["upper half", "lower half"].into_iter().enumerate() {
            let size = PERSON.0 * 21;
            let other = (band * size..(band + 1) * size).filter(|i| dots[*i] != now[*i]).count();
            if other > 0 {
                let part = |r| list(&own(&dots, r, band));
                out.faults.push(format!(
                    "frame {nr} ({clips}), {half}: {other} dots come out in another colour. Beside black and light red there is, in columns 0-5: {}; 6-11: {}; 12-17: {}; 18-23: {}. Allowed: one colour L in 0-11, one colour R in 12-23, one colour M in 6-17",
                    part(0..6), part(6..12), part(12..18), part(18..24)
                ));
            }
        }
        drawn.insert(nr, (dots, now));
    }
    for (nr, (dots, _)) in &drawn {
        if dots[(PERSON.1 - 1) * w as usize..].iter().all(Option::is_none) {
            out.notes.push(format!("frame {nr} ({}): nothing stands on the last line (41), it floats over the floor", used[nr].join(", ")));
        }
    }
    steady(&sheet, &drawn, &mut out.notes);

    let mut shown = Pic::new(pic.w, pic.h);
    for (nr, (_, now)) in &drawn {
        put(&mut shown, now, (*nr as i32 % across) * w, (*nr as i32 / across) * h);
    }
    out.shown = Some(shown);
    out.view = Some(view(&sheet, (cells as i32) / across, |nr| drawn.get(&nr).map(|d| (single(&d.1), single(&d.0)))));
    out
}

/// What changes from picture to picture though it should not, among those that follow each other all the time.
fn steady(sheet: &Sheet, drawn: &BTreeMap<u32, (Dots, Dots)>, notes: &mut Vec<String>) {
    for view in ["side", "front", "back"] {
        let mut frames = BTreeSet::new();
        for clip in ["stand", "walk", "talk"] {
            frames.extend(sheet.clips.get(format!("{clip}_{view}").as_str()).into_iter().flat_map(|c| c.frames.iter().copied()));
        }
        let some: Vec<(u32, &Dots)> = frames.iter().filter_map(|n| Some((*n, &drawn.get(n)?.0))).collect();
        for (band, half) in ["upper half", "lower half"].into_iter().enumerate() {
            for c in (0..16u8).filter(|c| !SHARED.contains(c)) {
                let (with, without): (Vec<_>, Vec<_>) = some.iter().partition(|(_, d)| own(d, 0..sheet.w as usize, band).contains(&c));
                if !with.is_empty() && !without.is_empty() {
                    let few = |v: &[(u32, &Dots)]| v.iter().map(|f| f.0.to_string()).collect::<Vec<_>>().join(", ");
                    let (word, those) = if with.len() <= without.len() { ("only", few(&with)) } else { ("all but", few(&without)) };
                    notes.push(format!(
                        "{view}, {half}: {} is in {word} frame {those} of standing, walking and talking: it will flicker",
                        name(c)
                    ));
                }
            }
        }
        let tops: Vec<(usize, u32)> = some.iter().filter_map(|(n, d)| Some((d.iter().position(Option::is_some)? / sheet.w as usize, *n))).collect();
        if let (Some(a), Some(b)) = (tops.iter().min(), tops.iter().max())
            && b.0 - a.0 > 2
        {
            notes.push(format!(
                "{view}: the head begins at line {} in frame {} and at line {} in frame {}: it will jump",
                a.0, a.1, b.0, b.1
            ));
        }
    }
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
