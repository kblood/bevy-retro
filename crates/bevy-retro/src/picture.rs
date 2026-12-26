//! From the world to the screen: finds the camera, the lights and the meshes and hands them to the renderer.
use crate::{
    canvas::{Canvas, Fit},
    convert,
    pbr::{AlphaMode, DistanceFog, MeshMaterial3d, SkyAbove, StandardMaterial},
    run::{PARTS, RetroPlugin, Told, Trial},
    sprite::{Sheet, Sprite3d, Sprites},
    ui::{self, Boxes, NewBox, Ui},
};
use bevy::{
    camera::{ClearColorConfig, Exposure, RenderTargetInfo},
    color::ColorToPacked,
    platform::collections::HashMap,
    prelude::*,
    window::PrimaryWindow,
};
use bevy::{ecs::entity::EntityHashMap, math::Affine3A};
use retro_draw::{
    num::{dot, fixed, longest, metres},
    gl::{Camera as Eye, Fog, Gl, Lamp, Lights, Paint, Place, Sky, Sprite},
    panel::Panel,
    soft::Soft,
    tape::Tape,
    turn::Turn,
};
use retro_platform::{Machine, Picture, Wanted};
use std::time::{Duration, Instant};

#[derive(Resource)]
pub(crate) struct Wish(pub RetroPlugin);

enum Out {
    Soft(Box<Turn<Soft>>),
    Card(Box<dyn Gl>),
    /// Only in a trial run without a screen.
    Tape(Box<Tape>),
}

/// A mesh as the renderer has it. Large ones have several.
struct Part {
    number: u16,
    /// Middle and radius in 16.16 metres.
    whole: ([i32; 3], i32),
}
type Parts = Vec<Part>;
#[derive(Clone, Copy)]
struct Look {
    paint: Paint,
    /// Drawn after the solid things.
    clear: bool,
}
/// What the camera sees, to leave out whole meshes before anything else is done with them. The renderer looks again and more
/// closely, so this only has to be sure of what it leaves out. It is asked for everything in the world in every picture, so it counts in
/// whole numbers, which a processor without a floating-point unit does twenty times as fast: metres in 16.16, directions in 12.20.
struct View {
    from: [i32; 3],
    /// Of the four edges of the picture: straight away from them, into it.
    sides: [[i32; 3]; 4],
    ahead: [i32; 3],
    near: i64,
    far: i64,
}
/// More than all rounding together, up to 30 km away: 1/8 m.
const SPARE: i64 = 1 << 13;
impl View {
    fn new(eye: &Eye) -> View {
        let [right, up, back] = eye.place.axes.map(Vec3::from);
        let [x, y] = eye.half;
        let sides = [right - back * x, -right - back * x, up - back * y, -up - back * y].map(|s| direction(s.normalize_or_zero()));
        View { from: metres(eye.place.middle), sides, ahead: direction(-back), near: fixed(eye.near, 16) as i64, far: fixed(eye.far, 16) as i64 }
    }
    fn to(&self, middle: [i32; 3]) -> [i64; 3] {
        std::array::from_fn(|i| middle[i] as i64 - self.from[i] as i64)
    }
    /// The square of the distance, with 24 bits after the point.
    fn away(&self, middle: [i32; 3]) -> i64 {
        self.to(middle).iter().map(|d| (d >> 4) * (d >> 4)).sum()
    }
    /// Nothing of a ball is in the picture.
    fn misses(&self, &(middle, radius): &Ball) -> bool {
        let to = self.to(middle);
        let along = |d: &[i32; 3]| d[0] as i64 * to[0] + d[1] as i64 * to[1] + d[2] as i64 * to[2] >> 20;
        let (ahead, most) = (along(&self.ahead), radius + SPARE);
        self.near - ahead > most || ahead - self.far > most || self.sides.iter().any(|s| -along(s) > most)
    }
}
fn direction(v: Vec3) -> [i32; 3] {
    v.to_array().map(|v| fixed(v, 20))
}
/// Middle and radius.
type Ball = ([i32; 3], i64);
/// Where a thing is and how it is turned, in the same numbers.
struct Stand {
    axes: [[i32; 3]; 3],
    middle: [i32; 3],
    /// How much longer it makes the longest line.
    stretch: i32,
}
impl Stand {
    fn new(at: &Affine3A) -> Stand {
        let axes = [at.x_axis, at.y_axis, at.z_axis].map(|a| direction(a.into()));
        // Slanting axes can stretch a slanting line more than any of them, but not twice.
        let (longest, square) = (longest(axes), |i: usize, j: usize| dot(axes[i], axes[j]).unsigned_abs() < 1 << 12);
        let straight = square(0, 1) && square(0, 2) && square(1, 2);
        Stand { axes, middle: metres(at.translation.into()), stretch: if straight { longest } else { longest.saturating_mul(2) } }
    }
    /// The ball around a part of a mesh that stands there.
    fn around(&self, part: &Part) -> Ball {
        let ([x, y, z], radius) = part.whole;
        let [a, b, c] = &self.axes;
        let middle = std::array::from_fn(|i| self.middle[i].saturating_add(dot([a[i], b[i], c[i]], [x, y, z])));
        (middle, radius as i64 * self.stretch as i64 >> 20)
    }
}
/// What is to be drawn, sorted by how far it is.
enum Thing {
    Mesh(u16, Place, Paint),
    Sprite(Sprite),
}
#[derive(Clone, Copy, PartialEq)]
struct Lain {
    mesh: u16,
    place: Place,
    paint: Paint,
}

