//! The room with everything in it. For each of the two pages there is a list of what lies on it. The next picture begins with taking
//! away what is not there any more or has changed, and draws again only that and what it touches.

use crate::{
    Grounds, MACHINE, MORE, Screen, blit,
    copper::Colours,
    ready::{Ready, SHADOW, Shape, level, small},
};
use ami_contract::{
    BLACK, POINTER, ROOM_HIGH, SHARED, WIDE, WORDS,
    figure::{Figure, View},
    letters::Face,
    room::{ANY, Cut, Layer, Room},
    scene::{ACTORS, ActorNow, Facing, Scene},
    story::{STAND, Story, WALK, Words},
};
use ami_machine::{memory::Pool, time};
use core::mem::MaybeUninit;

/// What a picture needs.
pub struct Now<'a> {
    pub scene: &'a Scene,
    pub room: Room<'a>,
    /// The pictures of `scene.actors`, in the same order; who has none is not drawn.
    pub figures: [Option<Figure<'a>>; ACTORS],
    /// For the colours of the voices and what they say.
    pub story: Story<'a>,
    pub words: Words<'a>,
    /// The first dot of the room that is seen.
    pub camera: i16,
    /// Words at places of the room, around these dots: the names of things while they are asked for, or a title.
    pub names: &'a [Name<'a>],
}

#[derive(Clone, Copy)]
pub struct Name<'a> {
    pub face: Face,
    pub text: &'a [u8],
    pub x: i16,
    pub y: i16,
}

/// Follows the hero through a wide room as the camera of the PC does.
#[derive(Clone, Copy, Default)]
pub struct Camera(i32);

impl Camera {
    /// At once, for a new room.
    pub fn at(x: i16, width: usize) -> Camera {
        Camera(Camera::wanted(x, width) << 8)
    }
    fn wanted(x: i16, width: usize) -> i32 {
        (x as i32 - WIDE as i32 / 2).clamp(0, (width - WIDE) as i32)
    }
    /// `x`: the hero, or where the story looks: then it goes `slow`. Gives [`Now::camera`].
    pub fn follow(&mut self, x: i16, width: usize, ticks: u32, slow: bool) -> i16 {
        let wanted = Camera::wanted(x, width) << 8;
        for _ in 0..ticks {
            self.0 += (wanted - self.0) * if slow { 11 } else { 22 } >> 8;
        }
        ((self.0 + 128) >> 8) as i16
    }
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum What {
    Picture,
    Shadow,
    /// In the colour of a voice or of the names.
    Words(Face, u8),
}

/// One thing on a page. All that can change is in here, so two that are equal look the same.
#[derive(Clone, Copy, PartialEq, Eq)]
struct Piece {
    x: i16,
    y: i16,
    from: *const u8,
    finer: [*const u8; MORE],
    /// Of the bytes it is made from: words and rows, or their number.
    long: (u16, u16),
    what: What,
    shape: Shape,
    area: Area,
}

/// Its place on the page, across in words of 16 dots.
#[derive(Clone, Copy, PartialEq, Eq)]
struct Area {
    left: i16,
    top: i16,
    right: i16,
    low: i16,
}

impl Area {
    fn new(x: i16, y: i16, (words, rows): (usize, usize)) -> Area {
        Area { left: x >> 4, top: y, right: (x + 15 >> 4) + words as i16, low: y + rows as i16 }
    }
    #[inline]
    fn meets(&self, o: &Area) -> bool {
        self.left < o.right && o.left < self.right && self.top < o.low && o.top < self.low
    }
}

const NO_FINER: [*const u8; MORE] = [core::ptr::null(); MORE];
const MOST: usize = 40;

/// A list without a beginning state: only what was pushed is read.
struct List<T> {
    list: [MaybeUninit<T>; MOST],
    used: usize,
}

impl<T: Copy + PartialEq> List<T> {
    const fn new() -> List<T> {
        List { list: [const { MaybeUninit::uninit() }; MOST], used: 0 }
    }
    /// What is too much is not shown.
    fn push(&mut self, t: T) {
        if self.used < MOST {
            self.list[self.used].write(t);
            self.used += 1;
        }
    }
    fn all(&self) -> &[T] {
        // SAFETY: the first `used` ones were written.
        unsafe { core::slice::from_raw_parts(self.list.as_ptr().cast(), self.used) }
    }
    /// Most often it is where it was the last time.
    fn has(&self, t: &T, near: usize) -> bool {
        self.all().get(near) == Some(t) || self.all().contains(t)
    }
}

/// The pages of one room and what lies on them.
pub struct Stage {
    /// The ground belongs into `grounds.clean`.
    pub grounds: Grounds,
    pub ready: Ready,
    lists: &'static mut Lists,
    /// Pages that must be drawn as a whole.
    whole: [bool; 2],
    /// Who has the two colours for voices, and who spoke last.
    voices: [u8; 2],
    spoke: usize,
    /// For measuring: pieces drawn in the last picture, and lines of the beam that it took without waiting.
    pub drawn: usize,
    pub lines: u32,
}

struct Lists {
    /// What lies on each page, and what will lie on the next one.
    lies: [List<Piece>; 2],
    now: List<Piece>,
    /// The small pictures of the room from the back to the front.
    layers: List<Layer>,
}

impl Stage {
    /// Chip memory that it takes for a room so wide.
    pub const fn bytes(width: usize) -> usize {
        size_of::<Lists>() + Grounds::bytes(width) + Ready::BYTES + 64
    }
    /// For a room so wide. All its memory lies behind one mark of the pool.
    pub fn new(chip: &mut Pool, width: usize) -> Option<Stage> {
        let lists = chip.place::<Lists>()?.as_mut_ptr();
        // SAFETY: an empty list has nothing that must be written but its length.
        let lists = unsafe {
            for list in [&raw mut (*lists).lies[0], &raw mut (*lists).lies[1], &raw mut (*lists).now] {
                (*list).used = 0;
            }
            (*lists).layers.used = 0;
            &mut *lists
        };
        Some(Stage {
            grounds: Grounds::new(chip, width)?,
            ready: Ready::new(chip)?,
            lists,
            whole: [true; 2],
            voices: [ANY; 2],
            spoke: 0,
            drawn: 0,
            lines: 0,
        })
    }
    /// The clean ground is another one now: the next two pictures are drawn as a whole.
    pub fn renew(&mut self) {
        self.whole = [true; 2];
    }

