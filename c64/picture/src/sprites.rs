//! Figures of six sprites: two high, and in each half two multicolour sprites side by side with a hires one in front. So a half has six
//! colours: two that all sprites share, one of each multicolour sprite, one of the hires one, and what is behind. A second figure takes
//! the six other sprites that the chip has, or two take turns with a pointer; `c64/run/sprites` shows them.

use crate::{
    choose::{CALM, HEAD, Scheme, Settings, Sheet, between, calm},
    colours::{Costs, Lab, nearest, smaller},
    fine::Change,
};
use retro_pixels::Pic;

/// What all figures of a game have in common.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Style {
    /// The two colours that all multicolour sprites have, for the bits 01 and 11.
    pub shared: [u8; 2],
    /// Lines of the C64 for each line of the pictures that are made smaller; two of their dots across become one wide dot.
    pub lines: f32,
}
impl Default for Style {
    /// Black and light red, the colour of skin; pictures of 320 x 200 dots.
    fn default() -> Style {
        Style { shared: [0, 10], lines: 1.0 }
    }
}

/// Size of a figure: two sprites wide and two high, in dots twice as wide as high.
pub const COARSE: (usize, usize) = (24, 42);
/// The same in single dots.
pub const FINE: (usize, usize) = (48, 42);
/// Bytes of one picture of a figure: for the upper and the lower half a hires sprite and the two multicolour ones behind it. The low
/// four bits of the last byte of each are its colour, in the upper half the high ones how far right of the picture's corner the sprite
/// and the one below it lie, in pairs of dots.
pub const FRAME: usize = 6 * 64;

/// A picture of a figure as the chip gets it.
#[derive(Clone, Debug, PartialEq)]
pub struct Sprites {
    pub dots: [u8; FRAME],
    /// Where the left top corner lies, seen from the foot, in dots of the C64's screen (320 x 200).
    pub corner: (i8, i8),
    pub changes: Vec<Change>,
}
impl Sprites {
    const NONE: Sprites = Sprites { dots: [0; FRAME], corner: (0, 0), changes: vec![] };
}

/// Of the pictures of one figure: the colours that at least every twelfth of them has. A colour that only comes up now and then flickers.
pub fn usual(pictures: &[[u8; FRAME]]) -> u16 {
    // The sprites' own colour is the pair of bits 10.
    let has = |p: &[u8; FRAME], c: u8| {
        // All bits of the hires sprite are of its colour.
        let seen = |i: usize, b: &u8| if i.is_multiple_of(3) { *b != 0 } else { b & 0xaa & !(b << 1) != 0 };
        p.chunks(64).enumerate().any(|(i, s)| s[63] & 15 == c && s[..63].iter().any(|b| seen(i, b)))
    };
    let often = |c: &u8| pictures.iter().filter(|p| has(p, *c)).count() * 12 >= pictures.len();
    (0..16).filter(often).fold(0, |all, c| all | 1 << c)
}

/// Which colours the pictures of one figure become: the same in all of them. With each the point between the feet.
pub fn dress(pictures: &[(Pic, (f32, f32))], style: &Style) -> Scheme {
    let sheets: Vec<Sheet> =
        pictures.iter().filter_map(|(pic, foot)| Some(cut(pic, *foot, style)?.0)).map(|dots| Sheet { wide: COARSE.0, dots }).collect();
    Scheme::new(&sheets, Settings::default(), true)
}
/// The dots of a figure where the sprites have theirs, and where the left top corner lies in `pic`.
fn cut(pic: &Pic, foot: (f32, f32), style: &Style) -> Option<(Vec<Option<Lab>>, f32, i32)> {
    let (w, h) = COARSE;
    let seen = pic.seen(pic.whole())?;
    let high = ((seen.h as f32 * style.lines).round() as usize).clamp(1, h);
    // An even number of dots between the foot and the left edge, so that dots lie the same way in all pictures.
    let middle = seen.x as f32 + seen.w as f32 / 2.0;
    let left = ((middle - foot.0) / 2.0).round() * 2.0 + foot.0 - w as f32;
    let step = seen.h as f32 / high as f32;
    let top = (seen.y + seen.h) as f32 - step * h as f32;
    let dots = smaller(pic, left, top, 2.0, step, w, h).into_iter().map(|c| (c.1 > 0.43).then_some(c.0)).collect();
    Some((dots, left, seen.y + seen.h))
}

