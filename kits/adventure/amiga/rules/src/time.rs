//! Time: walks, clips, lines, pauses and the light.
use crate::{
    FULL, Game,
    state::*,
    walk::{Map, Spot, deep},
};
use ami_contract::{
    scene::{Thing, ThingKind},
    story::{NO, STAND, TALK, WALK, part_ticks},
};

/// How near one stands to another actor, in 1/16 dots at size 1.
const BESIDE: i32 = 36 * 16;
/// Dots a second in 1/256, for actors without a speed.
const SPEED: u16 = 60 * 256;
/// Nobody walks as if smaller than this.
const SMALLEST: i32 = 26;

const FRONT: u8 = 0;
const BACK: u8 = 1;
const LEFT: u8 = 2;
const RIGHT: u8 = 3;

/// The way one looks from a to b.
pub(crate) fn toward(a: Spot, b: Spot) -> Option<u8> {
    let (x, y) = b.away(a);
    match () {
        _ if x == 0 && y == 0 => None,
        _ if x.abs() >= y.abs() => Some(if x < 0 { LEFT } else { RIGHT }),
        _ => Some(if y < 0 { BACK } else { FRONT }),
    }
}

impl<'a> Game<'a> {
    /// One fiftieth of a second goes by. Called as often as the clock says, up to ten times for one picture.
    pub fn tick(&mut self) {
        self.pass(1);
    }

    /// Lets some ticks pass, then runs the scripts.
    pub(crate) fn pass(&mut self, ticks: u16) {
        for who in 0..self.story.actors() {
            let b = &mut self.s.actors[who as usize];
            b.shown_time = b.shown_time.wrapping_add(ticks);
            if let Some(c) = &mut b.clip {
                c.time = c.time.saturating_add(ticks);
            }
            b.clip.take_if(|c| !c.hold && c.time >= c.length);
            if b.walk.is_some() {
                self.go_on(who, ticks);
            }
        }
        for i in 0..self.s.speaking as usize {
            let mut left = ticks;
            while left > 0 && self.s.speech[i].left != 0 {
                let part = left.min(self.s.speech[i].left);
                self.s.speech[i].left -= part;
                left -= part;
                if self.s.speech[i].left == 0 {
                    self.next_part(i);
                }
            }
        }
        self.s.hush(|p| p.left == 0);
        let s = &mut self.s;
        for t in &mut s.threads {
            if t.wait.why == Why::Time {
                t.wait.id = t.wait.id.saturating_sub(ticks as u32);
            }
        }
        if s.fade != s.fade_goal {
            let by = (s.fade_rate as u32 * ticks as u32).min(DARK as u32) as u16;
            s.fade = if s.fade < s.fade_goal { (s.fade + by).min(s.fade_goal) } else { s.fade.saturating_sub(by).max(s.fade_goal) };
        }
        if self.s.ended { self.pose() } else { self.run() }
    }

    /// Ticks for which a part of a line is shown. None: it has no such part.
    pub(crate) fn part_ticks(&self, text: u16, part: u8) -> Option<u16> {
        self.words.part(text, part).map(|p| part_ticks(p) as u16)
    }

    /// Goes over to the next part of a line; without one no time is left.
    pub(crate) fn next_part(&mut self, i: usize) {
        let p = self.s.speech[i];
        self.s.speech[i].left = self.part_ticks(p.text, p.part + 1).unwrap_or(0);
        if self.s.speech[i].left != 0 {
            self.s.speech[i].part += 1;
        }
    }

    /// Ticks until something can happen, if nobody clicks.
    pub(crate) fn calm(&self) -> u16 {
        let (s, mut n) = (&self.s, 50);
        for b in &s.actors {
            if b.walk.is_some() {
                n = n.min(5);
            }
            if let Some(c) = b.clip.as_ref().filter(|c| c.time < c.length) {
                n = n.min(c.length - c.time);
            }
        }
        s.speech().iter().for_each(|p| n = n.min(p.left));
        for t in s.threads.iter().filter(|t| t.id != 0 && t.wait.why == Why::Time) {
            n = n.min(t.wait.id.min(50) as u16);
        }
        if s.fade != s.fade_goal && s.fade_rate != 0 {
            n = n.min(s.fade.abs_diff(s.fade_goal).div_ceil(s.fade_rate));
        }
        n.max(1)
    }

    /// Settles whose words are heard, now that all are where they are, and which clip each actor shows.
    pub(crate) fn pose(&mut self) {
        for i in 0..self.s.speaking as usize {
            let p = self.s.speech[i];
            if let Some(t) = self.s.thread(p.by) {
                self.s.speech[i].heard = self.heard(&self.s.threads[t], p.who);
            }
        }
        for who in 0..self.story.actors() {
            let speaks = self.s.speech().iter().any(|p| p.heard && p.who == who);
            let b = &mut self.s.actors[who as usize];
            let clip = match &b.clip {
                _ if b.walk.is_some() => WALK,
                Some(c) => c.name,
                None if speaks => TALK,
                None => STAND,
            };
            if b.shown != clip {
                (b.shown, b.shown_time, b.stride) = (clip, 0, 0);
            }
        }
    }

