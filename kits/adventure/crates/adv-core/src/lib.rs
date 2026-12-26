//! Runs a story, without pictures. Same story, seed and calls give the same game.
//!
//! What a script writer can count on:
//! - The player's next action ends the last one at the spot, except in a cutscene or a talk. What must happen together
//!   belongs in a `cutscene`. Held clips, a dark screen and a fixed look of an action cut short are undone.
//! - An action is answered when the hero stands where it is done. When another script leads them away they set out again.
//! - One voice each: what a script says by the way waits until the action, cutscene or talk needs that actor no more.
//! - `enter` ends when the hero leaves the room. Scripts begun with `Start` go on in every room until `Stop`; starting one
//!   that runs does nothing. What they say is heard only in the room of the one who speaks, unless in a cutscene.
//! - Moving the hero runs `leave` of the old room to its end, whatever the player clicks, then `enter` of the new one. The
//!   script that moved the hero goes on when `enter` is not in a cutscene and not speaking.
//! - `Visited(room)` is false for the first `enter` of that room and true for everybody else from then on.
//! - One cutscene or talk at a time: a second one waits for its turn, and so does whoever wants to move the hero elsewhere.
//! - `use X with Y` never falls back to the plain `use` of either: without an answer of its own it gets a `fallback`.
//! - Walks to a written spot, a stand place included, end exactly there, even off the floor. Clicks stay on the floor.
mod play;
mod run;
mod state;
pub mod walk;

pub use play::{Step, play};

use adv_contract::*;
use state::*;
use std::collections::BTreeMap;
use std::sync::Arc;

/// Longest piece of time that is worked out at once.
const PIECE: f32 = 0.05;
/// Statements in one go before a script counts as endless.
const STEPS: u32 = 20_000;
/// A cutscene longer than this, in seconds, can not be skipped.
const LONGEST: f32 = 900.0;
/// Up and down a flat picture one walks at this share of the speed across it: the floor is seen from the side, so a step
/// there covers fewer dots.
pub const DEPTH: f32 = 0.4;

/// How long words stay, in seconds.
pub fn line_seconds(text: &str) -> f32 {
    (0.6 + 0.055 * text.chars().count() as f32).max(1.2)
}

/// How long a clip begun with `Play` lasts, in seconds, when nobody has told the real length with [`Game::set_clips`].
pub fn clip_seconds(clip: &str) -> f32 {
    match clip {
        "take" | "low" => 0.75,
        "use" => 0.5,
        "shrug" => 0.65,
        _ => 0.8,
    }
}

/// How large an actor is at this y.
pub fn scale_at(room: &Room, y: f32) -> f32 {
    let list = &room.scale;
    let Some(i) = list.iter().position(|p| p.0 >= y) else { return list.last().map_or(1.0, |p| p.1) };
    if i == 0 {
        return list[0].1;
    }
    let ((y0, s0), (y1, s1)) = (list[i - 1], list[i]);
    if y1 > y0 { s0 + (s1 - s0) * (y - y0) / (y1 - y0) } else { s1 }
}

#[derive(Clone)]
pub struct Game {
    story: Arc<Story>,
    s: State,
    faults: Vec<String>,
    sizes: BTreeMap<Name, (f32, f32)>,
    /// By actor and `RoomKind`: real lengths of clips.
    clips: BTreeMap<Name, [BTreeMap<Name, f32>; 2]>,
    /// Breaks a long line into the parts that are shown one after another.
    parts: Option<fn(&str) -> Vec<String>>,
    /// The cutscene that is being skipped.
    skip: Option<u64>,
    /// The language the lines are shown in, when it is not the language of the files. Not saved: a saved game goes on in any.
    lang: Option<Name>,
}

impl Game {
    pub fn new(story: Arc<Story>, seed: u64) -> Game {
        let s = State {
            hero: story.hero.clone(),
            actors: story.actors.keys().map(|n| (n.clone(), Body::default())).collect(),
            vars: story.vars.clone(),
            next: 1,
            random: seed,
            ..Default::default()
        };
        let mut game = Game::made(story, s);
        game.spawn(Kind::Start, None, Frame::Block { root: Root::Start, path: vec![], at: 0, cut: None });
        game.run();
        game
    }

