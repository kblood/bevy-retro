//! For the packer: whether a packed story stays within what there is room for here.
use crate::{
    run::{Code, STACK},
    state::*,
    walk::CORNERS,
};
use ami_contract::{
    scene::{ITEMS, OBJECTS},
    story::{Ex, Op, Story},
    word,
};

/// `Err` says what is too much. The packer must see to the rest: verb 0 is `look` and verb 1 `use`; only flat rooms; no text as a
/// condition and no `+` of texts; at most four actors in one room.
pub fn fits(story: Story) -> Result<(), &'static str> {
    for (have, most, what) in [
        (story.actors(), ACTORS, "too many actors"),
        (story.vars(), VARS, "too many vars"),
        (story.memories(), MEMORIES, "too many `turns`, `any` and `fallback`"),
        (story.items(), ITEMS, "too many items"),
        (story.objects(), OBJECTS, "too many objects and exits in all rooms"),
        (story.rooms(), ROOMS, "too many rooms"),
    ] {
        if have as usize > most {
            return Err(what);
        }
    }
    if (0..story.talks()).any(|t| story.talk(t).2 as usize > CHOICES) {
        return Err("too many options in one talk");
    }
    for r in 0..story.rooms() {
        let b = story.floor(r).0;
        if b[0] as u32 + b[1] as u32 > 31 || b[2] as usize > CORNERS {
            return Err("the floor of a room has too many outlines or corners");
        }
    }
    let mut look = Look { story, started: [false; 256], leave: 0 };
    for r in 0..story.rooms() {
        look.leave = look.leave.max(look.block(story.room(r).leave, 0)?);
    }
    let mut most = look.block(story.start(), 0)?;
    let mut all = |at: u16| look.block(at, 0).map(|n| most = most.max(n));
    let mut answers = |at: u16| story.answers(at).try_for_each(|a| all(a.body));
    (0..story.objects()).try_for_each(|n| answers(story.object(n).answers))?;
    (0..story.actors()).try_for_each(|n| answers(story.actor(n).answers))?;
    (0..story.items()).try_for_each(|n| answers(story.item(n).1))?;
    (0..story.rooms()).try_for_each(|r| all(story.room(r).enter))?;
    (0..story.scripts()).try_for_each(|n| all(story.script(n)))?;
    for v in 0..story.verbs() {
        let at = story.verb(v).2;
        if at != 0 {
            (0..story.0[at as usize + 1] as usize).try_for_each(|i| all(word(story.0, at as usize + 2 + i * 2)))?;
        }
    }
    let mut talk = 0;
    for t in 0..story.talks() {
        let (open, _, n) = story.talk(t);
        talk = talk.max(look.block(open, 0)?);
        for i in 0..n {
            let o = story.choice(t, i);
            talk = talk.max(look.block(o.body, 0)?);
            if o.when != 0 {
                look.expression(&mut Code::new(story, o.when))?;
            }
        }
    }
    // A talk begun in a talk takes its place. `put` has a frame of its own, and above it `leave` of the old room.
    if most + 1 + talk + look.leave + 1 > FRAMES as u8 {
        return Err("too many blocks within blocks");
    }
    // Besides them: the start, what the player does, `enter` and one that has gone on to another room.
    if look.started.iter().filter(|s| **s).count() > THREADS - 4 {
        return Err("too many scripts begun with `start`");
    }
    Ok(())
}

struct Look<'a> {
    story: Story<'a>,
    started: [bool; 256],
    leave: u8,
}

impl Look<'_> {
    /// How many frames a block needs, itself and what it calls included.
    fn block(&mut self, at: u16, above: u8) -> Result<u8, &'static str> {
        if at == 0 {
            return Ok(0);
        }
        if above as usize > FRAMES {
            return Err("too many blocks within blocks, or a script that calls itself");
        }
        let story = self.story;
        let mut c = Code::new(story, at);
        let mut most = 0;
        loop {
            let mut inner = |s: &mut Self, at: u16| s.block(at, above + 1).map(|n| most = most.max(n));
            match Op::of(c.byte()).ok_or("a statement that is not known")? {
                Op::Over => return Ok(most + 1),
                Op::EndTalk | Op::Return | Op::End => {}
                Op::Get | Op::Lose | Op::Hero | Op::Remove | Op::Show | Op::Hide | Op::Sound | Op::Music | Op::Talk | Op::Stop => c.at += 1,
                Op::Start => self.started[c.byte() as usize] = true,
                Op::Call => {
                    let nr = c.byte();
                    inner(self, story.script(nr))?
                }
                Op::Face | Op::State | Op::Wait => c.at += 2,
                Op::Say | Op::Play | Op::Fade => c.at += 3,
                Op::WalkNear | Op::Look => c.at += 4,
                Op::Walk => c.at += 6,
                Op::Put => c.at += 7,
                Op::Cutscene => {
                    let at = c.word();
                    inner(self, at)?
                }
                Op::Set => {
                    c.at += 1;
                    self.expression(&mut c)?
                }
                Op::If | Op::While => {
                    let n = if story.0[c.at - 1] == Op::If as u8 { 2 } else { 1 };
                    for _ in 0..n {
                        let at = c.word();
                        inner(self, at)?
                    }
                    self.expression(&mut c)?
                }
                Op::Turns | Op::Any => {
                    c.at += 1;
                    for _ in 0..c.byte() {
                        let at = c.word();
                        inner(self, at)?
                    }
                }
            }
        }
    }

    fn expression(&self, c: &mut Code) -> Result<(), &'static str> {
        let mut n = 0;
        loop {
            match Ex::of(c.byte()).ok_or("a condition that is not known")? {
                Ex::Over => return Ok(()),
                Ex::Small | Ex::Var | Ex::Has | Ex::StateOf | Ex::Visited => (c.at, n) = (c.at + 1, n + 1),
                Ex::In => (c.at, n) = (c.at + 2, n + 1),
                Ex::Number => (c.at, n) = (c.at + 4, n + 1),
                Ex::Not => {}
                _ => n -= 1,
            }
            if n > STACK {
                return Err("a condition with too many parts within parts");
            }
        }
    }
}
