//! How things move, meet and count.
use crate::{
    Body, Crystal, Dice, Game, Hunter, Phase, RIM, Skiff, Stones, Want,
    pilot::around,
    world::{Compass, Flame, Shadow, Shapes, free_place, new_crystal, new_hunter, shatter},
};
use bevy::{math::ops, prelude::*, sound::Tone};

const BEST: &str = "skiff.txt";
const CRYSTALS: usize = 9;

pub fn plugin(app: &mut App) {
    let best = std::fs::read_to_string(BEST).ok().and_then(|t| t.trim().parse().ok()).unwrap_or(0);
    app.insert_resource(Game { seconds: 60.0, score: 0, best, chain: 0, chain_left: 0.0, wrecked: 0, next_hunter: 0.0, note: default() })
        .add_systems(OnEnter(Phase::Title), start)
        .add_systems(OnEnter(Phase::Play), start)
        .add_systems(OnEnter(Phase::Over), end)
        .add_systems(Update, change_phase)
        .add_systems(Update, (fly, hunt, meet_stones, meet_hunters, gather, count, place).chain())
        .add_systems(PostUpdate, watch.before(TransformSystems::Propagate));
}

/// Throws everything that moves away and begins anew.
fn start(
    mut commands: Commands,
    old: Query<Entity, Or<(With<Hunter>, With<Crystal>)>>,
    mut skiff: Single<(&mut Body, &mut Skiff)>,
    mut game: ResMut<Game>,
    mut dice: ResMut<Dice>,
    (stones, shapes, phase, trial): (Res<Stones>, Res<Shapes>, Res<State<Phase>>, Res<Trial>),
) {
    old.iter().for_each(|e| commands.entity(e).despawn());
    let (body, state) = &mut *skiff;
    **body = Body::default();
    **state = Skiff { charge: 0.5, ..default() };
    let note = if *phase.get() == Phase::Play { ("GO!".to_string(), 1.5) } else { default() };
    *game = Game { seconds: 60.0, score: 0, best: game.best, chain: 0, chain_left: 0.0, wrecked: 0, next_hunter: 4.0, note };
    // Each game its own places, but every trial run the same.
    if *phase.get() == Phase::Play && trial.frames.is_none() {
        let now = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map_or(1, |d| d.as_nanos() as u32);
        dice.0 ^= now | 1;
        dice.0 = dice.0.max(1);
    }
    for _ in 0..CRYSTALS {
        let at = free_place(&mut dice, &stones, Vec2::ZERO, 25.0);
        new_crystal(&mut commands, &shapes, at);
    }
}

fn end(mut game: ResMut<Game>, mut sound: ResMut<Sound>, trial: Res<Trial>) {
    sound.play(1, Beep { wave: Wave::Square, from_hz: 440.0, to_hz: 90.0, volume: 0.6, seconds: 1.2 });
    if game.score > game.best && trial.frames.is_none() {
        game.best = game.score;
        // A full or locked disk is no reason to stop.
        _ = std::fs::write(BEST, format!("{}\n", game.best));
    }
}

fn change_phase(
    keys: Res<ButtonInput<KeyCode>>,
    pads: Query<&Gamepad>,
    buttons: Res<ButtonInput<MouseButton>>,
    (phase, game, trial): (Res<State<Phase>>, Res<Game>, Res<Trial>),
    mut next: ResMut<NextState<Phase>>,
    mut exit: MessageWriter<AppExit>,
) {
    let go = keys.just_pressed(KeyCode::Enter)
        || buttons.just_pressed(MouseButton::Left)
        || pads.iter().any(|p| p.any_just_pressed([GamepadButton::Start, GamepadButton::South]));
    let back = keys.just_pressed(KeyCode::Escape);
    match phase.get() {
        Phase::Title if back => _ = exit.write(AppExit::Success),
        Phase::Title if go || trial.frames.is_some() => next.set(Phase::Play),
        Phase::Play if back => next.set(Phase::Title),
        Phase::Play if game.seconds <= 0.0 => next.set(Phase::Over),
        Phase::Over if back => next.set(Phase::Title),
        Phase::Over if go => next.set(Phase::Play),
        _ => {}
    }
}

/// No step longer than this, or things would pass through each other on a slow machine.
fn step(time: &Time) -> f32 {
    time.delta_secs().min(0.1)
}

fn push(body: &mut Body, thrust: f32, dt: f32) {
    let ahead = body.ahead();
    let along = body.speed.dot(ahead);
    let aside = body.speed - ahead * along;
    // It slides, but rather ahead than aside.
    let along = along + (thrust - along * 0.8) * dt;
    body.speed = ahead * along + aside * (1.0 - 2.2 * dt).max(0.0);
    let new = body.at + body.speed * dt;
    body.at = new.clamp_length_max(RIM);
}

