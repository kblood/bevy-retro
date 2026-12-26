//! The Amiga's sounds and music on a sound card that only takes bytes: `amiga_bare_sound::player` says fifty times a second what the
//! four channels do, as on the Amiga, and [`Soft`] is the chip that it says it to.
//!
//! The card reads a ring of samples round and round ([`RING`], one place for each of [`PLACES`] ticks). [`Mixer`] writes ahead of it by
//! [`AHEAD`] ticks, so that a room may take its time to load. A sound must be heard at once all the same: the mixer keeps what
//! player and chip were at the beginning of each tick, goes back to the one the card is about to reach, and writes from there anew.
//!
//! It uses `core` only: dos/player includes it for the machine, dos/packstory for its tests on the PC.

use amiga_bare_format::sound::{CLOCK, Music, Sound};
use amiga_bare_sound::player::{Chip, Player};
use core::mem::MaybeUninit;

/// Samples a second, and in a tick.
pub const RATE: u32 = 20_000;
pub const TICK: usize = RATE as usize / 50;
pub const PLACES: usize = 80;
pub const RING: usize = PLACES * TICK;
/// Ticks that are written ahead, and those that the card may read while one of them is written.
const AHEAD: u32 = 70;
const NEAR: u32 = 2;
/// A sample is counted in parts of this many bits.
const PART: u32 = 14;
/// Louder than the Amiga's four channels at once by this shift; what is too much is cut.
const LOUD: i32 = 7;

#[derive(Clone, Copy)]
struct Channel {
    on: bool,
    now: &'static [u8],
    next: &'static [u8],
    at: u32,
    step: u32,
    volume: i32,
}

/// Paula as far as [`Player`] knows her.
pub struct Soft([Channel; 4]);

impl Soft {
    pub const fn new() -> Soft {
        Soft([Channel { on: false, now: &[], next: &[], at: 0, step: 0, volume: 0 }; 4])
    }

    /// The next tick, as bytes with silence at 128.
    pub fn mix(&mut self, out: &mut [u8; TICK]) {
        let mut sums = [0i32; TICK];
        for c in &mut self.0 {
            if !c.on || c.now.is_empty() {
                continue;
            }
            let mut end = (c.now.len() as u32) << PART;
            for sum in &mut sums {
                *sum += c.now[(c.at >> PART) as usize] as i8 as i32 * c.volume;
                c.at += c.step;
                while c.at >= end {
                    c.at -= end;
                    c.now = c.next;
                    end = (c.now.len() as u32) << PART;
                }
            }
        }
        for (o, sum) in out.iter_mut().zip(sums) {
            *o = ((sum >> LOUD).clamp(-128, 127) + 128) as u8;
        }
    }
}

impl Default for Soft {
    fn default() -> Self {
        Soft::new()
    }
}

impl Chip for Soft {
    fn off(&mut self, channels: u16) {
        for (i, c) in self.0.iter_mut().enumerate() {
            c.on &= channels & 1 << i == 0;
        }
    }
    fn on(&mut self, channels: u16) {
        for (i, c) in self.0.iter_mut().enumerate() {
            if channels & 1 << i != 0 && !c.on {
                (c.on, c.now, c.at) = (true, c.next, 0);
            }
        }
    }
    fn samples(&mut self, channel: usize, samples: &'static [u8]) {
        // Nothing to go round in would never end.
        if !samples.is_empty() {
            self.0[channel].next = samples;
        }
    }
    fn period(&mut self, channel: usize, period: u16) {
        self.0[channel].step = ((CLOCK as u64) << PART).div_ceil(RATE as u64) as u32 / period.max(1) as u32;
    }
    fn volume(&mut self, channel: usize, volume: u16) {
        self.0[channel].volume = volume.min(64) as i32;
    }
}

struct Now {
    player: Player,
    soft: Soft,
}

