//! What is written over the picture, in the 320 x 200 dots of the window.
use crate::{Game, Phase, Skiff};
use bevy::prelude::*;

pub fn plugin(app: &mut App) {
    app.add_systems(Startup, build).add_systems(Update, (tell, cards));
}

#[derive(Component)]
enum Tells {
    Seconds,
    Score,
    Note,
}
#[derive(Component)]
struct Charge;
/// Seen only in this phase.
#[derive(Component)]
struct Card(Phase);
#[derive(Component)]
struct Outcome;

const INK: Color = Color::srgb(1.0, 0.95, 0.85);
const AQUA: Color = Color::srgb(0.5, 1.0, 1.0);

fn line(text: &str, size: f32, color: Color) -> impl Bundle + use<> {
    (Text::new(text), TextFont { font_size: size.into(), ..default() }, TextColor(color))
}

fn build(mut commands: Commands) {
    let corner = |left: Val, right: Val| Node { position_type: PositionType::Absolute, top: px(4), left, right, ..default() };
    commands.spawn((Tells::Seconds, line("", 18.0, INK), corner(px(6), auto())));
    commands.spawn((Tells::Score, line("", 18.0, INK), corner(auto(), px(6))));
    // How much boost is left.
    commands.spawn((
        Node { position_type: PositionType::Absolute, left: px(6), bottom: px(6), width: px(64), height: px(7), padding: UiRect::all(px(1)), ..default() },
        BackgroundColor(Color::srgb(0.12, 0.10, 0.16)),
        children![(Charge, Node { width: percent(50), height: percent(100), ..default() }, BackgroundColor(AQUA))],
    ));
    let whole = |top: f32| Node {
        position_type: PositionType::Absolute,
        top: px(top),
        width: percent(100),
        flex_direction: FlexDirection::Column,
        align_items: AlignItems::Center,
        row_gap: px(5),
        ..default()
    };
    commands.spawn((whole(48.0), children![(Tells::Note, line("", 9.0, AQUA))]));
    commands.spawn((
        Card(Phase::Title),
        whole(34.0),
        children![
            line("SKIFF", 45.0, INK),
            line("Gather crystals before the time runs out.", 9.0, INK),
            line("Lead the red hunters into the stones.", 9.0, INK),
            line("Arrows or mouse: fly   Space: boost   Esc: leave", 9.0, AQUA),
            line("ENTER to start", 9.0, INK),
        ],
    ));
    commands.spawn((
        Card(Phase::Over),
        whole(50.0),
        children![line("TIME IS UP", 27.0, INK), (Outcome, line("", 9.0, AQUA)), line("ENTER: once more   Esc: title", 9.0, INK)],
    ));
}

/// Writes only what has changed.
fn tell(game: Res<Game>, skiff: Single<&Skiff>, mut texts: Query<(&Tells, &mut Text, &mut TextColor)>, mut charge: Single<&mut Node, With<Charge>>) {
    for (what, mut text, mut color) in &mut texts {
        let new = match what {
            Tells::Seconds => {
                color.set_if_neq(TextColor(if game.seconds < 10.0 { Color::srgb(1.0, 0.35, 0.2) } else { INK }));
                format!("{}", game.seconds as u32)
            }
            Tells::Score => format!("{}", game.score),
            Tells::Note if game.note.1 > 0.0 => game.note.0.clone(),
            Tells::Note => String::new(),
        };
        text.set_if_neq(Text(new));
    }
    let width = percent((skiff.charge * 31.0) as i32 as f32 * 100.0 / 31.0);
    if charge.width != width {
        charge.width = width;
    }
}

fn cards(phase: Res<State<Phase>>, game: Res<Game>, mut cards: Query<(&Card, &mut Visibility)>, mut result: Single<&mut Text, With<Outcome>>) {
    for (card, mut seen) in &mut cards {
        seen.set_if_neq(if card.0 == *phase.get() { Visibility::Inherited } else { Visibility::Hidden });
    }
    result.set_if_neq(Text(format!("{} points, best {}   {} hunters wrecked", game.score, game.best, game.wrecked)));
}
