//! Turns the sounds and tunes that the PC makes by program (`adv_view::tone`) into parts for the Amiga: small samples and rows of
//! notes, see `ami_contract::sound`. The packer calls [`sound`] and [`music`]; the test plays both through a sound chip made of
//! sums and compares them with the PC. Files that go before them (`adv_view::heard`) become samples too: [`recorded`], [`round`].

mod notes;
mod tune;

use adv_view::{heard::Heard, tone};
use ami_contract::{
    Machine, TICKS,
    sound::{CLOCK, GO_ON, Note},
};

/// As loud as the PC plays them (`tone::LOUD` and `tone::MUSIC`).
const LOUD: f64 = 0.6;
const MUSIC: f64 = 0.35;
/// The loudest place of a sound on the PC; here it is all that a channel can give.
const MOST: f64 = 0.5 * LOUD;

/// Sounds that are the same thing twice: name, seconds until it comes again. Saves half of the longest one.
const TWICE: [(&str, f32); 1] = [("oars", 1.15)];

pub use tune::music;

pub fn period(rate: f64) -> u16 {
    (CLOCK as f64 / rate).round() as u16
}

/// The most bytes of a recording: all sounds stay in memory, and the disk has 880 KB for everything.
const LONGEST: usize = 48 * 1024;
const LONGEST_ROUND: usize = 64 * 1024;
/// As few samples a second as still sound like something.
const SLOWEST: f64 = 4_000.0;

/// How much of a sound may be lost, and how many samples a second it may take. The filters of an A500 take the rest anyway.
fn means(machine: Machine) -> (f64, f64) {
    match machine {
        Machine::A500 => (0.03, 8_000.0),
        Machine::Aga => (0.01, 12_500.0),
    }
}

/// As few samples as leave all but a share of the sound: the period and the samples.
fn fewest(pc: &[f64], from: f64, lost: f64, fastest: f64) -> (u16, Vec<f64>) {
    let energy = |s: &[f64], rate: f64| s.iter().map(|v| v * v).sum::<f64>() / rate;
    let whole = energy(pc, from);
    let mut rate = SLOWEST.min(fastest);
    loop {
        let period = period(rate);
        let real = CLOCK as f64 / period as f64;
        let s = resample(pc, from, real, false);
        if energy(&s, real) >= whole * (1.0 - lost) || rate >= fastest {
            return (period, s);
        }
        rate = (rate * 1.12).min(fastest);
    }
}

/// Samples of a recording that take no more than `longest` bytes, how loud a channel plays them for a PC that plays them at `loud`, and
/// their period.
fn of_file(heard: &Heard, machine: Machine, longest: usize, loud: f64) -> Result<(u16, u8, Vec<i8>), String> {
    let most = longest as f64 / SLOWEST;
    let seconds = heard.seconds() as f64;
    if seconds > most {
        return Err(format!("it is {seconds:.0} seconds long, and {most:.0} are the most on an Amiga"));
    }
    let peak = heard.peak() as f64;
    if peak < 1e-4 {
        return Err("there is only silence in it".into());
    }
    let pc: Vec<f64> = heard.samples.iter().map(|s| *s as f64).collect();
    let (lost, fastest) = means(machine);
    let (period, mut samples) = fewest(&pc, heard.rate as f64, lost, fastest.min((longest - 4) as f64 / seconds));
    samples.truncate(longest);
    let most = samples.iter().fold(0.0f64, |m, s| m.max(s.abs()));
    let samples = samples.iter().map(|s| (s / most * 127.0).round() as i8).collect();
    Ok((period, (64.0 * peak * loud / MOST).round().clamp(1.0, 64.0) as u8, samples))
}

/// A part of kind `Sound` from a file.
pub fn recorded(heard: &Heard, machine: Machine) -> Result<Vec<u8>, String> {
    let (period, volume, samples) = of_file(heard, machine, LONGEST, LOUD)?;
    // The first word is silence.
    let mut bytes = vec![0, 0];
    bytes.extend(samples.iter().map(|s| *s as u8));
    Ok(sound_part(period, volume, 0, bytes))
}

/// A part of kind `Music` from a file: one sample, again and again, on one channel of each side.
pub fn round(heard: &Heard, machine: Machine) -> Result<Vec<u8>, String> {
    let (period, volume, mut samples) = of_file(heard, machine, LONGEST_ROUND, MUSIC)?;
    samples.truncate(samples.len() / 2 * 2);
    // The wave repeats by itself, without a click; where the notes begin again nothing changes.
    let note = Note { wait: 0, period, wave: 0, volume, attack: GO_ON, fall: 0 };
    Ok(notes::part(TICKS as usize * 60, &[samples], &[vec![note], vec![note]]))
}

fn sound_part(period: u16, volume: u8, again: u8, mut bytes: Vec<u8>) -> Vec<u8> {
    bytes.resize(bytes.len().next_multiple_of(2), 0);
    let mut out = vec![];
    out.extend(period.to_be_bytes());
    out.extend((bytes.len() as u16 / 2).to_be_bytes());
    out.extend([volume, again, 0, 0]);
    out.extend(bytes);
    out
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
    Some(sound_part(period, 64, twice.is_some() as u8, bytes))
}

/// Another number of samples a second, without what they can not hold. `round`: the end goes on at the beginning.
fn resample(s: &[f64], from: f64, to: f64, round: bool) -> Vec<f64> {
    let edge = (0.46 * to / from).min(0.5);
    let reach = (12.0 / edge) as i64;
    let count = (s.len() as f64 * to / from).round() as usize;
    (0..count)
        .map(|i| {
            let at = i as f64 * from / to;
            let first = at.floor() as i64;
            let (mut sum, mut all) = (0.0, 0.0);
            for k in first - reach..=first + reach {
                let x = at - k as f64;
                let turn = std::f64::consts::PI * x;
                let sinc = if x.abs() < 1e-9 { 2.0 * edge } else { (turn * 2.0 * edge).sin() / turn };
                let weight = sinc * (0.5 + 0.5 * (turn / (reach + 1) as f64).cos());
                let here = if round { s[k.rem_euclid(s.len() as i64) as usize] } else { *s.get(k as usize).unwrap_or(&0.0) };
                sum += weight * here;
                all += weight;
            }
            sum / all
        })
        .collect()
}