    // ---------- walking ----------

    fn speed(&self, who: u8) -> u32 {
        let speed = self.story.actor(who).speed;
        (if speed == 0 { SPEED } else { speed }) as u32
    }

    /// Goes on for some ticks.
    fn go_on(&mut self, who: u8, ticks: u16) {
        let mut b = self.s.actors[who as usize];
        let (Some(w), true) = (&mut b.walk, b.room != NO) else { return };
        let speed = self.speed(who);
        let size = self.size_at(b.room, b.at.y).max(SMALLEST);
        // In 1/256 of 1/16 dots: speed / 256 / 50 dots a tick, times size / 256.
        let mut left = speed * size as u32 / 800 * ticks as u32;
        loop {
            if w.far == 0 {
                // The next straight piece.
                let Some(to) = w.way.next(&Map::new(self.story.floor(b.room))) else {
                    if w.arrive != NO {
                        b.facing = w.arrive;
                    }
                    b.walk = None;
                    break;
                };
                b.facing = toward(b.at, to).unwrap_or(b.facing);
                let (x, y) = to.away(b.at);
                w.far = to.effort(b.at) as u16;
                (w.from, w.gone) = (b.at, 0);
                w.along = Spot { x: x as i16, y: y as i16 };
                if w.far == 0 {
                    b.at = to;
                    continue;
                }
                // Only what goes the way the actor looks moves the legs. The size does not matter: smaller steps, smaller legs.
                let seen = if b.facing >= LEFT { x.unsigned_abs() } else { deep(y.unsigned_abs()) };
                w.pace = (seen * (speed / 4) / w.far as u32 * 4 / 50) as u16;
            }
            let far = (w.far as u32) << 8;
            b.stride = b.stride.wrapping_add(w.pace as u32 * ticks as u32);
            if w.gone + left < far {
                w.gone += left;
                let done = (w.gone >> 8) as i32;
                b.at = w.from.plus(w.along.x as i32 * done / w.far as i32, w.along.y as i32 * done / w.far as i32);
                break;
            }
            left -= far - w.gone;
            b.at = w.from.plus(w.along.x as i32, w.along.y as i32);
            w.far = 0;
        }
        self.s.actors[who as usize] = b;
    }

    /// `exact`: end at that very spot, even off the floor. `by`: the script. `None` when there is nothing to walk.
    pub(crate) fn walk_to(&mut self, who: u8, to: Spot, arrive: u8, exact: bool, by: u32) -> Option<u32> {
        let id = self.id();
        let b = self.s.actors.get_mut(who as usize).filter(|b| b.room != NO)?;
        let map = Map::new(self.story.floor(b.room));
        let mut way = map.route(b.at, to);
        if exact && way.goal() != Some(to) {
            way.then = Some(to);
        }
        let mut rest = way;
        if core::iter::from_fn(|| rest.next(&map)).all(|p| p == b.at) {
            b.walk = None;
            if arrive != NO {
                b.facing = arrive;
            }
            return None;
        }
        b.clip = None;
        b.walk = Some(Walk { id, by, arrive, way, ..Walk::default() });
        Some(id)
    }

    /// Where `who` stands to use something in the same room, the way they look then, and whether the spot was written down.
    pub(crate) fn beside(&self, who: u8, thing: Thing) -> Option<(Spot, u8, bool)> {
        let me = self.body(who).filter(|b| b.room != NO)?;
        match thing.kind() {
            ThingKind::Object if self.is_in(thing.nr(), me.room) => {
                let o = self.story.object(thing.nr());
                return Some((Spot::dots(o.stand.0, o.stand.1), o.facing, true));
            }
            ThingKind::Actor => {}
            _ => return None,
        }
        let other = self.body(thing.nr()).filter(|b| b.room == me.room)?;
        if who == thing.nr() {
            return Some((me.at, NO, false));
        }
        let gap = BESIDE * self.size_at(me.room, other.at.y) / FULL;
        let (dx, dy) = me.at.away(other.at);
        let near = dx.abs() * 10 >= gap * 7 && dx.abs() * 2 < gap * 3 && dy.abs() * 5 < gap * 2;
        if near {
            return Some((me.at, toward(me.at, other.at).unwrap_or(NO), false));
        }
        // On the near side, unless the floor ends there.
        let map = Map::new(self.story.floor(me.room));
        let end = |x: i32| {
            let want = other.at.plus(x, 0);
            let end = map.route(me.at, want).goal().unwrap_or(me.at);
            (end, end.far(want) as i32)
        };
        let side = if dx < 0 { -gap } else { gap };
        let mut best = end(side);
        if best.1 > gap / 2 {
            let far = end(-side);
            if far.1 + gap / 2 < best.1 {
                best = far;
            }
        }
        Some((best.0, toward(best.0, other.at).unwrap_or(NO), false))
    }
}
