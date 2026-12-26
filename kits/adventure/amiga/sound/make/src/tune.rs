//! The tunes. Four voices in place of the PC's many: the melody; the chords, two voices by turns so that one can fade while the
//! next one comes; the sea. A whole chord with its slow beating is one wave of about a second. The melody is one turn of a string,
//! in a few waves that get duller as it dies away.

use crate::{MOST, MUSIC, period};
use adv_view::tone::{self, PLUCK, Piece};
use ami_contract::{Machine, TICKS, sound::CLOCK};
use amiga_bare_pack::{
    notes::{Tick, part, row},
    samples::resample,
};
use std::f64::consts::TAU;

/// The volume at the loudest place. Below 64, so that the samples have more steps; high enough for a smooth fall.
const FULL: f64 = 48.0;
/// Samples of a turn of the string, and the seconds at which it gets another wave.
const TURN: usize = 32;
const DULL: [f64; 5] = [0.0, 0.14, 0.34, 0.7, 1.3];
/// Seconds in which a chord comes and goes, as in `tone::music`.
const COME: f64 = 0.9;
const GO: f64 = 1.2;

/// A part of kind `Music`. None: nobody has made one of this name.
pub fn music(name: &str, machine: Machine) -> Option<Vec<u8>> {
    let piece = &tone::PIECES.iter().find(|p| p.0 == name)?.1;
    let most = tone::mix(name)?.iter().fold(0.0f32, |m, s| m.max(s.abs())) as f64;
    // From the PC's sums to a share of what a channel can give.
    let loud = 0.4 / most * MUSIC / MOST;
    let mut waves = vec![];
    let tune = melody(piece, loud, &mut waves);
    let [one, two] = chords(piece, loud, machine, &mut waves);
    let sea = sea(piece, loud, &mut waves);
    Some(part(tune.len(), &waves, &[tune, one, two, sea].map(|v| row(&v))))
}

fn ticks(seconds: f64) -> usize {
    (seconds * TICKS as f64).round() as usize
}
fn pitch(note: i32) -> f64 {
    440.0 * 2f64.powf((note - 69) as f64 / 12.0)
}
fn round(piece: &Piece) -> usize {
    ticks(piece.beat as f64 * (piece.bar * piece.chords.len()) as f64)
}
/// `loud`: how much the samples are for a channel at volume 64.
fn bytes(samples: &[f64], loud: f64) -> Vec<i8> {
    samples.iter().map(|s| (s * loud * 127.0).round().clamp(-127.0, 127.0) as i8).collect()
}

fn melody(piece: &Piece, loud: f64, waves: &mut Vec<Vec<i8>>) -> Vec<Tick> {
    let first = waves.len();
    // The lowest tone is as loud in all of them, so that nothing jumps where one follows the other.
    for t in DULL {
        let turn: Vec<f64> = (0..TURN)
            .map(|i| {
                PLUCK.iter().enumerate().fold(0.0, |sum, (nr, &(times, share, dies))| {
                    let bright = if nr == 0 { 1.0 } else { piece.bright as f64 };
                    let now = share as f64 * bright * (-t * (dies - PLUCK[0].2) as f64 * 0.55).exp();
                    sum + now * (TAU * times.round() as f64 * i as f64 / TURN as f64).sin()
                })
            })
            .collect();
        waves.push(bytes(&turn, 0.3 * loud * 64.0 / FULL));
    }
    let count = round(piece);
    let start = |n: &(f32, f32, i32)| ticks((n.0 * piece.beat) as f64);
    (0..count)
        .map(|now| {
            // The last one that began; before the first one that of the round before.
            let n = piece.tune.iter().rev().find(|n| start(n) <= now).unwrap_or(&piece.tune[piece.tune.len() - 1]);
            let t = ((now + count - start(n)) % count) as f64 / TICKS as f64;
            let rings = (n.1 * piece.beat) as f64 + 1.6;
            let volume = FULL * (-t * PLUCK[0].2 as f64 * 0.55).exp() * ((rings - t) / 0.3).clamp(0.0, 1.0);
            let wave = first + DULL.iter().rposition(|d| *d <= t).unwrap_or(0);
            // Never begun anew: a turn is so short that the next note simply goes on with it, without a click.
            Tick { wave: wave as u8, period: period(pitch(n.2) * TURN as f64), volume, begin: None }
        })
        .collect()
}

