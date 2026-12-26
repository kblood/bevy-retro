//! The loop of the game: clicks and keys go to the rules, what they tell goes to screen and sound. It behaves as the player of the
//! PC does (`crates/adv-view/src/play.rs` and `hud.rs`), but for what `docs/AMIGA.md` tells.

use crate::{
    check,
    line::Line,
    pages::{self, Do, Page},
    rows::{NOTHING, Rows},
    store::Store,
    told,
};
use ami_contract::{
    PANEL_TOP, ROOM_HIGH, SHARED, WIDE,
    disk::Kind,
    figure::Figure,
    letters::Face,
    panel::{ARROW, CELLS, Place, WAIT, place},
    room::{ANY, Room},
    scene::{ACTORS, CHOICES, Event, Few, Input, Scene, Thing, ThingKind},
    sound::GOT,
    story::{NONE, Story, WALK, Words},
};
use amiga_bare::{
    Machine,
    disk::Fault,
    input::{self, Press},
    memory::{Mark, Pool},
    parts::Trouble,
    saves::Saves,
    time,
};
use ami_rules::{Game, LOOK};
use ami_screen::{
    MACHINE, Screen,
    blit::Bitmap,
    board::Board,
    pointer,
    stage::{Camera, Name, Now, Stage, stands},
};
use core::convert::Infallible;

/// Ticks: what was clicked stays in the panel, a message does, clicks on choices that have just come do not count, and the last
/// picture is seen before the last page comes.
const TASK: u32 = 110;
const NOTE: u32 = 100;
/// Of a message that nobody has seen yet: its time begins when the panel shows it, however long a room is loaded until then.
const LATER: u32 = u32::MAX;
const HASTY: u32 = 75;
const LAST: u32 = 100;
/// Most ticks between two pictures. A machine that is slower than that slows the story down.
const MOST: u32 = 10;
/// Actors that a room can have pictures of, and names shown at once.
const CAST: usize = 8;
const NAMES: usize = 24;

static mut GAME: Game = Game::empty();
static mut ROWS: Rows = Rows::new();

struct Play<'a> {
    m: &'a mut Machine,
    store: &'a mut Store,
    screen: &'a mut Screen,
    saves: Saves<Kind>,
    /// Chip memory for one room after the other, and its mark while it is empty.
    space: Pool,
    empty: Mark,
    game: &'static mut Game<'static>,
    story: Story<'static>,
    words: Words<'static>,
    scene: Scene,
    here: Option<Here>,
    camera: Camera,
    view: i16,
    /// How dark it is besides what the story wants: 64 when a room was loaded, then less and less.
    dark: u8,
    page: Option<Page>,
    /// Behind the first page there is only a picture.
    started: bool,
    saved: bool,
    rows: &'static mut Rows,
    /// The choices that are in the rows, when and where they came under the mouse.
    choices: Few<u16, CHOICES>,
    came: (u32, (i16, i16)),
    verb: Option<u8>,
    held: Option<u8>,
    /// The first thing of the satchel that is seen.
    cell: usize,
    over: Over,
    task: (Line, u32),
    note: (Line, u32),
    names: bool,
    sound: bool,
    /// The tune that the story wants, and the one that is heard.
    tune: Option<u8>,
    plays: Option<u8>,
    last: u32,
    ended: u32,
    seed: u32,
    pointer: (usize, bool),
    /// The language that the player picked on the page of languages, by its place in the story's languages.
    pick: Option<u8>,
}

const FIGURE: [Kind; 2] = [Kind::Figure, Kind::FinerFigure];

/// The room that is shown.
struct Here {
    nr: u8,
    room: Room<'static>,
    stage: Stage,
    /// By number of the actor.
    figures: [Option<Figure<'static>>; CAST],
    /// Which grounds lie in `stage.grounds.clean` and in the one beside it, for a room that has two.
    lies: [u8; 2],
    other: Option<Bitmap>,
}

/// What lies under the pointer, for the picture and the time when that was found out.
struct Over {
    at: (i16, i16, i16),
    until: u32,
    place: Place,
    thing: Thing,
}

pub fn run(m: &mut Machine, store: &mut Store, screen: &mut Screen) -> Result<Infallible, Trouble> {
    // SAFETY: this function is called once.
    let (game, rows) = unsafe { (&mut *(&raw mut GAME), &mut *(&raw mut ROWS)) };
    let list = store.parts.list();
    let mut most = 0;
    for nr in 0..list.len() {
        let p = list.part(nr);
        // A room with two pictures needs both at once: the light in it changes from one moment to the next.
        if p.kind == Kind::Ground as u8 && p.sub == 0 {
            let width = p.size as usize / SHARED / ROOM_HIGH * 8;
            let two = store.has(Kind::Ground, p.id, 1) as usize;
            most = most.max(Stage::bytes(width) + two * MACHINE.picture(width, ROOM_HIGH));
        }
    }
    let space = m.chip.part(most).ok_or(Trouble::NoMemory)?;
    let saves = Saves::new(&mut m.chip, store.parts.stamp()).ok_or(Trouble::NoMemory)?;
    let mut play = Play {
        m,
        store,
        screen,
        saves,
        empty: space.mark(),
        space,
        game,
        story: Story(&[]),
        words: Words(&[]),
        scene: Scene::new(),
        here: None,
        camera: Camera::default(),
        view: 0,
        dark: 64,
        page: None,
        started: false,
        saved: false,
        rows,
        choices: Few::new(0),
        came: (0, (0, 0)),
        verb: None,
        held: None,
        cell: 0,
        over: Over { at: (-1, 0, 0), until: 0, place: Place::Nothing, thing: Thing::NONE },
        task: (Line::new(), 0),
        note: (Line::new(), 0),
        names: false,
        sound: true,
        tune: None,
        plays: None,
        last: 0,
        ended: 0,
        seed: 0,
        pointer: (WAIT, false),
        pick: None,
    };
    play.start()?;
    loop {
        while let Some(press) = input::press() {
            play.press(press);
        }
        play.pass()?;
        play.show()?;
        play.store.idle(play.m);
    }
}

fn first(b: &Board, screen: &mut Screen) {
    // It draws no more at a time than a picture has time for.
    for _ in 0..12 {
        screen.board(b, Place::Nothing);
    }
}
fn only(words: &[u8], screen: &mut Screen) {
    first(&Board::Rows { rows: &[(words, false)], more: [false; 2] }, screen);
}

impl Play<'_> {
    // ---------- disk ----------

