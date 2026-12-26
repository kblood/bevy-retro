//! The story and its words as numbers, see `ami_contract::story`.

use crate::{Kind, Made, Res, floor};
use adv_contract::{Block, Expr, Facing, Name, Op as Two, Place, RoomKind, Stmt, Story, Value};
use adv_script::{actor_key, item_key, joiner_key, object_key, title_key, verb_key};
use adv_view::{
    art::{Art, sheet_clips},
    letters::{self, Face},
};
use ami_contract::{
    panel,
    scene::{ACTORS, CHOICES, ITEMS, OBJECTS, Thing},
    story::{self, CLIPS, EXIT, Ex, HIDDEN, NEW_ROW, NEXT_PART, NO, NONE, ONCE, Op, SILENT},
};
use std::collections::{BTreeMap, BTreeSet, HashMap};

/// How wide spoken words may be, as on the PC.
const SPOKEN: i32 = 210;

/// All blocks that something begins with.
fn roots(story: &Story) -> Vec<&Block> {
    let mut all = vec![&story.start];
    for r in story.rooms.values() {
        all.extend([&r.enter, &r.leave]);
        all.extend(r.objects.values().flat_map(|o| &o.answers).map(|a| &a.body));
    }
    all.extend(story.items.values().flat_map(|i| &i.answers).map(|a| &a.body));
    all.extend(story.actors.values().flat_map(|a| &a.answers).map(|a| &a.body));
    all.extend(story.scripts.values());
    all.extend(story.talks.values().flat_map(|t| t.options.iter().map(|o| &o.body).chain([&t.open])));
    all.extend(story.fallback.values().flatten());
    all
}

/// Every statement of the story, also those inside of others.
pub fn every<'a>(story: &'a Story, f: &mut dyn FnMut(&'a Stmt)) {
    fn go<'a>(block: &'a Block, f: &mut dyn FnMut(&'a Stmt)) {
        for s in block {
            f(s);
            match s {
                Stmt::If { then, other, .. } => [then, other].into_iter().for_each(|b| go(b, f)),
                Stmt::While { body, .. } | Stmt::Cutscene(body) => go(body, f),
                Stmt::Turns { blocks, .. } | Stmt::Any { blocks, .. } => blocks.iter().for_each(|b| go(b, f)),
                _ => {}
            }
        }
    }
    roots(story).into_iter().for_each(|b| go(b, f));
}

/// The names behind the numbers. Everything that is a map in the story is in the order of the alphabet.
#[derive(Clone, Debug, Default)]
pub struct Names {
    pub verbs: Vec<Name>,
    pub vars: Vec<Name>,
    pub actors: Vec<Name>,
    pub items: Vec<Name>,
    pub rooms: Vec<Name>,
    /// Through all rooms, room after room.
    pub objects: Vec<Name>,
    pub talks: Vec<Name>,
    pub scripts: Vec<Name>,
    /// States and what vars hold as text.
    pub states: Vec<Name>,
    /// Those of [`CLIPS`], then what else the story plays.
    pub clips: Vec<Name>,
    pub sounds: Vec<Name>,
    pub music: Vec<Name>,
    /// `turns` and `any` by their number in the story.
    pub memories: Vec<u32>,
}

