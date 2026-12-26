//! The plugin group, the command line and the loop.
use crate::{canvas, keys, machine, picture, sound};
use bevy::{
    app::{PluginGroupBuilder, PluginsState},
    asset::AssetPlugin,
    camera::{CameraPlugin, visibility::VisibilitySystems},
    input::InputSystems,
    light::LightPlugin,
    mesh::Mesh3d,
    prelude::*,
    time::TimeUpdateStrategy,
    transform::TransformSystems,
};
use std::io::Write as _;
use std::time::{Duration, Instant};

/// Bevy's own `DefaultPlugins` with everything that needs a GPU replaced by [`RetroPlugin`].
#[derive(Default)]
pub struct DefaultPlugins;
impl PluginGroup for DefaultPlugins {
    fn build(self) -> PluginGroupBuilder {
        let assets = machine::machine().assets();
        PluginGroup::build(bevy::DefaultPlugins)
            .disable::<LightPlugin>()
            .disable::<CameraPlugin>()
            .set(AssetPlugin { file_path: assets.to_string_lossy().into_owned(), ..default() })
            .add(RetroPlugin::default())
    }
}

/// Screen, input, sound and drawing. Every program with it knows these words on its command line:
///
/// | | |
/// |---|---|
/// | `--size 640x480` | another size of screen |
/// | `--soft` | no 3D card, even if there is one |
/// | `--coarse 2x1` | for a weak machine without a card: pixels of 2 dots across and 1 down, or `2x2`; texts stay fine |
/// | `--bench 200` | end after so many pictures, in steps of 1/20 second, and say how long they took |
/// | `--frames 30 --check` | the same without screen, keyboard and sound, and say the checksum of the last one |
/// | `--picture FILE.BMP` | with one of the last two: keep the last picture |
/// | `--tape FILE` | with `--check`: keep everything that was drawn, for `retro_draw::tape` |
/// | `--log FILE.TXT` | add a line to this file at each step: started, screen, first picture drawn and shown, results, ended |
#[derive(Clone, Debug)]
pub struct RetroPlugin {
    /// Dots of the screen. `None`: those of the window if it is no larger than 640x480, or else 320x200.
    pub size: Option<(u16, u16)>,
    /// Use a 3D card if there is one.
    pub card: bool,
    /// Dots of the screen to a pixel, across and down, 1 or 2, where there is no 3D card. Texts keep the screen's dots.
    pub coarse: (u8, u8),
    /// Wait for the monitor before a picture is shown.
    pub wait: bool,
}
impl Default for RetroPlugin {
    fn default() -> Self {
        RetroPlugin { size: None, card: true, coarse: (1, 1), wait: false }
    }
}

/// Whether this is a trial run. A game can then play by itself.
#[derive(Resource, Clone, Debug, Default)]
pub struct Trial {
    /// Ends after so many pictures.
    pub frames: Option<u32>,
    /// Without screen, keyboard and sound.
    pub blind: bool,
    /// Where the last one is written to.
    pub picture: Option<String>,
    /// Where all that was drawn is written to.
    pub tape: Option<String>,
    /// The file for [`Trial::log`], and when the program began.
    log: Option<(String, Instant)>,
}

impl Trial {
    /// Adds a line to the file of `--log`, if there is one, with the milliseconds since the start. The file is closed each time:
    /// if the machine hangs after that, the line is on its disk.
    pub fn log(&self, line: &str) {
        let Some((file, begun)) = &self.log else { return };
        let written = std::fs::OpenOptions::new().create(true).append(true).open(file);
        if let Err(e) = written.and_then(|mut f| writeln!(f, "{} ms {line}", begun.elapsed().as_millis())) {
            eprintln!("{file}: {e}");
        }
    }
}

/// What drawing consists of: the sky and the lights, finding what the camera may see, meshes with and without a texture, sprites, and
/// the texts and boxes on top.
pub const PARTS: [&str; 6] = ["clear", "find", "textured", "plain", "sprites", "texts"];

