//! The story as numbers: what `amiga-pack` makes of [`adv_contract::Story`] and `adv-rules` runs.
//!
//! One part, less than 64 KB; a "place" is a word that counts from its beginning. Rooms, actors, items, talks, scripts and vars have
//! the numbers of their order in the maps of `adv-contract` (by name), sounds and pieces of music too; verbs that of the story.
//! Objects are numbered through all rooms, room after room. States and texts that a var can hold share one list of names.
//! Speeds and sizes are in 1/256, times in ticks. What the tables hold is in [`Story`]'s functions and in `docs/AMIGA.md`.
//!
//! A block is a row of statements, see [`Op`], ended by 0. A block inside another one lies elsewhere and is named by its place.
//! An expression, see [`Ex`], is read from left to right with a stack: `var 3, number 0, more, 0`. Yes is 1, no is 0, a state or a
//! text is the number of its name.

use crate::{long, scene::Thing, word};

/// In place of a text, a thing or a talk: none.
pub const NONE: u16 = 0xffff;
/// In place of a small number: none.
pub const NO: u8 = 255;

/// Names of clips by number. `turn` and others that a story invents follow behind these.
pub const CLIPS: [&str; 7] = ["stand", "walk", "talk", "take", "low", "use", "shrug"];
pub const STAND: u8 = 0;
pub const WALK: u8 = 1;
pub const TALK: u8 = 2;

/// Statements. Behind the number of the statement: b a byte, w a word, e an expression, B the place of a block.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Op {
    /// The block is over.
    Over = 0,
    /// b who, w text
    Say = 1,
    /// b who, b flags (1 wait for it), w x, w y
    Walk = 2,
    /// b who, b flags (1 wait for it), w thing
    WalkNear = 3,
    /// b who, b facing
    Face = 4,
    /// b who, b clip, b flags (1 wait for it, 2 hold the last picture)
    Play = 5,
    /// b item
    Get = 6,
    /// b item
    Lose = 7,
    /// b var, e
    Set = 8,
    /// B then, B else (0: nothing), e
    If = 9,
    /// B body, e
    While = 10,
    /// b number of its memory, b count, B each
    Turns = 11,
    /// b number of its memory, b count, B each
    Any = 12,
    /// b who, b room, b facing, w x, w y
    Put = 13,
    /// b who
    Remove = 14,
    /// b who
    Hero = 15,
    /// b object, b name of the state
    State = 16,
    /// b object
    Show = 17,
    /// b object
    Hide = 18,
    /// w ticks
    Wait = 19,
    /// B
    Cutscene = 20,
    /// b script
    Start = 21,
    /// b script
    Stop = 22,
    /// b script
    Call = 23,
    /// b talk
    Talk = 24,
    EndTalk = 25,
    /// b sound
    Sound = 26,
    /// b piece, or 255 for silence
    Music = 27,
    /// w x, w y; x -32768: back to the hero
    Look = 28,
    /// b 1 to black or 0 back, w ticks
    Fade = 29,
    Return = 30,
    End = 31,
}

impl Op {
    pub const fn of(b: u8) -> Option<Op> {
        // SAFETY: the numbers have no gap.
        if b <= Op::End as u8 { Some(unsafe { core::mem::transmute::<u8, Op>(b) }) } else { None }
    }
}

/// Parts of an expression. Behind the number: b a byte, l four bytes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Ex {
    Over = 0,
    /// b, signed
    Small = 1,
    /// l, signed
    Number = 2,
    /// b var
    Var = 3,
    /// b item: whether one has it
    Has = 4,
    /// b object: the name of its state
    StateOf = 5,
    /// b actor, b room
    In = 6,
    /// b room
    Visited = 7,
    Not = 8,
    /// The two last values make one; the earlier one stands on the left.
    And = 9,
    Or = 10,
    Same = 11,
    Differs = 12,
    Less = 13,
    More = 14,
    Plus = 15,
    Minus = 16,
}

impl Ex {
    pub const fn of(b: u8) -> Option<Ex> {
        // SAFETY: the numbers have no gap.
        if b <= Ex::Minus as u8 { Some(unsafe { core::mem::transmute::<u8, Ex>(b) }) } else { None }
    }
}

/// The first 40 bytes; 32..40 are 0.
pub const HEAD: usize = 40;
pub const VERB: usize = 6;
pub const ACTOR: usize = 16;
pub const ITEM: usize = 4;
pub const ROOM: usize = 14;
pub const OBJECT: usize = 26;
pub const ANSWER: usize = 6;
pub const TALK_BYTES: usize = 6;
pub const OPTION: usize = 8;

/// Flags of an object.
pub const HIDDEN: u8 = 1;
pub const EXIT: u8 = 2;
/// Flags of an option.
pub const ONCE: u8 = 1;
pub const SILENT: u8 = 2;

#[derive(Clone, Copy)]
pub struct Story<'a>(pub &'a [u8]);