    fn made(story: Arc<Story>, s: State) -> Game {
        Game { story, s, faults: vec![], sizes: BTreeMap::new(), clips: BTreeMap::new(), parts: None, skip: None, lang: None }
    }

    /// Time goes on. More than a minute at once counts as a minute.
    pub fn tick(&mut self, seconds: f32) {
        let mut left = if seconds.is_finite() { seconds.clamp(0.0, 60.0) } else { 0.0 };
        while left > 1e-6 {
            let piece = if left < PIECE * 1.001 { left } else { PIECE };
            left -= piece;
            self.pass(piece);
        }
    }

    pub fn input(&mut self, input: Input) {
        self.try_input(input);
    }

    /// Like `input`, and tells whether it was of any use at this moment.
    pub fn try_input(&mut self, input: Input) -> bool {
        let used = !self.s.ended && self.take_input(input);
        if used {
            self.run();
        }
        used
    }

    pub fn events(&mut self) -> Vec<Event> {
        std::mem::take(&mut self.s.events)
    }

    /// Faults of the story met while running, such as an endless loop. The script in question was stopped or the statement
    /// left out; the game goes on. Empties the list.
    pub fn faults(&mut self) -> Vec<String> {
        std::mem::take(&mut self.faults)
    }

    /// Size in pixels at scale 1 for clicks on an actor in flat rooms. 24 x 52 when not told.
    pub fn set_size(&mut self, actor: &str, width: f32, height: f32) {
        self.sizes.insert(actor.into(), (width, height));
    }

    /// Seconds that the clips of an actor last in rooms of this kind. Replaces what was told before; a clip that is not in the
    /// list lasts as long as [`clip_seconds`] says.
    pub fn set_clips(&mut self, actor: &str, kind: RoomKind, seconds: BTreeMap<Name, f32>) {
        self.clips.entry(actor.into()).or_default()[kind as usize] = seconds;
    }

    /// How a line that is too long to be shown at once is broken. Without it every line is shown whole.
    pub fn set_parts(&mut self, parts: fn(&str) -> Vec<String>) {
        self.parts = Some(parts);
        // The story has begun by now, and somebody may be speaking.
        self.measure();
    }

    /// The language the player reads the lines in, by its code: the language of the files, or one of the translations
    /// (`Story::texts`). Any other code is the language of the files. What is being said is measured again in it. Saved
    /// games keep the texts of the files, so this can change at any time, also in the middle of a game.
    pub fn set_language(&mut self, code: Option<&str>) {
        self.lang = code.filter(|c| *c != self.story.source_language() && self.story.texts.contains_key(*c)).map(str::to_owned);
        self.measure();
    }

    /// The language the player reads: the language of the files, or the one set by `set_language`.
    pub fn language(&self) -> &str {
        self.lang.as_deref().unwrap_or(self.story.source_language())
    }

    /// A text of the story that is not a line, such as a name or a verb, in the language that is shown. `key` is what the
    /// translation has it by; `source` is the text in the files.
    pub fn text_of(&self, key: &str, source: &str) -> String {
        let given = self.lang.as_ref().and_then(|code| self.story.texts.get(code)).and_then(|table| table.get(key));
        given.cloned().unwrap_or_else(|| source.to_owned())
    }

    /// The line as it is read now: its text in the language that is shown. The key stays.
    pub fn shown(&self, line: &Line) -> Line {
        Line { key: line.key.clone(), text: self.text_of(&line.key, &line.text) }
    }

    /// Lengths of what is being said, measured in the language that is shown.
    fn measure(&mut self) {
        let long: Vec<f32> = self.s.speech.iter().map(|p| self.long(&p.line)).collect();
        self.s.speech.iter_mut().zip(long).for_each(|(p, long)| p.length = long);
    }

    /// Seconds that a line takes with all its parts.
    fn long(&self, line: &Line) -> f32 {
        self.parts_of(line).iter().map(|p| line_seconds(&p.1)).sum()
    }

