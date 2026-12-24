//! Everything that moves: the player, the traffic, the people and the camera.
use crate::{BEHIND, DRIVER, Way};
use bevy::{
    input::mouse::AccumulatedMouseMotion,
    math::ops::sin_cos,
    prelude::*,
};
use std::f32::consts::{FRAC_PI_2, PI, TAU};

pub fn plugin(app: &mut App) {
    app.add_systems(Update, (choose, steer, traffic, walk, camera, sign).chain());
}

/// Half the side of the square in the middle of the road, and half the road's width. The pavements are 3 m wide.
pub const RING: f32 = 36.0;
pub const ROAD: f32 = 4.0;
/// A driver keeps to the right: outside one goes to the left around the block, inside to the right.
const OUTER: Loop = Loop { half: RING + 2.0, round: 6.0, back: false };
const INNER: Loop = Loop { half: RING - 2.0, round: 4.0, back: true };

/// A square way with round corners, along which one gets by a number of metres.
#[derive(Clone, Copy)]
pub struct Loop {
    pub half: f32,
    pub round: f32,
    /// To the right around the block.
    pub back: bool,
}
impl Loop {
    pub fn long(&self) -> f32 {
        4.0 * (2.0 * (self.half - self.round) + FRAC_PI_2 * self.round)
    }
    /// The place, x and z, and the heading: to the left from looking along -z.
    pub fn at(&self, metres: f32) -> (Vec2, f32) {
        let long = self.long();
        let s = if self.back { long - metres.rem_euclid(long) } else { metres.rem_euclid(long) };
        let side = (s / (long / 4.0)).min(3.0).floor();
        let (s, straight) = (s - side * long / 4.0, 2.0 * (self.half - self.round));
        let corner = self.half - self.round;
        let (at, bend) = if s < straight {
            (Vec2::new(self.half, corner - s), 0.0)
        } else {
            let bend = (s - straight) / self.round;
            let (sin, cos) = sin_cos(bend);
            (Vec2::new(corner + self.round * cos, -corner - self.round * sin), bend)
        };
        let (sin, cos) = sin_cos(side * FRAC_PI_2);
        (Vec2::new(at.x * cos + at.y * sin, at.y * cos - at.x * sin), side * FRAC_PI_2 + bend + if self.back { PI } else { 0.0 })
    }
}

fn ahead(heading: f32) -> Vec2 {
    let (sin, cos) = sin_cos(heading);
    Vec2::new(-sin, -cos)
}
fn stand(t: &mut Transform, at: Vec2, heading: f32) {
    t.translation = Vec3::new(at.x, 0.0, at.y);
    t.rotation = Quat::from_rotation_y(heading);
}

#[derive(Component, Default)]
pub struct Player {
    pub at: Vec2,
    pub heading: f32,
    pub speed: f32,
    /// Around the block by itself, in a trial run.
    pub metres: f32,
}
/// What only the driver sees of the car.
#[derive(Component)]
pub struct Cockpit;
#[derive(Component)]
pub struct Traffic {
    pub outer: bool,
    pub metres: f32,
}
#[derive(Component)]
pub struct Walker {
    pub way: Loop,
    pub metres: f32,
    /// One for each step, where people are drawn in full.
    pub meshes: [Handle<Mesh>; 4],
}
#[derive(Component)]
pub struct Sign;

fn choose(
    keys: Res<ButtonInput<KeyCode>>,
    mut way: ResMut<Way>,
    mut sprites: ResMut<Sprites>,
    mut exit: MessageWriter<AppExit>,
) {
    if keys.just_pressed(KeyCode::KeyV) {
        way.first = !way.first;
    }
    if keys.just_pressed(KeyCode::KeyM) {
        sprites.0 = !sprites.0;
    }
    for (key, dirs) in [(KeyCode::Digit1, 16), (KeyCode::Digit2, 32), (KeyCode::Digit3, 64)] {
        if keys.just_pressed(key) {
            way.dirs = dirs;
        }
    }
    if keys.just_pressed(KeyCode::Escape) {
        exit.write(AppExit::Success);
    }
}

fn steer(keys: Res<ButtonInput<KeyCode>>, (time, trial): (Res<Time>, Res<Trial>), player: Single<(&mut Player, &mut Transform)>) {
    let (mut p, mut t) = player.into_inner();
    let dt = time.delta_secs().min(0.2);
    if trial.frames.is_some() {
        p.metres += 8.0 * dt;
        (p.at, p.heading) = OUTER.at(p.metres);
    } else {
        let one = |k| keys.pressed(k) as u8 as f32;
        let push = one(KeyCode::ArrowUp) - one(KeyCode::ArrowDown);
        let turn = one(KeyCode::ArrowLeft) - one(KeyCode::ArrowRight);
        p.speed = (p.speed + push * 7.0 * dt).clamp(-4.0, 14.0);
        if push == 0.0 {
            p.speed -= p.speed * (0.8 * dt).min(1.0);
        }
        // At a crawl it hardly turns, and when fast it takes wide curves.
        let bite = p.speed / (1.0 + p.speed.abs() * p.speed.abs() * 0.03) * 0.28;
        p.heading += turn * bite.clamp(-1.2, 1.2) * dt;
        let to = p.at + ahead(p.heading) * p.speed * dt;
        // Between the houses inside and those outside.
        let (low, high) = (RING - ROAD - 2.0, RING + ROAD + 2.0);
        let mut free = to.clamp(Vec2::splat(-high), Vec2::splat(high));
        if free.x.abs().max(free.y.abs()) < low {
            if free.x.abs() > free.y.abs() { free.x = low * free.x.signum() } else { free.y = low * free.y.signum() }
        }
        if free != to {
            p.speed *= 1.0 - (3.0 * dt).min(1.0);
        }
        p.at = free;
    }
    stand(&mut t, p.at, p.heading);
}

