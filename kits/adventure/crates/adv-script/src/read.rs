//! Tokens to a story, by recursive descent. A fault in a statement skips that statement and reading goes on after it.
use crate::did_you_mean;
use crate::lex::{Tok, Token, tokens};
use adv_contract::*;
use std::collections::{BTreeMap, HashSet};
use std::ops::Range;

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Kind {
    Room,
    Object,
    Actor,
    Item,
    Talk,
    Script,
    Var,
    Verb,
}

impl Kind {
    pub fn noun(self) -> &'static str {
        match self {
            Kind::Room => "room",
            Kind::Object => "object",
            Kind::Actor => "actor",
            Kind::Item => "item",
            Kind::Talk => "talk",
            Kind::Script => "script",
            Kind::Var => "var",
            Kind::Verb => "verb",
        }
    }
}

/// Where something was written.
pub type At = (String, usize);

/// What an expression has to be.
pub enum Want {
    Condition,
    LikeVar(Name),
}

/// The story so far, and what can only be checked when all files are read.
#[derive(Default)]
pub struct Build {
    pub story: Story,
    pub faults: Vec<Fault>,
    pub names: BTreeMap<(Kind, Name), At>,
    /// A name that must be one of these kinds.
    pub uses: Vec<(At, &'static [Kind], Name)>,
    pub exprs: Vec<(At, Want, Expr)>,
    /// Every state an object is given anywhere.
    pub states: BTreeMap<Name, Vec<Name>>,
    /// Verbs that have an answer for an item: verb, item.
    pub pairs: Vec<(At, Name, Name)>,
    pub has_story: bool,
    pub has_start: bool,
    ids: HashSet<u32>,
    /// How many lines and turns there are in each place, in whatever file.
    counts: BTreeMap<String, usize>,
}

pub const TOP: [&str; 10] = ["story", "start", "verb", "var", "actor", "item", "room", "talk", "script", "fallback"];
const PARTS: [&str; 7] = ["object", "exit", "enter", "leave", "on", "open", "option"];
pub const STATEMENTS: [&str; 29] = [
    "walk", "face", "play", "get", "lose", "set", "if", "while", "turns", "any", "put", "remove", "hero", "state", "show", "hide", "wait",
    "cutscene", "start", "stop", "call", "talk", "end", "sound", "music", "look", "fade", "return", "else",
];
/// Words with a meaning of their own, which would make a name unreadable.
pub const RESERVED: [&str; 13] = ["yes", "no", "not", "and", "or", "is", "in", "has", "state", "visited", "off", "nowait", "hold"];

const NEVER_CLOSED: &str = "the `{` in this line is never closed";

/// A block as it is written, for an editor.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Body {
    /// Its bytes between the braces. For the `if` behind an `else`, which has none: those of that `if`.
    pub span: Range<usize>,
    pub steps: Vec<Deed>,
    /// An `if` behind an `else`.
    pub bare: bool,
}

/// One statement and its bytes.
#[derive(Clone, Debug, PartialEq)]
pub struct Deed {
    pub span: Range<usize>,
    /// `None`: it has a fault.
    pub stmt: Option<Stmt>,
    /// The blocks in it, in the order of the text: what comes `then` and `else`, or one for each turn.
    pub blocks: Vec<Body>,
}

/// The fault is already written down.
pub struct Wrong;
type Res<T> = Result<T, Wrong>;

pub struct Reader<'a> {
    file: &'a str,
    toks: Vec<Token>,
    at: usize,
    build: &'a mut Build,
    /// Room, object, verb: the front part of the keys of the lines in there.
    path: Vec<String>,
    /// The blocks read so far that belong to no statement yet; only kept for [`outline`].
    bodies: Option<Vec<Body>>,
}

pub fn file(build: &mut Build, file: &str, text: &str) {
    let toks = tokens(file, text, &mut build.faults);
    let mut reader = Reader { file, toks, at: 0, build, path: Vec::new(), bodies: None };
    while *reader.next() != Tok::End {
        let start = reader.at;
        if reader.top().is_err() {
            reader.recover(start, &[]);
            if reader.at == start {
                reader.step(); // a `}` too many
            }
        }
    }
}

/// One expression alone, for `expect` in a list of steps.
pub fn expression(file: &str, text: &str, faults: &mut Vec<Fault>) -> Option<Expr> {
    let mut build = Build::default();
    let toks = tokens(file, text, &mut build.faults);
    let mut reader = Reader { file, toks, at: 0, build: &mut build, path: Vec::new(), bodies: None };
    let expr = reader.expr();
    if expr.is_ok() && *reader.next() != Tok::End {
        let _ = reader.expected::<()>("nothing more");
    }
    let clean = build.faults.is_empty();
    faults.append(&mut build.faults);
    expr.ok().filter(|_| clean)
}

/// The statements of a block, given without its braces. It never fails: a statement with a fault is there without a meaning.
pub fn outline(text: &str) -> Body {
    let mut build = Build::default();
    let whole = format!("{{{text}\n}}");
    let toks = tokens("", &whole, &mut Vec::new());
    let mut reader = Reader { file: "", toks, at: 0, build: &mut build, path: Vec::new(), bodies: Some(Vec::new()) };
    let _ = reader.block();
    let mut body = reader.bodies.take().and_then(|mut b| b.pop()).unwrap_or_default();
    body.back();
    body.span = 0..text.len();
    body
}

