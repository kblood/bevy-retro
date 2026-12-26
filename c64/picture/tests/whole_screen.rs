//! A game that is no adventure: the whole screen of 200 lines, and figures with other shared colours.

use retro_c64_picture::{
    cells::{Cell, View, cells, grid, picture, places},
    choose::{Scheme, Settings},
    colours::COLOURS,
    figures::{self, Clip, Dots, Figure, Sheet, Wanted, Zones},
    fine,
    paint::{Options, check, over, paint},
    sprites::{Style, exact, shown},
};
use retro_pixels::{Pic, Rect, ink};

const STYLE: Style = Style { shared: [6, 1], lines: 1.0 };

fn soft(w: i32, h: i32) -> Pic {
    let mut pic = Pic::new(w, h);
    for (i, d) in pic.dots.iter_mut().enumerate() {
        let (x, y) = (i as i32 % w, i as i32 / w);
        *d = [(x * 255 / w) as u8, (y * 255 / h) as u8, ((x + y) % 256) as u8, 255];
    }
    pic
}
/// What the chip shows of these cells.
fn seen(cells: &[Cell], ground: u8, wide: usize) -> Vec<u8> {
    let mut out = vec![0; cells.len() * 32];
    for (c, cell) in cells.iter().enumerate() {
        places(wide, c).flatten().zip(cell.colours(ground)).for_each(|(i, d)| out[i] = d);
    }
    out
}

#[test]
fn a_painting_becomes_a_whole_screen_that_keeps_the_rules() {
    let done = paint(&soft(320, 200), &Options::new(160, 200));
    assert_eq!((done.dots.len(), cells(160, 200)), (32000, 1000));
    let made = picture(&done.dots, 160);
    let (ground, faults, _) = check(&made, 160, 200, None);
    assert!(faults.is_empty(), "{faults:?}");
    // The same in the bytes of the chip.
    let view = View::new(&made, 160, 200);
    let scheme = Scheme::new(&[view.sheet()], Settings::default(), false);
    assert_eq!((view.cells(), view.costs(&scheme).ground(&[&view]) < 16), (1000, true));
    let exact = View { wide: 160, dots: done.dots.iter().map(|d| retro_c64_picture::cells::Dot::Is(*d)).collect() };
    let priced = exact.costs(&scheme);
    let all: Vec<Cell> = (0..1000).map(|c| priced.cell(c, ground)).collect();
    assert!(seen(&all, ground, 160) == done.dots);
    // A state of it: only what changes, and only where it may.
    let mut other = made.clone();
    other.rect(Rect::new(80, 160, 8, 16), ink(COLOURS[7]));
    other.rect(Rect::new(0, 0, 8, 16), ink(COLOURS[7]));
    let only = (0..1000).map(|c| c / 40 >= 20).collect();
    let to = Options { base: Some(grid(&made).0), only: Some(only), ..Options::new(160, 200) };
    let state = paint(&other, &to);
    assert_eq!((state.other_than_base, state.outside), (4, 4));
    assert_eq!(over(&state.dots, &grid(&made).0).dots.iter().filter(|d| d[3] > 0).count(), changed(&made, 7));
}
/// Dots of the box that were not of that colour before.
fn changed(pic: &Pic, colour: usize) -> usize {
    (160..176).flat_map(|y| (80..88).map(move |x| (x, y))).filter(|(x, y)| pic.at(*x, *y) != ink(COLOURS[colour])).count()
}

#[test]
fn a_shape_is_warned_of_only_when_asked() {
    let told = |shapes| paint(&soft(100, 200), &Options { shapes, ..Options::new(160, 200) }).warnings.join(" ");
    assert!(!told(&[]).contains("stretched"));
    assert!(told(&[(4, 5), (8, 5)]).contains("4:5 and 8:5"));
    assert!(!told(&[(1, 2)]).contains("stretched"));
}

