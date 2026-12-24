//! Street: a ring road with cars, people and trees, drawn in full 3D or as pictures that were made beforehand, to compare the two.
//!
//! Arrow keys drive, Q and E or the mouse turn the camera, V changes between the view from behind the car and that of the driver, M between
//! pictures and full 3D, 1, 2 and 3 choose 16, 32 or 64 directions for the cars. On the command line `--first`, `--solid`, `--dirs 64` and
//! `--look 90` do the same, and `--orbit 3` turns the camera by so many degrees with each picture. `--weak` is for slow machines: pixels twice
//! as wide, a road and pavements of one colour, and fog from 15 m on. `--plain` leaves out the windows: houses of one colour.
use bevy::prelude::*;

mod drive;
mod town;

/// Radians from top to bottom, for which the pictures were baked.
pub const FOV: f32 = 1.0;
/// Behind the car: metres above the street, how far the camera looks down, and how far ahead of it the car is.
pub const BEHIND: (f32, f32, f32) = (2.6, 12.0, 7.0);
/// The driver's eye in the car's own metres.
pub const DRIVER: Vec3 = Vec3::new(-0.34, 1.16, 0.12);

/// How many directions the cars have if nobody says otherwise: 16, 32 or 64.
const DIRS: u16 = 32;

#[derive(Resource, Clone, Copy, PartialEq)]
pub struct Way {
    pub first: bool,
    /// Directions of a car.
    pub dirs: u16,
    /// Where the camera looks, in radians to the left of the car's front.
    pub look: f32,
    /// Added to it with each picture.
    pub orbit: f32,
    /// Everything as cheap as it still looks like a street.
    pub weak: bool,
    /// Houses of one colour, without windows.
    pub plain: bool,
}

fn main() -> AppExit {
    let mut way = Way { first: false, dirs: DIRS, look: 0.0, orbit: 0.0, weak: false, plain: false };
    let mut sprites = true;
    let mut words = std::env::args().skip(1);
    while let Some(word) = words.next() {
        let mut number = || words.next().and_then(|n| n.parse::<f32>().ok()).unwrap_or(0.0);
        match word.to_ascii_lowercase().as_str() {
            "--first" => way.first = true,
            "--solid" => sprites = false,
            "--weak" => way.weak = true,
            "--plain" => way.plain = true,
            "--dirs" => way.dirs = number() as u16,
            "--look" => way.look = number().to_radians(),
            "--orbit" => way.orbit = number().to_radians(),
            _ => {}
        }
    }
    let window = Window { title: "Street".into(), resolution: (320, 200).into(), ..default() };
    let coarse = if way.weak { (2, 1) } else { (1, 1) };
    App::new()
        .add_plugins(DefaultPlugins.set(WindowPlugin { primary_window: Some(window), ..default() }).set(RetroPlugin { coarse, ..default() }))
        .insert_resource(way)
        .insert_resource(Sprites(sprites))
        .add_plugins((town::plugin, drive::plugin))
        .run()
}