/// What each of the sixteen costs for each dot of a figure.
fn worn(dots: Vec<Option<Lab>>, scheme: Option<&Scheme>) -> Vec<Option<Costs>> {
    let exact = between();
    let costs = |l: Lab| match scheme {
        Some(s) => s.costs(l, 0.0),
        None => exact[nearest(l) as usize],
    };
    let mut dots: Vec<Option<Costs>> = dots.into_iter().map(|d| d.map(costs)).collect();
    if scheme.is_some() {
        calm(&mut dots, COARSE.0, CALM, &|_| false);
        // People are known by their heads.
        let top = dots.iter().position(Option::is_some).unwrap_or(0) / COARSE.0;
        dots[top * COARSE.0..].iter_mut().take(HEAD * COARSE.0).flatten().for_each(|c| c.iter_mut().for_each(|c| *c *= 2.5));
    }
    dots
}
/// For the upper and the lower half of a figure: the colour of the two sprites side by side and that of the one over them.
pub type Habit = [[u8; 2]; 2];
/// With which colours pictures of one figure, all seen from the same side, come out best together. A picture leaves them only for a good
/// reason, so that nobody's coat changes its colour at every step.
pub fn habit(pictures: &[&(Pic, (f32, f32))], scheme: Option<&Scheme>, can: u16, style: &Style) -> Habit {
    let all: Vec<Vec<Option<Costs>>> = pictures.iter().filter_map(|(pic, foot)| Some(worn(cut(pic, *foot, style)?.0, scheme))).collect();
    let sum = |band: usize, own: usize, over: usize| {
        let half = COARSE.0 * COARSE.1 / 2;
        let mut sum = 0.0;
        for (i, c) in all.iter().flat_map(|p| p[band * half..][..half].iter().enumerate()) {
            let Some(c) = c else { continue };
            let under = c[style.shared[0] as usize].min(c[style.shared[1] as usize]).min(c[own]);
            sum += if (6..18).contains(&(i % COARSE.0)) { under.min(c[over]) } else { under };
        }
        sum
    };
    [0, 1].map(|band| {
        let pairs = (0..256).map(|i| (i / 16, i % 16)).filter(|(a, b)| can >> a & can >> b & 1 == 1);
        pairs.map(|(a, b)| (sum(band, a, b), [a as u8, b as u8])).min_by(|a, b| a.0.total_cmp(&b.0)).unwrap_or_default().1
    })
}

