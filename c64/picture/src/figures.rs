//! A figure from a sheet: pictures side by side, and clips that say which of them follow each other.
//!
//! Cells of 48 x 42 (single dots, with their zones: [`crate::fine`]) and of 24 x 42 (wide dots) are the six sprites themselves and are taken
//! dot for dot; others are made smaller by machine. [`check`] says whether a drawn sheet will be seen as it is drawn.

use crate::{
    cells::grid,
    choose::Scheme,
    colours::{COLOURS, Inks, name},
    fine::{self, Zone},
    sprites::{self, COARSE, FINE, Habit, Sprites, Style},
};
use retro_pixels::{Pic, Rect, ink};
use std::collections::{BTreeMap, BTreeSet};

/// Where the pictures are in a sheet, and what they are for.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Sheet {
    /// Size of a cell in dots, and how many are in a row.
    pub w: u32,
    pub h: u32,
    pub columns: u32,
    /// The point between the feet, in a cell.
    pub foot: [f32; 2],
    /// Those whose names end alike behind `_` are seen from the same side: `walk_side`, `stand_side`. They keep to the same colours.
    pub clips: BTreeMap<String, Clip>,
}
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Clip {
    pub frames: Vec<u32>,
    /// Pictures a second.
    pub fps: f32,
}
/// The colours of the cells drawn in single dots, by their number.
pub type Zones = BTreeMap<u32, Vec<Zone>>;
/// 42 lines of dots, `None` is nothing.
pub type Dots = Vec<Option<u8>>;

impl Sheet {
    /// The place of a picture.
    pub fn frame(&self, nr: u32) -> Rect {
        let columns = self.columns.max(1);
        Rect::new((nr % columns * self.w) as i32, (nr / columns * self.h) as i32, self.w as i32, self.h as i32)
    }
    /// Where the foot must be in a cell that is drawn dot for dot: between the middle dots, below the last line.
    pub fn right_foot(&self) -> [f32; 2] {
        [self.w as f32 / 2.0, COARSE.1 as f32]
    }
    /// Its cells are the sprites, dot for dot.
    pub fn is_exact(&self) -> bool {
        self.is_fine() || (self.w as usize, self.h as usize) == COARSE
    }
    /// The same in single dots.
    pub fn is_fine(&self) -> bool {
        (self.w as usize, self.h as usize) == FINE
    }
    /// All pictures that a clip has.
    pub fn frames(&self) -> BTreeSet<u32> {
        self.clips.values().flat_map(|c| c.frames.iter().copied()).collect()
    }
}
/// The dots of a cell drawn dot for dot, 48 in a line.
pub fn single(dots: &[Option<u8>]) -> Dots {
    let each = FINE.0 * FINE.1 / dots.len().max(1);
    dots.iter().flat_map(|d| std::iter::repeat_n(*d, each)).collect()
}
/// One cell of a sheet drawn dot for dot.
pub fn cell(pic: &Pic) -> Dots {
    grid(pic).0.dots
}

