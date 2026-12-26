//! For games that draw their whole picture themselves, dot by dot: a buffer of colour numbers with a palette, shown as it is.
use crate::{
    picture::{Screen, last_picture, wrap_up},
    run::{Told, Trial},
};
use bevy::prelude::*;
use retro_platform::Picture;
use std::time::Instant;

/// The game's own picture. Inserted together with the plugins, before the app runs, it takes the place of everything that this kit draws:
/// cameras, meshes, sprites and texts are not looked at, and no 3D card is used. What is in it is shown at the end of each update.
///
/// ```no_run
/// use bevy_retro::{Canvas, prelude::*};
///
/// fn main() {
///     App::new().add_plugins(DefaultPlugins).insert_resource(Canvas::new(320, 200)).add_systems(Update, draw).run();
/// }
///
/// fn draw(mut canvas: ResMut<Canvas>, time: Res<Time>) {
///     canvas.palette[1] = [255, 128, 0];
///     let x = time.elapsed().as_millis() as usize / 20 % 320;
///     canvas.pixels_mut().fill(0);
///     canvas.pixels_mut()[100 * 320 + x] = 1;
/// }
/// ```
///
/// The screen is asked for in this size. On a larger one the picture stands in the middle, as many whole times larger as fits, in a frame of
/// its darkest colour; of a smaller one it shows the middle. The window has the size of the canvas and a scale of 1, so that
/// `Window::cursor_position` and `CursorMoved` tell the mouse in dots of the canvas on every machine. It begins in the middle.
#[derive(Resource, Clone, Debug)]
pub struct Canvas {
    size: (u16, u16),
    pixels: Vec<u8>,
    /// Red, green and blue from 0 to 255. It may be another one in each picture.
    pub palette: [[u8; 3]; 256],
}

impl Canvas {
    /// All dots have colour 0, and all colours are black. 320x200 is what every machine has.
    pub fn new(width: u16, height: u16) -> Canvas {
        let size = (width.max(1), height.max(1));
        Canvas { size, pixels: vec![0; size.0 as usize * size.1 as usize], palette: [[0; 3]; 256] }
    }
    pub fn width(&self) -> u16 {
        self.size.0
    }
    pub fn height(&self) -> u16 {
        self.size.1
    }
    /// `width * height` numbers of colours, the top row first.
    pub fn pixels(&self) -> &[u8] {
        &self.pixels
    }
    pub fn pixels_mut(&mut self) -> &mut [u8] {
        &mut self.pixels
    }
}

/// Where a canvas lies on the screen.
#[derive(Clone, Copy, PartialEq, Debug)]
pub(crate) struct Fit {
    /// Dots of the screen to one of the canvas.
    pub times: i32,
    /// Its upper left corner; above or left of the screen's if the screen is smaller.
    pub at: IVec2,
}
impl Fit {
    pub const SAME: Fit = Fit { times: 1, at: IVec2::ZERO };

    pub fn new(canvas: (u16, u16), screen: (u16, u16)) -> Fit {
        let of = |(w, h): (u16, u16)| IVec2::new(w as i32, h as i32);
        let (canvas, screen) = (of(canvas), of(screen));
        let times = (screen / canvas).min_element().max(1);
        Fit { times, at: (screen - canvas * times) / 2 }
    }
    /// A dot of the screen as one of the canvas, which may lie outside of it.
    pub fn back(&self, dot: IVec2) -> IVec2 {
        (dot - self.at).div_euclid(IVec2::splat(self.times))
    }
}

/// The canvas on a screen of another size.
fn lay(canvas: &Canvas, fit: Fit, screen: (u16, u16), to: &mut Vec<u8>) {
    let light = |c: &[u8; 3]| c[0] as u32 * 3 + c[1] as u32 * 6 + c[2] as u32;
    let darkest = (0..256).min_by_key(|&i| light(&canvas.palette[i])).unwrap_or(0) as u8;
    let (width, height) = (screen.0 as usize, screen.1 as usize);
    to.clear();
    to.resize(width * height, darkest);
    let (wide, high) = (canvas.size.0 as i32, canvas.size.1 as i32);
    // The columns that both have.
    let (left, right) = (fit.at.x.max(0), (fit.at.x + wide * fit.times).min(width as i32));
    for (y, row) in to.chunks_exact_mut(width).enumerate() {
        let from = fit.back(IVec2::new(left, y as i32));
        if !(0..high).contains(&from.y) {
            continue;
        }
        let line = &canvas.pixels[(from.y * wide) as usize..][..wide as usize];
        let row = &mut row[left as usize..right as usize];
        if fit.times == 1 {
            row.copy_from_slice(&line[from.x as usize..][..row.len()]);
        } else {
            for (dots, &colour) in row.chunks_mut(fit.times as usize).zip(line) {
                dots.fill(colour);
            }
        }
    }
}

