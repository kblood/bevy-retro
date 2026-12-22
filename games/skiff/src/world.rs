//! The plain, its stones and all shapes.
use crate::{Body, Crystal, Dice, Hunter, RIM, Skiff, Stones};
use bevy::{
    asset::RenderAssetUsages,
    mesh::PrimitiveTopology,
    prelude::*,
    render::render_resource::{Extent3d, TextureDimension, TextureFormat},
};

pub fn plugin(app: &mut App) {
    app.init_resource::<Stones>().add_systems(Startup, (shapes, build).chain()).add_systems(Update, (fade_pieces, spin));
}

const HAZE: Color = Color::srgb(0.70, 0.52, 0.42);

/// What is needed again and again during the game.
#[derive(Resource)]
pub struct Shapes {
    pub hunter: Handle<Mesh>,
    pub crystal: Handle<Mesh>,
    pub piece: Handle<Mesh>,
    pub shadow: Handle<Mesh>,
    pub plain: Handle<StandardMaterial>,
    pub cyan: Handle<StandardMaterial>,
    pub hot: Handle<StandardMaterial>,
    pub dark: Handle<StandardMaterial>,
}

/// The flame behind the skiff.
#[derive(Component)]
pub struct Flame;
/// Points to the next crystal.
#[derive(Component)]
pub struct Compass;
#[derive(Component)]
pub struct Piece {
    pub speed: Vec3,
    pub left: f32,
}

/// A mesh from flat faces of three or four corners, counter-clockwise from outside, each with its colour.
fn faces(all: &[(&[[f32; 3]], [f32; 3])]) -> Mesh {
    let (mut places, mut normals, mut colours) = (Vec::new(), Vec::new(), Vec::new());
    for (corners, colour) in all {
        let c: Vec<Vec3> = corners.iter().map(|c| Vec3::from(*c)).collect();
        let normal = (c[1] - c[0]).cross(c[2] - c[0]).normalize_or_zero();
        let colour = LinearRgba::from(Color::srgb_from_array(*colour)).to_f32_array();
        for i in 1..c.len() - 1 {
            places.extend([c[0], c[i], c[i + 1]].map(<[f32; 3]>::from));
            normals.extend([<[f32; 3]>::from(normal); 3]);
            colours.extend([colour; 3]);
        }
    }
    Mesh::new(PrimitiveTopology::TriangleList, RenderAssetUsages::default())
        .with_inserted_attribute(Mesh::ATTRIBUTE_POSITION, places)
        .with_inserted_attribute(Mesh::ATTRIBUTE_NORMAL, normals)
        .with_inserted_attribute(Mesh::ATTRIBUTE_COLOR, colours)
}

/// A dart: a nose, two wings that hang down, a tail and a fin.
fn dart(long: f32, wide: f32, high: f32, body: [f32; 3], tail: [f32; 3]) -> Mesh {
    let nose = [0.0, 0.0, -long];
    let (left, right) = ([-wide, -0.25, long * 0.7], [wide, -0.25, long * 0.7]);
    let (back, top) = ([0.0, 0.15, long * 0.55], [0.0, high, long * 0.35]);
    let fin = [0.0, high * 2.1, long * 0.75];
    faces(&[
        (&[nose, left, top], body),
        (&[nose, top, right], body),
        (&[top, left, back], tail),
        (&[top, back, right], tail),
        (&[nose, back, left], tail),
        (&[nose, right, back], tail),
        (&[top, fin, back], tail),
        (&[top, back, fin], tail),
    ])
}

fn crystal() -> Mesh {
    let ring = [[0.8, 0.0, 0.0], [0.0, 0.0, -0.8], [-0.8, 0.0, 0.0], [0.0, 0.0, 0.8]];
    let mut all: Vec<([[f32; 3]; 3], [f32; 3])> = Vec::new();
    for i in 0..4 {
        let (a, b) = (ring[i], ring[(i + 1) % 4]);
        let light = 0.75 + 0.25 * (i % 2) as f32;
        all.push(([a, b, [0.0, 1.4, 0.0]], [0.45 * light, light, light]));
        all.push(([b, a, [0.0, -1.4, 0.0]], [0.2 * light, 0.65 * light, 0.8 * light]));
    }
    faces(&all.iter().map(|(c, colour)| (c.as_slice(), *colour)).collect::<Vec<_>>())
}