fn fly(
    time: Res<Time>,
    want: Res<Want>,
    phase: Res<State<Phase>>,
    mut skiff: Single<(&mut Body, &mut Skiff)>,
    mut flame: Single<&mut Transform, With<Flame>>,
    mut sound: ResMut<Sound>,
) {
    let dt = step(&time);
    let (body, skiff) = &mut *skiff;
    let over = *phase.get() == Phase::Over;
    skiff.boosting = want.boost && skiff.charge > 0.0 && !over;
    if skiff.boosting {
        skiff.charge = (skiff.charge - 0.45 * dt).max(0.0);
    }
    skiff.safe = (skiff.safe - dt).max(0.0);
    body.heading += want.turn * 2.1 * dt;
    body.lean += (want.turn * 0.55 - body.lean) * (6.0 * dt).min(1.0);
    let thrust = if over { 0.0 } else if skiff.boosting { 38.0 } else { want.thrust * if want.thrust > 0.0 { 19.0 } else { 14.0 } };
    push(body, thrust, dt);
    flame.scale = Vec3::new(1.0, 1.0, (thrust / 19.0).max(0.05));
    let hum = Tone { hz: (45.0 + body.speed.length() * 3.0) as u16, volume: if skiff.boosting { 30 } else { 16 }, wave: Wave::Saw };
    sound.hold(0, (*phase.get() == Phase::Play).then_some(hum));
}

/// Straight at the skiff. From afar they look out for stones; close by they see nothing else.
fn hunt(time: Res<Time>, game: Res<Game>, stones: Res<Stones>, skiff: Single<&Body, With<Skiff>>, mut hunters: Query<&mut Body, (With<Hunter>, Without<Skiff>)>) {
    let dt = step(&time);
    for mut body in &mut hunters {
        let blind = body.at.distance_squared(skiff.at) < 22.0 * 22.0;
        let aim = skiff.at + skiff.speed * 0.4;
        let turn = around(&body, &stones, 16.0).filter(|_| !blind).unwrap_or(body.left_to(aim) * 2.0).clamp(-1.0, 1.0);
        body.heading += turn * 1.5 * dt;
        body.lean += (turn * 0.5 - body.lean) * (6.0 * dt).min(1.0);
        push(&mut body, 15.0 + (game.wrecked as f32 * 0.5).min(4.0), dt);
    }
}

fn meet_stones(
    mut commands: Commands,
    mut bodies: Query<(Entity, &mut Body, Has<Hunter>)>,
    (stones, shapes): (Res<Stones>, Res<Shapes>),
    (mut game, mut dice, mut sound): (ResMut<Game>, ResMut<Dice>, ResMut<Sound>),
) {
    for (id, mut body, hunter) in &mut bodies {
        for &(at, r) in &stones.0 {
            let away = body.at - at;
            let near = r + 1.1;
            if away.length_squared() >= near * near {
                continue;
            }
            let away = away.normalize_or(Vec2::X);
            let hit = -body.speed.dot(away);
            body.at = at + away * near;
            if hit > 0.0 {
                body.speed += away * hit * 1.5;
            }
            if hunter && hit > 7.0 {
                commands.entity(id).despawn();
                shatter(&mut commands, &mut dice, &shapes, body.at, &shapes.hot, 7);
                game.wrecked += 1;
                game.score += 5;
                game.seconds += 5.0;
                game.note = ("WRECKED! +5".into(), 1.5);
                game.next_hunter = game.next_hunter.min(6.0);
                sound.play(2, Beep { wave: Wave::Noise, from_hz: 900.0, to_hz: 120.0, volume: 0.9, seconds: 0.7 });
                break;
            } else if !hunter && hit > 5.0 {
                sound.play(2, Beep { wave: Wave::Noise, from_hz: 400.0, to_hz: 100.0, volume: 0.6, seconds: 0.25 });
            }
        }
    }
}

fn meet_hunters(
    mut skiff: Single<(&mut Body, &mut Skiff)>,
    mut hunters: Query<&mut Body, (With<Hunter>, Without<Skiff>)>,
    mut game: ResMut<Game>,
    mut sound: ResMut<Sound>,
    phase: Res<State<Phase>>,
) {
    let (body, state) = &mut *skiff;
    for mut hunter in &mut hunters {
        let away = body.at - hunter.at;
        if away.length_squared() < 2.6 * 2.6 && state.safe <= 0.0 && *phase.get() == Phase::Play {
            let away = away.normalize_or(Vec2::X);
            body.speed += away * 12.0;
            hunter.speed = away * -14.0;
            state.safe = 2.0;
            game.seconds -= 8.0;
            game.chain = 0;
            game.note = ("HIT! -8 SECONDS".into(), 1.5);
            sound.play(2, Beep { wave: Wave::Square, from_hz: 160.0, to_hz: 60.0, volume: 0.9, seconds: 0.5 });
        }
    }
}

