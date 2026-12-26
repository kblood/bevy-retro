//! The floor: where one can walk and the shortest way. Polygons may overlap; holes are cut out of their sum.
use adv_contract::Spot;

type P = (f64, f64);

pub struct Floor {
    walk: Vec<Vec<P>>,
    holes: Vec<Vec<P>>,
    edges: Vec<(P, P)>,
    /// Every corner, also those where two outlines cross: a shortest way only turns at these.
    nodes: Vec<P>,
    eps: f64,
}

fn dist(a: P, b: P) -> f64 {
    (a.0 - b.0).hypot(a.1 - b.1)
}

fn mix(a: P, b: P, t: f64) -> P {
    (a.0 + (b.0 - a.0) * t, a.1 + (b.1 - a.1) * t)
}

/// How far along a-b the point nearest to p lies, 0 to 1.
fn along(p: P, a: P, b: P) -> f64 {
    let (dx, dy) = (b.0 - a.0, b.1 - a.1);
    let d = dx * dx + dy * dy;
    if d == 0.0 { 0.0 } else { (((p.0 - a.0) * dx + (p.1 - a.1) * dy) / d).clamp(0.0, 1.0) }
}

fn off(p: P, a: P, b: P) -> f64 {
    dist(p, mix(a, b, along(p, a, b)))
}

fn outline(poly: &[P]) -> impl Iterator<Item = (P, P)> + '_ {
    (0..poly.len()).map(|i| (poly[i], poly[(i + 1) % poly.len()]))
}

fn contains(poly: &[P], p: P) -> bool {
    outline(poly).filter(|&(a, b)| (a.1 > p.1) != (b.1 > p.1) && p.0 < a.0 + (p.1 - a.1) / (b.1 - a.1) * (b.0 - a.0)).count() % 2 == 1
}

fn wide(s: Spot) -> P {
    (s.x as f64, s.y as f64)
}

fn spot(p: P) -> Spot {
    Spot { x: p.0 as f32, y: p.1 as f32 }
}

impl Floor {
    pub fn new(walk: &[Vec<Spot>], holes: &[Vec<Spot>]) -> Floor {
        let read = |list: &[Vec<Spot>]| -> Vec<Vec<P>> {
            let good = |p: &&Vec<Spot>| p.len() > 2 && p.iter().all(|s| s.x.is_finite() && s.y.is_finite());
            list.iter().filter(good).map(|p| p.iter().map(|&s| wide(s)).collect()).collect()
        };
        let (walk, holes) = (read(walk), read(holes));
        let edges: Vec<(P, P)> = walk.iter().chain(&holes).flat_map(|p| outline(p)).collect();
        let size = edges.iter().fold(0.0f64, |m, (a, _)| m.max(a.0.abs()).max(a.1.abs()));
        let mut floor = Floor { walk, holes, edges, nodes: vec![], eps: (size * 1e-5).max(1e-6) };
        let mut nodes: Vec<P> = vec![];
        for &(a, b) in &floor.edges {
            for t in floor.cuts(a, b) {
                let p = mix(a, b, t);
                if floor.on(p) && nodes.iter().all(|&n| dist(n, p) > floor.eps) {
                    nodes.push(p);
                }
            }
        }
        floor.nodes = nodes;
        floor
    }

    /// On the floor, its rim included.
    fn on(&self, p: P) -> bool {
        let rim = |poly: &[P]| outline(poly).any(|(a, b)| off(p, a, b) <= self.eps);
        self.walk.iter().any(|w| contains(w, p) || rim(w)) && !self.holes.iter().any(|h| contains(h, p) && !rim(h))
    }

    fn inside(&self, p: P) -> bool {
        self.walk.iter().any(|w| contains(w, p)) && !self.holes.iter().any(|h| contains(h, p))
    }

    /// Where the line a-b meets an outline, as shares of its length, with both ends.
    fn cuts(&self, a: P, b: P) -> Vec<f64> {
        let mut cuts = vec![0.0, 1.0];
        let (rx, ry) = (b.0 - a.0, b.1 - a.1);
        for &(c, d) in &self.edges {
            let (sx, sy) = (d.0 - c.0, d.1 - c.1);
            let cross = rx * sy - ry * sx;
            if cross.abs() > 1e-12 {
                let t = ((c.0 - a.0) * sy - (c.1 - a.1) * sx) / cross;
                let u = ((c.0 - a.0) * ry - (c.1 - a.1) * rx) / cross;
                if (0.0..=1.0).contains(&t) && (-1e-9..=1.0 + 1e-9).contains(&u) {
                    cuts.push(t);
                }
            }
            if off(c, a, b) <= self.eps {
                cuts.push(along(c, a, b));
            }
        }
        cuts.sort_by(f64::total_cmp);
        cuts
    }

