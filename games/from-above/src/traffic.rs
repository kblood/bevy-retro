use crate::{motion::Body, town};
use retro_draw::above::{Point, TILE};

const NORTH_CURB: i32 = 5 * TILE;
const SOUTH_CURB: i32 = 7 * TILE;
const HALF_STRIPE: i32 = TILE / 8;

#[derive(Clone, Copy)]
pub struct Zebra(i32);

pub fn zebras() -> impl Iterator<Item = Zebra> {
    town::ZEBRA_COLUMNS.into_iter().map(|column| Zebra(column * TILE + TILE / 2))
}

impl Zebra {
    pub fn pedestrian(self, p: Point) -> bool {
        (p.x - self.0).abs() <= HALF_STRIPE && (NORTH_CURB - 24..=SOUTH_CURB + 24).contains(&p.y)
    }

    pub fn entering(self, from: Point, to: Point) -> bool {
        let road = |p: Point| (p.x - self.0).abs() <= HALF_STRIPE && (NORTH_CURB..SOUTH_CURB).contains(&p.y);
        !road(from) && road(to)
    }

    pub fn car(self, car: Body) -> bool {
        car.car().iter().any(|disc| {
            (disc.at.x - self.0).abs() < HALF_STRIPE + disc.radius && (NORTH_CURB - disc.radius..SOUTH_CURB + disc.radius).contains(&disc.at.y)
        })
    }
}

/// One vehicle enters an intersection at a time. At the give-way teeth on the
/// side streets, eastbound and westbound traffic also has priority on approach.
pub fn junction_yield(from: Body, to: Body, others: impl Iterator<Item = Body> + Clone) -> bool {
    for row in town::EAST_WEST {
        let north = row * TILE;
        if !(north - 72..north + 2 * TILE + 72).contains(&to.at.y) {
            continue;
        }
        for column in town::NORTH_SOUTH {
            let west = column * TILE;
            let inside = |p: Point| (west - 72..west + 2 * TILE + 72).contains(&p.x) && (north - 72..north + 2 * TILE + 72).contains(&p.y);
            if !inside(to.at) || inside(from.at) {
                continue;
            }
            let on_side_street = matches!(to.heading, 0 | 128);
            if others.clone().any(|other| {
                inside(other.at)
                    || (on_side_street
                        && (north..north + 2 * TILE).contains(&other.at.y)
                        && match other.heading {
                            64 => (west - TILE / 2..west).contains(&other.at.x),
                            192 => (west + 2 * TILE..west + 2 * TILE + TILE / 2).contains(&other.at.x),
                            _ => false,
                        })
            }) {
                return true;
            }
        }
    }
    false
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn side_street_yields_to_an_approaching_main_street_car() {
        let west = 13 * TILE;
        let north = 5 * TILE;
        let from = Body {
            at: Point::new(west + TILE, north - 73),
            heading: 128,
        };
        let to = Body {
            at: Point::new(west + TILE, north - 69),
            heading: 128,
        };
        let approaching = Body {
            at: Point::new(west - 100, north + TILE),
            heading: 64,
        };
        assert!(junction_yield(from, to, [approaching].into_iter()));
        assert!(!junction_yield(from, to, [Body { heading: 192, ..approaching }].into_iter()));
        assert!(!junction_yield(
            to,
            Body {
                at: Point::new(to.at.x, to.at.y + 10),
                ..to
            },
            [approaching].into_iter()
        ));
    }
}
