use crate::{art, motion::*, town, traffic};
use retro_draw::above::{Camera, PAINTS, Point, Renderer, Sprite, TILE, Zoom};

const TRAFFIC_COUNT: usize = 7;
const WALKER_COUNT: usize = 9;
const EXIT_DISTANCE: i32 = 151;

const fn at(x: i32, dx: i32, y: i32, dy: i32) -> Point {
    Point::new(x * TILE + dx, y * TILE + dy)
}

static INNER: [Point; 4] = [at(6, 82, 6, 82), at(21, 174, 6, 82), at(21, 174, 13, 174), at(6, 82, 13, 174)];
static OUTER: [Point; 4] = [at(22, 82, 5, 174), at(5, 174, 5, 174), at(5, 174, 14, 82), at(22, 82, 14, 82)];
static MIDDLE: [Point; 4] = [at(6, 82, 6, 82), at(13, 174, 6, 82), at(13, 174, 13, 174), at(6, 82, 13, 174)];
static PARK: [Point; 4] = [at(7, 126, 7, 116), at(12, 118, 7, 116), at(12, 118, 12, 117), at(7, 126, 12, 117)];
static CROSSING: [Point; 4] = [at(7, 128, 4, 164), at(12, 128, 4, 164), at(12, 128, 7, 59), at(7, 128, 7, 59)];
static EAST: [Point; 4] = [at(15, 127, 7, 119), at(20, 118, 7, 119), at(20, 118, 12, 115), at(15, 127, 12, 115)];
static QUAY: [Point; 4] = [at(25, 68, 7, 108), at(25, 188, 7, 108), at(25, 188, 12, 116), at(25, 68, 12, 116)];

#[derive(Clone, Copy, Default)]
pub struct Control {
    pub x: i32,
    pub y: i32,
    pub brake: bool,
    pub enter_exit: bool,
    pub repaint: bool,
}

pub struct Game {
    car: Body,
    driver: Body,
    driving: bool,
    paint: u8,
    speed: i32,
    steps: u8,
    walking: bool,
    traffic: [Follower; TRAFFIC_COUNT],
    walkers: [Follower; WALKER_COUNT],
    camera: Camera,
}

impl Game {
    pub fn new() -> Self {
        let car = Body {
            at: at(16, 106, 6, 210),
            heading: 64,
        };
        Self {
            car,
            driver: car,
            driving: true,
            paint: 0,
            speed: 0,
            steps: 0,
            walking: false,
            traffic: [
                Follower::new(&INNER, 0, 426, 11, 1),
                Follower::new(&INNER, 2, 634, 11, 3),
                Follower::new(&INNER, 3, 705, 11, 4),
                Follower::new(&OUTER, 0, 2140, 14, 2),
                Follower::new(&OUTER, 1, 980, 14, 5),
                Follower::new(&OUTER, 2, 2440, 14, 6),
                Follower::new(&MIDDLE, 1, 565, 11, 5),
            ],
            walkers: [
                Follower::new(&PARK, 0, 215, 4, 2),
                Follower::new(&PARK, 0, 853, 5, 5),
                Follower::new(&PARK, 3, 495, 4, 3),
                Follower::new(&CROSSING, 0, 630, 6, 3),
                Follower::new(&CROSSING, 3, 224, 6, 1),
                Follower::new(&EAST, 0, 530, 5, 1),
                Follower::new(&EAST, 2, 720, 4, 4),
                Follower::new(&QUAY, 1, 560, 5, 2),
                Follower::new(&QUAY, 2, 50, 4, 5),
            ],
            camera: Camera {
                at: car.at,
                zoom: Zoom::Near,
            },
        }
    }

    pub fn speed(&self) -> i32 {
        self.speed
    }

    pub fn driving(&self) -> bool {
        self.driving
    }

    pub fn near_door(&self) -> bool {
        Disc {
            at: self.car.at,
            radius: EXIT_DISTANCE + 57,
        }
        .meets(Disc {
            at: self.driver.at,
            radius: 0,
        })
    }

    pub fn tick(&mut self, keys: Control) {
        if keys.repaint {
            self.paint = (self.paint + 1) % PAINTS;
        }
        if keys.enter_exit {
            self.door();
        }
        if self.driving {
            self.drive(keys);
        } else {
            self.walk(keys);
        }
        self.move_town();
        let follow = if self.driving { self.car.at } else { self.driver.at };
        self.camera.at = follow;
        self.camera.zoom = zoom(self.camera.zoom, self.speed);
    }

    fn door(&mut self) {
        if !self.driving {
            if self.near_door() {
                self.driving = true;
            }
        } else if self.speed.abs() <= 3 {
            for side in [64, 192] {
                let heading = self.car.heading.wrapping_add(side);
                let step = Body {
                    at: advance(self.car.at, heading, EXIT_DISTANCE),
                    heading,
                };
                if self.person_free(step.person(), None) {
                    self.driver = step;
                    self.driving = false;
                    self.speed = 0;
                    break;
                }
            }
        }
    }