fn traffic(time: Res<Time>, player: Single<&Player>, mut cars: Query<(&mut Traffic, &mut Transform), Without<Player>>) {
    let dt = time.delta_secs().min(0.2);
    for (mut car, mut t) in &mut cars {
        let way = if car.outer { OUTER } else { INNER };
        let (at, heading) = way.at(car.metres);
        // Not into the player.
        let to = player.at - at;
        let along = to.dot(ahead(heading));
        if !(along > 0.0 && along < 8.0 && (to - ahead(heading) * along).length() < 1.8) {
            car.metres += 8.0 * dt;
        }
        let (at, heading) = way.at(car.metres);
        stand(&mut t, at, heading);
    }
}

fn walk(time: Res<Time>, sprites: Res<Sprites>, mut people: Query<(&mut Walker, &mut Transform, &mut Sprite3d, &mut Mesh3d)>) {
    for (mut w, mut t, mut sprite, mut mesh) in &mut people {
        w.metres += 1.4 * time.delta_secs().min(0.2);
        let (at, heading) = w.way.at(w.metres);
        stand(&mut t, at, heading);
        sprite.step = (w.metres / 0.36) as u16 % 4;
        let now = &w.meshes[sprite.step as usize];
        if !sprites.0 && mesh.0 != *now {
            mesh.0 = now.clone();
        }
    }
}

#[allow(clippy::type_complexity)]
fn camera(
    keys: Res<ButtonInput<KeyCode>>,
    (time, trial, mouse): (Res<Time>, Res<Trial>, Res<AccumulatedMouseMotion>),
    mut way: ResMut<Way>,
    player: Single<(&Player, &mut Visibility)>,
    cockpit: Single<(&mut Visibility, &mut Transform), (With<Cockpit>, Without<Player>)>,
    camera: Single<&mut Transform, (With<Camera3d>, Without<Cockpit>, Without<Player>)>,
) {
    let (p, mut body) = player.into_inner();
    if trial.frames.is_none() {
        let one = |k| keys.pressed(k) as u8 as f32;
        way.look += (one(KeyCode::KeyQ) - one(KeyCode::KeyE)) * 1.5 * time.delta_secs().min(0.2) - mouse.delta.x / 150.0;
    }
    way.look = (way.look + way.orbit + PI).rem_euclid(TAU) - PI;
    let mut camera = camera.into_inner();
    let heading = p.heading + way.look;
    let foot = Vec3::new(p.at.x, 0.0, p.at.y);
    let (mut windscreen, mut own) = cockpit.into_inner();
    if way.first {
        camera.translation = foot + Quat::from_rotation_y(p.heading) * DRIVER;
        camera.rotation = Quat::from_rotation_y(heading);
        stand(&mut own, p.at, p.heading);
    } else {
        let (height, down, away) = BEHIND;
        let (sin, cos) = sin_cos(down.to_radians());
        let back = -ahead(heading) * ((away - height * sin) / cos);
        camera.translation = foot + Vec3::new(back.x, height, back.y);
        camera.rotation = Quat::from_rotation_y(heading) * Quat::from_rotation_x(-down.to_radians());
    }
    // The picture of the cockpit is made for looking straight ahead.
    let show = |yes: bool| if yes { Visibility::Inherited } else { Visibility::Hidden };
    windscreen.set_if_neq(show(way.first && way.look.abs() < 0.05));
    body.set_if_neq(show(!way.first));
}

/// What is chosen, and how fast it goes.
fn sign(
    time: Res<Time>,
    (way, sprites, trial): (Res<Way>, Res<Sprites>, Res<Trial>),
    mut count: Local<(u32, f32)>,
    sign: Option<Single<&mut Text, With<Sign>>>,
) {
    count.0 += 1;
    count.1 += time.delta_secs();
    let changed = way.is_changed() && way.look == 0.0 || sprites.is_changed();
    if let Some(mut text) = sign
        && trial.frames.is_none()
        && (count.1 >= 1.0 || changed)
    {
        let how = if sprites.0 { format!("pictures, {} directions", way.dirs) } else { "full 3D".into() };
        text.0 = format!("{how}   {:.1}/s", count.0 as f32 / count.1.max(0.001));
        *count = (0, 0.0);
    }
}