/// The parts of `run::PARTS`.
const CLEAR: usize = 0;
const FIND: usize = 1;
const TEXTURED: usize = 2;
const PLAIN: usize = 3;
const SPRITES: usize = 4;
const TEXTS: usize = 5;
/// Which part has taken how long in this picture.
struct Clock {
    since: Instant,
    part: usize,
    parts: [Duration; PARTS.len()],
}
impl Clock {
    /// What follows belongs to `part`.
    fn now(&mut self, part: usize) {
        if part != self.part || part == TEXTS {
            let now = Instant::now();
            self.parts[self.part] += now - self.since;
            (self.since, self.part) = (now, part);
        }
    }
}

pub(crate) struct Screen {
    pub machine: Box<dyn Machine>,
    /// `None` also if the game draws by itself.
    out: Option<Out>,
    /// Where its picture lies, if it does.
    pub canvas: Option<Fit>,
    pub size: (u16, u16),
    aspect: f32,
    palette: u32,
    panel: Panel,
    ui: Ui,
    meshes: HashMap<AssetId<Mesh>, Parts>,
    /// Of everything seen before with a mesh of one part: where it is in the world. Most things never move.
    stands: EntityHashMap<(AssetId<Mesh>, Ball)>,
    looks: HashMap<AssetId<StandardMaterial>, Look>,
    /// A look has gone, so all things are asked for theirs again, seen or not: the palette is better made once than twice.
    asks: bool,
    textures: HashMap<(AssetId<Image>, Option<u8>), u16>,
    /// Number and radius in 16.16 metres. `None`: this renderer does not draw sprites.
    sheets: HashMap<AssetId<Sheet>, Option<(u16, i64)>>,
    /// Numbers of meshes, textures and sheets that are free again.
    free: [Vec<u16>; 3],
    last: [u16; 3],
    /// Only for cards: what lay where in the last picture, and the number it has if it has lain there before.
    lain: HashMap<(Entity, u16), (Lain, u32)>,
    stills: u32,
}

impl Screen {
    pub fn new(machine: Box<dyn Machine>) -> Screen {
        Screen {
            machine,
            out: None,
            canvas: None,
            size: (0, 0),
            aspect: 4.0 / 3.0,
            palette: 0,
            panel: Panel::new(1, 1),
            ui: Ui::default(),
            meshes: default(),
            stands: default(),
            looks: default(),
            asks: true,
            textures: default(),
            sheets: default(),
            free: default(),
            last: [0; 3],
            lain: default(),
            stills: 0,
        }
    }
    /// The card first: it needs the screen it draws on.
    pub fn close(mut self) {
        self.out = None;
        self.machine.close();
    }
    fn number(&mut self, kind: usize) -> u16 {
        self.free[kind].pop().unwrap_or_else(|| {
            self.last[kind] += 1;
            self.last[kind]
        })
    }
}

