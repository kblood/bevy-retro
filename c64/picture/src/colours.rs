//! The sixteen colours, how far they are from others, and what a painting is painted in.

use retro_pixels::Pic;
use std::collections::HashMap;

/// The 16 colours as they look on a good screen: Colodore (Philip Timmermann, 2017), measured from the chip's PAL signal.
pub const COLOURS: [u32; 16] = [
    0x000000, 0xffffff, 0x813338, 0x75cec8, 0x8e3c97, 0x56ac4d, 0x2e2c9b, 0xedf171, 0x8e5029, 0x553800, 0xc46c71, 0x4a4a4a, 0x7b7b7b,
    0xa9ff9f, 0x706deb, 0xb2b2b2,
];
/// The same as VICE shows them, brighter and stronger.
pub const VICE: [u32; 16] = [
    0x000000, 0xffffff, 0xaf3c58, 0x7ef3d6, 0xaa40f5, 0x62d532, 0x2c3dec, 0xffff46, 0xb7631e, 0x775300, 0xee7b95, 0x626262, 0x949494,
    0xb7ff86, 0x7385ff, 0xcdcdcd,
];
/// In these all pictures are shown, painted and compared: the ones of the build, whatever a painting was made in.
pub const SHOWN: [u32; 16] = COLOURS;
/// The older measure of the same signal (Pepto, 2001), which many drawing programs have.
pub const PEPTO: [u32; 16] = [
    0x000000, 0xffffff, 0x68372b, 0x70a4b2, 0x6f3d86, 0x588d43, 0x352879, 0xb8c76f, 0x6f4f25, 0x433900, 0x9a6759, 0x444444, 0x6c6c6c,
    0x9ad284, 0x6c5eb5, 0x959595,
];

/// Light and two directions of colour, in which equal steps look equally large (OKLab).
pub type Lab = [f32; 3];

pub fn lab(rgb: [f32; 3]) -> Lab {
    let c = rgb.map(|c| {
        let c = c / 255.0;
        if c <= 0.04045 { c / 12.92 } else { ((c + 0.055) / 1.055).powf(2.4) }
    });
    let sum = |m: [f32; 3], v: [f32; 3]| m[0] * v[0] + m[1] * v[1] + m[2] * v[2];
    let l = [
        sum([0.412_221_46, 0.536_332_55, 0.051_445_995], c).cbrt(),
        sum([0.211_903_5, 0.680_699_5, 0.107_396_96], c).cbrt(),
        sum([0.088_302_46, 0.281_718_85, 0.629_978_7], c).cbrt(),
    ];
    [
        sum([0.210_454_26, 0.793_617_8, -0.004_072_047], l),
        sum([1.977_998_5, -2.428_592_2, 0.450_593_7], l),
        sum([0.025_904_037, 0.782_771_77, -0.808_675_77], l),
    ]
}
pub fn parts(rgb: u32) -> [f32; 3] {
    [16, 8, 0].map(|s| (rgb >> s & 255) as f32)
}
/// Between the ways the sixteen are seen: a picture has to hold on a screen and in VICE.
pub fn palette() -> [Lab; 16] {
    std::array::from_fn(|i| {
        let (a, b) = (lab(parts(COLOURS[i])), lab(parts(VICE[i])));
        std::array::from_fn(|k| (a[k] + b[k]) / 2.0)
    })
}
/// In what colours a picture is painted.
#[derive(Clone, Debug, serde::Serialize)]
pub struct Inks {
    /// `build` is [`COLOURS`]; `pepto` and `vice` are other lists of the same sixteen, whose dots are taken by their number; without
    /// one the picture is painted in colours that no C64 has.
    pub list: Option<&'static str>,
    /// Of 100 dots, how many have exactly a colour of that list, or of the build's if there is none.
    pub exact: f32,
    /// How many different colours there are.
    pub shades: usize,
    #[serde(skip)]
    pub colours: [u32; 16],
}
impl Inks {
    pub fn of(pic: &Pic) -> Inks {
        let mut count: HashMap<[u8; 3], usize> = HashMap::new();
        pic.dots.iter().filter(|d| d[3] > 127).for_each(|d| *count.entry([d[0], d[1], d[2]]).or_default() += 1);
        let all = count.values().sum::<usize>().max(1) as f32;
        let lists = [("build", COLOURS), ("pepto", PEPTO), ("vice", VICE)];
        let exact = |l: &[u32; 16]| l.iter().filter_map(|c| count.get(&parts(*c).map(|v| v as u8))).sum::<usize>() as f32 / all;
        let labs = lists.map(|l| l.1.map(|c| lab(parts(c))));
        let mut near = [0.0; 3];
        for (rgb, n) in &count {
            let l = lab(rgb.map(f32::from));
            near.iter_mut()
                .zip(&labs)
                .filter(|(_, list)| list.iter().any(|c| far(*c, l) < 0.0016))
                .for_each(|(s, _)| *s += *n as f32 / all);
        }
        // Black and white are in all of them, so the one with the most dots counts and the first of equals.
        let best = (0..3).rev().max_by(|a, b| (exact(&lists[*a].1) + near[*a]).total_cmp(&(exact(&lists[*b].1) + near[*b]))).unwrap_or(0);
        let is = if near[best] >= 0.6 { best } else { 0 };
        Inks {
            list: (near[best] >= 0.6).then_some(lists[is].0),
            exact: exact(&lists[is].1) * 100.0,
            shades: count.len(),
            colours: lists[is].1,
        }
    }
    /// In the colours of the build and no others.
    pub fn right(&self) -> bool {
        self.list == Some("build") && self.exact > 99.999
    }
    /// What a painter has to know about it.
    pub fn told(&self) -> Option<String> {
        let rest = format!("{} colours, {:.1} % of the dots exactly", self.shades, self.exact);
        match self.list {
            _ if self.right() => None,
            Some("build") => Some(format!("not all of it is in the sixteen colours of the build ({rest}); the nearest ones were taken")),
            Some(other) => Some(format!(
                "it is not in the colours of the build but in those of `{other}` ({rest}); they were taken by their number, so the C64 build shows it in other shades than the file"
            )),
            None => Some(format!(
                "it is not in the sixteen colours of the C64 ({rest} in the build's); the C64 build looks different from the file"
            )),
        }
    }
    /// The number of a colour, and whether it is exactly that one.
    pub fn nr(&self, rgb: [u8; 3]) -> (u8, bool) {
        let l = lab(rgb.map(f32::from));
        let off = |c: &u8| far(lab(parts(self.colours[*c as usize])), l);
        let c = (0..16u8).min_by(|a, b| off(a).total_cmp(&off(b))).unwrap_or(0);
        (c, parts(self.colours[c as usize]).map(|v| v as u8) == rgb)
    }
}
/// The nearest of the build's colours.
pub fn nearest(l: Lab) -> u8 {
    (0..16u8).min_by(|a, b| far(lab(parts(COLOURS[*a as usize])), l).total_cmp(&far(lab(parts(COLOURS[*b as usize])), l))).unwrap_or(0)
}