/// One picture of a figure. `foot`: the point between the feet in `pic`. `can`: a bit for each colour that may be used.
pub fn converted(pic: &Pic, foot: (f32, f32), scheme: Option<&Scheme>, can: u16, habit: Option<Habit>, style: &Style) -> Sprites {
    let Some((dots, left, low)) = cut(pic, foot, style) else { return Sprites::NONE };
    let dy = (low as f32 - foot.1) * style.lines - COARSE.1 as f32;
    Sprites { dots: six(&worn(dots, scheme), can, habit, style), corner: ((left - foot.0) as i8, dy.round() as i8), changes: vec![] }
}
/// One picture drawn dot for dot, 24 x 42, as the sprites show it: the same, if each half keeps to what the
/// sprites can (one colour left, one right, one in columns 6 to 17, and the two shared ones), else the nearest that they can.
pub fn exact(dots: &[Option<u8>], style: &Style) -> Sprites {
    let costs = between();
    let dots = six(&dots.iter().map(|d| d.map(|c| costs[c as usize & 15])).collect::<Vec<_>>(), u16::MAX, None, style);
    Sprites { dots, corner: (-(COARSE.0 as i8), -(COARSE.1 as i8)), changes: vec![] }
}
/// The colours of the six sprites with which these 24 x 42 dots come out best, and their bytes: the multicolour ones side by side, the
/// hires one with dots of double width over the middle.
fn six(dots: &[Option<Costs>], can: u16, habit: Option<Habit>, style: &Style) -> [u8; FRAME] {
    /// What it costs a sprite to have another colour than usual.
    const CHANGE: f32 = 0.5;
    let w = COARSE.0;
    let mut out = [0; FRAME];
    let middle = 6..18;
    for band in 0..2 {
        let at = |x: usize, y: usize| dots[(band * 21 + y) * w + x].as_ref();
        let other = |which: usize, c: usize| if habit.is_some_and(|h| h[band][which] as usize != c) { CHANGE } else { 0.0 };
        // Over the middle of both sprites lies one more, of a single colour: for face, hair and cap.
        let half = |side: usize, over: usize| {
            let try_own = |own: usize| {
                let mut sum = other(0, own);
                for (y, x) in (0..21).flat_map(|y| (side * 12..side * 12 + 12).map(move |x| (y, x))) {
                    let Some(c) = at(x, y) else { continue };
                    let under = c[style.shared[0] as usize].min(c[style.shared[1] as usize]).min(c[own]);
                    sum += if middle.contains(&x) { under.min(c[over]) } else { under };
                }
                (sum, own)
            };
            (0..16).filter(|c| can >> c & 1 == 1).map(try_own).min_by(|a, b| a.0.total_cmp(&b.0)).unwrap_or_default()
        };
        let whole = (0..16)
            .filter(|c| can >> c & 1 == 1)
            .map(|over| (half(0, over), half(1, over), over))
            .min_by(|a, b| (a.0.0 + a.1.0 + other(1, a.2)).total_cmp(&(b.0.0 + b.1.0 + other(1, b.2))));
        let Some((l, r, over)) = whole else { continue };
        let base = band * 192;
        for (y, x) in (0..21).flat_map(|y| (0..w).map(move |x| (y, x))) {
            let Some(c) = at(x, y) else { continue };
            let own = if x < 12 { l.1 } else { r.1 };
            let three = [style.shared[0] as usize, own, style.shared[1] as usize];
            let nr = (0..3).min_by(|a, b| c[three[*a]].total_cmp(&c[three[*b]])).unwrap_or(0);
            let mut put = |sprite: usize, x: usize, bits: u8| out[base + sprite * 64 + y * 3 + x / 4] |= bits << (6 - 2 * (x % 4));
            put(1 + x / 12, x % 12, nr as u8 + 1);
            if middle.contains(&x) && c[over] < c[three[nr]] {
                put(0, x - 6, 3);
            }
        }
        // 12 dots from the corner, none, 24.
        let far = if band == 0 { [6, 0, 12] } else { [0; 3] };
        [over, l.1, r.1].into_iter().enumerate().for_each(|(i, c)| out[base + i * 64 + 63] = far[i] << 4 | c as u8);
    }
    out
}

/// What the chip shows of a figure, 48 x 42 single dots with the foot in the middle below them.
pub fn shown(sprites: &Sprites, style: &Style) -> Vec<Option<u8>> {
    moved(sprites, style, sprites.corner.0 as i32 + FINE.0 as i32 / 2)
}
/// The same with the corner at this dot of the 48, wherever the foot is then.
pub fn moved(sprites: &Sprites, style: &Style, corner: i32) -> Vec<Option<u8>> {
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
                _ => [None, Some(style.shared[0]), Some(own), Some(style.shared[1])][(bits >> (6 - x % 8 / 2 * 2) & 3) as usize],
            };
            let x = left + x as i32;
            if colour.is_some() && (0..FINE.0 as i32).contains(&x) {
                out[line * FINE.0 + x as usize] = colour;
            }
        }
    }
    out
}
