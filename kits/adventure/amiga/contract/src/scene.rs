//! What the rules tell the rest of the game, and what the player can do. The same as in `adv-contract`, with numbers in place of
//! names and room for a fixed number of everything.

/// Something one can point at: object, item or actor.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Thing(pub u16);

impl Thing {
    pub const NONE: Thing = Thing(0xffff);
    pub const fn object(nr: u8) -> Thing {
        Thing(nr as u16)
    }
    pub const fn item(nr: u8) -> Thing {
        Thing(0x100 | nr as u16)
    }
    pub const fn actor(nr: u8) -> Thing {
        Thing(0x200 | nr as u16)
    }
    pub const fn kind(self) -> ThingKind {
        match self.0 >> 8 {
            0 => ThingKind::Object,
            1 => ThingKind::Item,
            2 => ThingKind::Actor,
            _ => ThingKind::None,
        }
    }
    pub const fn nr(self) -> u8 {
        self.0 as u8
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ThingKind {
    Object,
    Item,
    Actor,
    None,
}

/// As in the story: 0 front, 1 back, 2 left, 3 right.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(u8)]
pub enum Facing {
    #[default]
    Front = 0,
    Back = 1,
    Left = 2,
    Right = 3,
}

impl Facing {
    pub const fn of(nr: u8) -> Facing {
        match nr {
            1 => Facing::Back,
            2 => Facing::Left,
            3 => Facing::Right,
            _ => Facing::Front,
        }
    }
}

/// What the player does.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Input {
    /// A click on the floor, in dots of the room.
    Go(i16, i16),
    /// `verb` None: the likely thing.
    Act {
        verb: Option<u8>,
        target: Thing,
        with: Option<Thing>,
    },
    /// By its place in [`Scene::choices`].
    Choose(u8),
    /// Ends the line that is spoken, or the part of it that is shown.
    NextLine,
    SkipScene,
}

/// What happened since the last picture; taken one by one.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Event {
    /// The hero is in another room: load it, then go on.
    Entered(u8),
    Sound(u8),
    Music(Option<u8>),
    Got(u8),
    Lost(u8),
    Ended,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct ActorNow {
    pub id: u8,
    pub facing: Facing,
    /// Number of the name of the clip, see [`crate::story::CLIPS`].
    pub clip: u8,
    /// The feet, in dots of the room.
    pub x: i16,
    pub y: i16,
    /// 256 is size 1.
    pub size: u16,
    /// Ticks since the clip began.
    pub ticks: u16,
    /// The way gone, in 1/256 dots of the floor at the actor's size; for `walk` in place of the time.
    pub stride: u32,
}

/// Somebody speaks.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Saying {
    pub who: u8,
    /// Number of the text and of the part of it that is shown now.
    pub text: u16,
    pub part: u8,
}

/// A list with a fixed place for its things.
#[derive(Clone, Copy, Debug)]
pub struct Few<T, const N: usize> {
    list: [T; N],
    used: u8,
}

impl<T: Copy, const N: usize> Few<T, N> {
    pub const fn new(empty: T) -> Few<T, N> {
        Few { list: [empty; N], used: 0 }
    }
    /// False: there is no room for more.
    pub fn push(&mut self, t: T) -> bool {
        let Some(place) = self.list.get_mut(self.used as usize) else { return false };
        *place = t;
        self.used += 1;
        true
    }
    pub fn clear(&mut self) {
        self.used = 0;
    }
    pub fn all(&self) -> &[T] {
        &self.list[..self.used as usize]
    }
}

pub const ACTORS: usize = 4;
pub const VOICES: usize = 3;
pub const ITEMS: usize = 32;
pub const CHOICES: usize = 16;
pub const OBJECTS: usize = 64;

/// Everything there is to see now. The rules fill it once for each picture.
#[derive(Clone, Debug)]
pub struct Scene {
    pub room: u8,
    pub hero: u8,
    pub actors: Few<ActorNow, ACTORS>,
    /// By number of the object: its state, or 255 while it is hidden. Only those of this room are kept up to date.
    pub states: [u8; OBJECTS],
    /// The satchel, in the order in which things were got.
    pub items: Few<u8, ITEMS>,
    pub saying: Few<Saying, VOICES>,
    /// Texts one can say now.
    pub choices: Few<u16, CHOICES>,
    /// No clicks but the one that ends a line.
    pub locked: bool,
    /// Where the camera looks instead of at the hero, in dots of the room.
    pub look: Option<(i16, i16)>,
    /// 0 clear, 64 black.
    pub fade: u8,
    pub ended: bool,
}

impl Scene {
    pub const fn new() -> Scene {
        const NOBODY: ActorNow = ActorNow { id: 0, facing: Facing::Front, clip: 0, x: 0, y: 0, size: 256, ticks: 0, stride: 0 };
        Scene {
            room: 0,
            hero: 0,
            actors: Few::new(NOBODY),
            states: [255; OBJECTS],
            items: Few::new(0),
            saying: Few::new(Saying { who: 0, text: 0, part: 0 }),
            choices: Few::new(0),
            locked: false,
            look: None,
            fade: 0,
            ended: false,
        }
    }
}

impl Default for Scene {
    fn default() -> Self {
        Scene::new()
    }
}