    fn drive(&mut self, keys: Control) {
        let target = if keys.brake { 0 } else { -keys.y * if keys.y > 0 { 14 } else { 34 } };
        let accel = if keys.brake {
            6
        } else if target == 0 {
            1
        } else {
            2
        };
        self.speed += (target - self.speed).clamp(-accel, accel);
        let turn = keys.x * self.speed.signum() * if self.speed.abs() < 13 { 3 } else { 4 };
        let mut next = self.car;
        next.heading = next.heading.wrapping_add(turn as u8);
        next.at = advance(next.at, next.heading, self.speed);
        if !self.zebra_yield(self.car, next) && self.car_free(next, None) {
            self.car = next;
        } else {
            self.speed = 0;
        }
    }

    fn walk(&mut self, keys: Control) {
        self.walking = false;
        let Some(heading) = walking_heading(keys.x, keys.y) else { return };
        self.driver.heading = heading;
        let next = advance(self.driver.at, heading, 12);
        // Resolve each axis separately so the player can slide along a wall.
        for axis in 0..2 {
            let mut disc = self.driver.person();
            if axis == 0 {
                disc.at.x = next.x;
            } else {
                disc.at.y = next.y;
            }
            if disc.at != self.driver.at && !self.crossing_blocked(self.driver.at, disc.at) && self.person_free(disc, None) {
                self.driver.at = disc.at;
                self.walking = true;
            }
        }
        if self.walking {
            self.steps = self.steps.wrapping_add(1);
        }
    }

    fn move_town(&mut self) {
        for i in 0..self.traffic.len() {
            let current = self.traffic[i];
            let next = current.forward();
            let others = self
                .traffic
                .iter()
                .enumerate()
                .filter(move |&(j, _)| i != j)
                .map(|(_, car)| car.body)
                .chain(core::iter::once(self.car));
            if !self.zebra_yield(current.body, next.body)
                && !traffic::junction_yield(current.body, next.body, others)
                && self.car_free(next.body, Some(i))
            {
                self.traffic[i] = next;
            }
        }
        for i in 0..self.walkers.len() {
            let next = self.walkers[i].forward();
            let disc = next.body.person();
            if (self.driving || !disc.meets(self.driver.person()))
                && !self.crossing_blocked(self.walkers[i].body.at, disc.at)
                && self.person_free(disc, Some(i))
            {
                self.walkers[i] = next;
            } else {
                self.walkers[i].steps = 0;
            }
        }
    }

    fn zebra_yield(&self, from: Body, to: Body) -> bool {
        traffic::zebras().any(|zebra| {
            zebra.car(to)
                && !zebra.car(from)
                && ((!self.driving && zebra.pedestrian(self.driver.at)) || self.walkers.iter().any(|person| zebra.pedestrian(person.body.at)))
        })
    }

    fn crossing_blocked(&self, from: Point, to: Point) -> bool {
        traffic::zebras().any(|zebra| zebra.entering(from, to) && (zebra.car(self.car) || self.traffic.iter().any(|car| zebra.car(car.body))))
    }

    fn car_free(&self, body: Body, except: Option<usize>) -> bool {
        let discs = body.car();
        let meets_car = |other: Body| other.car().iter().any(|&b| discs.iter().any(|&a| a.meets(b)));
        !discs.iter().any(|&disc| {
            disc.hits_town()
                || (!self.driving && disc.meets(self.driver.person()))
                || self.walkers.iter().any(|walker| disc.meets(walker.body.person()))
        }) && (except.is_none() || !meets_car(self.car))
            && !town::PARKED.iter().any(|&(car, _)| meets_car(car))
            && !self.traffic.iter().enumerate().any(|(i, car)| Some(i) != except && meets_car(car.body))
    }

    fn person_free(&self, disc: Disc, except: Option<usize>) -> bool {
        let meets_car = |body: Body| body.car().iter().any(|&tyre| disc.meets(tyre));
        !disc.hits_town()
            && !meets_car(self.car)
            && !town::PARKED.iter().any(|&(car, _)| meets_car(car))
            && !self.traffic.iter().any(|car| meets_car(car.body))
            && !self
                .walkers
                .iter()
                .enumerate()
                .any(|(i, walker)| Some(i) != except && disc.meets(walker.body.person()))
    }