    /// Draws the next picture and shows it from the next vertical blank on. If the last one was not shown yet, waits for that
    /// first. The blitter is owned only in here.
    pub fn draw(&mut self, screen: &mut Screen, now: &Now) {
        let from = time::lines();
        self.look(screen, now);
        let looked = time::lines() - from;
        let page = screen.page();
        let from = time::lines();
        let (_, palette) = now.room.ground(|object, state| stands(now.scene, object, state));
        let palette = now.room.palette(palette, MACHINE);
        let voice = |who: u8| if who == ANY { 0 } else { now.story.actor(who).colour };
        screen.colours(Colours::new(palette, now.scene.fade, self.voices.map(voice)));

        blit::own();
        let (to, clean) = (&self.grounds.pages[page], &self.grounds.clean);
        let Lists { lies, now: new, .. } = &mut *self.lists;
        let lies = &mut lies[page];
        let mut touched = List::<Area>::new();
        if core::mem::take(&mut self.whole[page]) {
            blit::copy(clean, to, 0, 0, to.width / 16, ROOM_HIGH);
            lies.used = 0;
        }
        for (i, old) in lies.all().iter().enumerate() {
            if !new.has(old, i) {
                let a = old.area;
                let (left, right) = (a.left.max(0), a.right.min(to.width as i16 / 16));
                let (top, low) = (a.top.max(0), a.low.min(ROOM_HIGH as i16));
                if left < right && top < low {
                    blit::copy(clean, to, left as usize, top as usize, (right - left) as usize, (low - top) as usize);
                    touched.push(a);
                }
            }
        }
        self.drawn = 0;
        for (i, piece) in new.all().iter().enumerate() {
            if touched.all().iter().any(|a| a.meets(&piece.area)) || !lies.has(piece, i) {
                lay(&mut self.ready, screen, to, piece);
                touched.push(piece.area);
                self.drawn += 1;
            }
        }
        blit::give();
        lies.used = new.used;
        lies.list[..new.used].copy_from_slice(&new.list[..new.used]);
        screen.show(&self.grounds, now.camera as usize);
        self.lines = looked + (time::lines() - from);
    }