impl Names {
    pub fn new(story: &Story) -> Names {
        let (mut states, mut clips) = (BTreeSet::new(), BTreeSet::new());
        let (mut sounds, mut music, mut memories) = (BTreeSet::new(), BTreeSet::new(), BTreeSet::new());
        fn texts(e: &Expr, all: &mut BTreeSet<Name>) {
            match e {
                Expr::Is(Value::Text(t)) => {
                    all.insert(t.clone());
                }
                Expr::Not(e) => texts(e, all),
                Expr::Two { a, b, .. } => [a, b].into_iter().for_each(|e| texts(e, all)),
                _ => {}
            }
        }
        states.extend(story.rooms.values().flat_map(|r| r.objects.values()).map(|o| o.state.clone()));
        states.extend(story.vars.values().filter_map(|v| if let Value::Text(t) = v { Some(t.clone()) } else { None }));
        story.talks.values().flat_map(|t| &t.options).filter_map(|o| o.when.as_ref()).for_each(|e| texts(e, &mut states));
        every(story, &mut |s| match s {
            Stmt::State { to, .. } => {
                states.insert(to.clone());
            }
            Stmt::Set { to: e, .. } | Stmt::If { when: e, .. } | Stmt::While { when: e, .. } => texts(e, &mut states),
            Stmt::Play { clip, .. } if !CLIPS.contains(&clip.as_str()) => {
                clips.insert(clip.clone());
            }
            Stmt::Sound(n) => {
                sounds.insert(n.clone());
            }
            Stmt::Music(Some(n)) => {
                music.insert(n.clone());
            }
            Stmt::Turns { id, .. } | Stmt::Any { id, .. } => {
                memories.insert(*id);
            }
            _ => {}
        });
        let list = |s: BTreeSet<Name>| s.into_iter().collect::<Vec<_>>();
        Names {
            verbs: story.verbs.iter().map(|v| v.id.clone()).collect(),
            vars: story.vars.keys().cloned().collect(),
            actors: story.actors.keys().cloned().collect(),
            items: story.items.keys().cloned().collect(),
            rooms: story.rooms.keys().cloned().collect(),
            objects: story.rooms.values().flat_map(|r| r.objects.keys().cloned()).collect(),
            talks: story.talks.keys().cloned().collect(),
            scripts: story.scripts.keys().cloned().collect(),
            states: list(states),
            clips: CLIPS.iter().map(|c| c.to_string()).chain(clips).collect(),
            sounds: list(sounds),
            music: list(music),
            memories: memories.into_iter().collect(),
        }
    }

    /// The number of a name in one of the lists.
    pub fn nr(list: &[Name], name: &str) -> Res<u8> {
        let at = list.iter().position(|n| n == name).ok_or_else(|| format!("nothing here is called `{name}`"))?;
        Ok(u8::try_from(at).ok().filter(|n| *n != NO).ok_or("more than 255 of a kind")?)
    }

    pub fn thing(&self, name: &str) -> Res<Thing> {
        let kinds = [(&self.objects, Thing::object as fn(u8) -> Thing), (&self.items, Thing::item), (&self.actors, Thing::actor)];
        let found = kinds.iter().find(|(list, _)| list.iter().any(|n| n == name));
        let (list, thing) = found.ok_or_else(|| format!("no thing is called `{name}`"))?;
        Ok(thing(Names::nr(list, name)?))
    }
}

/// Letters beyond ASCII, in the order in which they were met; the first has the code 127.
#[derive(Clone, Debug, Default)]
pub struct Codes(pub Vec<char>);

impl Codes {
    fn code(&mut self, c: char) -> Res<u8> {
        Ok(match c {
            ' '..='~' => c as u8,
            '\u{a0}' => b' ',
            '\n' => NEW_ROW,
            '\u{c}' => NEXT_PART,
            _ => {
                let at = self.0.iter().position(|k| *k == c).unwrap_or_else(|| {
                    self.0.push(c);
                    self.0.len() - 1
                });
                u8::try_from(127 + at).map_err(|_| "more than 128 letters beyond ASCII")?
            }
        })
    }
}

/// What the pictures of an actor say about them, as the PC tells it to `adv-core`.
#[derive(Clone, Debug)]
pub struct Told {
    pub wide: f32,
    pub tall: f32,
    /// Seconds.
    pub clips: BTreeMap<Name, f32>,
}

pub fn told(story: &Story, art: &mut Art) -> BTreeMap<Name, Told> {
    let one = |a: &Name| {
        let f = art.figure(story, a);
        (a.clone(), Told { wide: f.wide, tall: f.tall, clips: sheet_clips(&f.sheet) })
    };
    story.actors.keys().map(one).collect()
}