#[derive(Default)]
pub(crate) struct Shown {
    laid: Vec<u8>,
    palette: Option<Box<[[u8; 3]; 256]>>,
    warned: bool,
}

pub(crate) fn show(
    canvas: Option<Res<Canvas>>,
    mut screen: NonSendMut<Screen>,
    (wish, trial): (Res<crate::picture::Wish>, Res<Trial>),
    mut told: ResMut<Told>,
    mut shown: Local<Shown>,
    exit: MessageWriter<AppExit>,
) {
    let Some(canvas) = canvas else { return };
    let Some(fit) = screen.canvas else {
        if !std::mem::replace(&mut shown.warned, true) {
            eprintln!("A Canvas has to be inserted before the app runs: this one is not shown.");
        }
        return;
    };
    let begun = Instant::now();
    let Shown { laid, palette, .. } = &mut *shown;
    let pixels = if screen.size == canvas.size {
        &canvas.pixels
    } else {
        lay(&canvas, fit, screen.size, laid);
        &*laid
    };
    let new_palette = palette.as_deref() != Some(&canvas.palette);
    if new_palette {
        *palette = Some(Box::new(canvas.palette));
    }
    told.frames += 1;
    if trial.frames.is_some_and(|n| told.frames >= n) {
        let colours = canvas.palette.map(|[r, g, b]| (r as u16 >> 3) << 11 | (g as u16 >> 2) << 5 | b as u16 >> 3);
        let picture: Vec<u16> = pixels.iter().map(|&p| colours[p as usize]).collect();
        last_picture(&mut told, &trial, screen.size.0, Some(&picture), exit);
    }
    let drawn = Instant::now();
    if told.begun.is_none() {
        trial.log("first picture drawn");
    }
    screen.machine.show(&Picture { pixels, palette: &canvas.palette, new_palette, wait: wish.0.wait });
    wrap_up(&mut told, &trial, drawn - begun, drawn.elapsed());
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{RetroPlugin, keys, picture};
    use bevy::window::{CursorOptions, PrimaryWindow};
    use retro_platform::{Event, Machine, Opened, Wanted};
    use std::{cell::RefCell, rc::Rc};

    /// What the machine was told, and what it will tell.
    #[derive(Default)]
    struct Seen {
        size: (u16, u16),
        wanted: Option<Wanted>,
        pictures: Vec<(Vec<u8>, [u8; 3], bool)>,
        events: Vec<Event>,
        wheel: i32,
        pointer: Option<(i32, i32)>,
        pointer_shown: Option<bool>,
    }
    struct Fake(Rc<RefCell<Seen>>);
    impl Machine for Fake {
        fn open(&mut self, wanted: &Wanted) -> Result<Opened, String> {
            let mut seen = self.0.borrow_mut();
            seen.wanted = Some(wanted.clone());
            let (width, height) = seen.size;
            Ok(Opened { width, height, card: None, aspect: 4.0 / 3.0, name: "fake".into() })
        }
        fn events(&mut self, out: &mut Vec<Event>) {
            out.append(&mut self.0.borrow_mut().events);
        }
        fn wheel(&mut self) -> i32 {
            std::mem::take(&mut self.0.borrow_mut().wheel)
        }
        fn show(&mut self, p: &Picture) {
            self.0.borrow_mut().pictures.push((p.pixels.to_vec(), p.palette[1], p.new_palette));
        }
        fn pointer(&self) -> Option<(i32, i32)> {
            self.0.borrow().pointer
        }
        fn show_pointer(&mut self, shown: bool) {
            self.0.borrow_mut().pointer_shown = Some(shown);
        }
    }

    fn app(canvas: (u16, u16), size: (u16, u16)) -> (App, Rc<RefCell<Seen>>) {
        let seen = Rc::new(RefCell::new(Seen { size, ..default() }));
        let mut app = App::new();
        // What the plugin adds, without the machine and the command line.
        app.add_plugins((MinimalPlugins, bevy::input::InputPlugin, bevy::window::WindowPlugin::default()))
            .insert_resource(picture::Wish(RetroPlugin::default()))
            .init_resource::<Trial>()
            .init_resource::<Told>()
            .insert_non_send(Screen::new(Box::new(Fake(seen.clone()))))
            .insert_resource(Canvas::new(canvas.0, canvas.1))
            .add_systems(PreStartup, picture::open)
            .add_systems(PreUpdate, keys::read.before(bevy::input::InputSystems))
            .add_systems(Last, show);
        (app, seen)
    }
    fn cursor(app: &mut App) -> Option<Vec2> {
        app.world_mut().query_filtered::<&Window, With<PrimaryWindow>>().single(app.world()).unwrap().cursor_position()
    }

    #[test]
    fn a_picture_goes_through_untouched() {
        let (mut app, seen) = app((320, 200), (320, 200));
        app.world_mut().resource_mut::<Canvas>().pixels_mut()[319] = 7;
        app.update();
        let wanted = seen.borrow().wanted.clone().unwrap();
        assert_eq!((wanted.width, wanted.height, wanted.card), (320, 200, false));
        app.update();
        app.world_mut().resource_mut::<Canvas>().palette[1] = [1, 2, 3];
        app.update();
        let seen = seen.borrow();
        assert_eq!(seen.pictures[0].0, app.world().resource::<Canvas>().pixels());
        assert_eq!(seen.pictures.iter().map(|p| (p.1, p.2)).collect::<Vec<_>>(), [([0; 3], true), ([0; 3], false), ([1, 2, 3], true)]);
    }

    #[test]
    fn the_mouse_is_told_in_dots_of_the_canvas() {
        let (mut app, seen) = app((320, 200), (320, 200));
        app.update();
        assert_eq!(cursor(&mut app), Some(Vec2::new(160.0, 100.0)));
        seen.borrow_mut().events = vec![Event::Move { x: -20, y: 5 }];
        app.update();
        assert_eq!(cursor(&mut app), Some(Vec2::new(140.0, 105.0)));
        // Never outside, however far the mouse goes.
        seen.borrow_mut().events = vec![Event::Move { x: 900, y: 900 }];
        app.update();
        assert_eq!(cursor(&mut app), Some(Vec2::new(319.0, 199.0)));
        let moved: Vec<_> = app.world_mut().resource_mut::<Messages<CursorMoved>>().drain().map(|m| m.position).collect();
        assert_eq!(moved.last(), Some(&Vec2::new(319.0, 199.0)));
    }

    #[test]
    fn the_wheel_turns_bevys_own() {
        let (mut app, seen) = app((320, 200), (320, 200));
        app.update();
        seen.borrow_mut().wheel = -2;
        app.update();
        let turned = |app: &App| app.world().resource::<bevy::input::mouse::AccumulatedMouseScroll>().delta;
        assert_eq!(turned(&app), Vec2::new(0.0, -2.0));
        app.update();
        assert_eq!(turned(&app), Vec2::ZERO);
    }

    /// Where the system has a pointer of its own, as in a window, ours is under it; here the canvas is shown twice as large.
    #[test]
    fn the_mouse_is_where_the_systems_pointer_is() {
        let (mut app, seen) = app((320, 200), (660, 420));
        app.update();
        assert_eq!(cursor(&mut app), Some(Vec2::new(160.0, 100.0)));
        (seen.borrow_mut().events, seen.borrow_mut().pointer) = (vec![Event::Move { x: 1, y: 0 }], Some((10 + 2 * 31 + 1, 10 + 2 * 44)));
        app.update();
        assert_eq!(cursor(&mut app), Some(Vec2::new(31.0, 44.0)));
        let id = app.world_mut().query_filtered::<Entity, With<PrimaryWindow>>().single(app.world()).unwrap();
        app.world_mut().entity_mut(id).insert(CursorOptions { visible: false, ..default() });
        app.update();
        assert_eq!(seen.borrow().pointer_shown, Some(false));
    }

    #[test]
    fn a_canvas_fits_on_every_screen() {
        assert_eq!(Fit::new((320, 200), (320, 200)), Fit::SAME);
        assert_eq!(Fit::new((320, 200), (640, 480)), Fit { times: 2, at: IVec2::new(0, 40) });
        let mut canvas = Canvas::new(3, 2);
        canvas.pixels_mut().copy_from_slice(&[1, 2, 3, 4, 5, 6]);
        canvas.palette = [[9; 3]; 256];
        canvas.palette[8] = [0; 3];
        let laid = |screen| {
            let mut to = vec![];
            lay(&canvas, Fit::new((3, 2), screen), screen, &mut to);
            to
        };
        assert_eq!(laid((7, 5)), [[1, 1, 2, 2, 3, 3, 8], [1, 1, 2, 2, 3, 3, 8], [4, 4, 5, 5, 6, 6, 8], [4, 4, 5, 5, 6, 6, 8], [8; 7]].concat());
        assert_eq!(laid((5, 2)), [8, 1, 2, 3, 8, 8, 4, 5, 6, 8]);
        // Smaller: the middle, or as near to it as whole dots go.
        assert_eq!(laid((1, 2)), [2, 5]);
        assert_eq!(laid((3, 1)), [1, 2, 3]);
    }
}