    /// Does something that needs the disk. If that is not there, asks for it and does it again.
    fn ask<T>(&mut self, what: impl Fn(&mut Self) -> Result<T, Trouble>) -> Result<T, Trouble> {
        loop {
            let trouble = match what(self) {
                Err(t @ (Trouble::Disk(_) | Trouble::Broken)) => t,
                done => return done,
            };
            self.wait(trouble);
        }
    }

    /// Says which disk is wanted, and waits until it is in the drive.
    fn wait(&mut self, trouble: Trouble) {
        match trouble {
            Trouble::Disk(nr) => {
                // Disks are counted from 1 for the player.
                let mut line = Line::new();
                only(line.text(pages::INSERT).number(nr as u32 + 1).text(pages::INSERT_END).bytes(), self.screen);
                told::set(told::WANTED, nr as u16 + 1);
            }
            _ => only(pages::BAD_DISK, self.screen),
        }
        self.m.disk.motor(false);
        loop {
            for _ in 0..50 {
                time::wait_tick();
            }
            let Trouble::Disk(nr) = trouble else { break };
            let here = self.store.parts.look(&mut self.m.disk, nr);
            for i in 0..amiga_bare::parts::SEEN_LEN {
                told::set(told::SEEN + i, amiga_bare::parts::seen(i));
            }
            if here {
                break;
            }
        }
        told::set(told::WANTED, 0);
        only(pages::LOADING, self.screen);
    }

    /// Saves and loads are on disk 1 only: if it is not in, asks for it first.
    fn first_disk(&mut self) {
        if !self.store.parts.look(&mut self.m.disk, 0) {
            self.wait(Trouble::Disk(0));
        }
    }

    /// What every room needs, the first room, and the first page before it.
    fn start(&mut self) -> Result<(), Trouble> {
        only(pages::LOADING, self.screen);
        let hero = |p: &mut Self| {
            p.story = Story(p.store.need(p.m, Kind::Story, 0, 0)?);
            p.words = Words(p.store.need(p.m, Kind::Words, 0, 0)?);
            let hero = p.story.hero();
            if p.store.has(Kind::Figure, hero, ANY) { p.store.both(p.m, FIGURE, hero, ANY).map(|_| ()) } else { Ok(()) }
        };
        self.ask(hero)?;
        // Before the rules begin: they time the lines by the words of the language that is read.
        if self.screen.pictures.languages() > 1 {
            self.choose()?;
        }
        self.game.begin(self.story, self.words, 0);
        self.news()?;
        self.store.pause(self.m);
        self.saved = matches!(self.saves.load(&mut self.m.disk), Ok(Some(_)));
        self.open(Some(Page::Start));
        told::set(told::START, time::ticks() as u16);
        Ok(())
    }

    /// The page of languages: the player picks the language the lines are read in, and its words are loaded. Until then nothing
    /// else happens.
    fn choose(&mut self) -> Result<(), Trouble> {
        self.open(Some(Page::Language));
        let nr = loop {
            while let Some(press) = input::press() {
                self.press(press);
            }
            if let Some(nr) = self.pick.take() {
                break nr;
            }
            self.show()?;
            self.store.idle(self.m);
        };
        self.words = Words(self.ask(|p| p.store.need(p.m, Kind::Words, nr, 0))?);
        told::set(told::LANGUAGE, nr as u16);
        self.open(None);
        Ok(())
    }