    pub fn draw(&self, screen: &mut Renderer, walls: bool, lens: Option<Zoom>) {
        let car = Sprite {
            at: self.car.at,
            sheet: &art::CAR,
            heading: self.car.heading,
            pose: 0,
            paint: self.paint,
        };
        let mut sprites = [car; 2 + TRAFFIC_COUNT + WALKER_COUNT + town::PARKED.len()];
        let mut len = 1;
        for (body, paint) in town::PARKED {
            sprites[len] = Sprite {
                at: body.at,
                sheet: &art::TRAFFIC,
                heading: body.heading,
                pose: 0,
                paint,
            };
            len += 1;
        }
        for actor in &self.traffic {
            sprites[len] = Sprite {
                at: actor.body.at,
                sheet: &art::TRAFFIC,
                heading: actor.body.heading,
                pose: 0,
                paint: actor.paint,
            };
            len += 1;
        }
        for actor in &self.walkers {
            let pose = gait(actor.steps, actor.steps != 0);
            sprites[len] = Sprite {
                at: actor.body.at,
                sheet: &art::WALKER,
                heading: actor.body.heading,
                pose,
                paint: actor.paint,
            };
            len += 1;
        }
        if !self.driving {
            let pose = gait(self.steps, self.walking);
            sprites[len] = Sprite {
                at: self.driver.at,
                sheet: &art::WALKER,
                heading: self.driver.heading,
                pose,
                paint: self.paint,
            };
            len += 1;
        }
        let camera = Camera {
            at: self.camera.at,
            zoom: lens.unwrap_or(self.camera.zoom),
        };
        screen.draw(camera, town::ground, town::HOUSES, &sprites[..len], walls);
        screen.overlay(camera, town::props());
    }

    /// Place the demo at another street along the same lane for repeatable comparison shots.
    pub fn near_quay(&mut self) {
        self.car.at = at(22, 99, 6, 209);
        self.camera.at = self.car.at;
    }

    pub fn near_park(&mut self) {
        self.car.at = at(10, 106, 6, 210);
        self.camera.at = self.car.at;
    }

    pub fn crossing_view(&mut self) {
        self.near_park();
        self.traffic[0] = Follower::new(&INNER, 0, 1438, 11, 1);
        self.walkers[3] = Follower::new(&CROSSING, 1, 400, 6, 3);
        for _ in 0..5 {
            self.move_town();
        }
        self.camera.at = at(12, 30, 6, 7);
    }
}

fn gait(steps: u8, moving: bool) -> u8 {
    if moving { 1 + (steps / 5) % 4 } else { 0 }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn occupied_zebra_stops_traffic_until_the_walker_reaches_the_pavement() {
        let mut game = Game::new();
        game.crossing_view();
        let nose = game.traffic[0].body.at;
        game.move_town();
        assert_eq!(game.traffic[0].body.at, nose);
        for _ in 0..45 {
            game.move_town();
        }
        assert_ne!(game.traffic[0].body.at, nose);
    }

    #[test]
    fn painted_parking_bays_have_solid_cars() {
        let game = Game::new();
        for (parked, _) in town::PARKED {
            assert!(!game.car_free(parked, None));
            assert!(!game.person_free(parked.person(), None));
        }
    }

    #[test]
    fn car_can_stop_exit_walk_and_reenter() {
        let mut game = Game::new();
        for _ in 0..18 {
            game.tick(Control { y: -1, ..Control::default() });
        }
        assert_eq!(game.speed(), 34);
        assert_eq!(game.camera.zoom, Zoom::Fast);
        game.tick(Control {
            brake: true,
            enter_exit: true,
            ..Control::default()
        });
        assert!(game.driving());
        for _ in 0..5 {
            game.tick(Control {
                brake: true,
                ..Control::default()
            });
        }
        game.tick(Control {
            enter_exit: true,
            ..Control::default()
        });
        assert!(!game.driving());
        let door = game.driver.at;
        game.tick(Control { y: 1, ..Control::default() });
        assert_ne!(game.driver.at, door);
        game.tick(Control {
            enter_exit: true,
            ..Control::default()
        });
        assert!(game.driving());
    }

    #[test]
    fn zoom_has_hysteresis_and_turns_wrap() {
        assert_eq!(zoom(Zoom::Near, 14), Zoom::Near);
        assert_eq!(zoom(Zoom::Cruise, 14), Zoom::Cruise);
        assert_eq!(zoom(Zoom::Fast, 25), Zoom::Fast);
        let p = Point::new(-7, 8);
        assert_eq!(advance(p, 255, 16), Point::new(-7, -8));
        assert_eq!(advance(p, 64, 16), Point::new(9, 8));
        assert_eq!(advance(p, 128, 16), Point::new(-7, 24));
        assert_eq!(advance(p, 192, 16), Point::new(-23, 8));
    }

    #[test]
    fn lane_and_pavement_routes_make_progress_without_entering_buildings() {
        let mut game = Game::new();
        let traffic = game.traffic.map(|actor| actor.body.at);
        let walkers = game.walkers.map(|actor| actor.body.at);
        for _ in 0..300 {
            game.move_town();
            for actor in game.traffic {
                assert!(actor.body.car().iter().all(|disc| !disc.hits_town()));
            }
            for actor in game.walkers {
                assert!(!actor.body.person().hits_town());
            }
        }
        assert!(game.traffic.iter().zip(traffic).all(|(actor, from)| actor.body.at != from));
        assert!(game.walkers.iter().zip(walkers).all(|(actor, from)| actor.body.at != from));
    }
}