/// Patches of sand, 32 x 32, that go on at the other side where they end.
fn sand(dice: &mut Dice) -> Image {
    let knots: Vec<f32> = (0..64).map(|_| dice.between(-26.0, 26.0)).collect();
    let mut texels = Vec::new();
    for y in 0..32 {
        for x in 0..32 {
            // Smooth between knots that are four texels apart.
            let knot = |i: usize, j: usize| knots[(j % 8) * 8 + i % 8];
            let (i, j, u, v) = (x / 4, y / 4, (x % 4) as f32 / 4.0, (y % 4) as f32 / 4.0);
            let (upper, lower) = (knot(i, j).lerp(knot(i + 1, j), u), knot(i, j + 1).lerp(knot(i + 1, j + 1), u));
            let v = upper.lerp(lower, v) + dice.between(-7.0, 7.0);
            texels.extend([196.0 + v, 158.0 + v, 118.0 + v * 0.8, 255.0].map(|c| c as u8));
        }
    }
    let size = Extent3d { width: 32, height: 32, depth_or_array_layers: 1 };
    Image::new(size, TextureDimension::D2, texels, TextureFormat::Rgba8UnormSrgb, RenderAssetUsages::default())
}

fn shapes(mut commands: Commands, mut meshes: ResMut<Assets<Mesh>>, mut paints: ResMut<Assets<StandardMaterial>>) {
    commands.insert_resource(Shapes {
        hunter: meshes.add(dart(2.0, 1.7, 0.9, [0.90, 0.16, 0.12], [0.35, 0.08, 0.14])),
        crystal: meshes.add(crystal()),
        piece: meshes.add(Cuboid::new(0.5, 0.18, 0.35)),
        shadow: meshes.add(faces(&[(&[[0.0, 0.0, -2.4], [-1.6, 0.0, 1.7], [1.6, 0.0, 1.7]], [1.0; 3])])),
        plain: paints.add(StandardMaterial::default()),
        cyan: paints.add(StandardMaterial { base_color: Color::srgb(0.5, 1.0, 1.0), unlit: true, ..default() }),
        hot: paints.add(StandardMaterial { base_color: Color::srgb(1.0, 0.7, 0.2), unlit: true, ..default() }),
        dark: paints.add(StandardMaterial { base_color: Color::srgba(0.12, 0.08, 0.08, 0.5), unlit: true, alpha_mode: AlphaMode::Blend, ..default() }),
    });
}