/// Somebody with the colours that they have on the C64.
pub struct Figure {
    pub pic: Pic,
    pub sheet: Sheet,
    /// Drawn dot for dot: see [`Sheet::is_exact`].
    pub exact: bool,
    style: Style,
    scheme: Option<Scheme>,
    can: u16,
    /// By the number of the picture.
    habits: BTreeMap<u32, Habit>,
    /// Those drawn in single dots, by the number of the picture and whether it is the mirrored one.
    fine: BTreeMap<(u32, bool), Sprites>,
}
impl Figure {
    /// Pictures in any colours, made smaller by machine.
    pub fn converted(pic: Pic, sheet: Sheet, style: Style) -> Figure {
        Figure::dressed(pic, sheet, style, false)
    }
    /// A sheet drawn in the sixteen colours. Zones are for cells of 48 x 42.
    pub fn drawn(pic: Pic, sheet: Sheet, zones: &Zones, style: Style) -> Result<Figure, String> {
        let mut out = Figure::dressed(pic, sheet, style, true);
        if !out.sheet.is_fine() {
            return Ok(out);
        }
        for (nr, mirror) in out.sheet.frames().into_iter().flat_map(|n| [(n, false), (n, true)]) {
            let zones = zones.get(&nr).ok_or_else(|| format!("the sheet for the C64 has no zones for frame {nr} in `fine`"))?;
            let made = fine::sprites(&cell(&out.picture(nr, mirror).0), zones, &style);
            let made = made.map_err(|e| format!("frame {nr} of the sheet for the C64: {}", e.join("; ")))?;
            out.fine.insert((nr, mirror), made);
        }
        fine::agree(out.fine.values_mut());
        Ok(out)
    }
    fn dressed(pic: Pic, sheet: Sheet, style: Style, hand: bool) -> Figure {
        let exact = hand && sheet.is_exact();
        let mut out = Figure { pic, sheet, exact, style, scheme: None, can: u16::MAX, habits: BTreeMap::new(), fine: BTreeMap::new() };
        if exact {
            return out;
        }
        let all: Vec<u32> = out.sheet.frames().into_iter().collect();
        let pictures: Vec<_> = all.iter().map(|n| out.picture(*n, false)).collect();
        // Pictures by hand have their colours.
        out.scheme = (!hand).then(|| sprites::dress(&pictures, &style));
        let first: Vec<_> = all.iter().map(|n| out.sprites(*n, false).dots).collect();
        out.can = sprites::usual(&first);
        let mut views: BTreeMap<&str, BTreeSet<u32>> = BTreeMap::new();
        for (name, clip) in &out.sheet.clips {
            views.entry(name.rsplit('_').next().unwrap_or_default()).or_default().extend(&clip.frames);
        }
        let mut habits = BTreeMap::new();
        for frames in views.values().filter(|_| !hand) {
            let some: Vec<_> = all.iter().zip(&pictures).filter(|(n, _)| frames.contains(n)).map(|p| p.1).collect();
            let habit = sprites::habit(&some, out.scheme.as_ref(), out.can, &style);
            habits.extend(frames.iter().map(|n| (*n, habit)));
        }
        out.habits = habits;
        out
    }
    /// One picture of the sheet, and where the foot is in it.
    pub fn picture(&self, nr: u32, mirror: bool) -> (Pic, (f32, f32)) {
        let r = self.sheet.frame(nr);
        let mut pic = Pic::new(r.w, r.h);
        pic.stretch(&self.pic, r, 0.0, 0.0, r.w as f32, r.h as f32, mirror);
        let [x, y] = self.sheet.foot;
        (pic, (if mirror { r.w as f32 - x } else { x }, y))
    }
    /// The same for the chip.
    pub fn sprites(&self, nr: u32, mirror: bool) -> Sprites {
        if let Some(made) = self.fine.get(&(nr, mirror)) {
            return made.clone();
        }
        let (pic, foot) = self.picture(nr, mirror);
        if self.exact {
            return sprites::exact(&cell(&pic), &self.style);
        }
        sprites::converted(&pic, foot, self.scheme.as_ref(), self.can, self.habits.get(&nr).copied(), &self.style)
    }
}

/// What a drawn sheet is like.
#[derive(Default)]
pub struct Verdict {
    /// The C64 would show something else than what is drawn, or lacks something.
    pub faults: Vec<String>,
    /// It is shown as it is drawn, but look at it.
    pub notes: Vec<String>,
    /// By the number of a picture: how it is drawn, and how the C64 shows it.
    pub drawn: BTreeMap<u32, (Dots, Dots)>,
    /// The sheet as the C64 shows it, dot for dot: this one keeps the rules of the sprites.
    pub shown: Option<Pic>,
}
/// What a sheet is for, as far as it is known.
#[derive(Default)]
pub struct Wanted<'a> {
    /// The clips that the game needs of this figure.
    pub needs: Option<&'a [String]>,
    /// Clips that follow each other all the time, with a name for all of them: what changes among their pictures is told.
    pub together: Vec<(String, Vec<String>)>,
}

fn list(colours: &BTreeSet<u8>) -> String {
    if colours.is_empty() { "-".into() } else { colours.iter().map(|c| name(*c)).collect::<Vec<_>>().join("+") }
}
/// The colours of a part of a cell that the sprites do not all have anyway.
fn own(dots: &[Option<u8>], columns: std::ops::Range<usize>, band: usize, style: &Style) -> BTreeSet<u8> {
    let at = (band * 21..band * 21 + 21).flat_map(|y| columns.clone().map(move |x| y * (dots.len() / COARSE.1) + x));
    at.filter_map(|i| dots[i]).filter(|c| !style.shared.contains(c)).collect()
}
/// Puts the dots of a cell into a picture.
pub fn put(to: &mut Pic, dots: &[Option<u8>], x: i32, y: i32) {
    let wide = dots.len() / COARSE.1;
    for (i, d) in dots.iter().enumerate() {
        let c = d.map_or([0; 4], |c| ink(COLOURS[c as usize & 15]));
        to.dots[((y + (i / wide) as i32) * to.w + x + (i % wide) as i32) as usize] = c;
    }
}

