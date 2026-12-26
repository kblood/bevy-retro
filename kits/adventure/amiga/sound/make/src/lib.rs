//! Turns the sounds and tunes that the PC makes by program (`adv_view::tone`) into parts for the Amiga: small samples and rows of
//! notes, see `ami_contract::sound`. The packer calls [`sound`] and [`music`]; the test plays both through a sound chip made of
//! sums and compares them with the PC. Files that go before them (`adv_view::heard`) become samples too: [`recorded`], [`round`].

mod tune;

use adv_view::{heard::Heard, tone};
use ami_contract::Machine;
use amiga_bare_pack::samples::{self, Recording, fewest, means};

/// As loud as the PC plays them (`tone::LOUD` and `tone::MUSIC`).
const LOUD: f64 = 0.6;
const MUSIC: f64 = 0.35;
/// The loudest place of a sound on the PC; here it is all that a channel can give.
const MOST: f64 = 0.5 * LOUD;

/// Sounds that are the same thing twice: name, seconds until it comes again. Saves half of the longest one.
const TWICE: [(&str, f32); 1] = [("oars", 1.15)];

pub use amiga_bare_pack::samples::period;
pub use tune::music;

fn heard(h: &Heard) -> Recording<'_> {
    Recording { samples: &h.samples, rate: h.rate }
}
/// A part of kind `Sound` from a file.
pub fn recorded(h: &Heard, machine: Machine) -> Result<Vec<u8>, String> {
    samples::recorded(heard(h), machine, LOUD / MOST)
}
/// A part of kind `Music` from a file.
pub fn round(h: &Heard, machine: Machine) -> Result<Vec<u8>, String> {
    samples::round(heard(h), machine, MUSIC / MOST)
}

/// A part of kind `Sound`. None: nobody has made one of this name.
pub fn sound(name: &str, machine: Machine) -> Option<Vec<u8>> {
    let mut pc: Vec<f64> = tone::sound(name)?.iter().map(|s| *s as f64).collect();
    let twice = TWICE.iter().find(|t| t.0 == name).map(|t| (t.1 * tone::RATE as f32) as usize);
    if let Some(half) = twice {
        pc.truncate(half);
    }
    let (lost, fastest) = means(machine);
    let (period, samples) = fewest(&pc, tone::RATE as f64, lost, fastest);
    let most = samples.iter().fold(0.0f64, |m, s| m.max(s.abs()));
    let mut bytes: Vec<u8> = samples.iter().map(|s| (s / most * 127.0).round() as i8 as u8).collect();
    while twice.is_none() && bytes.last() == Some(&0) {
        bytes.pop();
    }
    bytes.resize(bytes.len().next_multiple_of(2), 0);
    if twice.is_some() {
        // The silent word at the beginning is a part of the time.
        bytes.truncate(bytes.len() - 2);
    }
    bytes.splice(0..0, [0, 0]);
    Some(samples::part(period, 64, twice.is_some() as u8, bytes))
}