fn build(
    mut commands: Commands,
    shapes: Res<Shapes>,
    mut stones: ResMut<Stones>,
    mut dice: ResMut<Dice>,
    mut meshes: ResMut<Assets<Mesh>>,
    mut paints: ResMut<Assets<StandardMaterial>>,
    mut images: ResMut<Assets<Image>>,
) {
    commands.spawn((
        Camera3d::default(),
        Projection::Perspective(PerspectiveProjection { fov: 1.0, near: 0.5, ..default() }),
        DistanceFog { color: HAZE, falloff: FogFalloff::Linear { start: 25.0, end: 85.0 }, ..default() },
        SkyAbove(Color::srgb(0.20, 0.20, 0.42)),
        Transform::default(),
    ));
    commands.spawn((
        DirectionalLight { illuminance: 9_000.0, ..default() },
        Transform::from_xyz(-3.0, 4.0, 2.0).looking_at(Vec3::ZERO, Vec3::Y),
    ));
    commands.insert_resource(GlobalAmbientLight { brightness: 900.0, ..default() });

    // In squares, so that those beyond the fog are left out.
    let ground = meshes.add(Plane3d::default().mesh().size(40.0, 40.0).build().with_repeats(5.0));
    let sand = paints.add(StandardMaterial { base_color_texture: Some(images.add(sand(&mut dice))), ..default() });
    for x in -4..=4 {
        for z in -4..=4 {
            commands.spawn((Mesh3d(ground.clone()), MeshMaterial3d(sand.clone()), Transform::from_xyz(x as f32 * 40.0, 0.0, z as f32 * 40.0)));
        }
    }

    // Three kinds of stone, 10 m high and 2 m thick at the foot.
    let kinds = [(6, 1.3), (5, 0.8), (4, 1.6)].map(|(sides, top)| {
        let shape = ConicalFrustum { radius_top: top, radius_bottom: 2.0, height: 10.0 };
        meshes.add(shape.mesh().resolution(sides).segments(1))
    });
    let greys = [(0.62, 0.52, 0.50), (0.52, 0.47, 0.52), (0.72, 0.58, 0.48)].map(|(r, g, b)| paints.add(Color::srgb(r, g, b)));
    let mut stand = |at: Vec2, wide: f32, high: f32, dice: &mut Dice| {
        let which = (dice.roll() * 3.0) as usize % 3;
        commands.spawn((
            Mesh3d(kinds[which].clone()),
            MeshMaterial3d(greys[(dice.roll() * 3.0) as usize % 3].clone()),
            Transform::from_xyz(at.x, high * 0.5 - 0.3, at.y)
                .with_rotation(Quat::from_rotation_y(dice.between(0.0, 6.0)))
                .with_scale(Vec3::new(wide, high / 10.0, wide)),
        ));
        stones.0.push((at, 1.8 * wide));
    };
    for x in -5..=5 {
        for z in -5..=5 {
            let at = Vec2::new(x as f32 + dice.between(-0.35, 0.35), z as f32 + dice.between(-0.35, 0.35)) * 23.0;
            if at.length() > 14.0 && at.length() < RIM - 12.0 {
                let (wide, high) = (dice.between(0.6, 1.7), dice.between(4.0, 17.0));
                stand(at, wide, high, &mut dice);
            }
        }
    }
    let around = 56;
    for i in 0..around {
        let turn = i as f32 / around as f32 * std::f32::consts::TAU;
        let (wide, high) = (dice.between(2.4, 3.2), dice.between(12.0, 24.0));
        stand(Vec2::from_angle(turn) * (RIM + 4.0), wide, high, &mut dice);
    }

    let skiff = meshes.add(dart(2.3, 1.5, 0.8, [0.95, 0.92, 0.85], [0.15, 0.40, 0.80]));
    let flame = meshes.add(faces(&[
        (&[[-0.35, 0.05, 0.0], [0.35, 0.05, 0.0], [0.0, 0.1, 2.0]], [1.0, 0.8, 0.3]),
        (&[[0.35, 0.05, 0.0], [-0.35, 0.05, 0.0], [0.0, 0.1, 2.0]], [1.0, 0.8, 0.3]),
        (&[[0.0, 0.35, 0.0], [0.0, -0.2, 0.0], [0.0, 0.1, 2.0]], [1.0, 0.5, 0.2]),
        (&[[0.0, -0.2, 0.0], [0.0, 0.35, 0.0], [0.0, 0.1, 2.0]], [1.0, 0.5, 0.2]),
    ]));
    let needle = meshes.add(faces(&[
        (&[[-0.3, 0.0, 0.35], [0.3, 0.0, 0.35], [0.0, 0.0, -0.8]], [1.0; 3]),
        (&[[0.0, 0.25, 0.35], [-0.3, 0.0, 0.35], [0.0, 0.0, -0.8]], [0.8; 3]),
        (&[[0.3, 0.0, 0.35], [0.0, 0.25, 0.35], [0.0, 0.0, -0.8]], [0.6; 3]),
        (&[[-0.3, 0.0, 0.35], [0.0, 0.25, 0.35], [0.3, 0.0, 0.35]], [0.5; 3]),
    ]));
    commands.spawn((
        Skiff::default(),
        Body::default(),
        Mesh3d(skiff),
        MeshMaterial3d(shapes.plain.clone()),
        Transform::default(),
        children![(Flame, Mesh3d(flame), MeshMaterial3d(shapes.hot.clone()), Transform::from_xyz(0.0, 0.1, 1.2))],
    ));
    commands.spawn((Compass, Mesh3d(needle), MeshMaterial3d(shapes.cyan.clone()), Transform::default()));
    commands.spawn((Shadow, Mesh3d(shapes.shadow.clone()), MeshMaterial3d(shapes.dark.clone()), Transform::default()));
}

