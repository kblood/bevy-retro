//! What the player does.
use crate::{Game, state::*, walk::Spot};
use ami_contract::{
    scene::{Input, Thing},
    story::{NO, ONCE, SILENT},
};

/// A cutscene longer than this, in ticks, can not be skipped.
const LONGEST: u16 = 900 * 50;

impl<'a> Game<'a> {
    /// Whether it was of any use at this moment.
    pub fn input(&mut self, input: Input) -> bool {
        let used = !self.s.ended && self.take_input(input);
        if used {
            self.run();
        }
        used
    }

    fn take_input(&mut self, input: Input) -> bool {
        let hero = self.s.hero;
        match input {
            Input::Go(x, y) => {
                if self.locked() {
                    return false;
                }
                self.kill_where(None, |t| t.kind == Kind::Player);
                self.s.actors[hero as usize].walk = None;
                self.walk_to(hero, Spot::dots(x, y), NO, false, 0);
                self.s.actors[hero as usize].room != NO
            }
            Input::Act { verb, mut target, with } => {
                let mut with = with.unwrap_or(Thing::NONE);
                if self.locked() {
                    return false;
                }
                let holds = |g: &Game, t: Thing| t.kind() == ami_contract::scene::ThingKind::Item && g.find(t);
                if with != Thing::NONE && !holds(self, with) && holds(self, target) {
                    (target, with) = (with, target);
                }
                if !self.find(target) || (with != Thing::NONE && (with == target || !self.find(with))) {
                    return false;
                }
                self.kill_where(None, |t| t.kind == Kind::Player);
                self.s.actors[hero as usize].walk = None;
                self.s.act = Act { verb: verb.unwrap_or(NO), target, with, tries: 0, went: None };
                self.spawn(Kind::Player, NO, Frame::new(What::Act, 0, 0)) != 0
            }
            Input::Choose(n) => {
                let Some((me, talk)) = self.choosing() else { return false };
                let Some(&option) = self.s.choice[..self.s.choices as usize].get(n as usize) else { return false };
                let o = self.story.choice(talk, option);
                if o.flags & ONCE != 0 {
                    let nr = (self.story.talk(talk).1 + option) as usize;
                    self.s.used[nr / 8] |= 1 << (nr % 8);
                }
                self.s.threads[me].wait = Wait::default();
                self.push(me, Frame::new(What::Block, ROOT, o.body));
                if o.flags & SILENT == 0 {
                    self.say(me, hero, o.text);
                }
                true
            }
            Input::NextLine => {
                // Rather a line of the action, cutscene or talk than one said by the way.
                let main =
                    |g: &Game, p: &Speech| g.s.thread(p.by).is_some_and(|i| g.s.threads[i].kind == Kind::Player || g.s.threads[i].holds());
                let any = self.s.speech().iter().any(|p| main(self, p));
                let mut used = false;
                for i in 0..self.s.speaking as usize {
                    let p = self.s.speech[i];
                    if if any { main(self, &p) } else { p.heard } {
                        self.next_part(i);
                        used = true;
                    }
                }
                self.s.hush(|p| p.left == 0);
                used
            }
            Input::SkipScene => {
                // The rest runs as always, only fast and unheard, so it ends just as when watched. The oldest script goes first.
                let cuts = self.s.threads.iter().filter(|t| t.id != 0).filter_map(|t| t.cut().map(|at| (t.id, at)));
                let Some(cut) = cuts.min() else { return false };
                self.skip = Some(cut);
                let mut gone = 0;
                while self.skip.is_some() && self.choosing().is_none() && gone < LONGEST {
                    let ticks = self.calm();
                    self.pass(ticks);
                    gone += ticks;
                }
                if self.skip.take().is_some() && self.choosing().is_none() {
                    self.wrong(crate::Fault::Endless);
                }
                true
            }
        }
    }
}