    /// Puts down what there is to see, from the back to the front.
    fn look(&mut self, screen: &Screen, now: &Now) {
        let layers = &mut self.lists.layers;
        if layers.used == 0 {
            for nr in 0..now.room.layers() {
                layers.push(now.room.layer(nr));
            }
            // SAFETY: as in `List::all`.
            let all = unsafe { core::slice::from_raw_parts_mut(layers.list.as_mut_ptr().cast::<Layer>(), layers.used) };
            sort(all, |l| l.baseline);
        }
        self.lists.now.used = 0;
        let scene = now.scene;
        let ticks = time::ticks();
        let mut order = [0, 1, 2, 3];
        let people = scene.actors.all();
        sort(&mut order[..people.len()], |i| people[*i].y);
        let mut order = order[..people.len()].iter().peekable();
        for i in 0..self.lists.layers.used {
            let layer = self.lists.layers.all()[i];
            while let Some(i) = order.next_if(|i| people[**i].y < layer.baseline) {
                self.person(now, *i);
            }
            if stands(scene, layer.object, layer.state) {
                let frame = if layer.frames > 1 { ticks / layer.ticks.max(1) as u32 % layer.frames as u32 } else { 0 };
                let cut = now.room.cut(&layer, frame as usize, MACHINE);
                self.picture(now, &cut, layer.x, layer.y, Shape::PLAIN);
            }
        }
        for i in order {
            self.person(now, *i);
        }
        self.speech(screen, now);
        for name in now.names {
            let (words, rows, wide) = size(screen, name.face, name.text);
            self.words(now, name.text, (words, rows), name.x - wide / 2, name.y - rows as i16 / 2, name.face, POINTER + 1);
        }
    }

    fn push(&mut self, now: &Now, piece: Piece) {
        // What is not in the picture costs nothing.
        if piece.area.left * 16 < now.camera + WIDE as i16 && piece.area.right * 16 > now.camera {
            self.lists.now.push(piece);
        }
    }
    fn picture(&mut self, now: &Now, cut: &Cut, x: i16, y: i16, shape: Shape) {
        let area = Area::new(x, y, shape.size(cut.words, cut.rows));
        let long = (cut.words as u16, cut.rows as u16);
        let (from, finer) = (cut.dots.as_ptr(), [cut.finer.as_ptr(); MORE]);
        self.push(now, Piece { x, y, from, finer, long, what: What::Picture, shape, area });
    }
    fn words(&mut self, now: &Now, text: &[u8], size: (usize, usize), x: i16, y: i16, face: Face, colour: u8) {
        let (from, long) = (text.as_ptr(), (text.len() as u16, 0));
        let area = Area::new(x, y, size);
        self.push(now, Piece { x, y, from, finer: NO_FINER, long, what: What::Words(face, colour), shape: Shape::PLAIN, area });
    }

    fn person(&mut self, now: &Now, nr: usize) {
        let (Some(figure), actor) = (now.figures[nr], &now.scene.actors.all()[nr]) else { return };
        let size = level(actor.size);
        let wide = small(figure.size().0.min(30) as i16, size) * 27 >> 5;
        self.push(
            now,
            Piece {
                x: actor.x - 16,
                y: actor.y - SHADOW as i16 / 2,
                from: core::ptr::null(),
                finer: NO_FINER,
                long: (wide as u16, 0),
                what: What::Shadow,
                shape: Shape::PLAIN,
                area: Area::new(actor.x - 16, actor.y - SHADOW as i16 / 2, (2, SHADOW)),
            },
        );
        let Some((cut, left, top)) = frame(&figure, actor) else { return };
        let mirror = actor.facing == Facing::Left;
        let left = if mirror { -left - cut.words as i16 * 16 } else { left };
        let shape = Shape { mirror, level: size, left, top };
        self.picture(now, &cut, actor.x + small(left, size), actor.y + small(top, size), shape);
    }