    /// Whether one can walk straight from a to b. Along a rim one side must be floor, so that a hole that touches a wall
    /// leaves no gap.
    fn free(&self, a: P, b: P) -> bool {
        let len = dist(a, b);
        if len <= self.eps {
            return true;
        }
        let n = (-(b.1 - a.1) / len * self.eps * 3.0, (b.0 - a.0) / len * self.eps * 3.0);
        self.cuts(a, b).windows(2).all(|w| {
            let m = mix(a, b, (w[0] + w[1]) / 2.0);
            (w[1] - w[0]) * len <= self.eps * 2.0 || self.inside((m.0 + n.0, m.1 + n.1)) || self.inside((m.0 - n.0, m.1 - n.1))
        })
    }

    /// The point of the rim nearest to p; with `reached` only of rims that touch one of these corners.
    fn nearest(&self, p: P, reached: Option<&[P]>) -> Option<P> {
        let mut best: Option<(f64, P)> = None;
        for &(a, b) in &self.edges {
            for w in self.cuts(a, b).windows(2) {
                let (c, d) = (mix(a, b, w[0]), mix(a, b, w[1]));
                let q = mix(c, d, along(p, c, d));
                let far = dist(p, q);
                let near = |n: &P| dist(*n, c) <= self.eps * 2.0 || dist(*n, d) <= self.eps * 2.0;
                if dist(c, d) > self.eps
                    && best.is_none_or(|(b, _)| far < b)
                    && reached.is_none_or(|r| r.iter().any(near))
                    && self.free(c, d)
                {
                    best = Some((far, q));
                }
            }
        }
        best.map(|b| b.1)
    }

    /// A* over the corners. Gives the way to the goal, if there is one, and all corners reached.
    fn explore(&self, start: P, goal: Option<P>) -> (Option<Vec<P>>, Vec<P>) {
        let mut points = self.nodes.clone();
        points.extend(goal);
        let last = points.len();
        let mut cost = vec![f64::INFINITY; last];
        let mut from = vec![usize::MAX; last];
        let mut done = vec![false; last];
        let rest = |p: P| goal.map_or(0.0, |g| dist(p, g));
        let (mut here, mut spent, mut at) = (start, 0.0, usize::MAX);
        loop {
            for i in 0..last {
                let c = spent + dist(here, points[i]);
                if !done[i] && c < cost[i] && self.free(here, points[i]) {
                    (cost[i], from[i]) = (c, at);
                }
            }
            let open = (0..last).filter(|&i| !done[i] && cost[i].is_finite());
            let Some(i) = open.min_by(|&i, &j| (cost[i] + rest(points[i])).total_cmp(&(cost[j] + rest(points[j])))) else { break };
            done[i] = true;
            (here, spent, at) = (points[i], cost[i], i);
            if goal.is_some() && i == last - 1 {
                let mut way = vec![];
                while at != usize::MAX {
                    way.push(points[at]);
                    at = from[at];
                }
                way.reverse();
                way.dedup_by(|a, b| dist(*a, *b) <= self.eps);
                return (Some(way), vec![]);
            }
        }
        (None, (0..last).filter(|&i| done[i]).map(|i| points[i]).collect())
    }

    /// The corners at which a shortest way can turn: those with less than half a circle of wall.
    pub fn corners(&self) -> Vec<Spot> {
        const PARTS: usize = 360;
        let turns = |n: P| {
            let open = |i: usize| {
                let (s, c) = (i as f64 / PARTS as f64 * std::f64::consts::TAU).sin_cos();
                self.inside((n.0 + c * self.eps * 50.0, n.1 + s * self.eps * 50.0))
            };
            let open: Vec<bool> = (0..PARTS).map(open).collect();
            let walls = open.iter().chain(&open).copied().collect::<Vec<_>>();
            walls.split(|o| *o).any(|wall| !wall.is_empty() && wall.len() < PARTS / 2 - 1)
        };
        self.nodes.iter().filter(|n| turns(**n)).map(|n| spot(*n)).collect()
    }

