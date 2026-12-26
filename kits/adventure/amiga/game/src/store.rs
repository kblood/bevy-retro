//! What was read from the disk stays in memory. The first room waits for the disk; everything else comes while the game runs, so
//! another room is only a matter of unpacking. What finds no place is read each time it is needed; a tune or a sound is not heard then.

use adv_parts::{
    disk::{Kind, PARTS, Part},
    lz4, room,
    sound::{Music, Sound},
};
use amiga_bare::{
    Machine,
    parts::{ALL, Parts, Trouble},
    time,
};
use amiga_screen::MORE;

/// Bytes that are unpacked for one picture while the game runs.
const LITTLE: usize = 1024;
/// Ticks after which a disk that was not there is asked for again.
const LATER: u32 = 150;

#[derive(Clone, Copy, PartialEq, Eq)]
enum State {
    Away,
    Here,
    /// There is no memory for it.
    Never,
}

pub struct Store {
    pub parts: Parts<Kind>,
    places: [*mut u8; PARTS],
    states: [State; PARTS],
    /// Of parts that are equal the number of the first one.
    first: [u8; PARTS],
    /// The part on its way.
    now: Option<usize>,
    /// The tune that somebody waits for: before all others.
    pub tune: Option<u8>,
    /// Not before this tick.
    after: u32,
    turns: bool,
}

/// Pictures of whole rooms are large and are needed only once in a room: they stay packed.
fn raw(part: &Part) -> bool {
    (part.kind == Kind::Ground as u8 || part.kind == Kind::FinerGround as u8) && part.packed
}

impl Store {
    pub fn new(parts: Parts<Kind>) -> Store {
        let (places, states) = ([core::ptr::null_mut(); PARTS], [State::Away; PARTS]);
        let list = parts.list();
        // Sectors count on one disk only: the same sector on two disks is two different parts.
        let place = |nr| (list.part(nr).disk, list.part(nr).sector);
        // On a hard disk all disks are there at once: a copy on another disk is never needed, and would only take memory.
        let copy = |a, b| {
            let [a, b] = [a, b].map(|nr| list.part(nr));
            cfg!(feature = "hdf") && (a.kind, a.id, a.sub) == (b.kind, b.id, b.sub)
        };
        let equal = |a, b| place(a) == place(b) || copy(a, b);
        let first = core::array::from_fn(|nr| (0..nr.min(list.len())).find(|i| equal(*i, nr)).unwrap_or(nr) as u8);
        Store { parts, places, states, first, now: None, tune: None, after: 0, turns: true }
    }

    /// The part of this kind, id and sub: a copy on the disk that is in the drive if there is one, else the first.
    fn find(&self, kind: Kind, id: u8, sub: u8) -> Option<usize> {
        let nr = self.parts.find(kind, id, sub)?;
        let list = self.parts.list();
        let drive = self.parts.drive();
        let copy = if list.part(nr).disk == drive {
            nr
        } else {
            (nr + 1..list.len()).find(|i| {
                let p = list.part(*i);
                p.kind == kind as u8 && p.id == id && p.sub == sub && p.disk == drive
            }).unwrap_or(nr)
        };
        Some(self.first[copy] as usize)
    }
    /// The numbers of all parts, equal ones once.
    fn all(&self) -> impl Iterator<Item = usize> {
        (0..self.parts.list().len()).filter(|nr| self.first[*nr] as usize == *nr)
    }
    pub fn has(&self, kind: Kind, id: u8, sub: u8) -> bool {
        self.parts.find(kind, id, sub).is_some()
    }
    /// Whether two of a kind are equal.
    pub fn same(&self, kind: Kind, a: u8, b: u8) -> bool {
        a == b || self.find(kind, a, 0).is_some_and(|a| Some(a) == self.find(kind, b, 0))
    }