/// Of the skiff, on the ground.
#[derive(Component)]
pub struct Shadow;

trait Repeats {
    fn with_repeats(self, times: f32) -> Self;
}
impl Repeats for Mesh {
    /// Lays the texture so many times across.
    fn with_repeats(self, times: f32) -> Mesh {
        let Ok(bevy::mesh::VertexAttributeValues::Float32x2(uv)) = self.try_attribute(Mesh::ATTRIBUTE_UV_0) else { return self };
        let uv: Vec<[f32; 2]> = uv.iter().map(|uv| uv.map(|v| v * times)).collect();
        self.with_inserted_attribute(Mesh::ATTRIBUTE_UV_0, uv)
    }
}

/// Somewhere on the plain where no stone stands, away from `from`.
pub fn free_place(dice: &mut Dice, stones: &Stones, from: Vec2, away: f32) -> Vec2 {
    loop {
        let at = Vec2::new(dice.between(-RIM, RIM), dice.between(-RIM, RIM));
        let clear = at.length() < RIM - 10.0 && at.distance(from) > away;
        if clear && stones.0.iter().all(|(s, r)| at.distance(*s) > r + 3.0) {
            return at;
        }
    }
}

pub fn new_crystal(commands: &mut Commands, shapes: &Shapes, at: Vec2) {
    commands.spawn((
        Crystal { at },
        Mesh3d(shapes.crystal.clone()),
        MeshMaterial3d(shapes.plain.clone()),
        Transform::from_xyz(at.x, 1.8, at.y),
    ));
}

pub fn new_hunter(commands: &mut Commands, shapes: &Shapes, at: Vec2) {
    commands.spawn((Hunter, Body { at, ..default() }, Mesh3d(shapes.hunter.clone()), MeshMaterial3d(shapes.plain.clone()), Transform::default()));
}

/// Something breaks.
pub fn shatter(commands: &mut Commands, dice: &mut Dice, shapes: &Shapes, at: Vec2, paint: &Handle<StandardMaterial>, count: usize) {
    for _ in 0..count {
        let speed = Vec3::new(dice.between(-9.0, 9.0), dice.between(4.0, 12.0), dice.between(-9.0, 9.0));
        let left = dice.between(0.5, 1.1);
        commands.spawn((Piece { speed, left }, Mesh3d(shapes.piece.clone()), MeshMaterial3d(paint.clone()), Transform::from_xyz(at.x, 1.2, at.y)));
    }
}

fn fade_pieces(time: Res<Time>, mut commands: Commands, mut pieces: Query<(Entity, &mut Piece, &mut Transform)>) {
    let dt = time.delta_secs().min(0.1);
    for (id, mut piece, mut transform) in &mut pieces {
        piece.speed.y -= 22.0 * dt;
        piece.left -= dt;
        transform.translation += piece.speed * dt;
        transform.rotate_local_x(9.0 * dt);
        if piece.left <= 0.0 || transform.translation.y < 0.0 {
            commands.entity(id).despawn();
        }
    }
}

fn spin(time: Res<Time>, mut crystals: Query<&mut Transform, With<Crystal>>) {
    for mut transform in &mut crystals {
        transform.rotate_y(2.0 * time.delta_secs());
    }
}