fn chords(piece: &Piece, loud: f64, machine: Machine, waves: &mut Vec<Vec<i8>>) -> [Vec<Tick>; 2] {
    let bar = piece.bar as f64 * piece.beat as f64;
    assert!(piece.chords.len().is_multiple_of(2), "two voices by turns");
    let mut known: Vec<(&[i32], u8, u16)> = vec![];
    let mut peak = 0.0f64;
    let mut made = vec![];
    for chord in piece.chords {
        if known.iter().all(|k| k.0 != *chord) {
            let (samples, period) = chord_wave(chord, bar, machine);
            peak = samples.iter().fold(peak, |m, s| m.max(s.abs()));
            known.push((chord, (waves.len() + made.len()) as u8, period));
            made.push(samples);
        }
    }
    let count = round(piece);
    assert!(peak * loud * 64.0 / FULL <= 1.0, "a chord is too loud for a channel");
    waves.extend(made.iter().map(|s| bytes(s, loud * 64.0 / FULL)));
    [0, 1].map(|voice| {
        (0..count)
            .map(|now| {
                // The chord of this voice that began last.
                let nr = (0..piece.chords.len()).rev().find(|n| n % 2 == voice && ticks(*n as f64 * bar) <= now);
                let nr = nr.unwrap_or(piece.chords.len() - 2 + voice);
                let since = (now + count - ticks(nr as f64 * bar)) % count;
                let t = since as f64 / TICKS as f64;
                let volume = FULL * (t / COME).min(1.0) * ((bar + GO - t) / GO).clamp(0.0, 1.0);
                let &(_, wave, period) = known.iter().find(|k| k.0 == piece.chords[nr]).expect("made above");
                Tick { wave, period, volume, begin: (since == 0).then_some(ticks(COME) as u8) }
            })
            .collect()
    })
}

/// A round in which all tones of the chord fit a whole number of times, or nearly so.
fn chord_wave(chord: &[i32], bar: f64, machine: Machine) -> (Vec<f64>, u16) {
    let period = period(match machine {
        Machine::A500 => 4_400.0,
        Machine::Aga => 7_500.0,
    });
    let rate = CLOCK as f64 / period as f64;
    // How far off the worst tone is, as a share of its pitch.
    let off = |count: usize| {
        let long = count as f64 / rate;
        chord.iter().map(|n| pitch(*n) * long).map(|turns| (turns.round() / turns - 1.0).abs()).fold(0.0, f64::max)
    };
    let sizes = (rate * 0.85) as usize / 2..(rate * 1.15) as usize / 2;
    let count = sizes.map(|n| n * 2).min_by(|a, b| off(*a).total_cmp(&off(*b))).expect("there are some");
    let long = count as f64 / rate;
    let mut samples = vec![0.0; count];
    for (nr, n) in chord.iter().enumerate() {
        for (times, share) in [(1.0, 1.0), (2.0, 0.25)] {
            let high = pitch(*n) * times;
            let turns = [high, high * 1.003].map(|p| (p * long).round());
            // Two low tones beat so slowly that the round is too short for it: then they are as loud as they are on average.
            let slow = |t: f64| (TAU / 2.0 * high * 0.003 * t).cos().powi(2);
            let less = if turns[0] == turns[1] {
                ((0..100).map(|i| slow(i as f64 / 100.0 * (bar + GO))).sum::<f64>() / 100.0).sqrt()
            } else {
                1.0
            };
            let loud = 0.5 * share * less * if nr == 0 { 0.34 } else { 0.13 };
            for (i, s) in samples.iter_mut().enumerate() {
                *s += loud * turns.iter().map(|t| (TAU * t * i as f64 / count as f64).sin()).sum::<f64>();
            }
        }
    }
    (samples, period)
}

/// Noise that swells twice in a round. On the PC it also gets brighter; here it has the colour of a middling swell.
fn sea(piece: &Piece, loud: f64, waves: &mut Vec<Vec<i8>>) -> Vec<Tick> {
    const COUNT: usize = 24_000;
    let noise = |edge: f64| {
        let mut seed = 1234u32;
        let mut dice = vec![];
        for _ in 0..COUNT {
            seed ^= seed << 13;
            seed ^= seed >> 17;
            seed ^= seed << 5;
            dice.push(seed as f64 / u32::MAX as f64 * 2.0 - 1.0);
        }
        let (mut a, mut b) = (0.0, 0.0);
        let mut out = vec![0.0; COUNT];
        // Twice, so that the end fits the beginning.
        for i in 0..2 * COUNT {
            a += (dice[i % COUNT] - a) * edge;
            b += (a - b) * 0.2;
            out[i % COUNT] = b * 0.7 * piece.sea as f64;
        }
        // The slowest part is only a thump on small speakers.
        let middle = out.iter().sum::<f64>() / COUNT as f64;
        out.iter_mut().for_each(|s| *s -= middle);
        out
    };
    let strong = |s: &[f64]| (s.iter().map(|v| v * v).sum::<f64>() / s.len() as f64).sqrt();
    let edge = |swell: f64| 0.05 + 0.1 * swell;
    let middling = noise(edge(0.8));
    let full = strong(&noise(edge(1.0))) / strong(&middling);
    let levels: Vec<f64> = (0..=20).map(|i| i as f64 / 20.0 * strong(&noise(edge(i as f64 / 20.0))) / strong(&middling) / full).collect();

    let period = period(3_600.0);
    let mut samples = resample(&middling, tone::RATE as f64, CLOCK as f64 / period as f64, true);
    samples.truncate(samples.len() & !1);
    let wave = waves.len() as u8;
    waves.push(bytes(&samples, loud * full * 64.0 / FULL));
    let count = round(piece);
    (0..count)
        .map(|now| {
            let swell = (now as f64 / count as f64 * TAU).sin().abs().powf(1.4);
            Tick { wave, period, volume: FULL * swell * levels[(swell * 20.0).round() as usize], begin: None }
        })
        .collect()
}