/// Seconds as ticks: how many must go by until so much time is over.
pub fn ticks(seconds: f32) -> u16 {
    (seconds as f64 * 50.0 - 1e-3).ceil().clamp(0.0, 65535.0) as u16
}

fn int(v: f32) -> Res<i16> {
    let n = v.round();
    if n.abs() > 32000.0 { Err(format!("{v} is too far away").into()) } else { Ok(n as i16) }
}

fn facing(f: Facing) -> u8 {
    match f {
        Facing::Front => 0,
        Facing::Back => 1,
        Facing::Left => 2,
        Facing::Right => 3,
    }
}

/// Bytes, with the words the way round that a 68000 likes.
#[derive(Default)]
struct Bytes(Vec<u8>);
impl Bytes {
    fn b(mut self, n: u8) -> Self {
        self.0.push(n);
        self
    }
    fn w(mut self, n: u16) -> Self {
        self.0.extend(n.to_be_bytes());
        self
    }
    fn i(self, v: f32) -> Res<Self> {
        Ok(self.w(int(v)? as u16))
    }
    fn all(mut self, more: Vec<u8>) -> Self {
        self.0.extend(more);
        self
    }
}

pub struct Packed {
    pub story: Vec<u8>,
    /// The words in the language of the files.
    pub words: Vec<u8>,
    pub names: Names,
    pub codes: Codes,
    /// The words of each other language of the story, by code, in the order of `Story::languages` (from the second one).
    pub translated: Vec<(String, Vec<u8>)>,
}

impl Packed {
    pub fn parts(&self) -> [Made; 2] {
        let one = |kind, name: &str, bytes: &Vec<u8>| Made { kind, id: 0, sub: 0, name: name.into(), bytes: bytes.clone(), only: None };
        [one(Kind::Story, "story", &self.story), one(Kind::Words, "words", &self.words)]
    }

    /// The words of the other languages, one part each. The id is the place of the language in `Story::languages`, from 1; the
    /// same story text has the same number in all of them.
    pub fn translations(&self) -> Vec<Made> {
        let part = |(i, (code, bytes)): (usize, &(String, Vec<u8>))| Made {
            kind: Kind::Words,
            id: i as u8 + 1,
            sub: 0,
            name: format!("words {code}"),
            bytes: bytes.clone(),
            only: None,
        };
        self.translated.iter().enumerate().map(part).collect()
    }
}

struct Packer<'a> {
    story: &'a Story,
    names: Names,
    out: Vec<u8>,
    codes: Codes,
    /// Each text of the words, once in the language of the files and once in each other language of the story: a text is found
    /// by its number in all of them.
    texts: Vec<Vec<Vec<u8>>>,
    /// The translations of the other languages, in the order of `Story::languages`; a text without one is the source text.
    others: Vec<BTreeMap<String, String>>,
    /// Blocks, expressions and lists that are written already: the same bytes need not lie there twice.
    seen: HashMap<Vec<u8>, u16>,
}

/// One table of words: how many, then where each begins, then the letters of all of them.
fn table(texts: &[&[u8]]) -> Res<Vec<u8>> {
    let mut words = Bytes::default().w(u16::try_from(texts.len())?).w(0);
    let mut at = 0usize;
    for t in texts.iter().copied().chain([&[][..]]) {
        words = words.w(u16::try_from(at).map_err(|_| "more than 64 KB of words")?);
        at += t.len();
    }
    Ok(words.all(texts.concat()).0)
}

pub fn pack(story: &Story, told: &BTreeMap<Name, Told>) -> Res<Packed> {
    check(story)?;
    let codes = story.languages();
    let others: Vec<BTreeMap<String, String>> = codes.iter().skip(1).map(|c| story.texts.get(c).cloned().unwrap_or_default()).collect();
    let mut p = Packer {
        story,
        names: Names::new(story),
        out: vec![0; story::HEAD],
        codes: Codes::default(),
        texts: vec![],
        others,
        seen: HashMap::new(),
    };
    p.whole(told)?;
    let words = table(&column(&p.texts, 0))?;
    let mut translated = vec![];
    for (lang, code) in codes.iter().enumerate().skip(1) {
        translated.push((code.clone(), table(&column(&p.texts, lang))?));
    }
    Ok(Packed { story: p.out, words, names: p.names, codes: p.codes, translated })
}

