//! What stands still, and all shapes.
use crate::{
    FOV, Way,
    drive::{Cockpit, Loop, Player, RING, ROAD, Sign, Traffic, Walker},
};
use bevy::{
    asset::RenderAssetUsages,
    mesh::PrimitiveTopology,
    prelude::*,
    render::render_resource::{Extent3d, TextureDimension, TextureFormat},
    sprite::model,
};
use std::f32::consts::FRAC_PI_2;

pub fn plugin(app: &mut App) {
    app.add_systems(Startup, (streets, things)).add_systems(Update, thin);
}

const HAZE: Color = Color::srgb(0.72, 0.78, 0.84);

/// The cars' pictures as they were baked.
#[derive(Resource)]
struct Cars {
    all: Sheet,
    handle: Handle<Sheet>,
    dirs: u16,
}
/// Another number of directions for the cars.
fn thin(way: Res<Way>, mut cars: ResMut<Cars>, mut sheets: ResMut<Assets<Sheet>>) {
    if cars.dirs != way.dirs {
        cars.dirs = way.dirs;
        _ = sheets.insert(cars.handle.id(), Sheet(cars.all.0.thinned(way.dirs).into()));
    }
}

/// Flat faces with four corners, counter-clockwise from the front, the first below on the left; the texture is repeated so often.
fn faces(all: &[([Vec3; 4], Vec2)]) -> Mesh {
    let (mut places, mut normals, mut uvs) = (Vec::new(), Vec::new(), Vec::new());
    for ([a, b, c, d], uv) in all {
        let normal = (*b - *a).cross(*d - *a).normalize_or_zero();
        let corners = [(a, 0.0, 1.0), (b, 1.0, 1.0), (c, 1.0, 0.0), (d, 0.0, 0.0)];
        for i in [0, 1, 2, 0, 2, 3] {
            let (p, u, v): (&Vec3, f32, f32) = corners[i];
            places.push(p.to_array());
            normals.push(normal.to_array());
            uvs.push([u * uv.x, v * uv.y]);
        }
    }
    Mesh::new(PrimitiveTopology::TriangleList, RenderAssetUsages::default())
        .with_inserted_attribute(Mesh::ATTRIBUTE_POSITION, places)
        .with_inserted_attribute(Mesh::ATTRIBUTE_NORMAL, normals)
        .with_inserted_attribute(Mesh::ATTRIBUTE_UV_0, uvs)
}
fn flat(x: [f32; 2], z: [f32; 2], y: f32) -> [Vec3; 4] {
    [Vec3::new(x[0], y, z[1]), Vec3::new(x[1], y, z[1]), Vec3::new(x[1], y, z[0]), Vec3::new(x[0], y, z[0])]
}

fn image(size: u32, texel: impl Fn(u32, u32) -> [u8; 3]) -> Image {
    let texels = (0..size * size).flat_map(|i| {
        let [r, g, b] = texel(i % size, i / size);
        [r, g, b, 255]
    });
    let size = Extent3d { width: size, height: size, depth_or_array_layers: 1 };
    Image::new(size, TextureDimension::D2, texels.collect(), TextureFormat::Rgba8UnormSrgb, RenderAssetUsages::default())
}
/// A little unevenness, the same every time.
fn speck(x: u32, y: u32, most: u32) -> u8 {
    ((x.wrapping_mul(0x9E37_79B1) ^ y.wrapping_mul(0x85EB_CA77)).wrapping_mul(0xC2B2_AE3D) >> 24) as u8 % most as u8
}