    /// The parts of a line in the language that is shown, and when each of them begins.
    fn parts_of(&self, line: &Line) -> Vec<(f32, String)> {
        let text = self.shown(line).text;
        let list = self.parts.map(|f| f(&text)).filter(|l| !l.is_empty()).unwrap_or_else(|| vec![text]);
        let begin = |at: &mut f32, part: String| {
            let from = *at;
            *at += line_seconds(&part);
            Some((from, part))
        };
        list.into_iter().scan(0.0, begin).collect()
    }

    /// The part of a line that is shown now.
    fn part_now(&self, p: &Speech) -> Line {
        let now = self.parts_of(&p.line).into_iter().rfind(|part| part.0 <= p.time);
        Line { key: p.line.key.clone(), text: now.map_or_else(|| self.shown(&p.line).text, |part| part.1) }
    }

    /// Whether a condition of the story holds now.
    pub fn holds(&self, when: &Expr) -> bool {
        run::truth(&self.eval(None, when))
    }

    pub fn scene(&self) -> Scene {
        let s = &self.s;
        let room = self.story.rooms.get(&s.room);
        let choice = s.threads.iter().find_map(|t| match (&t.wait, t.frames.last()) {
            (Wait::Choice(list), Some(Frame::Talk { talk, .. })) => Some((list, self.story.talks.get(talk)?)),
            _ => None,
        });
        Scene {
            room: s.room.clone(),
            hero: s.hero.clone(),
            actors: (s.actors.iter())
                .filter(|(_, b)| b.room.as_ref() == Some(&s.room))
                .map(|(id, b)| ActorNow {
                    id: id.clone(),
                    at: b.at,
                    facing: b.facing,
                    scale: room.map_or(1.0, |r| scale_at(r, b.at.y)),
                    clip: b.shown.clone(),
                    clip_time: b.shown_time,
                    stride: b.stride,
                })
                .collect(),
            objects: (room.iter().flat_map(|r| r.objects.keys()))
                .map(|id| {
                    let t = self.thing(&s.room, id);
                    ObjectNow { id: id.clone(), state: t.state, visible: !t.hidden }
                })
                .collect(),
            items: s.items.clone(),
            saying: (s.speech.iter().filter(|p| p.heard))
                .map(|p| Saying { who: p.who.clone(), line: self.part_now(p), time: p.time })
                .collect(),
            locked: s.ended || (choice.is_none() && self.locked()),
            choices: choice
                .map_or(vec![], |(list, talk)| list.iter().filter_map(|&i| talk.options.get(i)).map(|o| self.shown(&o.line)).collect()),
            look: s.look,
            fade: s.fade.now,
            ended: s.ended,
        }
    }

    /// What lies under a spot of a flat room. Of objects the smallest wins; an actor wins when standing in front of it.
    /// The hero is never in the way.
    pub fn hit(&self, at: Spot) -> Option<Name> {
        self.hit_moved(at, |_| 0.0)
    }

    /// Like `hit`, for a picture on which things have drifted: `moved` tells how far to the right of its area an object is
    /// seen now.
    pub fn hit_moved(&self, at: Spot, moved: impl Fn(&str) -> f32) -> Option<Name> {
        let room = self.story.rooms.get(&self.s.room).filter(|r| r.kind == RoomKind::Flat)?;
        let object = (room.objects.iter())
            .filter(|(id, o)| {
                let (a, x) = (o.area, at.x - moved(id));
                x >= a.x && x < a.x + a.w && at.y >= a.y && at.y < a.y + a.h && !self.thing(&self.s.room, id).hidden
            })
            .min_by(|(_, a), (_, b)| (a.area.w * a.area.h).total_cmp(&(b.area.w * b.area.h)));
        let actor = (self.s.actors.iter())
            .filter(|(id, _)| **id != self.s.hero && self.covers(id, at).is_some())
            .max_by(|(_, a), (_, b)| a.at.y.total_cmp(&b.at.y));
        match (object, actor) {
            (Some((o, area)), Some((a, b))) => Some(if b.at.y >= area.area.y + area.area.h { a } else { o }.clone()),
            (Some((o, _)), None) => Some(o.clone()),
            (None, a) => a.map(|a| a.0.clone()),
        }
    }