fn gather(
    mut commands: Commands,
    mut skiff: Single<(&Body, &mut Skiff)>,
    crystals: Query<(Entity, &Crystal)>,
    (stones, shapes, phase): (Res<Stones>, Res<Shapes>, Res<State<Phase>>),
    (mut game, mut dice, mut sound): (ResMut<Game>, ResMut<Dice>, ResMut<Sound>),
) {
    if *phase.get() == Phase::Over {
        return;
    }
    let (body, state) = &mut *skiff;
    for (id, crystal) in &crystals {
        if crystal.at.distance_squared(body.at) > 3.0 * 3.0 {
            continue;
        }
        commands.entity(id).despawn();
        shatter(&mut commands, &mut dice, &shapes, crystal.at, &shapes.cyan, 4);
        let at = free_place(&mut dice, &stones, body.at, 40.0);
        new_crystal(&mut commands, &shapes, at);
        game.chain = (game.chain + 1).min(5);
        game.chain_left = 6.0;
        game.score += game.chain;
        // The longer it lasts the less there is to win.
        game.seconds += (4.0 - game.score as f32 / 40.0).max(1.5);
        state.charge = (state.charge + 0.25).min(1.0);
        if game.chain > 1 {
            game.note = (format!("CHAIN x{}", game.chain), 1.0);
        }
        let hz = 500.0 + 110.0 * game.chain as f32;
        sound.play(1, Beep { wave: Wave::Soft, from_hz: hz, to_hz: hz * 1.5, volume: 0.8, seconds: 0.25 });
    }
}

/// The clocks.
fn count(
    time: Res<Time>,
    phase: Res<State<Phase>>,
    mut commands: Commands,
    skiff: Single<&Body, With<Skiff>>,
    hunters: Query<&Hunter>,
    (stones, shapes): (Res<Stones>, Res<Shapes>),
    (mut game, mut dice, mut sound): (ResMut<Game>, ResMut<Dice>, ResMut<Sound>),
) {
    let dt = time.delta_secs();
    game.note.1 -= dt;
    if *phase.get() != Phase::Play {
        return;
    }
    let before = game.seconds;
    game.seconds = (game.seconds - dt).max(0.0);
    if game.seconds < 10.0 && before as u32 != game.seconds as u32 {
        sound.play(3, Beep { wave: Wave::Square, from_hz: 880.0, to_hz: 880.0, volume: 0.4, seconds: 0.08 });
    }
    game.chain_left -= dt;
    if game.chain_left <= 0.0 {
        game.chain = 0;
    }
    game.next_hunter -= dt;
    if game.next_hunter <= 0.0 {
        game.next_hunter = 16.0;
        if hunters.iter().count() < 6 {
            // Out of the fog.
            let at = free_place(&mut dice, &stones, skiff.at, 70.0);
            new_hunter(&mut commands, &shapes, at);
            sound.play(3, Beep { wave: Wave::Saw, from_hz: 90.0, to_hz: 240.0, volume: 0.5, seconds: 0.8 });
        }
    }
}

/// Bodies into the world.
fn place(
    time: Res<Time>,
    mut bodies: Query<(&Body, &mut Transform, Option<&Skiff>)>,
    crystals: Query<&Crystal>,
    mut compass: Single<&mut Transform, (With<Compass>, Without<Body>)>,
    mut shadow: Single<&mut Transform, (With<Shadow>, Without<Body>, Without<Compass>)>,
) {
    let bob = ops::sin(time.elapsed_secs() * 3.0) * 0.12;
    for (body, mut transform, skiff) in &mut bodies {
        transform.translation = Vec3::new(body.at.x, 1.1 + bob, body.at.y);
        transform.rotation = Quat::from_rotation_y(body.heading) * Quat::from_rotation_z(body.lean);
        let Some(skiff) = skiff else { continue };
        // It flickers while it is safe.
        transform.scale = Vec3::splat(if skiff.safe > 0.0 && (skiff.safe * 8.0) as u32 % 2 == 1 { 0.7 } else { 1.0 });
        shadow.translation = Vec3::new(body.at.x, 0.05, body.at.y);
        shadow.rotation = Quat::from_rotation_y(body.heading);
        let near = crystals.iter().map(|c| c.at).min_by(|a, b| a.distance_squared(body.at).total_cmp(&b.distance_squared(body.at)));
        if let Some(at) = near {
            compass.translation = Vec3::new(body.at.x, 2.7, body.at.y);
            // Its nose hangs a little, to be seen better from behind.
            compass.rotation = Quat::from_rotation_y(body.heading + body.left_to(at)) * Quat::from_rotation_x(-0.3);
        }
    }
}

/// The camera follows, a little late in curves.
fn watch(time: Res<Time>, skiff: Single<&Body, With<Skiff>>, mut camera: Single<&mut Transform, With<Camera3d>>, mut heading: Local<f32>) {
    let dt = step(&time);
    *heading += (skiff.heading - *heading) * (4.0 * dt).min(1.0);
    let (sin, cos) = ops::sin_cos(*heading);
    let ahead = Vec3::new(-sin, 0.0, -cos);
    let at = Vec3::new(skiff.at.x, 0.0, skiff.at.y);
    let back = 8.0 + skiff.speed.length() * 0.06;
    **camera = Transform::from_translation(at - ahead * back + Vec3::Y * 4.2).looking_at(at + ahead * 7.0 + Vec3::Y * 1.2, Vec3::Y);
}