    /// Whether one can walk straight from one spot to another.
    pub fn straight(&self, a: Spot, b: Spot) -> bool {
        self.free(wide(a), wide(b))
    }

    /// The pieces of the outlines along which one can walk.
    pub fn rims(&self) -> Vec<(Spot, Spot)> {
        let piece = |a: P, b: P, w: &[f64]| (mix(a, b, w[0]), mix(a, b, w[1]));
        let all = self.edges.iter().flat_map(|&(a, b)| self.cuts(a, b).windows(2).map(|w| piece(a, b, w)).collect::<Vec<_>>());
        all.filter(|&(a, b)| dist(a, b) > self.eps && self.free(a, b)).map(|(a, b)| (spot(a), spot(b))).collect()
    }

    /// The way from one spot to another, or to the nearest one that can be reached. The start is left out.
    pub fn route(&self, from: Spot, to: Spot) -> Vec<Spot> {
        if self.walk.is_empty() {
            return vec![to];
        }
        let (a, b) = (wide(from), wide(to));
        let mut way = vec![];
        let start = if self.on(a) {
            a
        } else {
            let Some(n) = self.nearest(a, None) else { return vec![to] };
            way.push(n);
            n
        };
        let direct = if !self.on(b) {
            None
        } else if self.free(start, b) {
            Some(vec![b])
        } else {
            self.explore(start, Some(b)).0
        };
        way.extend(direct.unwrap_or_else(|| {
            let reached = self.explore(start, None).1;
            match self.nearest(b, Some(&reached)) {
                Some(q) if self.free(start, q) => vec![q],
                Some(q) => self.explore(start, Some(q)).0.unwrap_or_default(),
                None => vec![],
            }
        }));
        way.into_iter().map(spot).collect()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn poly(p: &[(f32, f32)]) -> Vec<Spot> {
        p.iter().map(|&(x, y)| Spot { x, y }).collect()
    }

    fn rect(x: f32, y: f32, w: f32, h: f32) -> Vec<Spot> {
        poly(&[(x, y), (x + w, y), (x + w, y + h), (x, y + h)])
    }

    fn s(x: f32, y: f32) -> Spot {
        Spot { x, y }
    }

    #[test]
    fn round_a_hole() {
        let f = Floor::new(&[rect(0., 0., 100., 100.)], &[rect(40., 20., 20., 60.)]);
        assert_eq!(f.route(s(10., 10.), s(90., 10.)), [s(90., 10.)]);
        // The shorter way is over the top.
        assert_eq!(f.route(s(10., 40.), s(90., 40.)), [s(40., 20.), s(60., 20.), s(90., 40.)]);
        // A click in the hole ends at its near rim, one outside at the wall.
        assert_eq!(f.route(s(10., 50.), s(45., 50.)), [s(40., 50.)]);
        assert_eq!(f.route(s(10., 10.), s(50., -30.)), [s(50., 0.)]);
        assert_eq!(f.route(s(10., 50.), s(130., 50.)).last(), Some(&s(100., 50.)));
    }

    #[test]
    fn sums_walls_and_islands() {
        // Two overlapping arms make an L; the inner corner exists only where the outlines cross.
        let f = Floor::new(&[rect(0., 0., 20., 100.), rect(0., 80., 100., 20.)], &[]);
        assert_eq!(f.route(s(10., 10.), s(90., 90.)), [s(20., 80.), s(90., 90.)]);
        // A hole from wall to wall leaves no gap, and the far side can not be reached.
        let f = Floor::new(&[rect(0., 0., 100., 100.)], &[rect(40., 0., 20., 100.)]);
        assert_eq!(f.route(s(10., 50.), s(90., 50.)), [s(40., 50.)]);
        // Neighbours that share an edge are one floor. Metres work as well.
        let f = Floor::new(&[rect(-3., -2., 3., 4.), rect(0., -2., 3., 4.)], &[]);
        assert_eq!(f.route(s(-2.5, 0.), s(2.5, 1.)), [s(2.5, 1.)]);
        // From off the floor one steps on it first.
        assert_eq!(f.route(s(-5., 0.), s(2., 0.)), [s(-3., 0.), s(2., 0.)]);
    }
}
