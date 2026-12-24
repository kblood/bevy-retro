use crate::town::{HOUSES, MAX, MIN};
use retro_draw::above::{Point, TILE, Zoom};

#[derive(Clone, Copy)]
pub struct Body {
    pub at: Point,
    pub heading: u8,
}

#[derive(Clone, Copy)]
pub struct Disc {
    pub at: Point,
    pub radius: i32,
}

impl Disc {
    pub fn meets(self, other: Self) -> bool {
        let dx = self.at.x - other.at.x;
        let dy = self.at.y - other.at.y;
        let limit = self.radius + other.radius;
        dx.abs() < limit && dy.abs() < limit && dx * dx + dy * dy < limit * limit
    }

    pub fn hits_town(self) -> bool {
        let r = self.radius;
        if self.at.x - r < MIN.x || self.at.x + r > MAX.x || self.at.y - r < MIN.y || self.at.y + r > MAX.y {
            return true;
        }
        HOUSES.iter().any(|house| {
            let x = house.tile.x * TILE;
            let y = house.tile.y * TILE;
            let dx = self.at.x - self.at.x.clamp(x, x + i32::from(house.wide) * TILE);
            let dy = self.at.y - self.at.y.clamp(y, y + i32::from(house.deep) * TILE);
            dx.abs() < r && dy.abs() < r && dx * dx + dy * dy < r * r
        })
    }
}

impl Body {
    pub fn car(self) -> [Disc; 2] {
        [
            Disc {
                at: advance(self.at, self.heading, -49),
                radius: 57,
            },
            Disc {
                at: advance(self.at, self.heading, 49),
                radius: 57,
            },
        ]
    }

    pub fn person(self) -> Disc {
        Disc { at: self.at, radius: 23 }
    }
}

/// One quadrant of sine in 8-bit fractions. Heading zero faces north.
fn sin(heading: u8) -> i32 {
    const SIN: [i32; 17] = [0, 25, 50, 74, 98, 121, 142, 162, 181, 198, 213, 226, 237, 245, 251, 255, 256];
    let step = (heading.wrapping_add(2) / 4) as usize;
    let offset = step & 15;
    let magnitude = SIN[if step & 16 == 0 { offset } else { 16 - offset }];
    if step & 32 == 0 { magnitude } else { -magnitude }
}

pub fn advance(at: Point, heading: u8, distance: i32) -> Point {
    Point::new(
        at.x + sin(heading) * distance / 256,
        at.y - sin(heading.wrapping_add(64)) * distance / 256,
    )
}

pub fn walking_heading(x: i32, y: i32) -> Option<u8> {
    Some(match (x, y) {
        (0, -1) => 0,
        (1, -1) => 32,
        (1, 0) => 64,
        (1, 1) => 96,
        (0, 1) => 128,
        (-1, 1) => 160,
        (-1, 0) => 192,
        (-1, -1) => 224,
        _ => return None,
    })
}

pub fn zoom(previous: Zoom, speed: i32) -> Zoom {
    match (previous, speed.abs()) {
        (Zoom::Near | Zoom::Cruise, 29..) => Zoom::Fast,
        (Zoom::Fast, 25..) => Zoom::Fast,
        (Zoom::Near, 15..) | (Zoom::Cruise | Zoom::Fast, 11..) => Zoom::Cruise,
        _ => Zoom::Near,
    }
}

#[derive(Clone, Copy)]
pub struct Follower {
    pub body: Body,
    pub route: &'static [Point; 4],
    pub next: usize,
    pub pace: i32,
    pub paint: u8,
    pub steps: u8,
}

impl Follower {
    pub fn new(route: &'static [Point; 4], segment: usize, offset: i32, pace: i32, paint: u8) -> Self {
        let start = route[segment];
        let next = (segment + 1) % route.len();
        let heading = cardinal(start, route[next]);
        Self {
            body: Body {
                at: advance(start, heading, offset),
                heading,
            },
            route,
            next,
            pace,
            paint,
            steps: 0,
        }
    }

    pub fn forward(mut self) -> Self {
        let dest = self.route[self.next];
        let from = self.body.at;
        let heading = cardinal(from, dest);
        let distance = (dest.x - from.x).abs() + (dest.y - from.y).abs();
        self.body.heading = heading;
        if distance <= self.pace {
            self.body.at = dest;
            self.next = (self.next + 1) % self.route.len();
        } else {
            self.body.at = advance(from, heading, self.pace);
        }
        self.steps = self.steps.wrapping_add(1);
        self
    }
}

fn cardinal(from: Point, to: Point) -> u8 {
    walking_heading((to.x - from.x).signum(), (to.y - from.y).signum()).expect("axis-aligned route with distinct waypoints")
}
