//! All that changes while a game runs. Everything here is saved.
use adv_contract::*;
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet};

/// Where a block stands in the story.
#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Root {
    Start,
    Script(Name),
    Enter(Name),
    Leave(Name),
    Object { room: Name, object: Name, answer: usize },
    Actor { actor: Name, answer: usize },
    Item { item: Name, answer: usize },
    Fallback { verb: Name, turn: usize },
    Open(Name),
    Option { talk: Name, option: usize },
}

impl Root {
    pub fn block<'a>(&self, story: &'a Story) -> Option<&'a Block> {
        let answer = |list: &'a [Answer], i: usize| list.get(i).map(|a| &a.body);
        match self {
            Root::Start => Some(&story.start),
            Root::Script(n) => story.scripts.get(n),
            Root::Enter(r) => story.rooms.get(r).map(|r| &r.enter),
            Root::Leave(r) => story.rooms.get(r).map(|r| &r.leave),
            Root::Object { room, object, answer: i } => answer(&story.rooms.get(room)?.objects.get(object)?.answers, *i),
            Root::Actor { actor, answer: i } => answer(&story.actors.get(actor)?.answers, *i),
            Root::Item { item, answer: i } => answer(&story.items.get(item)?.answers, *i),
            Root::Fallback { verb, turn } => story.fallback.get(verb)?.get(*turn),
            Root::Open(t) => story.talks.get(t).map(|t| &t.open),
            Root::Option { talk, option } => story.talks.get(talk)?.options.get(*option).map(|o| &o.body),
        }
    }

    pub fn room(&self) -> Option<&Name> {
        match self {
            Root::Enter(r) | Root::Leave(r) | Root::Object { room: r, .. } => Some(r),
            _ => None,
        }
    }

    /// A number that changes when the block does. For talks it covers the whole talk, as its options are shown by number.
    pub fn print(&self, story: &Story) -> Option<u64> {
        let text = match self {
            Root::Open(t) | Root::Option { talk: t, .. } => serde_json::to_string(story.talks.get(t)?),
            _ => serde_json::to_string(self.block(story)?),
        };
        Some(text.ok()?.bytes().fold(0xcbf29ce484222325, |h, b| (h ^ b as u64).wrapping_mul(0x100000001b3)))
    }

    /// The same, but the answer of this number.
    fn numbered(&self, nr: usize) -> Root {
        let mut root = self.clone();
        match &mut root {
            Root::Object { answer: n, .. }
            | Root::Actor { answer: n, .. }
            | Root::Item { answer: n, .. }
            | Root::Fallback { turn: n, .. } => *n = nr,
            _ => {}
        }
        root
    }

    /// Where the block with this print is now. Answers have only a number, and another one may have been written above them.
    pub fn found_again(&self, story: &Story, print: u64) -> Result<Root, String> {
        let same = |r: &Root| r.print(story) == Some(print);
        if same(self) {
            return Ok(self.clone());
        }
        // Without a number, for people: the old one would name an answer that has nothing to do with it.
        let bare = self.numbered(usize::MAX);
        let mut others = (0..).map(|n| self.numbered(n)).take_while(|r| bare != *self && r.block(story).is_some());
        others.find(same).ok_or_else(|| bare.describe(story))
    }

    /// For people: where to look in the story.
    pub fn describe(&self, story: &Story) -> String {
        let on = |list: Option<&Vec<Answer>>, i: usize| match list.and_then(|l| l.get(i)) {
            Some(Answer { verb, with: Some(w), .. }) => format!(", on {verb} with {w}"),
            Some(a) => format!(", on {}", a.verb),
            None => String::new(),
        };
        match self {
            Root::Start => "the start of the story".into(),
            Root::Script(n) => format!("script {n}"),
            Root::Enter(r) => format!("room {r}, enter"),
            Root::Leave(r) => format!("room {r}, leave"),
            Root::Object { room, object, answer } => {
                let list = story.rooms.get(room).and_then(|r| r.objects.get(object)).map(|o| &o.answers);
                format!("room {room}, object {object}{}", on(list, *answer))
            }
            Root::Actor { actor, answer } => format!("actor {actor}{}", on(story.actors.get(actor).map(|a| &a.answers), *answer)),
            Root::Item { item, answer } => format!("item {item}{}", on(story.items.get(item).map(|a| &a.answers), *answer)),
            Root::Fallback { verb, .. } => format!("fallback for {verb}"),
            Root::Open(t) => format!("talk {t}, open"),
            Root::Option { talk, option } => {
                let line = story.talks.get(talk).and_then(|t| t.options.get(*option)).map_or("", |o| &o.line.text);
                format!("talk {talk}, option \"{line}\"")
            }
        }
    }
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Target {
    pub room: Name,
    pub at: Spot,
    pub facing: Facing,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Frame {
    /// `path` leads from the root block to an inner one: statement, then which of its blocks. `cut` marks a cutscene.
    Block {
        root: Root,
        path: Vec<(usize, usize)>,
        at: usize,
        cut: Option<u64>,
    },
    Talk {
        talk: Name,
        opened: bool,
    },
    /// What the player asked for: walk there, then answer. `went`: where the last walk was to end, and where the target stood
    /// then.
    Act {
        verb: Option<Name>,
        target: Name,
        with: Option<Name>,
        #[serde(default)]
        tries: u8,
        #[serde(default)]
        went: Option<(Spot, Spot)>,
    },
    /// Changes an actor's room, or with `to: None` makes them the hero. `left`: the old room's `leave` has run.
    Move {
        who: Name,
        to: Option<Target>,
        left: bool,
    },
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Wait {
    No,
    Time(f32),
    Line(u64),
    Walk(Name, u64),
    Clip(Name, u64),
    Fade,
    /// The options on offer.
    Choice(Vec<usize>),
    /// Until the `enter` script of a new room lets go: it is not in a cutscene and nobody speaks in it.
    Enter(u64),
    /// Until nobody else has a cutscene or a talk.
    Turn,
    /// Until this actor is not needed for the words of a script that goes first.
    Voice(Name),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub enum Kind {
    Start,
    /// The player's last action. The next one ends it.
    Player,
    /// `enter` of the room shown. Ends when the hero leaves.
    Room,
    /// Begun with `Start`.
    Side,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Thread {
    pub id: u64,
    pub kind: Kind,
    pub name: Option<Name>,
    pub frames: Vec<Frame>,
    pub wait: Wait,
}

impl Thread {
    pub fn cut(&self) -> Option<u64> {
        self.frames.iter().find_map(|f| if let Frame::Block { cut, .. } = f { *cut } else { None })
    }

    /// In a cutscene, a talk or on the way out of a room: the player can not walk away.
    pub fn holds(&self) -> bool {
        self.cut().is_some() || self.frames.iter().any(|f| matches!(f, Frame::Talk { .. } | Frame::Move { left: true, .. }))
    }

    pub fn root(&self) -> Option<&Root> {
        self.frames.iter().rev().find_map(|f| if let Frame::Block { root, .. } = f { Some(root) } else { None })
    }

    /// The room whose objects are meant first.
    pub fn room(&self) -> Option<&Name> {
        self.frames.iter().rev().find_map(|f| if let Frame::Block { root, .. } = f { root.room() } else { None })
    }
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Walk {
    pub id: u64,
    /// The script that ordered it, 0 for a click on the floor.
    #[serde(default)]
    pub by: u64,
    pub path: Vec<Spot>,
    pub arrive: Option<Facing>,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Clip {
    pub id: u64,
    pub by: u64,
    pub name: Name,
    pub time: f32,
    pub hold: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Body {
    pub room: Option<Name>,
    pub at: Spot,
    pub facing: Facing,
    pub walk: Option<Walk>,
    pub clip: Option<Clip>,
    pub shown: Name,
    pub shown_time: f32,
    #[serde(default)]
    pub stride: f32,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Thing {
    pub state: Name,
    pub hidden: bool,
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Speech {
    pub id: u64,
    pub by: u64,
    pub who: Name,
    pub line: Line,
    pub time: f32,
    pub length: f32,
    /// False: said in another room.
    pub heard: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Fade {
    pub now: f32,
    pub goal: f32,
    pub rate: f32,
    pub by: u64,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct State {
    pub hero: Name,
    pub room: Name,
    pub actors: BTreeMap<Name, Body>,
    /// "room/object", only those that a script has changed.
    pub objects: BTreeMap<String, Thing>,
    pub items: Vec<Name>,
    pub vars: BTreeMap<Name, Value>,
    /// Options that are gone.
    pub used: BTreeSet<String>,
    pub turns: BTreeMap<u32, usize>,
    pub chance: BTreeMap<u32, usize>,
    pub fallback: BTreeMap<Name, usize>,
    pub visited: BTreeSet<Name>,
    /// The room whose first `enter` still runs: not yet "visited".
    pub fresh: Option<Name>,
    pub threads: Vec<Thread>,
    pub speech: Vec<Speech>,
    pub next: u64,
    pub random: u64,
    pub look: Option<Spot>,
    pub look_by: u64,
    pub fade: Fade,
    pub music: Option<Name>,
    pub ended: bool,
    pub events: Vec<Event>,
}

#[derive(Serialize, Deserialize)]
pub struct Saved {
    pub format: u32,
    pub title: String,
    pub prints: Vec<(Root, u64)>,
    pub state: State,
}