/// The words of one language, in the order of the texts.
fn column(texts: &[Vec<Vec<u8>>], lang: usize) -> Vec<&[u8]> {
    texts.iter().map(|t| t[lang].as_slice()).collect()
}

/// A spoken text as the PC breaks it: parts, and rows within each part, joined by form feeds.
fn broken(text: &str) -> String {
    let rows = |p: &String| letters::balanced(Face::Big, p, SPOKEN).join("\n");
    let parts: Vec<String> = letters::parts(text).iter().map(rows).collect();
    parts.join("\u{c}")
}

/// What has no place on the Amiga.
fn check(story: &Story) -> Res<()> {
    let no = |bad: bool, why: String| if bad { Err(why) } else { Ok(()) };
    no(story.verbs.first().is_none_or(|v| v.id != "look"), "the first verb must be `look`: the right button has it".into())?;
    no(story.verbs.get(1).is_none_or(|v| v.id != "use"), "the second verb must be `use`: things are put together with it".into())?;
    no(story.verbs.len() > 4, "the panel has place for four verbs".into())?;
    no(story.items.len() > ITEMS, format!("more than {ITEMS} items"))?;
    no(story.languages().len() > panel::LANGUAGES, format!("more than {} languages: the panel has rows for their flags", panel::LANGUAGES))?;
    no(story.rooms.values().map(|r| r.objects.len()).sum::<usize>() > OBJECTS, format!("more than {OBJECTS} objects"))?;
    for (name, r) in &story.rooms {
        no(r.kind != RoomKind::Flat, format!("room {name} is one in space, the Amiga knows only dots"))?;
        let others = crate::cast(story).iter().filter(|c| c.1 == *name && c.0 != story.hero).count();
        no(others >= ACTORS, format!("more than {ACTORS} people can meet in room {name}"))?;
    }
    for (name, t) in &story.talks {
        no(t.options.len() > CHOICES, format!("talk {name} has more than {CHOICES} options"))?;
    }
    Ok(())
}