/// Where it lies must hold it for good: it is too large for a stack ([`Mixer::begin`]).
pub struct Mixer {
    now: Now,
    /// By place in the ring: what was there before that tick was written.
    kept: [MaybeUninit<Now>; PLACES],
    /// The next tick to write.
    next: u32,
    /// Times that the card has overtaken it.
    pub late: u32,
}

impl Mixer {
    /// # Safety
    /// `at` can be written and is aligned for a `Mixer`.
    pub unsafe fn begin(at: *mut Mixer) {
        unsafe {
            (&raw mut (*at).now).write(Now { player: Player::new(), soft: Soft::new() });
            (&raw mut (*at).next).write(NEAR);
            (&raw mut (*at).late).write(0);
        }
    }

    /// Writes until enough is ahead. `played`: samples that the card has read since it began.
    pub fn go_on(&mut self, played: u32, ring: &mut [u8]) {
        let card = played / TICK as u32;
        if self.next < card + NEAR {
            // It heard the ring once more, or silence (the loader sees to that): the music goes on from here.
            self.next = card + NEAR;
            self.late += 1;
        }
        while self.next < card + AHEAD {
            let place = self.next as usize % PLACES;
            // SAFETY: both are plain values without a destructor; the copy is only ever put back in the place of the original.
            unsafe { core::ptr::copy_nonoverlapping(&raw const self.now, self.kept[place].as_mut_ptr(), 1) };
            self.now.player.tick(&mut self.now.soft);
            let out = &mut ring[place * TICK..][..TICK];
            self.now.soft.mix(out.try_into().unwrap_or_else(|_| unreachable!()));
            self.next += 1;
        }
    }

    /// Something new, to be heard as soon as the card can: what was written behind that is written again.
    fn change(&mut self, played: u32, ring: &mut [u8], what: impl FnOnce(&mut Player)) {
        let from = played / TICK as u32 + NEAR;
        if from < self.next {
            // SAFETY: `go_on` has kept every tick from there to `next`: that are fewer than there are places.
            unsafe { core::ptr::copy_nonoverlapping(self.kept[from as usize % PLACES].as_ptr(), &raw mut self.now, 1) };
            self.next = from;
        }
        what(&mut self.now.player);
        self.go_on(played, ring);
    }

    pub fn play(&mut self, played: u32, ring: &mut [u8], sound: Sound<'static>) {
        self.change(played, ring, |p| p.play(sound));
    }
    pub fn music(&mut self, played: u32, ring: &mut [u8], piece: Option<Music<'static>>) {
        self.change(played, ring, |p| p.music(piece));
    }
    pub fn allow(&mut self, played: u32, ring: &mut [u8], on: bool) {
        self.change(played, ring, |p| p.allow(on, on));
    }
    /// Samples since the beginning that are written.
    pub fn written(&self) -> u32 {
        self.next * TICK as u32
    }
}

/// SOUND.BIN, which dos/packstory writes: the number of parts (u32), then for each 12 bytes: 0 for a sound or 1 for a piece of music, its
/// number in the story, two zeros, where it begins in the file and its length (u32 each, little-endian). The parts are the Amiga's.
#[derive(Clone, Copy)]
pub struct Sounds<'a>(pub &'a [u8]);

impl<'a> Sounds<'a> {
    fn long(&self, at: usize) -> usize {
        self.0.get(at..at + 4).map_or(0, |b| u32::from_le_bytes([b[0], b[1], b[2], b[3]]) as usize)
    }
    fn part(&self, music: bool, nr: u8) -> Option<&'a [u8]> {
        let row = (0..self.long(0)).map(|i| 4 + i * 12).find(|at| self.0.get(*at..at + 2) == Some(&[music as u8, nr]))?;
        self.0.get(self.long(row + 4)..)?.get(..self.long(row + 8))
    }
    pub fn sound(&self, nr: u8) -> Option<Sound<'a>> {
        self.part(false, nr).map(Sound)
    }
    pub fn music(&self, nr: u8) -> Option<Music<'a>> {
        self.part(true, nr).map(Music)
    }
}