fn streets(
    mut commands: Commands,
    mut meshes: ResMut<Assets<Mesh>>,
    mut paints: ResMut<Assets<StandardMaterial>>,
    mut images: ResMut<Assets<Image>>,
    way: Res<Way>,
) {
    let (start, end) = if way.weak { (15.0, 45.0) } else { (30.0, 80.0) };
    commands.spawn((
        Camera3d::default(),
        Projection::Perspective(PerspectiveProjection { fov: FOV, near: 0.2, ..default() }),
        DistanceFog { color: HAZE, falloff: FogFalloff::Linear { start, end }, ..default() },
        SkyAbove(Color::srgb(0.30, 0.48, 0.78)),
        Transform::default(),
    ));
    commands.spawn((DirectionalLight { illuminance: 5_000.0, ..default() }, Transform::from_xyz(2.0, 5.0, 3.0).looking_at(Vec3::ZERO, Vec3::Y)));
    commands.insert_resource(GlobalAmbientLight { brightness: 900.0, ..default() });

    let mut cloth = |i: Image| paints.add(StandardMaterial { base_color_texture: Some(images.add(i)), ..default() });
    // 8 m of road with a dash in the middle and a line at each edge; bare for the corners.
    let grey = |x, y| [82 + speck(x, y, 14); 3];
    let road = cloth(image(64, |x, y| if (31..33).contains(&x) && y < 32 || x == 2 || x == 61 { [205; 3] } else { grey(x, y) }));
    let bare = cloth(image(32, grey));
    // Slabs of 1.5 m.
    let slabs = cloth(image(32, |x, y| if x % 16 == 0 || y % 16 == 0 { [140, 136, 130] } else { [172 + speck(x, y, 10), 168, 160] }));
    // One window on 4 m x 3.2 m of wall.
    let wall = image(32, |x, y| match (x, y) {
        (9..=22, 6..=22) if x == 9 || x == 22 || y == 6 || x == 15 || x == 16 => [236, 234, 226],
        (9..=22, 7..=21) => [62, 80, 100 + (22 - y as u8) * 3],
        (8..=23, 23..=24) => [190, 186, 176],
        _ if y == 31 => [172, 168, 160],
        _ => [222; 3],
    });
    let wall = images.add(wall);
    let colours = [(0.86, 0.62, 0.48), (0.93, 0.84, 0.62), (0.66, 0.74, 0.80), (0.80, 0.45, 0.38), (0.90, 0.88, 0.84), (0.62, 0.72, 0.58)];
    let walls = colours.map(|(r, g, b)| {
        paints.add(match way.plain {
            // As bright as the texture's plaster.
            true => StandardMaterial { base_color: Color::srgb(r * 0.87, g * 0.87, b * 0.87), ..default() },
            false => StandardMaterial { base_color: Color::srgb(r, g, b), base_color_texture: Some(wall.clone()), ..default() },
        })
    });

    let (low, high) = (RING - ROAD, RING + ROAD);
    let tile = meshes.add(faces(&[(flat([-4.0, 4.0], [-4.0, 4.0], 0.0), Vec2::ONE)]));
    // Along the right side; the others are the same, turned.
    let (inner, outer) = (meshes.add(faces(&[(flat([-1.5, 1.5], [-8.0, 8.0], 0.0), Vec2::new(1.0, 5.0))])), meshes.add(faces(&[(flat([-1.5, 1.5], [-11.0, 11.0], 0.0), Vec2::new(1.0, 7.0))])));
    let mut strip = |x: f32, z: f32| meshes.add(faces(&[(flat([-x, x], [-z, z], 0.0), Vec2::ONE)]));
    let (half, dash, inside, outside) = (strip(1.925, 32.0), strip(0.15, 2.0), strip(1.5, 32.0), strip(1.5, 44.0));
    let [tar, white, stone] = [[89, 89, 89], [205, 205, 205], [175, 168, 159]].map(|[r, g, b]| paints.add(Color::srgb_u8(r, g, b)));
    for side in 0..4 {
        let turn = Transform::from_rotation(Quat::from_rotation_y(side as f32 * FRAC_PI_2));
        let mut lay = |mesh: &Handle<Mesh>, paint: &Handle<StandardMaterial>, x: f32, z: f32| {
            commands.spawn((Mesh3d(mesh.clone()), MeshMaterial3d(paint.clone()), turn * Transform::from_xyz(x, 0.0, z)));
        };
        if way.weak {
            // Few large faces of one colour, side by side: what lies on something else would have to win against it.
            for x in [RING - 2.075, RING + 2.075] {
                lay(&half, &tar, x, 0.0);
            }
            for i in 0..8 {
                lay(&dash, &tar, RING, i as f32 * 8.0 - 28.0);
                lay(&dash, &white, RING, i as f32 * 8.0 - 32.0);
            }
            lay(&tile, &tar, RING, -RING);
            lay(&inside, &stone, low - 1.5, 0.0);
            lay(&outside, &stone, high + 1.5, 0.0);
        } else {
            for i in 0..8 {
                lay(&tile, &road, RING, i as f32 * 8.0 - 28.0);
            }
            lay(&tile, &bare, RING, -RING);
            for i in 0..4 {
                lay(&inner, &slabs, low - 1.5, i as f32 * 16.0 - 24.0);
                lay(&outer, &slabs, high + 1.5, i as f32 * 22.0 - 33.0);
            }
        }
        // Rows of houses without a gap: 10 to 14 m wide, 2 to 4 floors. Only what can be seen of them: the front, and the sides of those that
        // are higher than their neighbours.
        for (x, from, to, sign) in [(low - 3.0, -29.0f32, 29.0f32, 1.0f32), (high + 3.0, -43.0, 43.0, -1.0)] {
            let count = ((to - from) / 12.0).round() as i32;
            for i in 0..count {
                let wide = (to - from) / count as f32;
                let z = [from + wide * i as f32, from + wide * (i + 1) as f32];
                let kind = (i * 5 + side * 3 + if sign > 0.0 { 1 } else { 0 }) as usize;
                let floors = [3.0, 2.0, 4.0, 3.0, 2.0][kind % 5];
                let (top, behind) = (floors * 3.2, x - sign * 8.0);
                let at = |x: f32, y: f32, z: f32| Vec3::new(x - x_middle(sign, low, high), y, z - (z_middle(from, wide, i)));
                let front = if sign > 0.0 { [at(x, 0.0, z[1]), at(x, 0.0, z[0]), at(x, top, z[0]), at(x, top, z[1])] } else { [at(x, 0.0, z[0]), at(x, 0.0, z[1]), at(x, top, z[1]), at(x, top, z[0])] };
                let end = |z: f32, to_back: bool| {
                    let (a, b) = if (sign > 0.0) == to_back { (x, behind) } else { (behind, x) };
                    [at(a, 0.0, z), at(b, 0.0, z), at(b, top, z), at(a, top, z)]
                };
                let mesh = faces(&[
                    (front, Vec2::new((wide / 4.0).round(), floors)),
                    (end(z[0], true), Vec2::new(2.0, floors)),
                    (end(z[1], false), Vec2::new(2.0, floors)),
                ]);
                let mesh = meshes.add(mesh);
                lay(&mesh, &walls[kind % 6], x_middle(sign, low, high), z_middle(from, wide, i));
            }
        }
    }
}
fn x_middle(sign: f32, low: f32, high: f32) -> f32 {
    if sign > 0.0 { low - 7.0 } else { high + 7.0 }
}
fn z_middle(from: f32, wide: f32, i: i32) -> f32 {
    from + wide * (i as f32 + 0.5)
}