    /// Loads a room: its pictures and those of all who can come there.
    fn load_room(&mut self, nr: u8) -> Result<Here, Trouble> {
        // SAFETY: nothing of the old room is shown or drawn any more.
        unsafe { self.space.back(self.empty) }
        let [shared, finer] = self.store.both(self.m, [Kind::Room, Kind::FinerRoom], nr, 0)?;
        let room = Room { shared, finer };
        let stage = Stage::new(&mut self.space, room.width()).ok_or(Trouble::NoMemory)?;
        let mut here = Here { nr, room, stage, figures: [None; CAST], lies: [ANY; 2], other: None };
        for id in 0..self.story.actors().min(CAST as u8) {
            for sub in [nr, ANY] {
                if self.store.has(Kind::Figure, id, sub) {
                    let [shared, finer] = self.store.both(self.m, FIGURE, id, sub)?;
                    here.figures[id as usize] = Some(Figure { shared, finer });
                }
            }
        }
        if self.store.has(Kind::Ground, nr, 1) {
            let one = here.stage.grounds.clean;
            here.other = Some(Bitmap::new(&mut self.space, one.width, one.high, one.planes).ok_or(Trouble::NoMemory)?);
        }
        let (wanted, _) = room.ground(|object, state| stands(&self.scene, object, state));
        for (i, to) in [Some(here.stage.grounds.clean), here.other].into_iter().flatten().enumerate() {
            let sub = if i == 0 { wanted } else { (wanted == 0) as u8 };
            // SAFETY: nobody draws while something is loaded, and the first picture is drawn over the whole page.
            let (to, by) = unsafe { (to.bytes(), here.stage.grounds.pages[0].bytes()) };
            self.store.ground(self.m, nr, sub, room.width(), to, by)?;
            here.lies[i] = sub;
        }
        Ok(here)
    }

    /// Goes to a room: out goes the light, in comes the new picture.
    fn enter(&mut self, nr: u8) -> Result<(), Trouble> {
        while self.here.is_some() && self.dark < 64 && self.scene.fade < 64 {
            self.dark = (self.dark + 8).min(64);
            self.picture();
        }
        self.game.scene(&mut self.scene);
        if self.here.as_ref().is_none_or(|h| h.nr != nr) {
            self.point(WAIT, false);
            pointer::show(true);
            self.screen.dark();
            self.here = None;
            let from = time::ticks();
            self.here = Some(self.ask(|p| p.load_room(nr))?);
            told::set(told::LOADED + (nr & 7) as usize, (time::ticks() - from) as u16);
        }
        (self.verb, self.held, self.task.1, self.dark, self.over.until) = (None, None, 0, 64, 0);
        let hero = self.scene.actors.all().iter().find(|a| a.id == self.scene.hero);
        self.camera = Camera::at(hero.map_or(0, |a| a.x), self.width());
        self.last = time::ticks();
        Ok(())
    }
    fn width(&self) -> usize {
        self.here.as_ref().map_or(WIDE, |h| h.room.width())
    }

    // ---------- time ----------

    /// What the rules tell. True: there is another room.
    fn news(&mut self) -> Result<bool, Trouble> {
        let (mut moved, mut got, mut played) = (false, false, false);
        while let Some(e) = self.game.event() {
            match e {
                Event::Entered(room) => {
                    self.enter(room)?;
                    moved = true;
                }
                Event::Sound(nr) => {
                    // The story may have its own sound for what is taken.
                    played |= self.store.same(Kind::Sound, nr, GOT);
                    self.hear(nr);
                }
                Event::Music(tune) => self.tune = tune,
                Event::Got(item) => {
                    got = true;
                    self.game.scene(&mut self.scene);
                    let nr = self.scene.items.all().iter().position(|i| *i == item).unwrap_or(0);
                    self.cell = nr / CELLS * CELLS;
                }
                Event::Lost(item) => {
                    if self.held == Some(item) {
                        self.held = None;
                    }
                }
                Event::Ended => {
                    self.ended = time::ticks();
                    self.open(None);
                }
            }
        }
        if got && !played {
            self.hear(GOT);
        }
        Ok(moved)
    }
    fn hear(&mut self, nr: u8) {
        if let Some(sound) = self.store.sound(nr) {
            amiga_bare_sound::play(sound);
        }
    }

