//! Who steers: the player, or nobody.
use crate::{Body, Crystal, Phase, Skiff, Stones, Want};
use bevy::{input::mouse::AccumulatedMouseMotion, prelude::*};

pub fn plugin(app: &mut App) {
    app.init_resource::<Want>().add_systems(Update, (steer.run_if(played), alone.run_if(not(played))));
}

/// In a trial run the game plays by itself.
fn played(phase: Res<State<Phase>>, trial: Res<Trial>) -> bool {
    *phase.get() == Phase::Play && trial.frames.is_none()
}

fn steer(
    keys: Res<ButtonInput<KeyCode>>,
    pads: Query<&Gamepad>,
    (buttons, mouse, time): (Res<ButtonInput<MouseButton>>, Res<AccumulatedMouseMotion>, Res<Time>),
    mut lean: Local<f32>,
    mut want: ResMut<Want>,
) {
    let one = |a: bool| a as u8 as f32;
    let mut turn = one(keys.any_pressed([KeyCode::ArrowLeft, KeyCode::KeyA])) - one(keys.any_pressed([KeyCode::ArrowRight, KeyCode::KeyD]));
    let mut thrust = one(keys.any_pressed([KeyCode::ArrowUp, KeyCode::KeyW])) - one(keys.any_pressed([KeyCode::ArrowDown, KeyCode::KeyS]));
    let mut boost = keys.pressed(KeyCode::Space) || buttons.pressed(MouseButton::Right);
    // The mouse pushes a stick that comes back to the middle by itself.
    *lean = (*lean * (1.0 - 3.0 * time.delta_secs()).max(0.0) - mouse.delta.x / 60.0).clamp(-1.0, 1.0);
    turn += *lean;
    thrust += one(buttons.pressed(MouseButton::Left));
    for pad in &pads {
        turn -= pad.left_stick().x + pad.dpad().x;
        thrust += pad.left_stick().y + pad.dpad().y;
        boost |= pad.pressed(GamepadButton::South);
    }
    *want = Want { turn: turn.clamp(-1.0, 1.0), thrust: thrust.clamp(-1.0, 1.0), boost };
}

/// To the nearest crystal and around the stones.
fn alone(skiff: Single<&Body, With<Skiff>>, crystals: Query<&Crystal>, stones: Res<Stones>, mut want: ResMut<Want>) {
    let near = crystals.iter().map(|c| c.at).min_by(|a, b| a.distance_squared(skiff.at).total_cmp(&b.distance_squared(skiff.at)));
    let left = near.map_or(0.3, |at| skiff.left_to(at));
    let turn = around(&skiff, &stones, 24.0).unwrap_or(left * 2.0);
    // Slower while it looks away, or it would circle around the crystal for ever.
    let thrust = if left.abs() > 1.0 { 0.35 } else { 1.0 };
    *want = Want { turn: turn.clamp(-1.0, 1.0), thrust, boost: false };
}

/// Which way to turn to miss the first stone ahead, if there is one.
pub fn around(body: &Body, stones: &Stones, far: f32) -> Option<f32> {
    let ahead = body.ahead();
    let in_the_way = |&&(at, r): &&(Vec2, f32)| {
        let d = at - body.at;
        let along = d.dot(ahead);
        along > 0.0 && along < far && (d - ahead * along).length() < r + 2.0
    };
    let first = stones.0.iter().filter(in_the_way).min_by(|a, b| a.0.distance_squared(body.at).total_cmp(&b.0.distance_squared(body.at)))?;
    Some(if body.left_to(first.0) > 0.0 { -1.0 } else { 1.0 })
}