fn dots(set: impl Fn(usize, usize) -> Option<u8>, wide: usize) -> Dots {
    (0..42).flat_map(|y| (0..wide).map(move |x| (x, y))).map(|(x, y)| set(x, y)).collect()
}
fn sheet(w: u32, clips: &[(&str, u32)]) -> Sheet {
    let clips = clips.iter().map(|(n, f)| (n.to_string(), Clip { frames: vec![*f], fps: 5.0 })).collect();
    Sheet { w, h: 42, columns: 2, foot: [w as f32 / 2.0, 42.0], clips }
}

#[test]
fn wide_dots_with_other_shared_colours_are_shown_as_drawn() {
    // Blue and white are shared; left green, right red, yellow in the middle.
    let one = dots(|x, y| [None, Some(6), Some(1), Some(if x < 12 { 5 } else { 2 }), (6..18).contains(&x).then_some(7)][(x * 7 + y * 3) % 5], 24);
    assert!(shown(&exact(&one, &STYLE), &STYLE) == figures::single(&one));
    let mut pic = Pic::new(48, 42);
    figures::put(&mut pic, &one, 0, 0);
    figures::put(&mut pic, &one, 24, 0);
    let sheet = sheet(24, &[("run_side", 0), ("hop_side", 1)]);
    let told = figures::check(&sheet, Ok(Zones::new()), &pic, &Wanted::default(), &STYLE);
    assert!(told.faults.is_empty(), "{:?}", told.faults);
    // With the usual ones it can not be: light red is a colour more.
    let other = figures::check(&sheet, Ok(Zones::new()), &pic, &Wanted::default(), &Style::default());
    assert!(other.faults[0].contains("black and light red"), "{:?}", other.faults);
    let who = Figure::drawn(pic, sheet, &Zones::new(), STYLE).unwrap();
    assert!(who.exact && shown(&who.sprites(1, false), &STYLE) == figures::single(&one));
}

#[test]
fn single_dots_and_colours_down_the_figure_are_shown_as_drawn() {
    // Two colours from the top, others from line 10 on, with lines between where none of the changing ones is seen.
    let zones = vec![[0, 5, 2, 7], [10, 5, 8, 7]];
    let one = dots(|x, y| match x {
        15 | 37 => Some(7),
        12..24 => Some(5),
        24..36 if y < 6 => Some(2),
        24..36 if (12..21).contains(&y) => Some(8),
        _ => None,
    }, 48);
    let made = fine::sprites(&one, &zones, &STYLE).unwrap();
    assert_eq!(made.changes.len(), 1);
    assert!(shown(&made, &STYLE) == one);
}

#[test]
fn pictures_of_a_pc_become_one_figure_in_one_dress() {
    // A block with a head, in colours that no C64 has.
    let mut pic = Pic::new(64, 40);
    for (n, x) in [(0, 0), (1, 32)] {
        pic.rect(Rect::new(x + 10, 10, 12, 30), ink(0x305090));
        pic.rect(Rect::new(x + 12 + n, 2, 8, 8), ink(0xe0b090));
    }
    let sheet = Sheet { w: 32, h: 40, foot: [16.0, 40.0], ..sheet(32, &[("run_side", 0), ("stand_side", 1)]) };
    let who = Figure::converted(pic, sheet, Style::default());
    assert!(!who.exact);
    let [a, b] = [0, 1].map(|n| who.sprites(n, false));
    assert_eq!(a.corner.1, -42);
    // Colour bytes: a coat has the same in both.
    assert_eq!((a.dots[63 + 64] & 15, a.dots[63 + 4 * 64] & 15), (b.dots[63 + 64] & 15, b.dots[63 + 4 * 64] & 15));
    let filled = shown(&a, &Style::default()).iter().flatten().count();
    assert_eq!(filled, 12 * 30 + 8 * 8);
    // Mirrored about the foot.
    let turned = shown(&who.sprites(0, true), &Style::default());
    assert_eq!(turned.iter().flatten().count(), filled);
}