/// Whether a sheet drawn dot for dot will be seen as it is drawn. `zones`: as read, or why they can not be read. The answer comes from what
/// makes the sprites: a picture is right when they give every dot of it back.
pub fn check(sheet: &Sheet, zones: Result<Zones, String>, pic: &Pic, wanted: &Wanted, style: &Style) -> Verdict {
    let mut out = Verdict::default();
    let needs = wanted.needs;
    let single_dots = sheet.is_fine();
    let (w, h) = (if single_dots { FINE.0 } else { COARSE.0 } as i32, COARSE.1 as i32);
    if !sheet.is_exact() {
        out.faults.push(format!(
            "sheet.json: cells are {} x {}, they must be 48 x 42 (fine) or 24 x 42 (wide dots); others are made smaller by machine",
            sheet.w, sheet.h
        ));
    } else if sheet.foot != sheet.right_foot() {
        out.faults.push(format!("sheet.json: foot is {:?}, it must be {:?}", sheet.foot, sheet.right_foot()));
    }
    let zones = zones.and_then(|z| fine::sound(&z, style).map(|_| z)).unwrap_or_else(|e| {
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
            out.faults.push(format!("the game needs the clip {need}, sheet.json has none (the C64 would show standing)"));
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
            out.notes.push(format!("{clip}: the game never uses it"));
        }
    }

    let inks = Inks::of(pic);
    if inks.list.is_some_and(|l| l != "build") {
        out.faults.push(inks.told().unwrap_or_default());
    }
    let whole = cell(pic);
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
        let known = |c: [u8; 4]| COLOURS.iter().any(|k| ink(*k)[..3] == c[..3]);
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
            match fine::sprites(&dots, zones, style).and_then(|s| fine::sprites(&turned, zones, style).map(|_| s)) {
                Ok(s) => _ = drawn.insert(nr, (dots, sprites::shown(&s, style))),
                Err(faults) => out.faults.extend(faults.into_iter().map(|f| format!("frame {nr} ({clips}): {f}"))),
            }
            continue;
        }
        let now: Dots = sprites::shown(&sprites::exact(&dots, style), style).into_iter().step_by(2).collect();
        for (band, half) in ["upper half", "lower half"].into_iter().enumerate() {
            let size = COARSE.0 * 21;
            let other = (band * size..(band + 1) * size).filter(|i| dots[*i] != now[*i]).count();
            if other > 0 {
                let part = |r| list(&own(&dots, r, band, style));
                out.faults.push(format!(
                    "frame {nr} ({clips}), {half}: {other} dots come out in another colour. Beside {} and {} there is, in columns 0-5: {}; 6-11: {}; 12-17: {}; 18-23: {}. Allowed: one colour L in 0-11, one colour R in 12-23, one colour M in 6-17",
                    name(style.shared[0]), name(style.shared[1]), part(0..6), part(6..12), part(12..18), part(18..24)
                ));
            }
        }
        drawn.insert(nr, (dots, now));
    }
    for (nr, (dots, _)) in &drawn {
        if dots[(COARSE.1 - 1) * w as usize..].iter().all(Option::is_none) {
            out.notes.push(format!("frame {nr} ({}): nothing stands on the last line (41), it floats over the floor", used[nr].join(", ")));
        }
    }
    steady(sheet, &drawn, &wanted.together, style, &mut out.notes);

    let mut shown = Pic::new(pic.w, pic.h);
    for (nr, (_, now)) in &drawn {
        put(&mut shown, now, (*nr as i32 % across) * w, (*nr as i32 / across) * h);
    }
    out.shown = Some(shown);
    out.drawn = drawn;
    out
}

/// What changes from picture to picture though it should not, among those that follow each other all the time.
fn steady(sheet: &Sheet, drawn: &BTreeMap<u32, (Dots, Dots)>, together: &[(String, Vec<String>)], style: &Style, notes: &mut Vec<String>) {
    for (view, clips) in together {
        let frames: BTreeSet<u32> = clips.iter().filter_map(|c| sheet.clips.get(c)).flat_map(|c| c.frames.iter().copied()).collect();
        let some: Vec<(u32, &Dots)> = frames.iter().filter_map(|n| Some((*n, &drawn.get(n)?.0))).collect();
        for (band, half) in ["upper half", "lower half"].into_iter().enumerate() {
            for c in (0..16u8).filter(|c| !style.shared.contains(c)) {
                let (with, without): (Vec<_>, Vec<_>) = some.iter().partition(|(_, d)| own(d, 0..sheet.w as usize, band, style).contains(&c));
                if !with.is_empty() && !without.is_empty() {
                    let few = |v: &[(u32, &Dots)]| v.iter().map(|f| f.0.to_string()).collect::<Vec<_>>().join(", ");
                    let (word, those) = if with.len() <= without.len() { ("only", few(&with)) } else { ("all but", few(&without)) };
                    notes.push(format!(
                        "{view}, {half}: {} is in {word} frame {those} of those that follow each other all the time: it will flicker",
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