/// Where the tables begin: number of the word in the head.
#[derive(Clone, Copy)]
#[repr(usize)]
enum Table {
    Start = 12,
    Title = 14,
    Verbs = 16,
    Vars = 18,
    Actors = 20,
    Items = 22,
    Rooms = 24,
    Objects = 26,
    Talks = 28,
    Scripts = 30,
}

/// An actor as the story describes it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Actor {
    /// 0..2 text
    pub label: u16,
    /// 2..4 dots a second in 1/256, up to 255
    pub speed: u16,
    /// 4..8 0x00RRGGBB, of its words
    pub colour: u32,
    /// 8 or [`NO`]
    pub default_verb: u8,
    /// 9, 10 size for clicks, in dots at size 1
    pub wide: u8,
    pub tall: u8,
    /// 12..14 place of its answers
    pub answers: u16,
    /// 14..16 place of the lengths of its clips: ticks, a word for each of all clips
    pub clips: u16,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Room {
    /// 0..2 text, 2..4 dots
    pub label: u16,
    pub width: u16,
    /// 4..6, 6..8 blocks, 0: none
    pub enter: u16,
    pub leave: u16,
    /// 8..10 place of the floor, see [`Floor`], 10..12 of the sizes: a byte with their number, then y and size (words) of each
    pub floor: u16,
    pub sizes: u16,
    /// 12, 13 number of the first object, and how many
    pub first: u8,
    pub objects: u8,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Object {
    /// 0..2 text
    pub label: u16,
    /// 2..10 where it is clicked
    pub x: i16,
    pub y: i16,
    pub w: i16,
    pub h: i16,
    /// 10..14 where one stands for it, 14 and looks
    pub stand: (i16, i16),
    pub facing: u8,
    /// 15 name of the state it begins with, 16 flags, 17 verb or [`NO`]
    pub state: u8,
    pub flags: u8,
    pub default_verb: u8,
    /// 18..20 place of its answers
    pub answers: u16,
    /// 20, 21, 22..26 of an exit: room, facing, spot
    pub to: u8,
    pub to_facing: u8,
    pub at: (i16, i16),
}

/// An answer: 0 verb ([`NO`] ends the list), 2..4 thing or [`NONE`], 4..6 block.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Answer {
    pub verb: u8,
    pub with: Thing,
    pub body: u16,
}

/// An option of a talk: 0..2 text, 2..4 place of its condition (0: always), 4..6 block, 6 flags. Its number counts through all talks:
/// that is how a game remembers what was said once.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Choice {
    pub text: u16,
    pub when: u16,
    pub body: u16,
    pub flags: u8,
}

