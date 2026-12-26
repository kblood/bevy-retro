//! The interface between the parts. `adv-script` makes a [`Story`], `adv-core` runs it, `adv-view` shows the [`Scene`].
//!
//! Floor units: in a flat room a [`Spot`] is a point of the picture (320 x 180, y down). In a room in space it is
//! metres on the floor (x right, y towards the viewer). Walking works the same in both.
use serde::{Deserialize, Serialize};
use std::collections::BTreeMap;

pub type Name = String;
pub type Block = Vec<Stmt>;

#[derive(Clone, Copy, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Spot {
    pub x: f32,
    pub y: f32,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Area {
    pub x: f32,
    pub y: f32,
    pub w: f32,
    pub h: f32,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Serialize, Deserialize)]
pub enum Facing {
    #[default]
    Front,
    Back,
    Left,
    Right,
}

// ---------- the story, as written ----------

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Story {
    pub title: String,
    /// The language the `.adv` files are written in: `en` when the story does not say (docs/SCRIPT.md, Languages).
    pub language: Name,
    /// The other languages: by code, then by key (see `Line::key` and the keys of labels in docs/SCRIPT.md). A text that has
    /// no translation is shown in the language of the files.
    pub texts: BTreeMap<Name, BTreeMap<String, String>>,
    /// The actor the player leads at the start.
    pub hero: Name,
    /// Runs once when a new game begins; it must bring the hero to a room.
    pub start: Block,
    pub verbs: Vec<Verb>,
    pub vars: BTreeMap<Name, Value>,
    pub actors: BTreeMap<Name, Actor>,
    pub items: BTreeMap<Name, Item>,
    pub rooms: BTreeMap<Name, Room>,
    pub talks: BTreeMap<Name, Talk>,
    pub scripts: BTreeMap<Name, Block>,
    /// Answers when a thing has none for a verb. Key: the verb. Each block is used in turn.
    pub fallback: BTreeMap<Name, Vec<Block>>,
}

impl Story {
    /// The language of the `.adv` files: `en` when the story does not name one.
    pub fn source_language(&self) -> &str {
        if self.language.is_empty() { "en" } else { &self.language }
    }