macro_rules! read {
    ($name:literal) => {
        (include_str!(concat!("../models/", $name, ".obj")), include_str!(concat!("../models/", $name, ".mtl")))
    };
}
macro_rules! sheet {
    ($name:literal) => {
        Sheet::new(include_bytes!(concat!("../sheets/", $name, ".sheet"))).expect("a sheet that is whole")
    };
}

fn things(
    mut commands: Commands,
    mut meshes: ResMut<Assets<Mesh>>,
    mut sheets: ResMut<Assets<Sheet>>,
    mut paints: ResMut<Assets<StandardMaterial>>,
    way: Res<Way>,
) {
    let white = MeshMaterial3d(paints.add(StandardMaterial::default()));
    let mut shape = |(obj, mtl): (&str, &str), paint: Color| meshes.add(model(obj, mtl, paint).expect("a model that is whole"));
    let red = Color::srgb(0.86, 0.16, 0.12);

    let all: Sheet = sheet!("car");
    let car = sheets.add(Sheet(all.0.thinned(way.dirs).into()));
    commands.insert_resource(Cars { all, handle: car.clone(), dirs: way.dirs });
    let picture = |sheet: &Handle<Sheet>, paint: Color| Sprite3d { sheet: sheet.clone(), paint, ..default() };
    commands.spawn((Player { at: Vec2::new(RING + 2.0, 32.0), ..default() }, Mesh3d(shape(read!("car"), red)), white.clone(), picture(&car, red)));
    let cockpit = sheets.add(sheet!("cockpit"));
    commands.spawn((
        Cockpit,
        Mesh3d(shape(read!("cockpit"), red)),
        white.clone(),
        Sprite3d { fixed: true, ..picture(&cockpit, red) },
        Visibility::Hidden,
    ));
    let colours = [(0.20, 0.42, 0.80), (0.92, 0.92, 0.90), (0.95, 0.75, 0.15), (0.25, 0.55, 0.35), (0.35, 0.36, 0.40), (0.60, 0.80, 0.90)];
    let cars = colours.map(|(r, g, b)| (shape(read!("car"), Color::srgb(r, g, b)), Color::srgb(r, g, b)));
    // Metres along the lane: the player begins the outer one at 0.
    for (i, (outer, metres)) in [(true, 14.0), (true, 34.0), (true, 160.0), (false, 40.0), (false, 110.0), (false, 190.0), (false, 215.0)].into_iter().enumerate() {
        let (mesh, paint) = &cars[i % cars.len()];
        commands.spawn((Traffic { outer, metres }, Mesh3d(mesh.clone()), white.clone(), picture(&car, *paint)));
    }

    let person = sheets.add(sheet!("person"));
    let shirts = [(0.85, 0.25, 0.25), (0.95, 0.90, 0.75), (0.30, 0.60, 0.45), (0.35, 0.40, 0.75)].map(|(r, g, b)| Color::srgb(r, g, b));
    let steps = [read!("person1"), read!("person2"), read!("person3"), read!("person4")];
    let people = shirts.map(|shirt| (shirt, steps.map(|s| shape(s, shirt))));
    for i in 0..16 {
        let (shirt, steps) = &people[i % 4];
        // On the inner and the outer pavement, both ways round.
        let half = if i % 2 == 0 { RING - ROAD - 2.1 } else { RING + ROAD + 2.1 } + (i % 3) as f32 * 0.4 - 0.4;
        let way = Loop { half, round: 1.0, back: i % 4 < 2 };
        let metres = i as f32 * way.long() / 16.0 + (i * 7 % 5) as f32 * 2.0;
        commands.spawn((Walker { way, metres, meshes: steps.clone() }, Mesh3d(steps[0].clone()), white.clone(), picture(&person, *shirt)));
    }

    let (tree, post) = (sheets.add(sheet!("tree")), sheets.add(sheet!("post")));
    let (tree_mesh, post_mesh) = (shape(read!("tree"), Color::WHITE), shape(read!("post"), Color::WHITE));
    for side in 0..4 {
        let turn = Quat::from_rotation_y(side as f32 * FRAC_PI_2);
        for i in 0..7 {
            for (x, long) in [(RING - ROAD - 0.6, 9.0), (RING + ROAD + 0.6, 11.0)] {
                let at = turn * Vec3::new(x, 0.0, (i as f32 - 3.0) * long);
                let is_tree = (i + side) % 2 == 0;
                let (sheet, mesh) = if is_tree { (&tree, &tree_mesh) } else { (&post, &post_mesh) };
                let size = if is_tree { 0.85 + (i * 3 % 4) as f32 * 0.08 } else { 1.0 };
                commands.spawn((Mesh3d(mesh.clone()), white.clone(), picture(sheet, Color::WHITE), Transform::from_translation(at).with_scale(Vec3::splat(size))));
            }
        }
    }
    commands.spawn((Sign, Text::new(""), TextFont { font_size: FontSize::Px(8.0), ..default() }, Node { position_type: PositionType::Absolute, left: px(4), top: px(3), ..default() }));
}