impl Body {
    /// One byte back: that of the brace [`outline`] puts before the text.
    fn back(&mut self) {
        let one = |r: &mut Range<usize>| *r = r.start.saturating_sub(1)..r.end.saturating_sub(1);
        one(&mut self.span);
        for step in &mut self.steps {
            one(&mut step.span);
            step.blocks.iter_mut().for_each(Body::back);
        }
    }
}

impl Reader<'_> {
    // ---------- tokens ----------

    fn next(&self) -> &Tok {
        &self.toks[self.at].tok
    }

    fn after(&self, n: usize) -> &Tok {
        &self.toks[(self.at + n).min(self.toks.len() - 1)].tok
    }

    fn line(&self) -> usize {
        self.toks[self.at].line
    }

    fn here(&self) -> At {
        (self.file.to_string(), self.line())
    }

    fn step(&mut self) {
        self.at = (self.at + 1).min(self.toks.len() - 1);
    }

    fn is_word(&self, word: &str) -> bool {
        matches!(self.next(), Tok::Word(w) if w == word)
    }

    fn word(&mut self, word: &str) -> bool {
        let found = self.is_word(word);
        if found {
            self.step();
        }
        found
    }

    fn sign(&mut self, sign: char) -> bool {
        let found = *self.next() == Tok::Sign(sign);
        if found {
            self.step();
        }
        found
    }

    fn need_sign(&mut self, sign: char) -> Res<()> {
        if self.sign(sign) { Ok(()) } else { self.expected(&format!("`{sign}`")) }
    }

    fn need_word(&mut self, word: &str) -> Res<()> {
        if self.word(word) { Ok(()) } else { self.expected(&format!("`{word}`")) }
    }

    // ---------- faults ----------

    fn fault_at(&mut self, line: usize, text: impl Into<String>) {
        self.build.faults.push(Fault { file: self.file.to_string(), line, text: text.into() });
    }

    fn fail<T>(&mut self, text: impl Into<String>) -> Res<T> {
        self.fault_at(self.line(), text);
        Err(Wrong)
    }

    fn expected<T>(&mut self, what: &str) -> Res<T> {
        let before = self.at.checked_sub(1).map_or(self.line(), |i| self.toks[i].line);
        if self.line() > before || *self.next() == Tok::End {
            self.fault_at(before, format!("{what} is missing at the end of this line"));
            return Err(Wrong);
        }
        let found = self.next().to_string();
        self.fail(format!("expected {what}, found {found}"))
    }

    /// After a fault in what began at `start`: on to the next line, past any `{ ... }` that belongs to this one, but not
    /// past a closing `}` nor past one of the words in `known`, where the next part begins.
    fn recover(&mut self, start: usize, known: &[&str]) {
        let mut line = if self.at == start { self.line() } else { self.toks[self.at - 1].line };
        while *self.next() != Tok::End && self.line() == line && *self.next() != Tok::Sign('}') {
            if self.at > start && known.iter().any(|w| self.is_word(w)) {
                return;
            }
            let mut depth = 0;
            loop {
                match self.next() {
                    Tok::Sign('{') => depth += 1,
                    Tok::Sign('}') => depth -= 1,
                    _ => {}
                }
                line = self.line();
                self.step();
                if depth == 0 || *self.next() == Tok::End {
                    break;
                }
            }
        }
    }

    /// Whether the braces opened in line `open` end here. A word that can only stand further out means a `}` was forgotten:
    /// that is reported, and reading goes on as if it were there.
    fn closed(&mut self, open: usize, inner: &[&str]) -> bool {
        if self.sign('}') {
            return true;
        }
        let word = match self.next() {
            Tok::End => {
                // One brace is missing, not one in each of the blocks around it.
                let known = self.build.faults.iter().any(|f| f.file == self.file && f.text == NEVER_CLOSED);
                if !known {
                    self.fault_at(open, NEVER_CLOSED);
                }
                return true;
            }
            Tok::Word(w) => w.clone(),
            _ => return false,
        };
        let outer = match word.as_str() {
            _ if *self.after(1) == Tok::Sign(':') || inner.contains(&word.as_str()) => false,
            "start" => *self.after(1) == Tok::Sign('{'),
            "talk" => *self.after(2) == Tok::Sign('{'),
            w => TOP.contains(&w) || PARTS.contains(&w),
        };
        if outer {
            self.fault_at(self.line(), format!("`{word}` cannot stand in here: a `}}` is missing before it, for the `{{` in line {open}"));
        }
        outer
    }

    // ---------- small parts ----------

    /// Whether the last token was in this line too. What a word needs has to follow it there, or the start of the next
    /// line would be taken for it.
    fn same_line(&self) -> bool {
        self.at > 0 && self.toks[self.at - 1].line == self.line()
    }

    fn name(&mut self, what: &str) -> Res<Name> {
        match self.next().clone() {
            Tok::Word(w) if self.same_line() => {
                self.step();
                Ok(w)
            }
            Tok::Number(n) if self.same_line() => self.fail(format!("expected {what}, found `{n}`: a name cannot begin with a digit")),
            _ => self.expected(what),
        }
    }

    fn uses(&mut self, kinds: &'static [Kind], what: &str) -> Res<Name> {
        let at = self.here();
        let name = self.name(what)?;
        self.build.uses.push((at, kinds, name.clone()));
        Ok(name)
    }

    /// The name of a new thing.
    fn declare(&mut self, kind: Kind) -> Res<Name> {
        let at = self.here();
        let name = self.name(&format!("a name for the {}", kind.noun()))?;
        if RESERVED.contains(&name.as_str()) || kind == Kind::Room && TOP.contains(&name.as_str()) {
            self.fault_at(at.1, format!("`{name}` is a word of the language and cannot be a name"));
        }
        // Whatever can be clicked shares one set of names, since `use lamp` must mean one thing.
        let things = [Kind::Object, Kind::Actor, Kind::Item];
        let rivals = if things.contains(&kind) { &things[..] } else { std::slice::from_ref(&kind) };
        for &rival in rivals {
            if let Some((file, line)) = self.build.names.get(&(rival, name.clone())).cloned() {
                self.fault_at(at.1, format!("`{name}` is already the name of the {} in {file}:{line}", rival.noun()));
            }
        }
        self.build.names.entry((kind, name.clone())).or_insert(at);
        Ok(name)
    }

    fn text(&mut self, what: &str) -> Res<String> {
        match self.next().clone() {
            Tok::Text(t) => {
                self.step();
                Ok(t)
            }
            _ => self.expected(&format!("{what} in quotes")),
        }
    }

    fn number(&mut self, what: &str) -> Res<f32> {
        let minus = self.sign('-');
        match *self.next() {
            Tok::Number(n) => {
                self.step();
                Ok(if minus { -n } else { n })
            }
            _ => self.expected(what),
        }
    }

    /// A number that makes no sense at 0 or below.
    fn size(&mut self, what: &str) -> Res<f32> {
        let line = self.line();
        let n = self.number(what)?;
        if n <= 0.0 {
            self.fault_at(line, format!("`{n}` cannot be {what}, it must be more than 0"));
        }
        Ok(n)
    }

    fn whole(&mut self) -> Res<i32> {
        let line = self.line();
        let n = self.number("a number")?;
        if n.fract() != 0.0 || n.abs() > 1e6 {
            self.fault_at(line, format!("`{n}`: only whole numbers up to a million can be remembered"));
        }
        Ok(n as i32)
    }

    /// `a,b,c`
    fn row<const N: usize>(&mut self, what: &str) -> Res<[f32; N]> {
        let mut out = [0.0; N];
        for (i, n) in out.iter_mut().enumerate() {
            if i > 0 && !self.sign(',') {
                return self.expected(&format!("`,` in {what}"));
            }
            *n = self.number(what)?;
        }
        Ok(out)
    }

    fn spot(&mut self) -> Res<Spot> {
        let [x, y] = self.row("a place `x,y`")?;
        Ok(Spot { x, y })
    }

    fn facing(&mut self) -> Option<Facing> {
        let facing = match self.next() {
            Tok::Word(w) => match w.as_str() {
                "front" => Facing::Front,
                "back" => Facing::Back,
                "left" => Facing::Left,
                "right" => Facing::Right,
                _ => return None,
            },
            _ => return None,
        };
        self.step();
        Some(facing)
    }

    fn polygon(&mut self) -> Res<Vec<Spot>> {
        let mut out = Vec::new();
        let line = self.line();
        while self.sign('(') {
            out.push(self.spot()?);
            self.need_sign(')')?;
        }
        if out.len() < 3 {
            self.fault_at(line, "an outline needs at least three points `(x,y)`");
            return Err(Wrong);
        }
        Ok(out)
    }

    fn key(&mut self) -> String {
        let place = self.path.join(".");
        let count = self.build.counts.entry(place.clone()).or_default();
        *count += 1;
        format!("{place}.{count}")
    }

    /// Made from the place, so that a saved game still fits after other parts of the story changed.
    fn id(&mut self) -> u32 {
        let place = format!("{}.turns", self.path.join("."));
        let count = self.build.counts.entry(place.clone()).or_default();
        *count += 1;
        let mut id = format!("{place}.{count}").bytes().fold(0x811c_9dc5_u32, |h, b| (h ^ u32::from(b)).wrapping_mul(0x0100_0193));
        while !self.build.ids.insert(id) {
            id = id.wrapping_add(1);
        }
        id
    }

    fn within<T>(&mut self, place: &[&str], read: impl FnOnce(&mut Self) -> Res<T>) -> Res<T> {
        let length = self.path.len();
        self.path.extend(place.iter().map(|p| p.to_string()));
        let out = read(self);
        self.path.truncate(length);
        out
    }

    // ---------- top of a file ----------

    fn top(&mut self) -> Res<()> {
        let line = self.line();
        let Tok::Word(word) = self.next().clone() else {
            return match self.next() {
                Tok::Sign('}') => self.fail("there is a `}` too many"),
                found => {
                    let found = found.to_string();
                    self.fail(format!("expected `room`, `actor`, `item`, `talk`, `script` or the like, found {found}"))
                }
            };
        };
        if !TOP.contains(&word.as_str()) {
            let hint = did_you_mean(&word, TOP);
            let hint = match word.as_str() {
                w if PARTS.contains(&w) => ", it belongs inside something: is there a `}` too many above?".into(),
                w if STATEMENTS.contains(&w) => ", it belongs in a block".into(),
                _ => hint,
            };
            return self.fail(format!("`{word}` cannot stand here{hint}"));
        }
        self.step();
        match word.as_str() {
            "story" => {
                if std::mem::replace(&mut self.build.has_story, true) {
                    self.fault_at(line, "there is a second `story` line");
                }
                self.build.story.title = self.text("the title")?;
                self.need_word("hero")?;
                self.build.story.hero = self.uses(&[Kind::Actor], "the name of the hero")?;
                if self.word("language") {
                    let line = self.line();
                    let code = self.name("the language of the files, such as `da`")?;
                    if crate::lang::code_of(&format!("lang/{code}.txt")).is_none() {
                        self.fault_at(line, format!("`{code}` is no language code: two or three letters, such as `en`"));
                    }
                    self.build.story.language = code;
                }
            }
            "start" => {
                if std::mem::replace(&mut self.build.has_start, true) {
                    self.fault_at(line, "there is a second `start` block");
                }
                self.build.story.start = self.within(&["start"], |r| r.block())?;
            }
            "verb" => {
                let id = self.declare(Kind::Verb)?;
                let label = self.text("the words for the verb")?;
                let joiner = if self.word("joiner") { Some(self.text("the word between two things")?) } else { None };
                self.build.story.verbs.push(Verb { id, label, joiner });
            }
            "var" => {
                let name = self.declare(Kind::Var)?;
                self.need_sign('=')?;
                let value = match self.next().clone() {
                    Tok::Text(t) => {
                        self.step();
                        Value::Text(t)
                    }
                    Tok::Number(_) | Tok::Sign('-') => Value::Number(self.whole()?),
                    _ if self.word("yes") => Value::Flag(true),
                    _ if self.word("no") => Value::Flag(false),
                    _ => return self.expected("`yes`, `no`, a number or a text"),
                };
                self.build.story.vars.insert(name, value);
            }
            "script" => {
                let name = self.declare(Kind::Script)?;
                let body = self.within(&["script", &name], |r| r.block())?;
                self.build.story.scripts.insert(name, body);
            }
            "fallback" => {
                let verb = self.uses(&[Kind::Verb], "a verb")?;
                let blocks = self.within(&["fallback", &verb], |r| r.blocks())?;
                self.build.story.fallback.entry(verb).or_default().extend(blocks);
            }
            "actor" => self.actor()?,
            "item" => self.item()?,
            "room" => self.room()?,
            "talk" => self.talk()?,
            _ => unreachable!("every word of TOP is handled"),
        }
        Ok(())
    }

    /// The unknown word at the start of a property, with a suggestion.
    fn unknown<T>(&mut self, inside: &str, known: &[&str]) -> Res<T> {
        match self.next().clone() {
            Tok::Word(w) => {
                let hint = did_you_mean(&w, known.iter().copied());
                let hint = if hint.is_empty() { format!("; it can have: {}", known.join(", ")) } else { hint };
                self.fail(format!("{inside} has no `{w}`{hint}"))
            }
            found => self.fail(format!("expected a part of {inside}, found {found}")),
        }
    }

    /// Reads parts until the closing `}`. `part` gets the word; it answers `None` when it does not know it. Gives back whether
    /// all were understood: if not, nothing can be said about what is missing.
    fn parts(
        &mut self,
        inside: &str,
        known: &[&str],
        inner: &[&str],
        mut part: impl FnMut(&mut Self, &str) -> Option<Res<()>>,
    ) -> Res<bool> {
        let (open, mut clear) = (self.line(), true);
        self.need_sign('{')?;
        while !self.closed(open, inner) {
            let start = self.at;
            let done = match self.next().clone() {
                Tok::Word(w) => {
                    self.step();
                    part(self, &w).unwrap_or_else(|| {
                        self.at = start;
                        self.unknown(inside, known)
                    })
                }
                _ => self.unknown(inside, known),
            };
            if done.is_err() {
                clear = false;
                self.recover(start, known);
            }
        }
        Ok(clear)
    }

    /// `on use with a, b { }`: the same body for every verb and item named.
    fn answers(&mut self, of: &str, answers: &mut Vec<Answer>) -> Res<()> {
        let line = self.line();
        let mut verbs = vec![self.uses(&[Kind::Verb], "a verb")?];
        while self.sign(',') {
            verbs.push(self.uses(&[Kind::Verb], "a verb")?);
        }
        let mut withs = Vec::new();
        if self.word("with") {
            withs.push(Some(self.uses(&[Kind::Item], "an item")?));
            while self.sign(',') {
                withs.push(Some(self.uses(&[Kind::Item], "an item")?));
            }
        } else {
            withs.push(None);
        }
        let mut place = vec![verbs[0].as_str()];
        if let Some(item) = &withs[0] {
            place.push("with");
            place.push(item);
        }
        let body = self.within(&place, |r| r.block())?;
        if let Some(item) = &withs[0] {
            let at = (self.file.to_string(), line);
            self.build.pairs.extend(verbs.iter().map(|v| (at.clone(), v.clone(), item.clone())));
        }
        for verb in &verbs {
            for with in &withs {
                if answers.iter().any(|a| a.verb == *verb && a.with == *with) {
                    let with = with.as_ref().map_or(String::new(), |w| format!(" with {w}"));
                    self.fault_at(line, format!("`{of}` already has an answer `on {verb}{with}`"));
                }
                answers.push(Answer { verb: verb.clone(), with: with.clone(), body: body.clone() });
            }
        }
        Ok(())
    }

    fn actor(&mut self) -> Res<()> {
        let id = self.declare(Kind::Actor)?;
        let label = self.text("the name to show")?;
        let mut actor = Actor { label, look: id.clone(), color: 0xffffff, speed: 60.0, ..Default::default() };
        self.within(&["actor", &id], |r| {
            r.parts("an actor", &["look", "color", "speed", "default", "on"], &["on"], |r, word| {
                Some(match word {
                    "look" => r.text("a folder under assets/actors").map(|t| actor.look = t),
                    "color" => r.color().map(|c| actor.color = c),
                    "speed" => r.size("a speed").map(|n| actor.speed = n),
                    "default" => r.uses(&[Kind::Verb], "a verb").map(|v| actor.default_verb = Some(v)),
                    "on" => r.answers(&id, &mut actor.answers),
                    _ => return None,
                })
            })
        })?;
        self.build.story.actors.insert(id, actor);
        Ok(())
    }

    fn color(&mut self) -> Res<u32> {
        let line = self.line();
        let text = self.text("a color such as \"f2c14e\"")?;
        let digits = text.trim_start_matches('#');
        match u32::from_str_radix(digits, 16) {
            Ok(color) if digits.len() == 6 => Ok(color),
            _ => {
                self.fault_at(line, format!("`{text}` is not a color, write six digits such as \"f2c14e\""));
                Ok(0)
            }
        }
    }

    fn item(&mut self) -> Res<()> {
        let id = self.declare(Kind::Item)?;
        let label = self.text("the name to show")?;
        let mut item = Item { label, icon: id.clone(), ..Default::default() };
        self.within(&["item", &id], |r| {
            r.parts("an item", &["icon", "on"], &["on"], |r, word| {
                Some(match word {
                    "icon" => r.text("the name of a picture").map(|t| item.icon = t),
                    "on" => r.answers(&id, &mut item.answers),
                    _ => return None,
                })
            })
        })?;
        self.build.story.items.insert(id, item);
        Ok(())
    }

    fn room(&mut self) -> Res<()> {
        let line = self.line();
        let id = self.declare(Kind::Room)?;
        let label = self.text("the name to show")?;
        let told = self.is_word("space") || self.is_word("flat");
        let kind = if self.is_word("space") { RoomKind::Space } else { RoomKind::Flat };
        if !told {
            // The rest is read all the same.
            let _ = self.expected::<()>("`flat` or `space`");
        }
        if matches!(self.next(), Tok::Word(_)) {
            self.step();
        }
        let mut room = Room { label, kind, look: id.clone(), ..Default::default() };
        if kind == RoomKind::Flat {
            room.width = 320.0;
        }
        let known = ["look", "width", "walk", "hole", "scale", "camera", "object", "exit", "enter", "leave"];
        let clear = self.within(&[&id], |r| {
            r.parts("a room", &known, &["object", "exit", "enter", "leave"], |r, word| {
                Some(match word {
                    "look" => r.text("a folder under assets/rooms").map(|t| room.look = t),
                    "width" => r.size("a width").map(|n| room.width = n),
                    "walk" => r.polygon().map(|p| room.walk.push(p)),
                    "hole" => r.polygon().map(|p| room.holes.push(p)),
                    "scale" => r.scale().map(|s| room.scale = s),
                    "camera" => r.camera().map(|c| room.camera = Some(c)),
                    "object" => r.object(false, &mut room.objects),
                    "exit" => r.object(true, &mut room.objects),
                    "enter" => r.within(&["enter"], |r| r.block()).map(|b| room.enter.extend(b)),
                    "leave" => r.within(&["leave"], |r| r.block()).map(|b| room.leave.extend(b)),
                    _ => return None,
                })
            })
        })?;
        if clear && room.walk.is_empty() {
            self.fault_at(line, format!("the room `{id}` has no `walk`, so nobody can stand in it"));
        }
        if clear && kind == RoomKind::Space && room.camera.is_none() {
            self.fault_at(line, format!("the room `{id}` is in space and needs a `camera`"));
        }
        if told && kind == RoomKind::Flat && room.camera.is_some() {
            self.fault_at(line, format!("the room `{id}` is flat and has no use for a `camera`"));
        }
        self.build.story.rooms.insert(id, room);
        Ok(())
    }

    /// `150:0.8 178:1.0`
    fn scale(&mut self) -> Res<Vec<(f32, f32)>> {
        let mut out: Vec<(f32, f32)> = Vec::new();
        let line = self.line();
        while out.is_empty() || matches!(self.next(), Tok::Number(_) | Tok::Sign('-')) {
            let y = self.number("a height `y:size`")?;
            self.need_sign(':')?;
            out.push((y, self.size("a size")?));
        }
        if !out.is_sorted_by(|a, b| a.0 < b.0) {
            self.fault_at(line, "the heights of a scale must grow from left to right");
        }
        Ok(out)
    }

    fn camera(&mut self) -> Res<Camera> {
        self.need_word("from")?;
        let from = self.row("a place `x,y,z`")?;
        self.need_word("to")?;
        let to = self.row("a place `x,y,z`")?;
        self.need_word("fov")?;
        let line = self.line();
        let fov = self.number("an angle in degrees")?;
        if fov <= 0.0 || fov >= 180.0 {
            self.fault_at(line, format!("`fov {fov}`: the angle must be more than 0 and less than 180, 30 to 60 is usual"));
        }
        if from == to {
            self.fault_at(line, "the camera looks at the very place where it stands");
        }
        Ok(Camera { from, to, fov })
    }

    fn object(&mut self, is_exit: bool, objects: &mut BTreeMap<Name, Object>) -> Res<()> {
        let line = self.line();
        let id = self.declare(Kind::Object)?;
        let label = self.text("the name to show")?;
        let mut object = Object { label, ..Default::default() };
        let (mut area, mut stand) = (false, false);
        let known = ["area", "tall", "stand", "look", "state", "hidden", "default", "to", "on"];
        let clear = self.within(&[&id], |r| {
            r.parts("an object", &known, &["on"], |r, word| {
                Some(match word {
                    "area" => {
                        let line = r.line();
                        r.row("an area `x,y,w,h`").map(|[x, y, w, h]| {
                            if w <= 0.0 || h <= 0.0 {
                                r.fault_at(line, "an area `x,y,w,h` needs a width and a height of more than 0");
                            }
                            object.area = Area { x, y, w, h };
                            area = true;
                        })
                    }
                    "tall" => r.number("a height").map(|n| object.tall = n),
                    "stand" => r.spot().map(|s| {
                        object.stand = s;
                        object.facing = r.facing().unwrap_or(Facing::Back);
                        stand = true;
                    }),
                    "look" => r.text("the name of a layer or node").map(|t| object.look = Some(t)),
                    "state" => r.name("a state").map(|s| object.state = s),
                    "hidden" => {
                        object.hidden = true;
                        Ok(())
                    }
                    "default" => r.uses(&[Kind::Verb], "a verb").map(|v| object.default_verb = Some(v)),
                    "to" => r.exit().map(|e| object.exit = Some(e)),
                    "on" => r.answers(&id, &mut object.answers),
                    _ => return None,
                })
            })
        })?;
        if clear && !area {
            self.fault_at(line, format!("`{id}` has no `area`, so it cannot be clicked"));
        }
        if clear && !stand {
            self.fault_at(line, format!("`{id}` has no `stand`, the place from where it is used"));
        }
        if clear && is_exit && object.exit.is_none() {
            self.fault_at(line, format!("the exit `{id}` leads nowhere: `to room x,y` is missing"));
        }
        self.build.states.entry(id.clone()).or_default().push(object.state.clone());
        objects.insert(id, object);
        Ok(())
    }

    fn exit(&mut self) -> Res<Exit> {
        let room = self.uses(&[Kind::Room], "a room")?;
        Ok(Exit { room, at: self.spot()?, facing: self.facing().unwrap_or_default() })
    }

    fn talk(&mut self) -> Res<()> {
        let id = self.declare(Kind::Talk)?;
        let mut talk = Talk::default();
        self.within(&["talk", &id], |r| {
            r.parts("a talk", &["open", "option"], &["open", "option"], |r, word| {
                Some(match word {
                    "open" => r.within(&["open"], |r| r.block()).map(|b| talk.open.extend(b)),
                    "option" => r.option().map(|c| talk.options.push(c)),
                    _ => return None,
                })
            })
        })?;
        self.build.story.talks.insert(id, talk);
        Ok(())
    }

    fn option(&mut self) -> Res<Choice> {
        let key = self.key();
        let number = key.rsplit('.').next().unwrap_or_default().to_string();
        let mut choice = Choice { line: Line { key, text: self.text("what the hero can say")? }, ..Default::default() };
        loop {
            if self.word("once") {
                choice.once = true;
            } else if self.word("silent") {
                choice.silent = true;
            } else if self.is_word("if") {
                let at = self.here();
                self.step();
                let when = self.expr()?;
                self.build.exprs.push((at, Want::Condition, when.clone()));
                choice.when = Some(when);
            } else if *self.next() == Tok::Sign('{') {
                break;
            } else {
                return self.expected("`once`, `silent`, `if` or `{`");
            }
        }
        choice.body = self.within(&[&number], |r| r.block())?;
        Ok(choice)
    }

    // ---------- statements ----------

    fn block(&mut self) -> Res<Block> {
        let open = self.line();
        self.need_sign('{')?;
        let mut out = Vec::new();
        let from = self.end();
        let mut steps = Vec::new();
        while !self.closed(open, &[]) {
            let start = self.at;
            let mark = self.bodies.as_ref().map(Vec::len);
            let stmt = match self.statement() {
                Ok(statement) => Some(statement),
                Err(Wrong) => {
                    self.recover(start, &[]);
                    None
                }
            };
            if let Some(mark) = mark {
                steps.push(self.deed(start, mark, stmt.clone()));
            }
            out.extend(stmt);
        }
        if let Some(bodies) = &mut self.bodies {
            // Up to the `}` that was just passed; when it is missing, up to what was read last.
            let last = &self.toks[self.at.max(1) - 1];
            let to = if last.tok == Tok::Sign('}') { last.span.start } else { last.span.end };
            bodies.push(Body { span: from..to.max(from), steps, bare: false });
        }
        Ok(out)
    }

    /// The last byte passed.
    fn end(&self) -> usize {
        self.toks[self.at.max(1) - 1].span.end
    }

    /// The statement just read, which began with token `start`, with the blocks read since `mark`.
    fn deed(&mut self, start: usize, mark: usize, stmt: Option<Stmt>) -> Deed {
        let mut blocks = self.bodies.as_mut().map(|b| b.split_off(mark)).unwrap_or_default();
        if stmt.is_none() {
            blocks.clear();
        }
        let from = self.toks[start].span.start;
        Deed { span: from..self.end().max(from), stmt, blocks }
    }

    /// The `if` behind an `else`.
    fn otherwise(&mut self) -> Res<Stmt> {
        let start = self.at;
        let mark = self.bodies.as_ref().map(Vec::len);
        let stmt = self.statement()?;
        if let Some(mark) = mark {
            let deed = self.deed(start, mark, Some(stmt.clone()));
            let body = Body { span: deed.span.clone(), steps: vec![deed], bare: true };
            self.bodies.as_mut().expect("there is a mark").push(body);
        }
        Ok(stmt)
    }

    /// `{ { ... } { ... } }`
    fn blocks(&mut self) -> Res<Vec<Block>> {
        let open = self.line();
        self.need_sign('{')?;
        let mut out = Vec::new();
        while !self.closed(open, &[]) {
            if *self.next() == Tok::Sign('{') {
                out.push(self.block()?);
            } else {
                let start = self.at;
                let found = self.next().to_string();
                self.fault_at(self.line(), format!("expected a block `{{ ... }}` for each turn, found {found}"));
                self.recover(start, &[]);
            }
        }
        if out.is_empty() {
            self.fault_at(open, "there must be at least one block in here");
        }
        Ok(out)
    }

    fn who(&mut self) -> Res<Name> {
        self.uses(&[Kind::Actor], "an actor")
    }

    fn condition(&mut self) -> Res<Expr> {
        let at = self.here();
        let expr = self.expr()?;
        self.build.exprs.push((at, Want::Condition, expr.clone()));
        Ok(expr)
    }

    fn statement(&mut self) -> Res<Stmt> {
        let at = self.here();
        let Tok::Word(word) = self.next().clone() else {
            let found = self.next().to_string();
            return self.fail(format!("expected something to do, found {found}"));
        };
        if *self.after(1) == Tok::Sign(':') {
            self.build.uses.push((at, &[Kind::Actor], word.clone()));
            self.step();
            self.step();
            let text = self.text("what is said")?;
            return Ok(Stmt::Say { who: word, line: Line { key: self.key(), text } });
        }
        self.step();
        Ok(match word.as_str() {
            "walk" => {
                let who = self.who()?;
                self.need_word("to")?;
                let to = match self.next() {
                    Tok::Word(_) => Place::Near(self.uses(&[Kind::Object, Kind::Actor], "a place, an object or an actor")?),
                    _ => Place::Spot(self.spot()?),
                };
                Stmt::Walk { who, to, wait: !self.word("nowait") }
            }
            "face" => {
                let who = self.who()?;
                match self.facing() {
                    Some(to) => Stmt::Face { who, to },
                    None => return self.expected("`left`, `right`, `front` or `back`"),
                }
            }
            "play" => {
                let who = self.who()?;
                let clip = self.name("a clip such as `take`")?;
                let hold = self.word("hold");
                Stmt::Play { who, clip, hold, wait: !self.word("nowait") }
            }
            "get" => Stmt::Get(self.uses(&[Kind::Item], "an item")?),
            "lose" => Stmt::Lose(self.uses(&[Kind::Item], "an item")?),
            "set" => {
                let var = self.uses(&[Kind::Var], "a var")?;
                self.need_word("to")?;
                let to = self.expr()?;
                self.build.exprs.push((at, Want::LikeVar(var.clone()), to.clone()));
                Stmt::Set { var, to }
            }
            "if" => {
                let when = self.condition()?;
                let then = self.block()?;
                let other = match self.word("else") {
                    true if self.is_word("if") => vec![self.otherwise()?],
                    true => self.block()?,
                    false => Vec::new(),
                };
                Stmt::If { when, then, other }
            }
            "while" => Stmt::While { when: self.condition()?, body: self.block()? },
            "turns" => Stmt::Turns { id: self.id(), blocks: self.blocks()? },
            "any" => Stmt::Any { id: self.id(), blocks: self.blocks()? },
            "put" => {
                let who = self.who()?;
                self.need_word("in")?;
                let room = self.uses(&[Kind::Room], "a room")?;
                self.need_word("at")?;
                Stmt::Put { who, room, at: self.spot()?, facing: self.facing().unwrap_or_default() }
            }
            "remove" => Stmt::Remove(self.who()?),
            "hero" => Stmt::Hero(self.who()?),
            "state" => {
                let object = self.uses(&[Kind::Object], "an object")?;
                self.need_word("to")?;
                let to = self.name("a state")?;
                self.build.states.entry(object.clone()).or_default().push(to.clone());
                Stmt::State { object, to }
            }
            "show" => Stmt::Show(self.uses(&[Kind::Object], "an object")?),
            "hide" => Stmt::Hide(self.uses(&[Kind::Object], "an object")?),
            "wait" => Stmt::Wait(self.number("seconds")?),
            "cutscene" => Stmt::Cutscene(self.block()?),
            "start" => Stmt::Start(self.uses(&[Kind::Script], "a script")?),
            "stop" => Stmt::Stop(self.uses(&[Kind::Script], "a script")?),
            "call" => Stmt::Call(self.uses(&[Kind::Script], "a script")?),
            "talk" => Stmt::Talk(self.uses(&[Kind::Talk], "a talk")?),
            "end" if self.word("talk") => Stmt::EndTalk,
            "end" if self.word("story") => Stmt::End,
            "end" => return self.expected("`talk` or `story`"),
            "sound" => Stmt::Sound(self.name("a sound")?),
            "music" => {
                let name = self.name("a piece of music, or `off`")?;
                Stmt::Music((name != "off").then_some(name))
            }
            "look" => {
                self.need_word("at")?;
                if self.word("hero") {
                    Stmt::Look(None)
                } else {
                    let x = self.number("a place `x` or `x,y`, or `hero`")?;
                    let y = if self.sign(',') { self.number("a place `x,y`")? } else { 0.0 };
                    Stmt::Look(Some(Spot { x, y }))
                }
            }
            "fade" => {
                let out = self.word("out");
                if !out && !self.word("in") {
                    return self.expected("`out` or `in`");
                }
                Stmt::Fade { out, seconds: self.number("seconds")? }
            }
            "return" => Stmt::Return,
            _ => {
                self.at -= 1;
                return self.unknown_statement(&word);
            }
        })
    }

    fn unknown_statement<T>(&mut self, word: &str) -> Res<T> {
        let text = match word {
            "else" => "`else` without an `if` before it".into(),
            "say" => "to let somebody speak, write `name: \"words\"`".into(),
            "give" => "there is no `give`: the hero gets things with `get` and loses them with `lose`".into(),
            _ if matches!(self.after(1), Tok::Text(_)) => format!("a `:` is missing after `{word}`"),
            _ => format!("`{word}` is nothing one can do{}", did_you_mean(word, STATEMENTS)),
        };
        self.fail(text)
    }

    // ---------- expressions ----------

    pub fn expr(&mut self) -> Res<Expr> {
        let mut a = self.both()?;
        while self.word("or") {
            a = two(a, Op::Or, self.both()?);
        }
        Ok(a)
    }

    fn both(&mut self) -> Res<Expr> {
        let mut a = self.negated()?;
        while self.word("and") {
            a = two(a, Op::And, self.negated()?);
        }
        Ok(a)
    }

    fn negated(&mut self) -> Res<Expr> {
        if self.word("not") {
            return Ok(Expr::Not(Box::new(self.negated()?)));
        }
        let a = self.sum()?;
        let op = if self.word("is") {
            if self.word("not") { Op::Differs } else { Op::Same }
        } else if self.sign('<') {
            Op::Less
        } else if self.sign('>') {
            Op::More
        } else if *self.next() == Tok::Sign('=') {
            return self.fail("to compare, write `is` or `is not`");
        } else {
            return Ok(a);
        };
        // A state is a bare word: `state door is open`.
        if matches!(a, Expr::StateOf(_))
            && matches!(op, Op::Same | Op::Differs)
            && let Tok::Word(state) = self.next().clone()
        {
            self.step();
            return Ok(two(a, op, Expr::Is(Value::Text(state))));
        }
        Ok(two(a, op, self.sum()?))
    }

    fn sum(&mut self) -> Res<Expr> {
        let mut a = self.single()?;
        loop {
            let op = if self.sign('+') {
                Op::Plus
            } else if self.sign('-') {
                Op::Minus
            } else {
                return Ok(a);
            };
            a = two(a, op, self.single()?);
        }
    }

    fn single(&mut self) -> Res<Expr> {
        const WHAT: &str = "a name, a number, a text, `yes`, `no`, `has`, `state` or `visited`";
        match self.next().clone() {
            Tok::Text(t) => {
                self.step();
                Ok(Expr::Is(Value::Text(t)))
            }
            Tok::Number(_) | Tok::Sign('-') => Ok(Expr::Is(Value::Number(self.whole()?))),
            Tok::Sign('(') => {
                self.step();
                let inside = self.expr()?;
                self.need_sign(')')?;
                Ok(inside)
            }
            Tok::Word(word) => {
                self.step();
                Ok(match word.as_str() {
                    "yes" => Expr::Is(Value::Flag(true)),
                    "no" => Expr::Is(Value::Flag(false)),
                    "has" => Expr::Has(self.name("an item")?),
                    "state" => Expr::StateOf(self.name("an object")?),
                    "visited" => Expr::Visited(self.name("a room")?),
                    w if RESERVED.contains(&w) => {
                        self.at -= 1;
                        return self.expected(WHAT);
                    }
                    _ if self.word("in") => Expr::In { who: word, room: self.name("a room")? },
                    _ => Expr::Var(word),
                })
            }
            _ => self.expected(WHAT),
        }
    }
}

fn two(a: Expr, op: Op, b: Expr) -> Expr {
    Expr::Two { a: Box::new(a), op, b: Box::new(b) }
}
