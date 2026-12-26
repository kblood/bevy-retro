//! A drawing board. The game draws every dot of its picture itself (`board.rs`) and hands it over in a `Canvas`; keys, mouse, joystick and time
//! come from Bevy as always.
//!
//! Hold the left button to draw. The right one or Space clears, 1 to 8 or a press on a pot choose the paint, the arrow keys or a joystick move
//! the pointer too (Enter or its first button draws), Escape ends.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

mod board;

use bevy::{
    prelude::*,
    window::{CursorOptions, PrimaryWindow},
};
use board::{Board, HEIGHT, WIDTH};

#[derive(Resource, Default)]
struct Play {
    board: Board,
    /// Of the pointer, finer than dots, for keys and joysticks.
    at: Vec2,
}

fn main() -> AppExit {
    App::new()
        .add_plugins(DefaultPlugins.set(WindowPlugin {
            primary_window: Some(Window { title: "Doodle".into(), ..default() }),
            // The board draws its own.
            primary_cursor_options: Some(CursorOptions { visible: false, ..default() }),
            ..default()
        }))
        .insert_resource(Canvas::new(WIDTH as u16, HEIGHT as u16))
        .insert_resource(Play { at: Vec2::new(160.0, 100.0), ..default() })
        .add_systems(Update, (play_by_itself.run_if(|trial: Res<Trial>| trial.frames.is_some()), input.run_if(|trial: Res<Trial>| trial.frames.is_none()), paint).chain())
        .run()
}

fn input(
    mut play: ResMut<Play>,
    keys: Res<ButtonInput<KeyCode>>,
    buttons: Res<ButtonInput<MouseButton>>,
    pads: Query<&Gamepad>,
    window: Single<&Window, With<PrimaryWindow>>,
    mut moved: MessageReader<CursorMoved>,
    time: Res<Time>,
    mut exit: MessageWriter<AppExit>,
) {
    // Dots of the canvas already.
    if moved.read().last().is_some() {
        play.at = window.cursor_position().unwrap_or(play.at);
    }
    let mut way = Vec2::ZERO;
    for (key, step) in [(KeyCode::ArrowLeft, Vec2::NEG_X), (KeyCode::ArrowRight, Vec2::X), (KeyCode::ArrowUp, Vec2::NEG_Y), (KeyCode::ArrowDown, Vec2::Y)] {
        if keys.pressed(key) {
            way += step;
        }
    }
    let mut down = buttons.pressed(MouseButton::Left) || keys.pressed(KeyCode::Enter);
    for pad in &pads {
        way += (pad.left_stick() + pad.dpad()) * Vec2::new(1.0, -1.0);
        down |= pad.pressed(GamepadButton::South);
    }
    play.at = (play.at + way * 120.0 * time.delta_secs()).clamp(Vec2::ZERO, Vec2::new(WIDTH as f32, HEIGHT as f32) - 1.0);
    let at = (play.at.x as i32, play.at.y as i32);
    play.board.point(at, down);

    use KeyCode::*;
    for (pot, key) in [Digit1, Digit2, Digit3, Digit4, Digit5, Digit6, Digit7, Digit8].into_iter().enumerate() {
        if keys.just_pressed(key) {
            play.board.choose(pot);
        }
    }
    if keys.just_pressed(Space) || buttons.just_pressed(MouseButton::Right) {
        play.board.clear();
    }
    if keys.just_pressed(Escape) {
        exit.write(AppExit::Success);
    }
}

/// `--frames` and `--bench`: the same strokes on every machine, in whole numbers.
fn play_by_itself(mut play: ResMut<Play>, mut step: Local<i32>) {
    for _ in 0..4 {
        let n = *step;
        *step += 1;
        // Two pointers that bounce at different speeds make a net.
        let bounce = |n: i32, most: i32| (n % (2 * most) - most).abs();
        play.board.choose((n / 40 % 8) as usize);
        play.board.point((bounce(n * 7, 319), bounce(n * 5 + 40, 183)), n % 40 != 39);
    }
}

fn paint(play: Res<Play>, time: Res<Time>, mut canvas: ResMut<Canvas>) {
    let canvas = &mut *canvas;
    let mut palette = canvas.palette;
    play.board.draw(time.elapsed().as_millis() as u32, canvas.pixels_mut(), &mut palette);
    canvas.palette = palette;
}
