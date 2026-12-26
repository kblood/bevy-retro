//! The floor and the ways on it, in whole numbers. The packer has worked out the ways between the corners; what is left is to
//! see which corners the two ends can be reached from. Places are off by up to 1/16 dot, so everything here forgives 3/16.
use ami_contract::{
    story::{Floor, NO},
    word,
};

/// Up and down a picture one walks at 2/5 of the speed across it, as on the PC.
const DEEP: (u32, u32) = (5, 2);
/// How much is forgiven.
const NEAR: i32 = 3;
/// More corners than this, and more places where one line meets outlines, are not expected.
pub const CORNERS: usize = 64;
const CUTS: usize = 32;
/// The whole of a line, for shares of it.
const WHOLE: i32 = 1 << 14;

/// A place on the floor, in 1/16 dots.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Spot {
    pub x: i16,
    pub y: i16,
}

impl Spot {
    /// From whole dots.
    pub fn dots(x: i16, y: i16) -> Spot {
        Spot { x: x.saturating_mul(16), y: y.saturating_mul(16) }
    }
    pub fn away(self, from: Spot) -> (i32, i32) {
        (self.x as i32 - from.x as i32, self.y as i32 - from.y as i32)
    }
    pub fn far(self, from: Spot) -> u32 {
        let (x, y) = self.away(from);
        root((x * x + y * y) as u32)
    }
    /// The same, but the way up and down the picture counts for more: how long one walks.
    pub fn effort(self, from: Spot) -> u32 {
        let (x, y) = self.away(from);
        root((x * x) as u32 + (y * y) as u32 / (DEEP.1 * DEEP.1) * (DEEP.0 * DEEP.0))
    }
    pub fn plus(self, x: i32, y: i32) -> Spot {
        Spot { x: (self.x as i32 + x) as i16, y: (self.y as i32 + y) as i16 }
    }
}

/// As much of the effort as goes up and down.
pub fn deep(y: u32) -> u32 {
    y * DEEP.0 / DEEP.1
}

/// The square root, rounded down.
pub fn root(mut n: u32) -> u32 {
    let (mut r, mut bit) = (0, 1 << 30);
    while bit > n {
        bit >>= 2;
    }
    while bit != 0 {
        if n >= r + bit {
            n -= r + bit;
            r = (r >> 1) + bit;
        } else {
            r >>= 1;
        }
        bit >>= 2;
    }
    r
}

/// `part` of `whole` as a share of [`WHOLE`]; 0 <= part <= whole.
fn share(mut part: u32, mut whole: u32) -> i32 {
    while whole > 0xffff {
        (part, whole) = (part >> 1, whole >> 1);
    }
    if whole == 0 { 0 } else { (part * WHOLE as u32 / whole) as i32 }
}

fn mix(a: Spot, b: Spot, t: i32) -> Spot {
    let (x, y) = b.away(a);
    a.plus((x * t + WHOLE / 2) >> 14, (y * t + WHOLE / 2) >> 14)
}

/// How far along a-b the place nearest to p lies.
fn along(p: Spot, a: Spot, b: Spot) -> i32 {
    let ((x, y), (px, py)) = (b.away(a), p.away(a));
    let (dot, len) = (px * x + py * y, x * x + y * y);
    share(dot.clamp(0, len) as u32, len as u32)
}

fn near(p: Spot, a: Spot, b: Spot) -> bool {
    let between = |p: i16, a: i16, b: i16| {
        let (p, a, b) = (p as i32, a as i32, b as i32);
        p >= a.min(b) - NEAR && p <= a.max(b) + NEAR
    };
    if !between(p.x, a.x, b.x) || !between(p.y, a.y, b.y) {
        return false;
    }
    let ((x, y), (px, py)) = (b.away(a), p.away(a));
    (px * y - py * x).abs() <= NEAR * x.abs().max(y.abs())
}

/// The way that is still to go: perhaps onto the floor, over some corners, to its end, and perhaps to a spot off the floor.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Way {
    pub first: Option<Spot>,
    /// The corner to go to next and the last one; [`NO`]: no more.
    pub corner: u8,
    pub last: u8,
    pub end: Option<Spot>,
    pub then: Option<Spot>,
}