    /// Lets the time go on that has passed since the last picture. While a page is open the story stands still.
    fn pass(&mut self) -> Result<(), Trouble> {
        self.news()?;
        let now = time::ticks();
        let passed = now.wrapping_sub(self.last).min(MOST);
        self.last = now;
        for _ in 0..passed {
            self.dark = self.dark.saturating_sub(if self.scene.ended { 2 } else { 4 });
            if self.page.is_none() {
                self.game.tick();
                if self.news()? {
                    break;
                }
            }
        }
        if self.started {
            let ended = self.scene.ended;
            self.game.scene(&mut self.scene);
            if self.scene.ended && !ended {
                self.dark = 64;
            }
        }
        if self.scene.ended && self.page.is_none() && now.wrapping_sub(self.ended) > LAST {
            self.open(Some(Page::End));
        }
        if let Some(f) = self.game.fault() {
            told::set(told::FAULT, f as u16);
        }
        let hero = self.scene.actors.all().iter().find(|a| a.id == self.scene.hero);
        let at = self.scene.look.or(hero.map(|a| (a.x, a.y))).map_or(self.view + WIDE as i16 / 2, |at| at.0);
        self.view = self.camera.follow(at, self.width(), passed, self.scene.look.is_some());
        if hero.is_some_and(|a| a.clip == WALK) && self.page.is_none() {
            told::add(told::WALKED + (self.scene.room & 7) as usize, passed as u16);
            told::add(told::DRAWN + (self.scene.room & 7) as usize, 1);
        }
        self.store.tune = self.tune;
        if self.tune != self.plays {
            let piece = self.tune.and_then(|t| self.store.music(t));
            if piece.is_some() || self.tune.is_none() {
                self.plays = self.tune;
                amiga_bare_sound::music(piece);
            }
        }
        if self.scene.locked || !self.scene.choices.all().is_empty() {
            (self.verb, self.held) = (None, None);
        }
        // Another question, or none any more.
        if self.page.is_none() && self.scene.choices.all() != self.choices.all() {
            self.rows.clear();
            self.choices = self.scene.choices;
            for (i, text) in self.choices.all().iter().enumerate() {
                self.rows.add(&self.screen.letters, self.words.text(*text), i as u8);
            }
            self.came = (time::ticks(), input::mouse());
        }
        Ok(())
    }

    // ---------- pictures ----------

    fn point(&mut self, nr: usize, lit: bool) {
        if self.pointer != (nr, lit) {
            self.pointer = (nr, lit);
            pointer::light(self.screen.pictures.pointer(nr), lit);
        }
    }
    /// Whether the panel shows rows.
    fn lines(&self) -> bool {
        self.page.is_some() || !self.choices.all().is_empty()
    }
    fn noted(&self) -> bool {
        time::ticks() < self.note.1
    }

    fn show(&mut self) -> Result<(), Trouble> {
        // The light in the room.
        if let Some(here) = &mut self.here {
            let (wanted, _) = here.room.ground(|object, state| stands(&self.scene, object, state));
            if here.lies[0] != wanted
                && let Some(other) = &mut here.other
            {
                core::mem::swap(&mut here.stage.grounds.clean, other);
                here.lies.swap(0, 1);
                here.stage.renew();
            }
        }
        let (x, y) = input::mouse();
        let now = time::ticks();
        if self.over.at != (x, y, self.view) || now >= self.over.until {
            let (mut place, thing) = self.under(x, y);
            // Those pages close wherever one clicks: no row of them lights up.
            if matches!((self.page, place), (Some(Page::Help | Page::About | Page::Numbers), Place::Row(_))) {
                place = Place::Nothing;
            }
            self.over = Over { at: (x, y, self.view), until: now + 10, place, thing };
        }
        let speaks = !self.scene.saying.all().is_empty() && !self.lines();
        let on = match self.over.place {
            Place::Nothing | Place::Cell(_) => self.over.thing != Thing::NONE,
            Place::Row(nr) => self.rows.what(nr as usize) != NOTHING,
            Place::Back | Place::Forth => true,
            Place::Verb(_) | Place::Menu => !self.scene.ended,
        };
        self.point(ARROW, on && !speaks);
        pointer::show(!self.scene.locked || self.lines());
        self.board();
        self.picture();
        self.tell();
        Ok(())
    }

    fn board(&mut self) {
        let (over, noted) = (self.over.place, self.noted());
        if self.note.1 == LATER {
            self.note.1 = time::ticks() + NOTE;
        }
        if self.page == Some(Page::Language) {
            let count = self.screen.pictures.languages();
            return self.screen.board(&Board::Languages { heading: pages::CHOOSE, count }, over);
        }
        if self.lines() {
            if noted {
                return self.screen.board(&Board::Rows { rows: &[(self.note.0.bytes(), false)], more: [false; 2] }, over);
            }
            let (rows, count) = self.rows.shown();
            return self.screen.board(&Board::Rows { rows: &rows[..count], more: self.rows.more() }, over);
        }
        if (self.scene.locked || self.scene.ended) && !noted {
            return self.screen.board(&Board::Quiet, over);
        }
        // While somebody speaks, a click only ends the line.
        let order = if self.scene.saying.all().is_empty() { self.order(self.over.thing) } else { Line::new() };
        let sentence = if noted {
            self.note.0
        } else if order.bytes().is_empty() && time::ticks() < self.task.1 {
            self.task.0
        } else {
            order
        };
        let verbs =
            core::array::from_fn(|i| if i < self.story.verbs() as usize { self.words.text(self.story.verb(i as u8).0) } else { b"" });
        let all = self.scene.items.all();
        self.cell = self.cell.min(all.len().saturating_sub(1) / CELLS * CELLS);
        let (items, more) = (&all[self.cell..], [self.cell > 0, all.len() > self.cell + CELLS]);
        self.screen.board(&Board::Play { sentence: sentence.bytes(), verbs, verb: self.verb, items, more, held: self.held }, over);
    }