    /// Whether the hero is seen at a spot of a flat room, for a player who has something in hand for them. Small things keep
    /// going first: they are clicked through the hero.
    pub fn hit_hero(&self, at: Spot, thing: Option<&str>) -> bool {
        let room = self.story.rooms.get(&self.s.room);
        let small = |size: f32| {
            let object = thing.and_then(|id| room?.objects.get(id));
            thing.is_some() && object.is_none_or(|o| o.area.w * o.area.h < size)
        };
        self.covers(&self.s.hero, at).is_some_and(|size| !small(size))
    }

    /// How large the box of an actor is, when it covers a spot of the flat room shown.
    fn covers(&self, id: &str, at: Spot) -> Option<f32> {
        let room = self.story.rooms.get(&self.s.room).filter(|r| r.kind == RoomKind::Flat)?;
        let b = self.s.actors.get(id).filter(|b| b.room.as_ref() == Some(&self.s.room))?;
        let size = scale_at(room, b.at.y);
        let (w, h) = self.sizes.get(id).copied().unwrap_or((24.0, 52.0));
        let (w, h) = (w * size, h * size);
        ((at.x - b.at.x).abs() <= w / 2.0 && at.y <= b.at.y && at.y >= b.at.y - h).then_some(w * h)
    }

    pub fn save(&self) -> String {
        let mut prints: Vec<(Root, u64)> = vec![];
        for root in self.s.threads.iter().flat_map(|t| &t.frames).filter_map(frame_root) {
            if let Some(print) = root.print(&self.story)
                && !prints.iter().any(|p| p.0 == root)
            {
                prints.push((root, print));
            }
        }
        let saved = Saved { format: 1, title: self.story.title.clone(), prints, state: self.s.clone() };
        serde_json::to_string(&saved).expect("a state is always plain data")
    }

    /// Goes on from a saved game. The story may have changed since, but not in a script that was running then. Begins with
    /// `Event::Music` when there was music.
    pub fn load(story: Arc<Story>, text: &str) -> Result<Game, String> {
        let saved: Saved = serde_json::from_str(text).map_err(|e| format!("this is not a saved game: {e}"))?;
        if saved.format != 1 {
            return Err(format!("this game was saved in format {}, only format 1 is known", saved.format));
        }
        if saved.title != story.title {
            return Err(format!("this game belongs to \"{}\", not to \"{}\"", saved.title, story.title));
        }
        let mut s = saved.state;
        for f in s.threads.iter_mut().flat_map(|t| &mut t.frames) {
            let Some(root) = frame_root(f) else { continue };
            let print = saved.prints.iter().find(|p| p.0 == root).map(|p| p.1);
            let now = print.map_or_else(|| Err(root.describe(&story)), |p| root.found_again(&story, p));
            let now = now.map_err(|place| format!("the story has changed since in {place}, which was running"))?;
            if let Frame::Block { root, .. } = f {
                *root = now;
            }
        }
        if !story.actors.contains_key(&s.hero) {
            return Err(format!("the story has no actor \"{}\" any more", s.hero));
        }
        if !s.room.is_empty() && !story.rooms.contains_key(&s.room) {
            return Err(format!("the story has no room \"{}\" any more", s.room));
        }
        s.actors.retain(|n, _| story.actors.contains_key(n));
        s.items.retain(|n| story.items.contains_key(n));
        for n in story.actors.keys() {
            s.actors.entry(n.clone()).or_default();
        }
        for b in s.actors.values_mut() {
            b.room = b.room.take().filter(|r| story.rooms.contains_key(r));
        }
        for (n, v) in &story.vars {
            s.vars.entry(n.clone()).or_insert_with(|| v.clone());
        }
        if s.music.is_some() {
            s.events.push(Event::Music(s.music.clone()));
        }
        Ok(Game::made(story, s))
    }
}

fn frame_root(f: &Frame) -> Option<Root> {
    match f {
        Frame::Block { root, .. } => Some(root.clone()),
        Frame::Talk { talk, .. } => Some(Root::Open(talk.clone())),
        _ => None,
    }
}
