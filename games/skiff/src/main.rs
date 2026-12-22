//! Skiff: gather crystals on a foggy plain before the time runs out, and trick the hunters into the stones.
//!
//! Nothing in here knows which machine it runs on. Only [`Sound`], [`SkyAbove`] and [`Trial`] are not Bevy's own names.
use bevy::prelude::*;

mod hud;
mod pilot;
mod rules;
mod world;

/// The plain is round; metres from its middle to the wall of stones.
pub const RIM: f32 = 130.0;

#[derive(States, Clone, Copy, PartialEq, Eq, Hash, Debug, Default)]
pub enum Phase {
    /// The skiff flies by itself behind the title.
    #[default]
    Title,
    Play,
    Over,
}

/// Something that flies. The plain is flat: `x` and `z` of the world.
#[derive(Component, Default)]
pub struct Body {
    pub at: Vec2,
    pub speed: Vec2,
    /// To the left, from looking along -z.
    pub heading: f32,
    /// Into the curve.
    pub lean: f32,
}
impl Body {
    pub fn ahead(&self) -> Vec2 {
        let (sin, cos) = bevy::math::ops::sin_cos(self.heading);
        Vec2::new(-sin, -cos)
    }
    /// How far to the left of straight ahead that is, from -pi to pi.
    pub fn left_to(&self, there: Vec2) -> f32 {
        let (a, d) = (self.ahead(), there - self.at);
        bevy::math::ops::atan2(a.y * d.x - a.x * d.y, a.dot(d))
    }
}

#[derive(Component, Default)]
pub struct Skiff {
    /// For the boost, 0 to 1.
    pub charge: f32,
    pub boosting: bool,
    /// Seconds in which hunters cannot touch it.
    pub safe: f32,
}
#[derive(Component)]
pub struct Hunter;
#[derive(Component)]
pub struct Crystal {
    pub at: Vec2,
}

/// Where the stones stand and how thick they are.
#[derive(Resource, Default)]
pub struct Stones(pub Vec<(Vec2, f32)>);

/// What the pilot wants, whoever that is.
#[derive(Resource, Default)]
pub struct Want {
    /// -1 right, 1 left.
    pub turn: f32,
    /// -1 brake, 1 full.
    pub thrust: f32,
    pub boost: bool,
}

#[derive(Resource)]
pub struct Game {
    pub seconds: f32,
    pub score: u32,
    pub best: u32,
    /// Crystals in quick succession count more.
    pub chain: u32,
    pub chain_left: f32,
    pub wrecked: u32,
    pub next_hunter: f32,
    /// A word in the middle of the screen and how long it stays.
    pub note: (String, f32),
}

/// Chance.
#[derive(Resource)]
pub struct Dice(u32);
impl Dice {
    /// From 0 to 1.
    pub fn roll(&mut self) -> f32 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 17;
        self.0 ^= self.0 << 5;
        (self.0 >> 8) as f32 / (1 << 24) as f32
    }
    pub fn between(&mut self, low: f32, high: f32) -> f32 {
        low + (high - low) * self.roll()
    }
}

fn main() -> AppExit {
    let window = Window { title: "Skiff".into(), resolution: (320, 200).into(), ..default() };
    App::new()
        .add_plugins(DefaultPlugins.set(WindowPlugin { primary_window: Some(window), ..default() }))
        .insert_resource(Dice(0x2545_F491))
        .init_state::<Phase>()
        .add_plugins((world::plugin, pilot::plugin, rules::plugin, hud::plugin))
        .run()
}