    /// Every language the story can be played in: the language of its files first, then the others by code. One for a story
    /// without translations, which then shows no flags.
    pub fn languages(&self) -> Vec<Name> {
        let mut all = vec![self.source_language().to_owned()];
        all.extend(self.texts.keys().filter(|code| code.as_str() != self.source_language()).cloned());
        all
    }
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Verb {
    pub id: Name,
    pub label: String,
    /// "with", "to": the word between two things, for verbs that can take a second one.
    pub joiner: Option<String>,
}

/// What a verb does to a thing. `with` is the item used on it; `None` is the verb alone, and never answers for an item: a
/// pair without an answer of its own gets the `fallback` of the verb.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Answer {
    pub verb: Name,
    pub with: Option<Name>,
    pub body: Block,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Actor {
    pub label: String,
    /// Folder under assets/actors: `sheet.png` + `sheet.json` for flat rooms, `model.glb` for rooms in space. Folders in it,
    /// each with a sheet, are looks the player can choose from.
    pub look: String,
    /// Colour of the spoken words, 0xRRGGBB.
    pub color: u32,
    /// Floor units a second in a flat room at scale 1, across the picture; up and down it goes slower, see `Sheet::pace`.
    /// Metres a second in space is `speed / 32`.
    pub speed: f32,
    /// The verb of a plain click on them.
    pub default_verb: Option<Name>,
    pub answers: Vec<Answer>,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Item {
    pub label: String,
    pub icon: String,
    pub answers: Vec<Answer>,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Serialize, Deserialize)]
pub enum RoomKind {
    #[default]
    Flat,
    Space,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Room {
    pub label: String,
    pub kind: RoomKind,
    /// Folder under assets/rooms: `room.json` with layers, or `room.glb`.
    pub look: String,
    /// Width in floor units; wider than 320 scrolls.
    pub width: f32,
    /// Where one can walk: polygons that may overlap, minus `holes`.
    pub walk: Vec<Vec<Spot>>,
    pub holes: Vec<Vec<Spot>>,
    /// (y, size) pairs, smallest y first: how large an actor is drawn. Empty: always 1.
    pub scale: Vec<(f32, f32)>,
    pub camera: Option<Camera>,
    pub objects: BTreeMap<Name, Object>,
    pub enter: Block,
    pub leave: Block,
}

/// Camera of a room in space, metres: x right, y up, z towards the viewer.
#[derive(Clone, Copy, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Camera {
    pub from: [f32; 3],
    pub to: [f32; 3],
    /// Upright angle of view in degrees.
    pub fov: f32,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Object {
    pub label: String,
    /// Where it can be clicked. Flat: on the picture; when it has a layer that drifts, where it lies while the left edge of
    /// the room is in view, and the area then moves with the layer. Space: its footprint on the floor.
    pub area: Area,
    /// Height for clicking in space, metres.
    pub tall: f32,
    /// Where one stands to use it, and the way one looks then.
    pub stand: Spot,
    pub facing: Facing,
    /// Name of a layer or model node that belongs to it, and its state at the start ("closed").
    pub look: Option<String>,
    pub state: Name,
    pub hidden: bool,
    pub default_verb: Option<Name>,
    pub answers: Vec<Answer>,
    /// A way out: a plain click walks there and changes room.
    pub exit: Option<Exit>,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Exit {
    pub room: Name,
    pub at: Spot,
    pub facing: Facing,
}

/// Spoken or shown words. `key` is stable, for translations and voices.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Line {
    pub key: String,
    pub text: String,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Talk {
    /// Runs once when the talk opens.
    pub open: Block,
    pub options: Vec<Choice>,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Choice {
    pub line: Line,
    pub when: Option<Expr>,
    /// Gone after it was chosen.
    pub once: bool,
    /// The hero does not say the line aloud.
    pub silent: bool,
    /// Afterwards the same talk goes on, unless the body has `Talk` or `EndTalk`.
    pub body: Block,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Place {
    Spot(Spot),
    /// Where one stands to use this object or actor.
    Near(Name),
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Stmt {
    Say { who: Name, line: Line },
    Walk { who: Name, to: Place, wait: bool },
    Face { who: Name, to: Facing },
    /// Plays a clip once ("take", "use"); with `hold` it stays until the next one.
    Play { who: Name, clip: Name, hold: bool, wait: bool },
    Get(Name),
    Lose(Name),
    Set { var: Name, to: Expr },
    If { when: Expr, then: Block, other: Block },
    While { when: Expr, body: Block },
    /// The first block the first time, the next one the next time; the last one stays.
    Turns { id: u32, blocks: Vec<Block> },
    /// One of them by chance, never the same twice in a row.
    Any { id: u32, blocks: Vec<Block> },
    /// Puts an actor in a room. For the hero, the picture goes along.
    Put { who: Name, room: Name, at: Spot, facing: Facing },
    /// Takes an actor out of every room.
    Remove(Name),
    Hero(Name),
    State { object: Name, to: Name },
    Show(Name),
    Hide(Name),
    Wait(f32),
    /// The player only watches, and can skip the whole block.
    Cutscene(Block),
    /// Starts a script beside this one.
    Start(Name),
    Stop(Name),
    /// Runs a script and waits for its end.
    Call(Name),
    Talk(Name),
    EndTalk,
    Sound(Name),
    /// `None` is silence.
    Music(Option<Name>),
    /// Looks at a point (flat: x) until `None` lets it follow the hero again.
    Look(Option<Spot>),
    Fade { out: bool, seconds: f32 },
    Return,
    End,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Value {
    Flag(bool),
    Number(i32),
    Text(String),
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Expr {
    Is(Value),
    Var(Name),
    Has(Name),
    /// The state of an object, as text.
    StateOf(Name),
    /// Whether an actor is in a room.
    In { who: Name, room: Name },
    /// Whether the hero has been in a room.
    Visited(Name),
    Not(Box<Expr>),
    Two { a: Box<Expr>, op: Op, b: Box<Expr> },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub enum Op {
    And,
    Or,
    Same,
    Differs,
    Less,
    More,
    Plus,
    Minus,
}

// ---------- a running game, as seen from outside ----------

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Input {
    /// Walk to a spot, or as near as one can get.
    Go(Spot),
    /// `target` and `with` are objects of the room, actors or items. `verb: None` is the default one.
    Act { verb: Option<Name>, target: Name, with: Option<Name> },
    Choose(usize),
    /// Ends the line that is being said, or the part of it that is shown.
    NextLine,
    /// Jumps to the end of a cutscene.
    SkipScene,
}

/// Everything a picture needs, made anew each frame.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Scene {
    pub room: Name,
    pub hero: Name,
    pub actors: Vec<ActorNow>,
    pub objects: Vec<ObjectNow>,
    pub items: Vec<Name>,
    pub saying: Vec<Saying>,
    /// Not empty while the player must pick something to say.
    pub choices: Vec<Line>,
    /// The player can only watch.
    pub locked: bool,
    pub look: Option<Spot>,
    /// 0 clear, 1 black.
    pub fade: f32,
    pub ended: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct ActorNow {
    pub id: Name,
    pub at: Spot,
    pub facing: Facing,
    pub scale: f32,
    /// "stand", "walk", "talk" or one started by `Play`, and seconds since it began.
    pub clip: Name,
    pub clip_time: f32,
    /// How far the walk has gone since it began, in floor units at scale 1: across the picture while the actor looks to a
    /// side, up and down it (as much more as that way is slower) while looking to front or back. A walk clip follows it.
    pub stride: f32,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct ObjectNow {
    pub id: Name,
    pub state: Name,
    pub visible: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Saying {
    pub who: Name,
    /// In a [`Scene`] the text is the part to be shown now, when the line is too long to be shown at once; the key stays.
    pub line: Line,
    pub time: f32,
}

/// Things that happen once.
#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Event {
    Entered(Name),
    Said(Saying),
    Got(Name),
    Lost(Name),
    Sound(Name),
    Music(Option<Name>),
    Ended,
}

/// Something wrong in a story file.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Fault {
    pub file: String,
    pub line: usize,
    pub text: String,
}

impl std::fmt::Display for Fault {
    fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
        write!(f, "{}:{}: {}", self.file, self.line, self.text)
    }
}

/// Written beside each `sheet.png` as `sheet.json`. Frames lie in rows, left to right, each `w` x `h`.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Sheet {
    pub w: u32,
    pub h: u32,
    pub columns: u32,
    /// The point between the feet, in the frame.
    pub foot: [f32; 2],
    /// Floor units a second, across the picture, for which the walk is drawn at its own `fps`; it is played faster or slower
    /// to fit the real speed along the axis it looks to, so that feet do not slide. 0: always at its own.
    #[serde(default)]
    pub pace: f32,
    /// Key: "walk_side", "walk_front", "walk_back" and so on. Side looks right; left is its mirror picture.
    pub clips: BTreeMap<Name, SheetClip>,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct SheetClip {
    pub frames: Vec<u32>,
    pub fps: f32,
    #[serde(rename = "loop")]
    pub again: bool,
}

/// `room.json` of a flat room: pictures from back to front.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Layers {
    pub layers: Vec<Layer>,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Layer {
    pub file: String,
    pub at: [f32; 2],
    /// An actor whose feet are above this y is behind the layer. `None`: always behind the actors.
    pub baseline: Option<f32>,
    /// 1 moves with the room, less is farther away.
    pub drift: f32,
    /// Only shown while the object `of` has this state.
    pub of: Option<Name>,
    pub state: Option<Name>,
    /// More than 1: frames side by side in the file.
    pub frames: u32,
    pub fps: f32,
}