/// How badly each of the 16 colours suits a dot.
pub type Costs = [f32; 16];
/// The pattern that mixes two colours.
pub(crate) const BAYER: [[f32; 4]; 4] = [[0.0, 8.0, 2.0, 10.0], [12.0, 4.0, 14.0, 6.0], [3.0, 11.0, 1.0, 9.0], [15.0, 7.0, 13.0, 5.0]];

/// Of the dots under each of the smaller picture's: the one that is most like the others, so that lines stay sharp and no new colours
/// come up; and how much of the dot is covered at all.
pub(crate) fn smaller(pic: &Pic, x0: f32, y0: f32, wide: f32, high: f32, w: usize, h: usize) -> Vec<(Lab, f32)> {
    let mut known: HashMap<[u8; 4], Lab> = HashMap::new();
    let mut out = Vec::with_capacity(w * h);
    let mut under: Vec<(Lab, f32)> = vec![];
    for (y, x) in (0..h).flat_map(|y| (0..w).map(move |x| (y, x))) {
        let (l, r) = (x0 + x as f32 * wide, x0 + (x + 1) as f32 * wide);
        let (t, b) = (y0 + y as f32 * high, y0 + (y + 1) as f32 * high);
        let mut seen = 0.0;
        under.clear();
        for sy in t.floor() as i32..b.ceil() as i32 {
            for sx in l.floor() as i32..r.ceil() as i32 {
                let part = (r.min(sx as f32 + 1.0) - l.max(sx as f32)).max(0.0) * (b.min(sy as f32 + 1.0) - t.max(sy as f32)).max(0.0);
                let c = pic.at(sx, sy);
                let part = part * c[3] as f32 / 255.0;
                if part > 1e-4 {
                    under.push((*known.entry(c).or_insert_with(|| lab([c[0] as f32, c[1] as f32, c[2] as f32])), part));
                }
                seen += part;
            }
        }
        let off = |a: &(Lab, f32)| under.iter().map(|b| b.1 * far(a.0, b.0).sqrt()).sum::<f32>() - 1e-3 * a.1;
        let is = under.iter().map(|a| (off(a), a.0)).min_by(|a, b| a.0.total_cmp(&b.0)).map_or([0.0; 3], |a| a.1);
        out.push((is, seen / (wide * high)));
    }
    out
}
pub(crate) fn far(a: Lab, b: Lab) -> f32 {
    (0..3).map(|i| (a[i] - b[i]).powi(2)).sum()
}

/// The brightest colours, for words on black: the one nearest to the one that was meant.
pub fn ink(rgb: u32) -> u8 {
    let all = palette();
    let mut l = lab(parts(rgb));
    l[0] = l[0].max(0.62);
    let c = all.map(|p| (l[0] - p[0]).powi(2) + 2.6 * ((l[1] - p[1]).powi(2) + (l[2] - p[2]).powi(2)));
    [1u8, 3, 5, 7, 10, 13, 14, 15].into_iter().min_by(|a, b| c[*a as usize].total_cmp(&c[*b as usize])).unwrap_or(1)
}

pub const NAMES: [&str; 16] = [
    "black",
    "white",
    "red",
    "cyan",
    "purple",
    "green",
    "blue",
    "yellow",
    "orange",
    "brown",
    "light red",
    "dark grey",
    "grey",
    "light green",
    "light blue",
    "light grey",
];
pub fn name(colour: u8) -> &'static str {
    NAMES[colour as usize & 15]
}