impl<'a> Story<'a> {
    fn place(&self, t: Table) -> usize {
        word(self.0, t as usize) as usize
    }
    fn row(&self, t: Table, size: usize, nr: u8) -> &'a [u8] {
        &self.0[self.place(t) + nr as usize * size..][..size]
    }
    pub fn hero(&self) -> u8 {
        self.0[0]
    }
    pub fn verbs(&self) -> u8 {
        self.0[1]
    }
    pub fn vars(&self) -> u8 {
        self.0[2]
    }
    pub fn actors(&self) -> u8 {
        self.0[3]
    }
    pub fn items(&self) -> u8 {
        self.0[4]
    }
    pub fn rooms(&self) -> u8 {
        self.0[5]
    }
    pub fn objects(&self) -> u8 {
        self.0[6]
    }
    pub fn talks(&self) -> u8 {
        self.0[7]
    }
    pub fn scripts(&self) -> u8 {
        self.0[8]
    }
    /// How many `turns` and `any` there are, the last answers of the verbs included.
    pub fn memories(&self) -> u8 {
        self.0[9]
    }
    /// How many options all talks have together.
    pub fn options(&self) -> u8 {
        self.0[10]
    }
    pub fn clips(&self) -> u8 {
        self.0[11]
    }
    pub fn start(&self) -> u16 {
        word(self.0, Table::Start as usize)
    }
    pub fn title(&self) -> u16 {
        word(self.0, Table::Title as usize)
    }
    /// Text of a verb, of the word before the second thing ([`NONE`]: it takes none), and the place of its last answers: memory,
    /// count, blocks, as behind [`Op::Turns`].
    pub fn verb(&self, nr: u8) -> (u16, u16, u16) {
        let b = self.row(Table::Verbs, VERB, nr);
        (word(b, 0), word(b, 2), word(b, 4))
    }
    /// What a var holds at the beginning.
    pub fn var(&self, nr: u8) -> i32 {
        long(self.row(Table::Vars, 4, nr), 0) as i32
    }
    pub fn actor(&self, nr: u8) -> Actor {
        let b = self.row(Table::Actors, ACTOR, nr);
        Actor {
            label: word(b, 0),
            speed: word(b, 2),
            colour: long(b, 4),
            default_verb: b[8],
            wide: b[9],
            tall: b[10],
            answers: word(b, 12),
            clips: word(b, 14),
        }
    }
    /// Text of an item, and the place of its answers.
    pub fn item(&self, nr: u8) -> (u16, u16) {
        let b = self.row(Table::Items, ITEM, nr);
        (word(b, 0), word(b, 2))
    }
    pub fn room(&self, nr: u8) -> Room {
        let b = self.row(Table::Rooms, ROOM, nr);
        Room {
            label: word(b, 0),
            width: word(b, 2),
            enter: word(b, 4),
            leave: word(b, 6),
            floor: word(b, 8),
            sizes: word(b, 10),
            first: b[12],
            objects: b[13],
        }
    }
    pub fn object(&self, nr: u8) -> Object {
        let b = self.row(Table::Objects, OBJECT, nr);
        let int = |at| word(b, at) as i16;
        Object {
            label: word(b, 0),
            x: int(2),
            y: int(4),
            w: int(6),
            h: int(8),
            stand: (int(10), int(12)),
            facing: b[14],
            state: b[15],
            flags: b[16],
            default_verb: b[17],
            answers: word(b, 18),
            to: b[20],
            to_facing: b[21],
            at: (int(22), int(24)),
        }
    }
    /// The answers whose list begins at this place.
    pub fn answers(self, place: u16) -> impl Iterator<Item = Answer> + 'a {
        (0..).map_while(move |i| {
            let b = &self.0[place as usize + i * ANSWER..];
            (b[0] != NO).then(|| Answer { verb: b[0], with: Thing(word(b, 2)), body: word(b, 4) })
        })
    }
    /// Its first block (0: none), the number of its first option and how many there are.
    pub fn talk(&self, nr: u8) -> (u16, u8, u8) {
        let b = self.row(Table::Talks, TALK_BYTES, nr);
        (word(b, 0), b[2], b[3])
    }
    /// Option `i` of a talk.
    pub fn choice(&self, talk: u8, i: u8) -> Choice {
        let b = self.row(Table::Talks, TALK_BYTES, talk);
        let b = &self.0[word(b, 4) as usize + i as usize * OPTION..][..OPTION];
        Choice { text: word(b, 0), when: word(b, 2), body: word(b, 4), flags: b[6] }
    }
    pub fn script(&self, nr: u8) -> u16 {
        word(self.row(Table::Scripts, 2, nr), 0)
    }
    pub fn floor(self, room: u8) -> Floor<'a> {
        Floor(&self.0[self.room(room).floor as usize..])
    }
}

/// Where one can walk, worked out by the packer from the same outlines as on the PC. Spots are in 1/16 dots.
///
/// 0 walks, 1 holes, 2 corners, 3 rims, then the outlines, walks first: a byte with the number of their points, a 0, the points
/// (two words each); then the corners at which a shortest way can turn (two words each); then for each pair of corners a byte:
/// the corner to go to next on the way from the one to the other, or 255; if their number is odd in all, a 0; then for each
/// pair a word: the length of that way in 1/16 dots; then the rims: pieces of outlines along which one can walk (four words).
#[derive(Clone, Copy)]
pub struct Floor<'a>(pub &'a [u8]);

/// All texts: 0..2 their number `n`, 2..4 0, then `n + 1` places (words, from the beginning of the letters), then the letters.
///
/// Labels are plain. A line that is spoken is already broken: 10 begins a new row, 12 the next part, which is shown when the
/// part before it is over. A part stays for `max(60, (120 + 11 * letters + 3) / 4)` ticks; a 10 counts as a letter, for on the PC
/// there is a space.
#[derive(Clone, Copy)]
pub struct Words<'a>(pub &'a [u8]);

pub const NEW_ROW: u8 = 10;
pub const NEXT_PART: u8 = 12;

impl<'a> Words<'a> {
    pub fn text(&self, nr: u16) -> &'a [u8] {
        let count = word(self.0, 0) as usize;
        let at = |i: usize| 4 + (count + 1) * 2 + word(self.0, 4 + i * 2) as usize;
        &self.0[at(nr as usize)..at(nr as usize + 1)]
    }
    pub fn part(&self, nr: u16, part: u8) -> Option<&'a [u8]> {
        self.text(nr).split(|b| *b == NEXT_PART).nth(part as usize)
    }
}

/// How long a part of a line is shown.
pub fn part_ticks(part: &[u8]) -> u32 {
    ((120 + 11 * part.len() as u32 + 3) / 4).max(60)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The PC shows words for `max(1.2, 0.6 + 0.055 * letters)` seconds.
    #[test]
    fn words_stay_as_long_as_on_the_pc() {
        for n in 0..200u32 {
            let pc = (0.6 + 0.055 * n as f64).max(1.2);
            assert_eq!(part_ticks(&vec![b'a'; n as usize]), (pc * 50.0 - 1e-9).ceil() as u32, "{n} letters");
        }
    }
}