impl Packer<'_> {
    /// A text the player reads, by its key (as on the PC): the number of the entry that holds it in every language.
    fn text(&mut self, key: &str, source: &str) -> Res<u16> {
        self.put(key, source, false)
    }

    /// Words that somebody speaks: broken into parts and rows as on the PC.
    fn line(&mut self, key: &str, source: &str) -> Res<u16> {
        self.put(key, source, true)
    }

    fn put(&mut self, key: &str, source: &str, spoken: bool) -> Res<u16> {
        let entries = self.variants(key, source, spoken)?;
        let at = self.texts.iter().position(|t| *t == entries).unwrap_or_else(|| {
            self.texts.push(entries);
            self.texts.len() - 1
        });
        Ok(u16::try_from(at)?)
    }

    /// The text in the language of the files, then in each other language; a language without it has the source text.
    fn variants(&mut self, key: &str, source: &str, spoken: bool) -> Res<Vec<Vec<u8>>> {
        let mut texts = vec![source.to_owned()];
        for other in &self.others {
            texts.push(other.get(key).map_or(source, String::as_str).to_owned());
        }
        let mut out = vec![];
        for text in texts {
            let text = if spoken { broken(&text) } else { text };
            out.push(text.chars().map(|c| self.codes.code(c)).collect::<Res<Vec<u8>>>()?);
        }
        Ok(out)
    }

    /// Writes bytes behind all others, or finds the same ones, and tells where they are.
    fn place(&mut self, bytes: Vec<u8>) -> Res<u16> {
        if let Some(at) = self.seen.get(&bytes) {
            return Ok(*at);
        }
        let at = u16::try_from(self.out.len()).map_err(|_| "the story is larger than 64 KB")?;
        self.out.extend(&bytes);
        self.seen.insert(bytes, at);
        Ok(at)
    }

    fn block(&mut self, block: &Block) -> Res<u16> {
        let mut bytes = vec![];
        for s in block {
            bytes.extend(self.statement(s)?);
        }
        bytes.push(Op::Over as u8);
        self.place(bytes)
    }

    /// 0 for one in which nothing happens.
    fn perhaps(&mut self, block: &Block) -> Res<u16> {
        if block.is_empty() { Ok(0) } else { self.block(block) }
    }

    fn turns(&mut self, op: Op, id: u32, blocks: &[Block]) -> Res<Vec<u8>> {
        let nr = self.names.memories.iter().position(|m| *m == id).unwrap_or(0);
        let mut out = Bytes::default().b(op as u8).all(self.memory(nr, blocks)?);
        Ok(std::mem::take(&mut out.0))
    }
    /// The number of a memory, how many blocks, and where they are.
    fn memory(&mut self, nr: usize, blocks: &[Block]) -> Res<Vec<u8>> {
        let mut out = Bytes::default().b(u8::try_from(nr).map_err(|_| "more than 255 `turns`")?).b(u8::try_from(blocks.len())?);
        for b in blocks {
            out = out.w(self.block(b)?);
        }
        Ok(out.0)
    }

    fn statement(&mut self, s: &Stmt) -> Res<Vec<u8>> {
        let one = |op: Op| Bytes::default().b(op as u8);
        let n = self.names.clone();
        let actor = |who: &Name| Names::nr(&n.actors, who);
        Ok(match s {
            Stmt::Say { who, line } => one(Op::Say).b(actor(who)?).w(self.line(&line.key, &line.text)?),
            Stmt::Walk { who, to: Place::Spot(s), wait } => one(Op::Walk).b(actor(who)?).b(*wait as u8).i(s.x)?.i(s.y)?,
            Stmt::Walk { who, to: Place::Near(to), wait } => one(Op::WalkNear).b(actor(who)?).b(*wait as u8).w(n.thing(to)?.0),
            Stmt::Face { who, to } => one(Op::Face).b(actor(who)?).b(facing(*to)),
            Stmt::Play { who, clip, hold, wait } => {
                one(Op::Play).b(actor(who)?).b(Names::nr(&n.clips, clip)?).b(*wait as u8 | (*hold as u8) << 1)
            }
            Stmt::Get(item) => one(Op::Get).b(Names::nr(&n.items, item)?),
            Stmt::Lose(item) => one(Op::Lose).b(Names::nr(&n.items, item)?),
            Stmt::Set { var, to } => one(Op::Set).b(Names::nr(&n.vars, var)?).all(self.sum(to)?),
            Stmt::If { when, then, other } => {
                let when = self.sum(when)?;
                one(Op::If).w(self.block(then)?).w(self.perhaps(other)?).all(when)
            }
            Stmt::While { when, body } => {
                let when = self.sum(when)?;
                one(Op::While).w(self.block(body)?).all(when)
            }
            Stmt::Turns { id, blocks } => return self.turns(Op::Turns, *id, blocks),
            Stmt::Any { id, blocks } => return self.turns(Op::Any, *id, blocks),
            Stmt::Put { who, room, at, facing: f } => {
                one(Op::Put).b(actor(who)?).b(Names::nr(&n.rooms, room)?).b(facing(*f)).i(at.x)?.i(at.y)?
            }
            Stmt::Remove(who) => one(Op::Remove).b(actor(who)?),
            Stmt::Hero(who) => one(Op::Hero).b(actor(who)?),
            Stmt::State { object, to } => one(Op::State).b(Names::nr(&n.objects, object)?).b(Names::nr(&n.states, to)?),
            Stmt::Show(object) => one(Op::Show).b(Names::nr(&n.objects, object)?),
            Stmt::Hide(object) => one(Op::Hide).b(Names::nr(&n.objects, object)?),
            Stmt::Wait(seconds) => one(Op::Wait).w(ticks(*seconds).max(1)),
            Stmt::Cutscene(body) => one(Op::Cutscene).w(self.block(body)?),
            Stmt::Start(name) => one(Op::Start).b(Names::nr(&n.scripts, name)?),
            Stmt::Stop(name) => one(Op::Stop).b(Names::nr(&n.scripts, name)?),
            Stmt::Call(name) => one(Op::Call).b(Names::nr(&n.scripts, name)?),
            Stmt::Talk(name) => one(Op::Talk).b(Names::nr(&n.talks, name)?),
            Stmt::EndTalk => one(Op::EndTalk),
            Stmt::Sound(name) => one(Op::Sound).b(Names::nr(&n.sounds, name)?),
            Stmt::Music(name) => one(Op::Music).b(name.as_ref().map_or(Ok(NO), |m| Names::nr(&n.music, m))?),
            Stmt::Look(Some(s)) => one(Op::Look).i(s.x)?.i(s.y)?,
            Stmt::Look(None) => one(Op::Look).w(0x8000).w(0),
            Stmt::Fade { out, seconds } => one(Op::Fade).b(*out as u8).w(ticks(*seconds)),
            Stmt::Return => one(Op::Return),
            Stmt::End => one(Op::End),
        }
        .0)
    }

    /// An expression with its end.
    fn sum(&self, e: &Expr) -> Res<Vec<u8>> {
        let mut out = vec![];
        self.terms(e, &mut out)?;
        out.push(Ex::Over as u8);
        Ok(out)
    }
    fn terms(&self, e: &Expr, out: &mut Vec<u8>) -> Res<()> {
        let n = &self.names;
        match e {
            Expr::Is(v) => {
                let v = self.value(v)?;
                match i8::try_from(v) {
                    Ok(small) => out.extend([Ex::Small as u8, small as u8]),
                    Err(_) => {
                        out.push(Ex::Number as u8);
                        out.extend(v.to_be_bytes());
                    }
                }
            }
            Expr::Var(name) => out.extend([Ex::Var as u8, Names::nr(&n.vars, name)?]),
            Expr::Has(name) => out.extend([Ex::Has as u8, Names::nr(&n.items, name)?]),
            Expr::StateOf(name) => out.extend([Ex::StateOf as u8, Names::nr(&n.objects, name)?]),
            Expr::In { who, room } => out.extend([Ex::In as u8, Names::nr(&n.actors, who)?, Names::nr(&n.rooms, room)?]),
            Expr::Visited(room) => out.extend([Ex::Visited as u8, Names::nr(&n.rooms, room)?]),
            Expr::Not(e) => {
                self.terms(e, out)?;
                out.push(Ex::Not as u8);
            }
            Expr::Two { a, op, b } => {
                self.terms(a, out)?;
                self.terms(b, out)?;
                if *op == Two::Plus && (self.is_text(a) || self.is_text(b)) {
                    return Err("texts can not be put together on the Amiga".into());
                }
                out.push(match op {
                    Two::And => Ex::And,
                    Two::Or => Ex::Or,
                    Two::Same => Ex::Same,
                    Two::Differs => Ex::Differs,
                    Two::Less => Ex::Less,
                    Two::More => Ex::More,
                    Two::Plus => Ex::Plus,
                    Two::Minus => Ex::Minus,
                } as u8);
            }
        }
        Ok(())
    }
    fn is_text(&self, e: &Expr) -> bool {
        match e {
            Expr::Is(v) => matches!(v, Value::Text(_)),
            Expr::Var(n) => matches!(self.story.vars.get(n), Some(Value::Text(_))),
            Expr::StateOf(_) => true,
            _ => false,
        }
    }
    fn value(&self, v: &Value) -> Res<i32> {
        Ok(match v {
            Value::Flag(b) => *b as i32,
            Value::Number(n) => *n,
            Value::Text(t) => Names::nr(&self.names.states, t)? as i32,
        })
    }

    fn verb(&self, name: &Option<Name>) -> Res<u8> {
        name.as_ref().map_or(Ok(NO), |v| Names::nr(&self.names.verbs, v))
    }

    fn answers(&mut self, list: &[adv_contract::Answer]) -> Res<u16> {
        let mut out = Bytes::default();
        for a in list {
            let with = a.with.as_ref().map_or(Ok(Thing::NONE), |w| self.names.thing(w))?;
            out = out.b(Names::nr(&self.names.verbs, &a.verb)?).b(0).w(with.0).w(self.block(&a.body)?);
        }
        self.place(out.b(NO).0)
    }

    /// The tables have a fixed size and lie before everything they point to.
    fn whole(&mut self, told: &BTreeMap<Name, Told>) -> Res<()> {
        let (story, n) = (self.story, self.names.clone());
        let options: usize = story.talks.values().map(|t| t.options.len()).sum();
        let mut tables = [
            (story::VERB, n.verbs.len()),
            (4, n.vars.len()),
            (story::ACTOR, n.actors.len()),
            (story::ITEM, n.items.len()),
            (story::ROOM, n.rooms.len()),
            (story::OBJECT, n.objects.len()),
            (story::TALK_BYTES, n.talks.len()),
            (2, n.scripts.len()),
        ]
        .map(|(size, count)| {
            let at = self.out.len();
            self.out.resize(at + size * count, 0);
            (at, size)
        })
        .into_iter();
        let mut table = || tables.next().unwrap_or_default();

        let mut head = Bytes::default().b(Names::nr(&n.actors, &story.hero)?);
        let memories = n.memories.len() + story.verbs.len();
        let kinds = [&n.verbs, &n.vars, &n.actors, &n.items, &n.rooms, &n.objects, &n.talks, &n.scripts];
        for count in kinds.map(|l| l.len()).into_iter().chain([memories, options, n.clips.len()]) {
            head = head.b(u8::try_from(count).ok().filter(|c| *c != NO).ok_or("more than 254 of a kind")?);
        }
        head = head.w(self.block(&story.start)?).w(self.text(&title_key(), &story.title)?);

        let mut starts = vec![];
        let mut begin = |t: (usize, usize)| {
            starts.push(t.0);
            t
        };
        let verbs = begin(table());
        for (i, v) in story.verbs.iter().enumerate() {
            let last = story.fallback.get(&v.id).map_or(&[][..], |b| b);
            let last = self.memory(n.memories.len() + i, last)?;
            let joiner = v.joiner.as_ref().map_or(Ok(NONE), |j| self.text(&joiner_key(&v.id), j))?;
            let row = Bytes::default().w(self.text(&verb_key(&v.id), &v.label)?).w(joiner).w(self.place(last)?);
            self.fill(verbs, i, row)?;
        }
        let vars = begin(table());
        for (i, v) in story.vars.values().enumerate() {
            let row = Bytes::default().all(self.value(v)?.to_be_bytes().to_vec());
            self.fill(vars, i, row)?;
        }
        let actors = begin(table());
        for (i, (name, a)) in story.actors.iter().enumerate() {
            let key = actor_key(name);
            let told = told.get(name).ok_or_else(|| format!("nothing is known of the pictures of {name}"))?;
            let long = |clip: &Name| {
                let own = told.clips.get(clip).copied().filter(|s| *s > 0.0);
                ticks(own.unwrap_or_else(|| adv_core::clip_seconds(clip)))
            };
            let clips = n.clips.iter().fold(Bytes::default(), |b, c| b.w(long(c)));
            let speed = if a.speed > 0.0 { a.speed } else { 60.0 };
            let row = Bytes::default()
                .w(self.text(&key, &a.label)?)
                .w((speed.min(255.0) * 256.0).round() as u16)
                .all((if a.color == 0 { 0xe8e0d0 } else { a.color }).to_be_bytes().to_vec())
                .b(self.verb(&a.default_verb)?)
                .b(told.wide.round() as u8)
                .b(told.tall.round() as u8)
                .b(0)
                .w(self.answers(&a.answers)?)
                .w(self.place(clips.0)?);
            self.fill(actors, i, row)?;
        }
        let items = begin(table());
        for (i, (id, item)) in story.items.iter().enumerate() {
            let row = Bytes::default().w(self.text(&item_key(id), &item.label)?).w(self.answers(&item.answers)?);
            self.fill(items, i, row)?;
        }
        let rooms = begin(table());
        let mut first = 0;
        for (i, (name, r)) in story.rooms.iter().enumerate() {
            let mut sizes = Bytes::default().b(u8::try_from(r.scale.len())?);
            for (y, size) in &r.scale {
                sizes = sizes.i(*y)?.w((size * 256.0).round() as u16);
            }
            let floor = floor::pack(&r.walk, &r.holes).map_err(|e| format!("room {name}: {e}"))?;
            let row = Bytes::default()
                .w(self.text("", &r.label)?)
                .i(if r.width > 0.0 { r.width } else { 320.0 })?
                .w(self.perhaps(&r.enter)?)
                .w(self.perhaps(&r.leave)?)
                .w(self.place(floor)?)
                .w(self.place(sizes.0)?)
                .b(first)
                .b(r.objects.len() as u8);
            first += r.objects.len() as u8;
            self.fill(rooms, i, row)?;
        }
        let objects = begin(table());
        for (i, (id, o)) in story.rooms.values().flat_map(|r| r.objects.iter()).enumerate() {
            let flags = if o.hidden { HIDDEN } else { 0 } | if o.exit.is_some() { EXIT } else { 0 };
            let mut row = Bytes::default().w(self.text(&object_key(id), &o.label)?);
            for v in [o.area.x, o.area.y, o.area.w, o.area.h, o.stand.x, o.stand.y] {
                row = row.i(v)?;
            }
            row = row.b(facing(o.facing)).b(Names::nr(&n.states, &o.state)?).b(flags).b(self.verb(&o.default_verb)?);
            row = row.w(self.answers(&o.answers)?);
            row = match &o.exit {
                Some(e) => row.b(Names::nr(&n.rooms, &e.room)?).b(facing(e.facing)).i(e.at.x)?.i(e.at.y)?,
                None => row.b(NO).b(0).w(0).w(0),
            };
            self.fill(objects, i, row)?;
        }
        let talks = begin(table());
        let mut first = 0;
        for (i, t) in story.talks.values().enumerate() {
            let mut list = Bytes::default();
            for o in &t.options {
                let when = match &o.when {
                    Some(e) => {
                        let e = self.sum(e)?;
                        self.place(e)?
                    }
                    None => 0,
                };
                let flags = if o.once { ONCE } else { 0 } | if o.silent { SILENT } else { 0 };
                list = list.w(self.line(&o.line.key, &o.line.text)?).w(when).w(self.block(&o.body)?).b(flags).b(0);
            }
            let row = Bytes::default().w(self.perhaps(&t.open)?).b(first).b(t.options.len() as u8).w(self.place(list.0)?);
            first += t.options.len() as u8;
            self.fill(talks, i, row)?;
        }
        let scripts = begin(table());
        for (i, b) in story.scripts.values().enumerate() {
            let row = Bytes::default().w(self.block(b)?);
            self.fill(scripts, i, row)?;
        }
        for at in starts {
            head = head.w(u16::try_from(at)?);
        }
        self.out[..head.0.len()].copy_from_slice(&head.0);
        Ok(())
    }

    fn fill(&mut self, (at, size): (usize, usize), nr: usize, row: Bytes) -> Res<()> {
        if row.0.len() != size {
            return Err(format!("a row of {} bytes in a table of {size}", row.0.len()).into());
        }
        self.out[at + nr * size..][..size].copy_from_slice(&row.0);
        Ok(())
    }
}