    fn bytes(&self, nr: usize) -> Option<&'static [u8]> {
        let part = self.parts.list().part(nr);
        let size = if raw(&part) { part.stored } else { part.size };
        // SAFETY: the part lies there and nobody writes there any more.
        (self.states[nr] == State::Here).then(|| unsafe { core::slice::from_raw_parts(self.places[nr], size as usize) })
    }
    fn get(&self, kind: Kind, id: u8) -> Option<&'static [u8]> {
        self.bytes(self.find(kind, id, 0)?)
    }
    pub fn sound(&self, nr: u8) -> Option<Sound<'static>> {
        self.get(Kind::Sound, nr).map(Sound)
    }
    pub fn music(&self, nr: u8) -> Option<Music<'static>> {
        self.get(Kind::Music, nr).map(Music)
    }

    /// Finds a place for a part and begins to load it.
    fn begin(&mut self, m: &mut Machine, nr: usize) -> Result<(), Trouble> {
        let part = self.parts.list().part(nr);
        let raw = raw(&part);
        let size = if raw { part.stored } else { part.size } as usize;
        if self.places[nr].is_null() {
            let heard = [Kind::Sound as u8, Kind::Music as u8].contains(&part.kind);
            let place = if heard { None } else { m.other.take(size) }.or_else(|| m.chip.take(size));
            let place = place.or_else(|| if heard && m.other.seen() { m.other.take(size) } else { None });
            let Some(place) = place else {
                self.states[nr] = State::Never;
                return Err(Trouble::NoMemory);
            };
            self.places[nr] = place.as_mut_ptr();
        }
        self.turns = true;
        // SAFETY: that place, which is never given back.
        unsafe { self.parts.begin(&mut m.disk, nr, self.places[nr], raw)? }
        self.now = Some(nr);
        Ok(())
    }
    fn step(&mut self, m: &mut Machine, most: usize, wait: bool) -> Result<(), Trouble> {
        match (self.parts.step(&mut m.disk, most, wait), self.now) {
            (Ok(true), Some(nr)) => (self.states[nr], self.now) = (State::Here, None),
            (Err(t), _) => {
                self.now = None;
                return Err(t);
            }
            _ => {}
        }
        Ok(())
    }

    /// Waits until a part is there.
    pub fn need(&mut self, m: &mut Machine, kind: Kind, id: u8, sub: u8) -> Result<&'static [u8], Trouble> {
        let nr = self.find(kind, id, sub).ok_or(Trouble::Unknown)?;
        loop {
            match self.states[nr] {
                State::Here => return self.bytes(nr).ok_or(Trouble::Unknown),
                State::Never => return Err(Trouble::NoMemory),
                State::Away if self.now.is_none() => self.begin(m, nr)?,
                State::Away => self.step(m, ALL, true)?,
            }
        }
    }

    /// What both machines have of some pictures, and what only the A1200 has.
    pub fn both(&mut self, m: &mut Machine, kind: [Kind; 2], id: u8, sub: u8) -> Result<[&'static [u8]; 2], Trouble> {
        let shared = self.need(m, kind[0], id, sub)?;
        Ok([shared, if MORE > 0 { self.need(m, kind[1], id, sub)? } else { &[] }])
    }

    /// Makes the picture of a room, so many dots wide. `by`: a page of the same room where nothing lies yet; the A1200 has its two parts
    /// there before it puts them together.
    pub fn ground(&mut self, m: &mut Machine, id: u8, sub: u8, width: usize, to: &mut [u8], by: &mut [u8]) -> Result<(), Trouble> {
        if MORE == 0 {
            return self.unpack(m, Kind::Ground, id, sub, to);
        }
        let (shared, finer) = by.split_at_mut(adv_parts::Machine::A500.picture(width, adv_parts::ROOM_HIGH));
        self.unpack(m, Kind::Ground, id, sub, shared)?;
        self.unpack(m, Kind::FinerGround, id, sub, finer)?;
        if room::join(shared, finer, width, to) { Ok(()) } else { Err(Trouble::Broken) }
    }

    /// Unpacks a part that stays packed; if it has no place in memory, straight from the disk.
    fn unpack(&mut self, m: &mut Machine, kind: Kind, id: u8, sub: u8, to: &mut [u8]) -> Result<(), Trouble> {
        let nr = self.find(kind, id, sub).ok_or(Trouble::Unknown)?;
        let part = self.parts.list().part(nr);
        if to.len() < part.size as usize {
            return Err(Trouble::Broken);
        }
        let to = &mut to[..part.size as usize];
        match self.need(m, kind, id, sub) {
            Ok(bytes) if part.packed => return if lz4::unpack(bytes, to) { Ok(()) } else { Err(Trouble::Broken) },
            Ok(bytes) => to.copy_from_slice(bytes),
            Err(Trouble::NoMemory) => {
                // The drive may still bring another part.
                while self.now.is_some() {
                    self.step(m, ALL, true)?;
                }
                self.turns = true;
                // SAFETY: nobody else has `to` until the part is there.
                unsafe { self.parts.begin(&mut m.disk, nr, to.as_mut_ptr(), false)? }
                while !self.parts.step(&mut m.disk, ALL, true)? {}
            }
            Err(t) => return Err(t),
        }
        Ok(())
    }

    /// Once for each picture: goes on with what is still missing. Without a disk it is quiet and asks again later.
    pub fn idle(&mut self, m: &mut Machine) {
        if self.now.is_some() {
            if self.step(m, LITTLE, false).is_err() {
                self.after = time::ticks() + LATER;
            }
        } else if let Some(nr) = self.next() {
            if time::ticks() >= self.after && self.begin(m, nr).is_err() && self.states[nr] == State::Away {
                self.after = time::ticks() + LATER;
            }
        } else {
            self.rest(m);
        }
    }

    /// The tune that shall be heard, all sounds, the rooms, the other tunes.
    fn next(&self) -> Option<usize> {
        let list = self.parts.list();
        let rank = |nr: usize| {
            let p = list.part(nr);
            if p.kind == Kind::Music as u8 && self.tune == Some(p.id) {
                0
            } else if p.kind == Kind::Sound as u8 {
                1
            } else if p.kind == Kind::Music as u8 {
                3
            } else {
                2
            }
        };
        self.all().filter(|nr| self.states[*nr] == State::Away).min_by_key(|nr| rank(*nr))
    }

    /// How many parts are here, and how many there are.
    pub fn count(&self) -> (usize, usize) {
        (self.all().filter(|nr| self.states[*nr] == State::Here).count(), self.all().count())
    }

    /// The motor off, if nothing is on its way.
    pub fn rest(&mut self, m: &mut Machine) {
        if self.now.is_none() && core::mem::take(&mut self.turns) {
            m.disk.motor(false);
        }
    }
    /// The disk is free for something else until the next `idle`.
    pub fn pause(&mut self, m: &mut Machine) {
        self.parts.pause(&mut m.disk);
        self.turns = true;
    }
}