    fn picture(&mut self) {
        let mut names = [Name { face: Face::Small, text: b"", x: 0, y: 0 }; NAMES];
        let mut count = 0;
        let title = self.scene.ended || !self.started;
        if title {
            let mut add = |text, y| {
                names[count] = Name { face: Face::Big, text, x: self.view + WIDE as i16 / 2, y };
                count += 1;
            };
            if self.scene.ended {
                // Above the lamp, which is lit at last.
                add(pages::THE_END, 10);
            }
            add(self.words.text(self.story.title()), if self.scene.ended { 23 } else { 46 });
        } else if self.names {
            count = self.label_all(&mut names);
        }
        let Some(here) = &mut self.here else { return };
        // The first and the last picture are seen whatever the story does with the light.
        self.scene.fade = if title { self.dark } else { self.scene.fade.max(self.dark) };
        let mut figures = [None; ACTORS];
        for (f, a) in figures.iter_mut().zip(self.scene.actors.all()) {
            *f = here.figures.get(a.id as usize).copied().flatten();
        }
        let now = Now {
            scene: &self.scene,
            room: here.room,
            figures,
            story: self.story,
            words: self.words,
            camera: self.view,
            names: &names[..count],
        };
        here.stage.draw(self.screen, &now);
    }

    /// The names of all things in sight, each at its place or as far below as it must be to be read.
    fn label_all(&self, names: &mut [Name<'static>; NAMES]) -> usize {
        let room = self.story.room(self.scene.room);
        let objects = (room.first..room.first + room.objects).filter(|nr| self.scene.states[*nr as usize] != ANY).map(|nr| {
            let o = self.story.object(nr);
            // The middle of what is seen of it.
            let (left, right) = (o.x.max(self.view), (o.x + o.w).min(self.view + WIDE as i16));
            (o.label, left + (right - left) / 2, o.y + o.h / 2, left < right)
        });
        let people = self.scene.actors.all().iter().filter(|a| a.id != self.scene.hero).map(|a| {
            let tall = (self.story.actor(a.id).tall as u32 * a.size as u32 >> 9) as i16;
            (self.story.actor(a.id).label, a.x, a.y - tall, a.x > self.view && a.x < self.view + WIDE as i16)
        });
        let mut count = 0;
        for (label, x, y, seen) in objects.chain(people) {
            if !seen || count == NAMES {
                continue;
            }
            let text = self.words.text(label);
            let half = |t: &[u8]| self.screen.letters.width(Face::Small, t) as i16 / 2 + 2;
            let x = x.clamp(self.view + half(text), (self.view + WIDE as i16 - half(text)).max(self.view + half(text)));
            let mut y = y.clamp(8, ROOM_HIGH as i16 - 8);
            while y < ROOM_HIGH as i16 - 8
                && names[..count].iter().any(|n| (n.x - x).abs() < half(n.text) + half(text) && (n.y - y).abs() < 10)
            {
                y += 3;
            }
            names[count] = Name { face: Face::Small, text, x, y };
            count += 1;
        }
        count
    }

    // ---------- what lies where ----------

    /// What a dot of the screen shows: a place of the panel, and the thing there or in the room.
    fn under(&self, x: i16, y: i16) -> (Place, Thing) {
        if y >= PANEL_TOP as i16 {
            let place = place(x, y - PANEL_TOP as i16, self.lines());
            let thing = match place {
                Place::Cell(c) => self.scene.items.all().get(self.cell + c as usize).map_or(Thing::NONE, |i| Thing::item(*i)),
                _ => Thing::NONE,
            };
            return (place, thing);
        }
        if y >= ROOM_HIGH as i16 || self.lines() || self.scene.ended {
            return (Place::Nothing, Thing::NONE);
        }
        let x = x + self.view;
        let found = self.game.hit(x, y);
        let hero = (self.verb.is_some() || self.held.is_some()) && self.game.hit_hero(x, y, found);
        (Place::Nothing, if hero { Thing::actor(self.scene.hero) } else { found })
    }
    fn label(&self, thing: Thing) -> &'static [u8] {
        self.words.text(match thing.kind() {
            ThingKind::Object => self.story.object(thing.nr()).label,
            ThingKind::Item => self.story.item(thing.nr()).0,
            ThingKind::Actor => self.story.actor(thing.nr()).label,
            ThingKind::None => return b"",
        })
    }
    /// The verb that puts two things together: the chosen one if it can, else the first that can.
    fn joining(&self) -> Option<u8> {
        self.verb.filter(|v| self.story.verb(*v).1 != NONE).or(self.game.joining())
    }
    /// What a click on this thing would do, in words.
    fn order(&self, thing: Thing) -> Line {
        let mut line = Line::new();
        let label = self.label(thing);
        let verb = |v: u8| self.words.text(self.story.verb(v).0);
        if let (Some(held), Some(v)) = (self.held.map(Thing::item), self.joining()) {
            line.text(verb(v)).text(b" ").text(self.label(held));
            if thing != held {
                line.text(b" ").text(self.words.text(self.story.verb(v).1)).text(b" ").text(label);
            }
        } else if let Some(v) = self.verb {
            line.text(verb(v)).text(b" ").text(label);
        } else if thing != Thing::NONE {
            line.text(self.game.likely(thing).map_or(pages::GO_TO, verb)).text(b" ").text(label);
        }
        line
    }