pub(crate) fn open(
    wish: Res<Wish>,
    trial: Res<Trial>,
    canvas: Option<Res<Canvas>>,
    mut screen: NonSendMut<Screen>,
    mut told: ResMut<Told>,
    mut window: Query<&mut Window, With<PrimaryWindow>>,
    mut exit: MessageWriter<AppExit>,
) {
    let canvas = canvas.map(|c| (c.width(), c.height()));
    let asked = window.single().map_or(Vec2::new(320.0, 200.0), |w| w.size());
    let asked = canvas.map_or(asked, |(w, h)| Vec2::new(w as f32, h as f32));
    let fits = canvas.is_some() || asked.x <= 640.0 && asked.y <= 480.0;
    let (width, height) = wish.0.size.unwrap_or(if fits { (asked.x as u16, asked.y as u16) } else { (320, 200) });
    let title = window.single().map_or(String::new(), |w| w.title.clone());
    let wanted = Wanted { title, width, height, card: wish.0.card && canvas.is_none(), blind: trial.blind };
    trial.log("opening the screen");
    let opened = match screen.machine.open(&wanted) {
        Ok(o) => o,
        Err(e) => {
            screen.machine.close();
            eprintln!("No screen: {e}");
            trial.log(&format!("no screen: {e}"));
            exit.write(AppExit::error());
            return;
        }
    };
    let (w, h) = (opened.width as i32, opened.height as i32);
    screen.size = (opened.width, opened.height);
    // A trial run looks the same everywhere.
    screen.aspect = if trial.blind { 4.0 / 3.0 } else { opened.aspect };
    trial.log(&format!("screen {}", opened.name));
    told.screen = opened.name;
    if let Some(size) = canvas {
        screen.canvas = Some(Fit::new(size, screen.size));
        if let Ok(mut window) = window.single_mut() {
            window.resolution.set_physical_resolution(size.0 as u32, size.1 as u32);
            window.resolution.set_scale_factor_override(Some(1.0));
            window.set_physical_cursor_position(Some((asked / 2.0).floor().as_dvec2()));
        }
        return;
    }
    screen.panel = Panel::new(w, h);
    let soft = || Box::new(Turn::new(Soft::coarse(w, h, [wish.0.coarse.0 as i32, wish.0.coarse.1 as i32])));
    screen.out = Some(match opened.card {
        Some(card) => Out::Card(card),
        None if trial.blind && trial.tape.is_some() => Out::Tape(Box::new(Tape::new(soft()))),
        None => Out::Soft(soft()),
    });
    if let Ok(mut window) = window.single_mut() {
        window.resolution.set_physical_resolution(w as u32, h as u32);
        window.resolution.set_scale_factor_override(Some(w as f32 / asked.x.max(1.0)));
    }
}

/// Tells the cameras how large the picture is, so that rays through it can be asked for.
pub(crate) fn shape_cameras(screen: NonSend<Screen>, window: Query<&Window, With<PrimaryWindow>>, mut cameras: Query<(&mut Camera, &mut Projection)>) {
    let Ok(window) = window.single() else { return };
    let size = window.physical_size();
    for (mut camera, mut projection) in &mut cameras {
        let known = camera.computed.target_info.as_ref().is_some_and(|t| t.physical_size == size);
        if known && !projection.is_changed() {
            continue;
        }
        projection.bypass_change_detection().update(size.y as f32 * screen.aspect, size.y as f32);
        camera.computed.target_info = Some(RenderTargetInfo { physical_size: size, scale_factor: window.scale_factor() });
        camera.computed.clip_from_view = projection.get_clip_from_view();
    }
}

fn bytes(c: impl Into<Srgba>) -> [u8; 3] {
    c.into().to_u8_array_no_alpha()
}
/// A light's colour counts only for how bright it is.
fn strength(c: Color) -> f32 {
    let c = c.to_linear();
    0.2126 * c.red + 0.7152 * c.green + 0.0722 * c.blue
}
fn place(t: &GlobalTransform) -> Place {
    let a = t.affine();
    Place { axes: [a.x_axis.into(), a.y_axis.into(), a.z_axis.into()], middle: a.translation.into() }
}