/// How long things took, and how many pictures there were.
#[derive(Resource, Clone, Debug, Default)]
pub struct Told {
    pub frames: u32,
    /// Of the last picture asked for.
    pub checksum: Option<u32>,
    pub draw: Duration,
    /// `draw` taken apart, in the order of [`PARTS`].
    pub parts: [Duration; PARTS.len()],
    pub show: Duration,
    pub counts: Vec<(&'static str, u32)>,
    /// Meshes in the world that are not hidden; in the last picture.
    pub things: u32,
    pub(crate) begun: Option<Instant>,
    pub(crate) screen: String,
}

/// Two numbers with an x between them.
fn pair<T: std::str::FromStr>(word: Option<String>) -> Option<(T, T)> {
    let word = word?.to_ascii_lowercase();
    let (a, b) = word.split_once('x')?;
    Some((a.parse().ok()?, b.parse().ok()?))
}

impl Plugin for RetroPlugin {
    fn build(&self, app: &mut App) {
        let (mut plugin, mut trial) = (self.clone(), Trial::default());
        let mut words = std::env::args().skip(1);
        while let Some(word) = words.next() {
            match word.to_ascii_lowercase().as_str() {
                "--size" => {
                    if let Some(size) = pair(words.next()) {
                        plugin.size = Some(size);
                    }
                }
                "--coarse" => plugin.coarse = pair(words.next()).unwrap_or((2, 1)),
                "--soft" => plugin.card = false,
                "--bench" | "--frames" => trial.frames = words.next().and_then(|n| n.parse().ok()),
                "--check" => trial.blind = true,
                "--picture" => trial.picture = words.next(),
                "--tape" => trial.tape = words.next(),
                "--log" => trial.log = words.next().map(|file| (file, Instant::now())),
                // For the game.
                _ => {}
            }
        }
        if trial.frames.is_some() {
            app.insert_resource(TimeUpdateStrategy::ManualDuration(Duration::from_millis(50)));
        }
        trial.log("started");
        app.insert_resource(trial)
            .insert_resource(picture::Wish(plugin))
            .init_resource::<Told>()
            .init_resource::<ClearColor>()
            .init_resource::<GlobalAmbientLight>()
            .init_resource::<sound::Sound>()
            .init_resource::<crate::sprite::Sprites>()
            .init_asset::<crate::pbr::StandardMaterial>()
            .init_asset::<crate::sprite::Sheet>()
            .register_required_components::<Mesh3d, Visibility>()
            .insert_non_send(picture::Screen::new(machine::machine()))
            .add_systems(PreStartup, picture::open)
            .add_systems(PreUpdate, keys::read.before(InputSystems))
            .add_systems(PostUpdate, propagate_visibility.in_set(VisibilitySystems::VisibilityPropagate).after(TransformSystems::Propagate))
            .add_systems(PostUpdate, picture::shape_cameras)
            .add_systems(Last, (sound::advance, picture::draw, canvas::show).chain())
            .set_runner(run);
    }
}

/// What is hidden hides its children. Bevy's own comes with a search for what each camera sees, which the renderer does itself.
fn propagate_visibility(
    changed: Query<Entity, (With<InheritedVisibility>, Or<(Changed<Visibility>, Changed<ChildOf>)>)>,
    mut orphans: RemovedComponents<ChildOf>,
    mut all: Query<(&Visibility, &mut InheritedVisibility)>,
    parents: Query<&ChildOf>,
    children: Query<&Children>,
    mut left: Local<Vec<Entity>>,
) {
    left.extend(changed.iter().chain(orphans.read()));
    while let Some(id) = left.pop() {
        let above = parents.get(id).ok().and_then(|p| all.get(p.parent()).ok()).is_none_or(|p| p.1.get());
        let Ok((own, mut seen)) = all.get_mut(id) else { continue };
        let now = match own {
            Visibility::Visible => InheritedVisibility::VISIBLE,
            Visibility::Hidden => InheritedVisibility::HIDDEN,
            Visibility::Inherited if above => InheritedVisibility::VISIBLE,
            Visibility::Inherited => InheritedVisibility::HIDDEN,
        };
        if seen.set_if_neq(now) {
            left.extend(children.get(id).into_iter().flatten());
        }
    }
}

fn run(mut app: App) -> AppExit {
    while app.plugins_state() == PluginsState::Adding {
        bevy::tasks::tick_global_task_pools_on_main_thread();
    }
    app.finish();
    app.cleanup();
    let exit = loop {
        app.update();
        if let Some(exit) = app.should_exit() {
            break exit;
        }
    };
    // Now, and not when it is told: writing the log takes time too.
    let ran = app.world().resource::<Told>().begun.map(|begun| begun.elapsed());
    if let Some(screen) = app.world_mut().remove_non_send::<picture::Screen>() {
        screen.close();
    }
    let (told, trial) = (app.world().resource::<Told>(), app.world().resource::<Trial>());
    if trial.frames.is_some() {
        let say = |line: String| {
            println!("{line}");
            trial.log(&line);
        };
        say(format!("screen={}", told.screen));
        say(format!("pictures={}", told.frames));
        for (name, count) in &told.counts {
            say(format!("last_{name}={count}"));
        }
        if let (false, Some(ran)) = (trial.blind, ran) {
            // The first picture is not counted: it carries all the loading.
            let all = ran.as_secs_f32().max(0.001);
            let each = |d: Duration| d.as_secs_f32() * 1000.0 / told.frames.saturating_sub(1).max(1) as f32;
            say(format!("fps={:.2}", told.frames.saturating_sub(1) as f32 / all));
            say(format!("ms_draw={:.1}", each(told.draw)));
            for (name, part) in PARTS.iter().zip(told.parts) {
                say(format!("ms_draw_{name}={:.1}", each(part)));
            }
            say(format!("ms_show={:.1}", each(told.show)));
        }
        if let Some(sum) = told.checksum {
            say(format!("last_picture={sum:08x}"));
        }
    }
    trial.log("ended");
    exit
}