    // ---------- what the player does ----------

    fn say(&mut self, words: &[&[u8]]) {
        self.note.1 = LATER;
        self.note.0.clear();
        words.iter().for_each(|w| _ = self.note.0.text(w));
    }
    fn open(&mut self, page: Option<Page>) {
        (self.page, self.verb, self.held) = (page, None, None);
        (self.over.until, self.note.1) = (0, 0);
        self.rows.clear();
        self.choices.clear();
        let Some(page) = page else { return };
        let letters = &self.screen.letters;
        pages::page(page, self.saved, self.sound, |text, what| self.rows.add(letters, text, what as u8));
        if page == Page::Language {
            self.languages();
        }
        if page == Page::Numbers {
            self.numbers();
        }
    }
    /// The heading, then one row for each language, as the flags show them: row 1 is the language of the files.
    fn languages(&mut self) {
        let letters = &self.screen.letters;
        self.rows.add(letters, pages::CHOOSE, Do::Nothing as u8);
        for nr in 0..self.screen.pictures.languages() {
            self.rows.add(letters, self.screen.pictures.language(nr), pages::LANGUAGE + nr as u8);
        }
    }
    /// Back to where the page was opened.
    fn close(&mut self) {
        self.open(match self.page {
            _ if self.started && !self.scene.ended => None,
            _ if self.scene.ended => Some(Page::End),
            _ => Some(Page::Start),
        });
        self.last = time::ticks();
    }
    fn numbers(&mut self) {
        told::set(told::WRONG, (check::sums() + check::moves()) as u16);
        told::set(told::STACK, told::unused() as u16);
        let mut line = Line::new();
        let mut row = |parts: &[(&[u8], u32)]| {
            line.clear();
            parts.iter().for_each(|(text, n)| _ = line.text(text).number(*n));
            self.rows.add(&self.screen.letters, line.bytes(), Do::Close as u8);
        };
        let get = |at: usize| told::get(at) as u32;
        let (chip, other) = (&self.m.chip, &self.m.other);
        row(&[(b"Chip memory: ", chip.free() as u32), (b" free of ", chip.size() as u32)]);
        row(&[(b"Other memory: ", other.free() as u32), (b" free of ", other.size() as u32)]);
        let here = (self.scene.room & 7) as usize;
        let speed = get(told::DRAWN + here) * 50 / get(told::WALKED + here).max(1);
        row(&[(b"Pictures a second while walking here: ", speed)]);
        row(&[(b"Ticks to load this room: ", get(told::LOADED + here)), (b", to start: ", get(told::START))]);
        let (loaded, all) = self.store.count();
        row(&[(b"Parts in memory: ", loaded as u32), (b" of ", all as u32), (b". Stack left: ", get(told::STACK))]);
        row(&[(b"Wrong sums: ", get(told::WRONG)), (b", fault of the story: ", get(told::FAULT))]);
    }

    fn give(&mut self, input: Input) -> bool {
        let used = self.game.input(input);
        self.game.scene(&mut self.scene);
        self.over.until = 0;
        used
    }
    fn act(&mut self, verb: Option<u8>, target: Thing, with: Option<u8>) {
        self.task = (self.order(target), time::ticks() + TASK);
        self.give(Input::Act { verb, target, with: with.map(Thing::item) });
        (self.verb, self.held) = (None, None);
    }
    /// Ends the line that is spoken, if there is one.
    fn next_line(&mut self) -> bool {
        !self.scene.saying.all().is_empty() && {
            self.give(Input::NextLine);
            true
        }
    }

    /// On the page of languages only a flag, a digit (1 to 4) or Esc (the language of the files) picks; all else waits.
    fn press_language(&mut self, press: Press) {
        const DIGIT_1: u8 = 0x01;
        let pick = match press {
            Press::Left(x, y) => match self.under(x, y).0 {
                Place::Row(nr) => self.rows.what(nr as usize).wrapping_sub(pages::LANGUAGE),
                _ => return,
            },
            Press::Key(0x45) => 0,
            Press::Key(key @ DIGIT_1..=0x09) => key - DIGIT_1,
            _ => return,
        };
        if (pick as usize) < self.screen.pictures.languages() {
            self.pick = Some(pick);
        }
    }

    fn press(&mut self, press: Press) {
        if self.page == Some(Page::Language) {
            return self.press_language(press);
        }
        if self.noted() && self.lines() {
            // The rows lie behind the message.
            self.note.1 = 0;
            return;
        }
        match press {
            Press::Left(x, y) => {
                let (place, thing) = self.under(x, y);
                match place {
                    Place::Nothing if y < ROOM_HIGH as i16 => self.click(x + self.view, y, thing),
                    place => self.click_panel(place, thing, (x, y)),
                }
            }
            Press::Right(x, y) => {
                let (_, thing) = self.under(x, y);
                if self.page.is_some() {
                    self.close();
                } else if self.held.is_some() || self.verb.is_some() {
                    (self.verb, self.held, self.over.until) = (None, None, 0);
                } else if self.scene.locked || thing == Thing::NONE {
                    self.next_line();
                } else {
                    self.verb = Some(LOOK);
                    self.act(Some(LOOK), thing, None);
                }
            }
            Press::Key(key) => self.key(key),
        }
    }