type Cameras<'w, 's> = Query<
    'w,
    's,
    (&'static Camera, &'static Projection, &'static GlobalTransform, Option<&'static DistanceFog>, Option<&'static SkyAbove>, Option<&'static AmbientLight>, Option<&'static Exposure>),
    With<Camera3d>,
>;
type Things<'w, 's> =
    Query<'w, 's, (Entity, &'static Mesh3d, Ref<'static, MeshMaterial3d<StandardMaterial>>, Ref<'static, GlobalTransform>, &'static InheritedVisibility, Has<Sprite3d>)>;
type Pictures<'w, 's> = (
    Res<'w, Sprites>,
    Res<'w, Assets<Sheet>>,
    MessageReader<'w, 's, AssetEvent<Sheet>>,
    Query<'w, 's, (Entity, &'static Sprite3d, &'static GlobalTransform, &'static InheritedVisibility)>,
);

#[allow(clippy::too_many_arguments)]
pub(crate) fn draw(
    mut screen: NonSendMut<Screen>,
    (wish, trial, clear, ambient): (Res<Wish>, Res<Trial>, Res<ClearColor>, Res<GlobalAmbientLight>),
    mut told: ResMut<Told>,
    window: Query<&Window, With<PrimaryWindow>>,
    cameras: Cameras,
    things: Things,
    (sprites, sheets, mut sheeted, sprited): Pictures,
    (suns, lamps): (Query<(&DirectionalLight, &GlobalTransform, &InheritedVisibility)>, Query<(&PointLight, &GlobalTransform, &InheritedVisibility)>),
    (boxes, new_boxes, mut gone_boxes): (Boxes, Query<(), NewBox>, RemovedComponents<ui::Node>),
    (meshes, materials, images): (Res<Assets<Mesh>>, Res<Assets<StandardMaterial>>, Res<Assets<Image>>),
    (mut meshed, mut painted, mut pictured): (MessageReader<AssetEvent<Mesh>>, MessageReader<AssetEvent<StandardMaterial>>, MessageReader<AssetEvent<Image>>),
    exit: MessageWriter<AppExit>,
) {
    let begun = Instant::now();
    let mut clock = Clock { since: begun, part: FIND, parts: default() };
    told.things = 0;
    let screen = &mut *screen;
    let Some(mut out) = screen.out.take() else { return };
    let keeps = matches!(out, Out::Card(_));
    let gl: &mut dyn Gl = match &mut out {
        Out::Soft(s) => &mut **s,
        Out::Card(c) => &mut **c,
        Out::Tape(t) => &mut **t,
    };
    // What has changed is made anew when it is next seen.
    for event in meshed.read() {
        if let AssetEvent::Modified { id } | AssetEvent::Removed { id } = event {
            screen.stands.clear();
            for part in screen.meshes.remove(id).into_iter().flatten() {
                gl.mesh(part.number, None);
                screen.free[0].push(part.number);
            }
        }
    }
    for event in sheeted.read() {
        if let AssetEvent::Modified { id } | AssetEvent::Removed { id } = event
            && let Some(Some((number, _))) = screen.sheets.remove(id)
        {
            gl.sheet(number, None);
            screen.free[2].push(number);
        }
    }
    for event in painted.read() {
        if let AssetEvent::Modified { id } | AssetEvent::Removed { id } = event {
            screen.looks.remove(id);
            screen.asks = true;
        }
    }
    for event in pictured.read() {
        if let AssetEvent::Modified { id } | AssetEvent::Removed { id } | AssetEvent::Added { id } = event {
            let gone: Vec<_> = screen.textures.keys().filter(|k| k.0 == *id).copied().collect();
            for key in gone {
                if let Some(number) = screen.textures.remove(&key).filter(|n| *n > 0) {
                    gl.texture(number, None);
                    screen.free[1].push(number);
                }
                screen.looks.clear();
                screen.asks = true;
            }
        }
    }

    let camera = cameras.iter().filter(|c| c.0.is_active).max_by_key(|c| c.0.order);
    let mut order: Vec<(i64, Entity, Thing)> = Vec::new();
    let mut late = Vec::new();
    if let Some((camera, projection, at, fog, above, own_ambient, exposure)) = camera {
        let level = match (fog, camera.clear_color) {
            (Some(f), _) => bytes(f.color),
            (_, ClearColorConfig::Custom(c)) => bytes(c),
            _ => bytes(clear.0),
        };
        let sky = Sky { level, above: above.map_or(level, |a| bytes(a.0)) };
        let ends = fog.map(|f| f.falloff.ends());
        let (half_y, near, far) = match projection {
            Projection::Perspective(p) => (bevy::math::ops::tan(p.fov / 2.0), p.near, p.far),
            // As good as from very far away; nothing of ours is drawn without perspective.
            other => (0.41421356, 0.2, other.far()),
        };
        let far = ends.map_or(far, |e| e.1.min(far));
        let eye = Eye { place: place(&GlobalTransform::from(at.compute_transform().with_scale(Vec3::ONE))), half: [half_y * screen.aspect, half_y], near: near.max(0.2), far };
        // Bevy's physical units, as its camera would see them on a white wall.
        let film = 1.0 / (bevy::math::ops::exp2(exposure.map_or(Exposure::default().ev100, |e| e.ev100)) * 1.2);
        let (colour, brightness) = own_ambient.map_or((ambient.color, ambient.brightness), |a| (a.color, a.brightness));
        let pi = std::f32::consts::PI;
        let lights = Lights {
            ambient: strength(colour) * brightness * film,
            suns: suns.iter().filter(|s| s.2.get()).map(|(s, at, _)| (at.back().to_array(), strength(s.color) * s.illuminance * film / pi)).collect(),
            lamps: (lamps.iter().filter(|l| l.2.get()))
                .map(|(l, at, _)| Lamp { at: at.translation().into(), strength: strength(l.color) * l.intensity * film / (4.0 * pi * pi), reach: l.range })
                .collect(),
        };
        let fog = fog.zip(ends).map(|(f, (start, end))| Fog { colour: bytes(f.color), start, end });
        clock.now(CLEAR);
        gl.begin(&eye, &lights, &sky, fog.as_ref());
        clock.now(FIND);

        let view = View::new(&eye);
        // Whether pictures take the place of meshes shows with the first sheet that is there.
        let mut pictures = false;
        for (id, sprite, at, visible) in sprited.iter().filter(|_| sprites.0) {
            let key = sprite.sheet.id();
            let known = match screen.sheets.get(&key) {
                Some(known) => *known,
                None => {
                    let Some(sheet) = sheets.get(key) else { continue };
                    let number = screen.number(2);
                    let known = gl.sheet(number, Some(&sheet.0)).then_some((number, fixed(sheet.0.radius, 16) as i64));
                    if known.is_none() {
                        screen.free[2].push(number);
                    }
                    screen.sheets.insert(key, known);
                    known
                }
            };
            let Some((number, radius)) = known else { break };
            pictures = true;
            if !visible.get() {
                continue;
            }
            told.things += 1;
            let at = at.affine();
            let middle = metres(at.translation.into());
            // Its height is what counts for its size. The sum of the parts is never less than the length, and the same if it stands upright.
            let high: i64 = direction(at.y_axis.into()).iter().map(|v| v.unsigned_abs() as i64).sum();
            if !sprite.fixed && view.misses(&(middle, radius * high >> 20)) {
                continue;
            }
            let size = at.y_axis.length();
            let ahead = [-at.z_axis.x, -at.z_axis.z];
            let away = if sprite.fixed { -1 } else { view.away(middle) };
            let sprite = Sprite { sheet: number, at: at.translation.into(), ahead, size, step: sprite.step, colour: bytes(sprite.paint), fog: true, fixed: sprite.fixed };
            order.push((away, id, Thing::Sprite(sprite)));
        }
        let asks = std::mem::take(&mut screen.asks);
        let mut looked = 0;
        for (id, mesh, material, at, visible, sprited) in &things {
            if at.is_changed() {
                screen.stands.remove(&id);
            }
            if !visible.get() || pictures && sprited {
                continue;
            }
            looked += 1;
            if let Some((known, ball)) = screen.stands.get(&id)
                && *known == mesh.id()
                && view.misses(ball)
                && !asks
                && !material.is_changed()
            {
                told.things += 1;
                continue;
            }
            let at = at.affine();
            let stand = Stand::new(&at);
            let mut parts = screen.meshes.get(&mesh.id());
            if parts.is_none() {
                let Some(m) = meshes.get(mesh.id()) else {
                    // Its look has to wait as well.
                    screen.asks = true;
                    continue;
                };
                let mut new = Vec::new();
                for shape in convert::mesh(m).unwrap_or_default() {
                    let number = screen.number(0);
                    let all = || shape.places.iter().map(|p| Vec3::from(*p));
                    let (low, high) = all().fold((Vec3::MAX, Vec3::MIN), |(l, h), p| (l.min(p), h.max(p)));
                    let middle = (low + high) / 2.0;
                    let radius = all().map(|p| p.distance_squared(middle)).fold(0.0, f32::max).sqrt();
                    gl.mesh(number, Some(&shape));
                    new.push(Part { number, whole: (metres(middle.to_array()), fixed(radius, 16).saturating_add(1)) });
                }
                screen.meshes.insert(mesh.id(), new);
                parts = screen.meshes.get(&mesh.id());
            }
            told.things += 1;
            if let Some([part]) = parts.map(|p| &p[..]) {
                screen.stands.insert(id, (mesh.id(), stand.around(part)));
            }
            if parts.is_none_or(|p| p.iter().all(|p| view.misses(&stand.around(p)))) && !asks && !material.is_changed() {
                continue;
            }
            let look = match screen.looks.get(&material.id()) {
                Some(l) => *l,
                None => {
                    let Some(m) = materials.get(material.id()) else {
                        screen.asks = true;
                        continue;
                    };
                    let look = look(m, screen, gl, &images);
                    screen.looks.insert(material.id(), look);
                    look
                }
            };
            let there = Place { axes: [at.x_axis.into(), at.y_axis.into(), at.z_axis.into()], middle: at.translation.into() };
            for part in screen.meshes.get(&mesh.id()).into_iter().flatten() {
                let ball = stand.around(part);
                if view.misses(&ball) {
                    continue;
                }
                // Large things, such as the ground, count from their middle too: whatever stands on them is nearer.
                let away = view.away(ball.0) + if part.whole.1 > 50 << 16 { 1 << 54 } else { 0 };
                if look.clear { &mut late } else { &mut order }.push((away, id, Thing::Mesh(part.number, there, look.paint)));
            }
        }
        // Those that have gone are forgotten now and then.
        if screen.stands.len() > 2 * looked + 64 {
            screen.stands.clear();
        }
    } else {
        // No camera: nothing but the texts.
        let still = Place { axes: [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]], middle: [0.0; 3] };
        let plain = bytes(clear.0);
        gl.begin(&Eye { place: still, half: [1.0; 2], near: 0.2, far: 1.0 }, &Lights::default(), &Sky { level: plain, above: plain }, None);
    }
    order.sort_by(|a, b| a.0.cmp(&b.0).then(a.1.cmp(&b.1)));
    late.sort_by(|a, b| b.0.cmp(&a.0).then(a.1.cmp(&b.1)));
    let mut lain = HashMap::new();
    for (_, id, thing) in order.into_iter().chain(late) {
        clock.now(match &thing {
            Thing::Sprite(_) => SPRITES,
            Thing::Mesh(.., paint) if paint.texture > 0 => TEXTURED,
            Thing::Mesh(..) => PLAIN,
        });
        let (mesh, place, paint) = match thing {
            Thing::Mesh(mesh, place, paint) => (mesh, place, paint),
            Thing::Sprite(sprite) => {
                gl.sprite(&sprite);
                continue;
            }
        };
        let mut still = 0;
        if keeps {
            let now = Lain { mesh, place, paint };
            still = match screen.lain.get(&(id, mesh)) {
                Some((was, number)) if *was == now && *number > 0 => *number,
                Some((was, _)) if *was == now => {
                    screen.stills += 1;
                    screen.stills
                }
                _ => 0,
            };
            lain.insert((id, mesh), (now, still));
        }
        gl.draw(mesh, &place, &paint, still);
    }
    screen.lain = lain;
    clock.now(TEXTS);
    let dot = window.single().map_or(1.0, |w| w.scale_factor());
    if gone_boxes.read().count() > 0 || !new_boxes.is_empty() || !screen.ui.fits(dot) {
        screen.ui.paint(&mut screen.panel, &boxes, dot);
    }
    ui::lay(gl, &mut screen.panel);
    clock.now(TEXTS);

    told.frames += 1;
    let last = trial.frames.is_some_and(|n| told.frames >= n);
    if last {
        told.counts = vec![("things", told.things)];
        told.counts.extend(gl.told());
        let pixels = gl.read();
        last_picture(&mut told, &trial, screen.size.0, pixels.as_deref(), exit);
    }
    gl.end();
    if let (true, Out::Tape(t), Some(file)) = (last, &out, &trial.tape)
        && let Err(e) = std::fs::write(file, t.bytes())
    {
        eprintln!("{file}: {e}");
    }
    if told.begun.is_none() {
        trial.log("first picture drawn");
    }
    let drawn = Instant::now();
    if let Out::Soft(s) = &out {
        let new = s.fill.palettes != screen.palette;
        screen.palette = s.fill.palettes;
        screen.machine.show(&Picture { pixels: s.fill.shown(), palette: s.fill.colours(), new_palette: new, wait: wish.0.wait });
    }
    screen.out = Some(out);
    if wrap_up(&mut told, &trial, drawn - begun, drawn.elapsed()) {
        for (all, part) in told.parts.iter_mut().zip(clock.parts) {
            *all += part;
        }
    }
}

/// Of a trial run: keeps the picture, as 5-6-5, and ends the program.
pub(crate) fn last_picture(told: &mut Told, trial: &Trial, width: u16, pixels: Option<&[u16]>, mut exit: MessageWriter<AppExit>) {
    told.checksum = pixels.map(checksum);
    if let (Some(file), Some(pixels)) = (&trial.picture, pixels)
        && let Err(e) = std::fs::write(file, bmp(width as usize, pixels))
    {
        eprintln!("{file}: {e}");
    }
    exit.write(AppExit::Success);
}

/// The first picture carries all the loading, so time begins after it: `false` for that one.
pub(crate) fn wrap_up(told: &mut Told, trial: &Trial, draw: Duration, show: Duration) -> bool {
    let counts = told.begun.is_some();
    if counts {
        told.draw += draw;
        told.show += show;
    } else {
        trial.log("first picture shown");
        told.begun = Some(Instant::now());
    }
    counts
}

fn look(m: &StandardMaterial, screen: &mut Screen, gl: &mut dyn Gl, images: &Assets<Image>) -> Look {
    let see_through = !matches!(m.alpha_mode, AlphaMode::Opaque | AlphaMode::Mask(_));
    let holes = match m.alpha_mode {
        AlphaMode::Opaque => None,
        AlphaMode::Mask(least) => Some(least),
        _ => Some(0.5),
    };
    let mut texture = 0;
    if let Some(image) = &m.base_color_texture {
        let key = (image.id(), holes.map(|h| (h * 255.0) as u8));
        texture = match screen.textures.get(&key) {
            Some(&number) => number,
            None => {
                let number = match images.get(image.id()).and_then(|i| convert::texture(i, holes)) {
                    Some(t) => {
                        let number = screen.number(1);
                        gl.texture(number, Some(&t));
                        number
                    }
                    // Not loaded yet: it is asked for again when it comes.
                    None => 0,
                };
                screen.textures.insert(key, number);
                number
            }
        };
    }
    let own = m.base_color.to_linear();
    let shines = m.emissive.red.max(m.emissive.green).max(m.emissive.blue) > 0.0;
    let shine = LinearRgba::rgb(own.red.max(m.emissive.red).min(1.0), own.green.max(m.emissive.green).min(1.0), own.blue.max(m.emissive.blue).min(1.0));
    let cover = if see_through { (m.base_color.alpha() * 255.0 + 0.5) as u8 } else { 255 };
    let paint = Paint {
        colour: if shines { bytes(shine) } else { bytes(m.base_color) },
        texture,
        bright: m.unlit || shines,
        both_sides: m.double_sided || m.cull_mode.is_none(),
        cover,
        fog: m.fog_enabled,
    };
    Look { paint, clear: cover < 255 }
}

/// 24 bits a pixel, the bottom row first.
fn bmp(width: usize, pixels: &[u16]) -> Vec<u8> {
    let (row, height) = ((width * 3).next_multiple_of(4), pixels.len() / width);
    let words = [(54 + row * height) as u32, 0, 54, 40, width as u32, height as u32, 1 | 24 << 16, 0, (row * height) as u32, 2835, 2835, 0, 0];
    let mut file = b"BM".to_vec();
    file.extend(words.iter().flat_map(|w| w.to_le_bytes()));
    for line in pixels.chunks_exact(width).rev() {
        let start = file.len();
        file.extend(line.iter().flat_map(|&p| [p << 3 | p >> 2 & 7, p >> 3 & 0xFC | p >> 9 & 3, p >> 8 & 0xF8 | p >> 13].map(|c| c as u8)));
        file.resize(start + row, 0);
    }
    file
}

/// FNV-1a over the picture's 5-6-5, the upper byte of each pixel first.
fn checksum(picture: &[u16]) -> u32 {
    picture.iter().flat_map(|p| [p >> 8, p & 255]).fold(0x811C_9DC5, |h, b| (h ^ b as u32).wrapping_mul(0x0100_0193))
}