    /// Words stand above the head of who says them, inside of the picture, and above other heads and words that are in the way.
    fn speech(&mut self, screen: &Screen, now: &Now) {
        let people = now.scene.actors.all();
        let head = |i: usize| {
            let tall = now.figures[i].map_or(50, |f| f.size().1 as i16);
            people[i].y - small(tall, level(people[i].size))
        };
        let first = self.lists.now.used;
        for saying in now.scene.saying.all() {
            let Some(text) = now.words.part(saying.text, saying.part) else { continue };
            let (words, rows, wide) = size(screen, Face::Big, text);
            let who = people.iter().position(|a| a.id == saying.who);
            let (x, mut y) = who.map_or((now.camera + WIDE as i16 / 2, 60), |i| (people[i].x, head(i) - 3));
            let x = (x - wide / 2).clamp(now.camera + 2, (now.camera + WIDE as i16 - 2 - wide).max(now.camera + 2));
            y -= rows as i16;
            for i in 0..people.len() {
                let (px, top) = (people[i].x, head(i));
                if px + 9 > x && px - 9 < x + wide && top + 12 > y && top < y + rows as i16 {
                    y = top - rows as i16 - 3;
                }
            }
            for other in &self.lists.now.all()[first..] {
                if other.area.meets(&Area::new(x, y, (words, rows))) {
                    y = other.y - rows as i16;
                }
            }
            let slot = self.slot(saying.who);
            self.words(now, text, (words, rows), x, y.max(1), Face::Big, WORDS[slot]);
        }
    }
    /// Which of the two colours somebody speaks in: a third one takes that of who spoke longest ago.
    fn slot(&mut self, who: u8) -> usize {
        let slot = self.voices.iter().position(|v| *v == who).unwrap_or(1 - self.spoke);
        (self.voices[slot], self.spoke) = (who, slot);
        slot
    }
}

/// Whether an object is to be seen in this state.
pub fn stands(scene: &Scene, object: u8, state: u8) -> bool {
    let is = |now: u8| now != ANY && (state == ANY || state == now);
    object == ANY || scene.states.get(object as usize).is_some_and(|now| is(*now))
}

/// The picture of somebody at this moment. What a figure does not have looks like what comes next to it.
fn frame<'a>(figure: &Figure<'a>, actor: &ActorNow) -> Option<(Cut<'a>, i16, i16)> {
    if figure.clips() == 0 {
        return None;
    }
    let view = match actor.facing {
        Facing::Front => View::Front,
        Facing::Back => View::Back,
        Facing::Left | Facing::Right => View::Side,
    };
    let clip = figure
        .find(actor.clip, view)
        .or_else(|| figure.find(STAND, view))
        .or_else(|| figure.find(STAND, View::Front))
        .or_else(|| figure.find(STAND, View::Side))
        .unwrap_or_else(|| figure.clip(0));
    let walk = clip.clip == WALK;
    let step = clip.step(if walk { actor.stride } else { actor.ticks as u32 }, walk);
    let (cut, left, top) = figure.frame(figure.frame_at(&clip, step), MACHINE);
    Some((cut, left as i16, top as i16))
}

/// Words and rows of a text in the shape that [`Ready::words`] gives it, and how wide it is in dots.
fn size(screen: &Screen, face: Face, text: &[u8]) -> (usize, usize, i16) {
    let (mut wide, mut lines) = (0, 0);
    for line in text.split(|b| *b == ami_contract::story::NEW_ROW) {
        wide = wide.max(screen.letters.width(face, line));
        lines += 1;
    }
    ((wide + 2).div_ceil(16), (lines - 1) * face.line() + ami_contract::letters::ROWS + 2, wide as i16 + 2)
}

fn lay(ready: &mut Ready, screen: &Screen, to: &blit::Bitmap, piece: &Piece) {
    // SAFETY: the parts of a room stay where they are as long as its stage.
    let bytes = |n: usize| unsafe { core::slice::from_raw_parts(piece.from, n) };
    let (a, b) = (piece.long.0 as usize, piece.long.1 as usize);
    match piece.what {
        What::Picture => {
            let plane = a * 2 * b;
            // SAFETY: as above.
            let finer = piece.finer.first().map_or(&[][..], |f| unsafe { core::slice::from_raw_parts(*f, plane * MACHINE.finer()) });
            let cut = Cut { words: a, rows: b, dots: bytes(plane * SHARED), finer };
            if let Some(stamp) = ready.picture(&cut, piece.shape) {
                blit::draw(to, &stamp, piece.x, piece.y);
            }
        }
        What::Shadow => {
            if let Some(s) = ready.shadow(a as i16) {
                blit::ink(to, s.dots, s.words, s.rows, piece.x, piece.y, POINTER);
            }
        }
        What::Words(face, colour) => {
            if let Some(s) = ready.words(&screen.letters, face, bytes(a)) {
                blit::ink(to, s.mask, s.words, s.rows, piece.x, piece.y, BLACK);
                blit::ink(to, s.dots, s.words, s.rows, piece.x + 1, piece.y, colour);
            }
        }
    }
}

/// For a few things: those that are equal stay in their order.
fn sort<T: Copy>(list: &mut [T], by: impl Fn(&T) -> i16) {
    for i in 1..list.len() {
        let mut j = i;
        while j > 0 && by(&list[j - 1]) > by(&list[j]) {
            list.swap(j - 1, j);
            j -= 1;
        }
    }
}