impl Way {
    fn none() -> Way {
        Way { first: None, corner: NO, last: NO, end: None, then: None }
    }
    pub fn next(&mut self, map: &Map) -> Option<Spot> {
        if let Some(s) = self.first.take() {
            return Some(s);
        }
        if self.corner != NO {
            let c = self.corner;
            self.corner = if c == self.last { NO } else { map.step(c, self.last) };
            return Some(map.corner(c));
        }
        self.end.take().or_else(|| self.then.take())
    }
    pub fn goal(&self) -> Option<Spot> {
        self.then.or(self.end).or(self.first)
    }
}

/// The floor of a room, with the places of its lists worked out.
pub struct Map<'a> {
    b: &'a [u8],
    outlines: u8,
    corners: (usize, usize),
    steps: usize,
    ways: usize,
    rims: (usize, usize),
}

impl<'a> Map<'a> {
    pub fn new(floor: Floor<'a>) -> Map<'a> {
        let b = floor.0;
        let (outlines, c, r) = (b[0] + b[1], b[2] as usize, b[3] as usize);
        let mut at = 4;
        for _ in 0..outlines {
            at += 2 + b[at] as usize * 4;
        }
        let steps = at + c * 4;
        let ways = (steps + c * c).next_multiple_of(2);
        Map { b, outlines, corners: (at, c), steps, ways, rims: (ways + c * c * 2, r) }
    }
    fn spot(&self, at: usize) -> Spot {
        Spot { x: word(self.b, at) as i16, y: word(self.b, at + 2) as i16 }
    }
    fn corner(&self, nr: u8) -> Spot {
        self.spot(self.corners.0 + nr as usize * 4)
    }
    fn step(&self, from: u8, to: u8) -> u8 {
        self.b[self.steps + from as usize * self.corners.1 + to as usize]
    }
    fn rim(&self, nr: usize) -> (Spot, Spot) {
        let at = self.rims.0 + nr * 8;
        (self.spot(at), self.spot(at + 4))
    }
    /// Calls `f` for every side of every outline; its number comes first.
    fn sides(&self, mut f: impl FnMut(u8, Spot, Spot)) {
        let mut at = 4;
        for nr in 0..self.outlines {
            let n = self.b[at] as usize;
            let mut a = self.spot(at + 2 + (n - 1) * 4);
            for i in 0..n {
                let b = self.spot(at + 2 + i * 4);
                f(nr, a, b);
                a = b;
            }
            at += 2 + n * 4;
        }
    }

    /// Within an outline to walk in and in no hole.
    fn inside(&self, p: Spot) -> bool {
        // A bit for each outline: whether p lies in it.
        let mut within = 0u32;
        self.sides(|nr, a, b| {
            if (a.y > p.y) != (b.y > p.y) {
                let ((x, y), (px, py)) = (b.away(a), p.away(a));
                let (left, right) = (px * y, py * x);
                if if y > 0 { left < right } else { left > right } {
                    within ^= 1 << nr;
                }
            }
        });
        let walks = (1u32 << self.b[0]) - 1;
        within & walks != 0 && within & !walks == 0
    }

    /// On the floor, its rim included.
    pub fn on(&self, p: Spot) -> bool {
        self.inside(p)
            || (0..self.rims.1).any(|i| {
                let (a, b) = self.rim(i);
                near(p, a, b)
            })
    }

    /// Whether one can walk straight from a to b.
    fn free(&self, a: Spot, b: Spot) -> bool {
        let (rx, ry) = b.away(a);
        let long = rx.abs().max(ry.abs());
        if long <= NEAR {
            return true;
        }
        // Where the line meets outlines; between two such places it is wholly on the floor or wholly off it.
        let mut cuts = [0i32; CUTS];
        let mut used = 2;
        cuts[1] = WHOLE;
        let mut cut = |t: i32| {
            if used < CUTS {
                cuts[used] = t;
            }
            used += 1;
        };
        let (left, right) = (a.x.min(b.x) as i32 - NEAR, a.x.max(b.x) as i32 + NEAR);
        let (top, low) = (a.y.min(b.y) as i32 - NEAR, a.y.max(b.y) as i32 + NEAR);
        self.sides(|_, c, d| {
            if (c.x.max(d.x) as i32) < left || (c.x.min(d.x) as i32) > right {
                return;
            }
            if (c.y.max(d.y) as i32) < top || (c.y.min(d.y) as i32) > low {
                return;
            }
            let ((sx, sy), (cx, cy)) = (d.away(c), c.away(a));
            let cross = rx * sy - ry * sx;
            if cross != 0 {
                let (mut t, mut u) = (cx * sy - cy * sx, cx * ry - cy * rx);
                if cross < 0 {
                    (t, u) = (-t, -u);
                }
                let whole = cross.abs();
                if (0..=whole).contains(&t) && (0..=whole).contains(&u) {
                    cut(share(t as u32, whole as u32));
                }
            }
            if near(c, a, b) {
                cut(along(c, a, b));
            }
        });
        if used > CUTS {
            return false;
        }
        let cuts = &mut cuts[..used];
        for i in 1..cuts.len() {
            let mut k = i;
            while k > 0 && cuts[k - 1] > cuts[k] {
                cuts.swap(k - 1, k);
                k -= 1;
            }
        }
        // What is shorter than a quarter of a dot is not looked at.
        cuts.windows(2).all(|w| (w[1] - w[0]) * long <= 4 * WHOLE || self.on(mix(a, b, (w[0] + w[1]) / 2)))
    }

    /// The place on a rim nearest to p, with its square distance and the number of the rim. Only what comes behind `after`, so
    /// that the next one can be asked for.
    fn nearest(&self, p: Spot, after: Option<(u32, usize)>) -> Option<((u32, usize), Spot)> {
        let mut best: Option<((u32, usize), Spot)> = None;
        for i in 0..self.rims.1 {
            let (a, b) = self.rim(i);
            let q = mix(a, b, along(p, a, b));
            let (x, y) = q.away(p);
            let key = ((x * x + y * y) as u32, i);
            if after.is_none_or(|a| key > a) && best.is_none_or(|b| key < b.0) {
                best = Some((key, q));
            }
        }
        best
    }

    /// The shortest way to a place on the floor, if there is one.
    fn lead(&self, from: Spot, to: Spot, way: &mut Way) -> bool {
        (way.corner, way.last, way.end) = (NO, NO, Some(to));
        if self.free(from, to) {
            return true;
        }
        let n = self.corners.1.min(CORNERS);
        let (mut near, mut rest) = ([0u32; CORNERS], [0u32; CORNERS]);
        // What is seen from the two ends is looked at only when it could make the way shorter: 0 not yet, 1 yes, 2 no.
        let mut seen = [[0u8; CORNERS]; 2];
        for i in 0..n {
            let c = self.corner(i as u8);
            (near[i], rest[i]) = (from.far(c), c.far(to));
        }
        let mut sees = |end: usize, i: usize| {
            let s = &mut seen[end][i];
            if *s == 0 {
                let c = self.corner(i as u8);
                *s = if if end == 0 { self.free(from, c) } else { self.free(c, to) } { 1 } else { 2 };
            }
            *s == 1
        };
        let mut best = u32::MAX;
        for i in 0..n {
            let mut at = self.ways + i * self.corners.1 * 2;
            for (k, rest) in rest[..n].iter().enumerate() {
                let between = word(self.b, at) as u32;
                at += 2;
                let all = near[i] + between + rest;
                if all < best && (i == k || self.step(i as u8, k as u8) != NO) && sees(0, i) && sees(1, k) {
                    best = all;
                    (way.corner, way.last) = (i as u8, k as u8);
                }
            }
        }
        best != u32::MAX
    }

    /// The way from one spot to another, or to the nearest one that can be reached.
    pub fn route(&self, from: Spot, to: Spot) -> Way {
        let mut way = Way::none();
        if self.b[0] == 0 {
            way.end = Some(to);
            return way;
        }
        let mut start = from;
        if !self.on(from) {
            let Some((_, q)) = self.nearest(from, None) else {
                way.end = Some(to);
                return way;
            };
            way.first = Some(q);
            start = q;
        }
        if self.on(to) && self.lead(start, to, &mut way) {
            return way;
        }
        let mut after = None;
        while let Some((key, q)) = self.nearest(to, after) {
            if self.lead(start, q, &mut way) {
                return way;
            }
            after = Some(key);
        }
        (way.corner, way.end) = (NO, None);
        way
    }
}