    /// A click in the room; `x` in dots of the room.
    fn click(&mut self, x: i16, y: i16, thing: Thing) {
        if self.page.is_some() {
            // Anywhere on the first and the last page: go on. On the others: away with it.
            match self.page {
                Some(Page::Start) => self.do_row(if self.saved { Do::Load } else { Do::Begin }),
                Some(Page::End) => self.do_row(Do::Begin),
                _ => self.close(),
            }
        } else if self.next_line() || self.scene.ended {
        } else if !self.choices.all().is_empty() {
            if self.hasty(input::mouse()) {
                self.came = (time::ticks(), input::mouse());
            }
        } else if self.scene.locked {
            if self.game.skippable() {
                self.say(&[pages::SKIP]);
            }
        } else if thing != Thing::NONE {
            let verb = if self.held.is_some() { self.joining() } else { self.verb };
            self.act(verb, thing, self.held);
        } else {
            // The verb was a slip; a thing in hand is carried along.
            (self.verb, self.task.1) = (None, 0);
            self.give(Input::Go(x, y));
        }
    }
    /// Choices have just come under a mouse that did not move: the click was meant for the line before them.
    fn hasty(&self, (x, y): (i16, i16)) -> bool {
        let (since, at) = self.came;
        self.page.is_none() && time::ticks() < since + HASTY && (x - at.0).abs() <= 3 && (y - at.1).abs() <= 3
    }

    fn click_panel(&mut self, place: Place, thing: Thing, at: (i16, i16)) {
        self.over.until = 0;
        match place {
            Place::Back | Place::Forth if self.lines() => self.rows.turn(place == Place::Forth),
            Place::Row(nr) => {
                let what = self.rows.what(nr as usize);
                if self.page.is_some() {
                    if let Some(d) = DOS.into_iter().find(|d| *d as u8 == what) {
                        self.do_row(d);
                    }
                } else if self.hasty(at) {
                    self.came = (time::ticks(), at);
                } else if what != NOTHING {
                    self.give(Input::Choose(what));
                }
            }
            Place::Menu if self.page.is_some() => self.close(),
            Place::Menu if !self.scene.ended => self.open(Some(Page::Menu)),
            _ if self.scene.locked || self.lines() => {
                self.next_line();
            }
            Place::Back => self.cell = self.cell.saturating_sub(CELLS),
            Place::Forth => {
                if self.cell + CELLS < self.scene.items.all().len() {
                    self.cell += CELLS;
                }
            }
            Place::Verb(v) => self.choose_verb(v),
            Place::Cell(_) if thing != Thing::NONE => match (self.held, self.verb) {
                // Twice on the same thing: use it by itself.
                (Some(held), _) => self.act(self.joining(), thing, Some(held).filter(|h| *h != thing.nr())),
                (None, Some(v)) if Some(v) != self.joining() => self.act(Some(v), thing, None),
                _ => self.held = Some(thing.nr()),
            },
            _ => {}
        }
    }
    fn choose_verb(&mut self, nr: u8) {
        if nr < self.story.verbs() && !self.scene.locked {
            (self.held, self.over.until) = (None, 0);
            self.verb = if self.verb == Some(nr) { None } else { Some(nr) };
        }
    }

    fn do_row(&mut self, what: Do) {
        match what {
            Do::Begin => self.begin(),
            Do::Close => self.close(),
            Do::Save => {
                self.close();
                self.save();
            }
            Do::Load => self.load(),
            Do::Sound => {
                self.turn_sound();
                self.open(Some(Page::Menu));
            }
            Do::Ask => self.open(Some(Page::Sure)),
            Do::Help => self.open(Some(Page::Help)),
            Do::About => self.open(Some(Page::About)),
            Do::Nothing => {}
        }
    }

    fn key(&mut self, key: u8) {
        const DIGIT_1: u8 = 0x01;
        match key {
            0x59 => self.open(Some(Page::Numbers)),
            _ if self.page.is_some() => match (key, self.page) {
                (0x40 | 0x43 | 0x44, Some(Page::Start)) => self.do_row(if self.saved { Do::Load } else { Do::Begin }),
                (0x45, Some(Page::Start | Page::End)) => {}
                (0x40 | 0x43 | 0x44 | 0x45 | 0x5f, _) => self.close(),
                (0x37, _) => _ = self.turn_sound(),
                _ => {}
            },
            _ if self.scene.ended => {}
            0x40 | 0x39 => _ = self.next_line(),
            0x45 => {
                if self.scene.locked && self.give(Input::SkipScene) {
                } else if self.held.is_some() || self.verb.is_some() {
                    (self.verb, self.held) = (None, None);
                } else {
                    self.open(Some(Page::Menu));
                }
            }
            DIGIT_1..=0x09 if !self.choices.all().is_empty() => _ = self.give(Input::Choose(key - DIGIT_1)),
            DIGIT_1..=0x09 => self.choose_verb(key - DIGIT_1),
            0x25 => self.names = !self.names,
            0x37 => {
                self.turn_sound();
                self.say(&[pages::SOUND[self.sound as usize]]);
            }
            0x5f => self.open(Some(Page::Help)),
            0x54 => self.save(),
            0x58 => self.load(),
            _ => {}
        }
    }
    fn turn_sound(&mut self) {
        self.sound = !self.sound;
        amiga_bare_sound::allow(self.sound, self.sound);
    }

    fn begin(&mut self) {
        self.seed = self.seed.wrapping_add(time::ticks());
        (self.started, self.tune, self.cell) = (true, None, 0);
        self.game.begin(self.story, self.words, self.seed as u64);
        self.open(None);
    }

    /// The disk works for a moment and everything waits.
    fn disk(&mut self) {
        self.point(WAIT, false);
        pointer::show(true);
        self.store.pause(self.m);
    }
    fn save(&mut self) {
        if !self.started || self.scene.ended {
            return self.say(&[pages::NOT_SAVED, pages::OVER]);
        }
        self.disk();
        self.first_disk();
        match self.saves.save(&mut self.m.disk, |to| self.game.save(to)) {
            Ok(()) => {
                self.saved = true;
                self.say(&[pages::SAVED]);
            }
            Err(f) => self.say(&[pages::NOT_SAVED, why(f)]),
        }
        self.last = time::ticks();
    }
    fn load(&mut self) {
        self.disk();
        self.first_disk();
        match self.saves.load(&mut self.m.disk) {
            Ok(Some(bytes)) => {
                (self.started, self.tune) = (true, None);
                if self.game.load(self.story, self.words, bytes) {
                    self.open(None);
                    self.say(&[pages::LOADED]);
                } else {
                    // That game is gone; what was written down is no game either.
                    self.begin();
                }
            }
            Ok(None) => self.say(&[pages::NOT_LOADED, pages::NONE]),
            Err(f) => self.say(&[pages::NOT_LOADED, why(f)]),
        }
        self.last = time::ticks();
    }

    // ---------- the test ----------

    fn tell(&self) {
        let s = &self.scene;
        told::add(told::PICTURES, 1);
        let flag = |yes: bool, bit: u16| if yes { bit } else { 0 };
        let speaking = !s.saying.all().is_empty();
        for (at, n) in [
            (told::ROOM, s.room as u16),
            (told::CAMERA, self.view as u16),
            (told::MOUSE, self.over.at.0 as u16),
            (told::MOUSE + 1, self.over.at.1 as u16),
            (
                told::FLAGS,
                flag(speaking, told::SPEAKING)
                    | flag(s.locked, told::LOCKED)
                    | flag(self.game.busy(), told::BUSY)
                    | flag(self.dark > 0 || s.fade > 0, told::DARK)
                    | flag(s.ended, told::ENDED)
                    | flag(self.lines(), told::LINES),
            ),
            (told::OVER, self.over.thing.0),
            (told::PAGE, self.page.map_or(0, |p| p as u16)),
            (told::CHOICES, self.choices.all().len() as u16),
            (told::VERB, self.verb.map_or(0, |v| v as u16 + 1)),
            (told::HELD, self.held.map_or(0, |h| h as u16 + 1)),
            (told::ITEMS, s.items.all().len() as u16),
            (told::PEOPLE, s.actors.all().len() as u16),
        ] {
            told::set(at, n);
        }
        s.items.all().iter().enumerate().for_each(|(i, item)| told::set(told::ITEMS + 1 + i, *item as u16));
        let rows = self.lines();
        (0..6).for_each(|i| told::set(told::ROWS + i, if rows { self.rows.what(i) } else { NOTHING } as u16));
        for (i, a) in s.actors.all().iter().enumerate() {
            for (k, n) in [a.id as u16, a.x as u16, a.y as u16, a.clip as u16].into_iter().enumerate() {
                told::set(told::PEOPLE + 1 + i * 4 + k, n);
            }
        }
        if told::get(told::PICTURES) & 31 == 0 {
            let pools = [&self.m.chip, &self.m.other];
            for (i, n) in pools.iter().flat_map(|p| [p.free(), p.size()]).enumerate() {
                told::set(told::MEMORY + i * 2, (n >> 16) as u16);
                told::set(told::MEMORY + 1 + i * 2, n as u16);
            }
            let (here, all) = self.store.count();
            told::set(told::PARTS, here as u16);
            told::set(told::PARTS + 1, all as u16);
        }
    }
}

const DOS: [Do; 8] = [Do::Begin, Do::Close, Do::Save, Do::Load, Do::Sound, Do::Ask, Do::Help, Do::About];

fn why(fault: Fault) -> &'static [u8] {
    pages::WHY[match fault {
        Fault::NoDisk => 0,
        Fault::Protected => 1,
        Fault::WrongDisk => 2,
        Fault::Broken(_) => 3,
    }]
}
