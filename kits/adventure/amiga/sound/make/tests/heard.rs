//! What the Amiga would play, worked out by a sound chip made of sums, beside what the PC plays. Nothing is heard: the WAV files lie in
//! `CARGO_TARGET_TMPDIR`/heard for whoever wants to listen.

use adv_view::{heard::Heard, tone};
use adv_parts::{
    Machine, TICKS,
    sound::{CLOCK, Music, Sound},
};
use amiga_bare_sound::player::{Chip, Player};
use std::{f64::consts::TAU, path::PathBuf};

const SOUNDS: [&str; 13] =
    ["bell", "cat", "door", "trapdoor", "splash", "fire", "pour", "oars", "winch", "click", "lamp", "wind", "pickup"];
const PIECES: [&str; 5] = ["harbour", "lamp", "home", "square", "carol"];
const RATE: f64 = tone::RATE as f64;
/// The chip's steps are worked out so many times finer.
const FINE: usize = 4;

#[derive(Clone, Copy, Default)]
struct Channel {
    next: &'static [u8],
    now: &'static [u8],
    at: usize,
    period: u16,
    volume: u16,
    on: bool,
    /// Clocks until the next sample.
    left: f64,
}

/// Every sample is held for its period, as the chip does it, so its mirror tones are there too.
#[derive(Default)]
struct Paula {
    channels: [Channel; 4],
    out: Vec<f64>,
}

impl Chip for Paula {
    fn off(&mut self, channels: u16) {
        (0..4).filter(|c| channels >> c & 1 != 0).for_each(|c| self.channels[c].on = false);
    }
    fn on(&mut self, channels: u16) {
        for (_, c) in self.channels.iter_mut().enumerate().filter(|(c, _)| channels >> c & 1 != 0) {
            assert!(!c.on && c.next.len() >= 2 && c.period >= 124, "a channel must be off before it can begin");
            *c = Channel { on: true, now: c.next, at: 0, left: c.period as f64, ..*c };
        }
    }
    fn samples(&mut self, channel: usize, samples: &'static [u8]) {
        assert!(samples.len().is_multiple_of(2) && samples.len() < 0x20000);
        self.channels[channel].next = samples;
    }
    fn period(&mut self, channel: usize, period: u16) {
        self.channels[channel].period = period;
    }
    fn volume(&mut self, channel: usize, volume: u16) {
        assert!(volume <= 64);
        self.channels[channel].volume = volume;
    }
}

impl Paula {
    /// Time goes on to the next tick.
    fn run(&mut self, until: usize) {
        let step = CLOCK as f64 / (RATE * FINE as f64);
        while self.out.len() < until {
            let mut sum = 0.0;
            for c in self.channels.iter_mut().filter(|c| c.on) {
                let mut need = step;
                while need > 0.0 {
                    let take = need.min(c.left);
                    sum += c.now[c.at] as i8 as f64 / 128.0 * c.volume as f64 / 64.0 * take / step;
                    need -= take;
                    c.left -= take;
                    if c.left <= 0.0 {
                        c.left = c.period as f64;
                        c.at += 1;
                        if c.at == c.now.len() {
                            (c.now, c.at) = (c.next, 0);
                        }
                    }
                }
            }
            self.out.push(sum);
        }
    }
}

/// Plays for so many ticks; `at` may ask for something in each of them.
fn play(ticks: usize, mut at: impl FnMut(usize, &mut Player)) -> Vec<f64> {
    let (mut player, mut paula) = (Player::new(), Paula::default());
    for t in 0..ticks {
        at(t, &mut player);
        player.tick(&mut paula);
        paula.run(((t + 1) as f64 * RATE * FINE as f64 / TICKS as f64) as usize);
    }
    paula.out
}

/// The filters behind the chip, then the PC's rate. An A500 has one at 4.4 kHz that is always there; both have the one of the
/// power lamp, 3.1 kHz and steeper, which is on when a machine starts.
fn filters(s: &[f64], machine: Machine) -> Vec<f64> {
    let rate = RATE * FINE as f64;
    let mut s = s.to_vec();
    if machine == Machine::A500 {
        let k = 1.0 - (-TAU * 4_420.0 / rate).exp();
        let mut a = 0.0;
        s.iter_mut().for_each(|v| {
            a += (*v - a) * k;
            *v = a;
        });
    }
    let w = (TAU * 3_100.0 / rate / 2.0).tan();
    let q = std::f64::consts::SQRT_2;
    let n = 1.0 / (1.0 + q * w + w * w);
    let (b, a1, a2) = (w * w * n, 2.0 * (w * w - 1.0) * n, (1.0 - q * w + w * w) * n);
    let [mut x1, mut x2, mut y1, mut y2] = [0.0; 4];
    s.iter_mut().for_each(|v| {
        let y = b * (*v + 2.0 * x1 + x2) - a1 * y1 - a2 * y2;
        (x2, x1, y2, y1) = (x1, *v, y1, y);
        *v = y;
    });
    s.chunks(FINE).map(|c| c.iter().sum::<f64>() / c.len() as f64).collect()
}

/// The PC's samples as they would come out of the same sockets.
fn pc(s: &[f32], loud: f64, machine: Machine) -> Vec<f64> {
    let fine: Vec<f64> = s.iter().flat_map(|v| [*v as f64 * loud; FINE]).collect();
    filters(&fine, machine)
}

fn strong(s: &[f64]) -> f64 {
    (s.iter().map(|v| v * v).sum::<f64>() / s.len().max(1) as f64).sqrt()
}

/// How alike two rows are (1: the same but for loudness) at the best shift up to 50 ms, that shift, and how much louder b is in dB.
fn alike(a: &[f64], b: &[f64]) -> (f64, usize, f64) {
    let own = |s: &[f64]| s.iter().map(|v| v * v).sum::<f64>().sqrt();
    let (shift, sum) = (0..(RATE * 0.05) as usize)
        .map(|d| (d, a.iter().zip(&b[d..]).map(|(x, y)| x * y).sum::<f64>()))
        .max_by(|x, y| x.1.total_cmp(&y.1))
        .unwrap();
    (sum / own(a) / own(b), shift, 20.0 * (own(b) / own(a)).log10())
}

/// Strength of each third of an octave from 65 Hz to 2 kHz.
fn bands(s: &[f64]) -> Vec<f64> {
    let count = s.len();
    (0..15)
        .map(|b| {
            let edge = |b: usize| 65.0 * 2f64.powf(b as f64 / 3.0) * count as f64 / RATE;
            (edge(b).ceil() as usize..edge(b + 1).ceil() as usize)
                .map(|k| {
                    // One line of a Fourier sum (Goertzel).
                    let w = 2.0 * (TAU * k as f64 / count as f64).cos();
                    let (mut p, mut q) = (0.0, 0.0);
                    for (i, v) in s.iter().enumerate() {
                        let shape = 0.5 - 0.5 * (TAU * i as f64 / count as f64).cos();
                        (p, q) = (v * shape + w * p - q, p);
                    }
                    p * p + q * q - w * p * q
                })
                .sum::<f64>()
        })
        .collect()
}

fn keep(name: &str, machine: Machine, samples: &[f64]) {
    let folder = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join("heard");
    std::fs::create_dir_all(&folder).unwrap();
    let s: Vec<f32> = samples.iter().map(|v| *v as f32).collect();
    let name = format!("{name}-{machine:?}.wav").to_lowercase();
    std::fs::write(folder.join(name), tone::wav(&s)).unwrap();
}

fn sound(name: &str, machine: Machine) -> Sound<'static> {
    Sound(amiga_sound_make::sound(name, machine).unwrap().leak())
}
fn music(name: &str, machine: Machine) -> Music<'static> {
    Music(amiga_sound_make::music(name, machine).unwrap().leak())
}

#[test]
fn sounds_are_those_of_the_pc() {
    for machine in [Machine::A500, Machine::Aga] {
        let mut all = 0;
        for name in SOUNDS {
            let s = sound(name, machine);
            all += s.0.len();
            let own = tone::sound(name).unwrap();
            let ticks = own.len() * TICKS as usize / tone::RATE as usize + 10;
            let there = filters(
                &play(ticks, |t, p| {
                    if t == 0 {
                        p.play(s)
                    }
                }),
                machine,
            );
            // A channel is louder than the PC's number for it by the same factor for all, see `MOST`.
            let here = pc(&own, 1.0 / 0.5, machine);
            let (same, shift, louder) = alike(&here, &there);
            println!(
                "{machine:?} {name:8} {:6} bytes, {:5} a second, alike {same:.3}, {louder:+.1} dB, {:.0} ms later",
                s.0.len(),
                CLOCK / s.period() as u32,
                shift as f64 / RATE * 1000.0
            );
            assert!(same > 0.9 && louder.abs() < 1.5, "{machine:?} {name}");
            keep(&format!("sound-{name}"), machine, &there.iter().map(|v| v * 0.3).collect::<Vec<_>>());
            if machine == Machine::A500 {
                keep(&format!("sound-{name}-pc"), machine, &here.iter().map(|v| v * 0.3).collect::<Vec<_>>());
            }
        }
        println!("{machine:?}: all sounds {all} bytes");
    }
}

#[test]
fn tunes_are_those_of_the_pc() {
    for machine in [Machine::A500, Machine::Aga] {
        for name in PIECES {
            let m = music(name, machine);
            let own = tone::music(name).unwrap();
            let round = m.round() as usize;
            assert!((round as f64 / TICKS as f64 - own.len() as f64 / RATE).abs() < 0.03, "{name}: another length");
            // The second round: the first one comes slowly.
            let there = filters(
                &play(round * 2 + 4, |t, p| {
                    if t == 0 {
                        p.music(Some(m))
                    }
                }),
                machine,
            );
            let from = ((round + 2) as f64 * RATE / TICKS as f64) as usize;
            let there = &there[from..][..own.len() - 600];
            let here = pc(&own, 0.35 / 0.3, machine);
            let louder = 20.0 * (strong(there) / strong(&here)).log10();
            // Level by level: half a second, thirds of octaves; only what is not hidden behind the rest.
            let long = 11_025;
            let (a, b): (Vec<_>, Vec<_>) = here.chunks_exact(long).zip(there.chunks_exact(long)).map(|(a, b)| (bands(a), bands(b))).unzip();
            let most = a.iter().flatten().fold(0.0f64, |m, v| m.max(*v));
            let mut far: Vec<f64> = vec![];
            for (a, b) in a.iter().flatten().zip(b.iter().flatten()) {
                if *a > most * 0.003 {
                    far.push((10.0 * ((b + most * 1e-5) / a).log10()).abs());
                }
            }
            far.sort_by(f64::total_cmp);
            let middle = far[far.len() / 2];
            let whole = |s: &[Vec<f64>], b: usize| s.iter().map(|w| w[b]).sum::<f64>();
            let off: Vec<f64> = (0..15).map(|i| 10.0 * (whole(&b, i) / whole(&a, i)).log10()).collect();
            // Of the whole piece, for the thirds of octaves that count.
            let most = (0..15).map(|i| whole(&a, i)).fold(0.0, f64::max);
            let worst = (0..15).filter(|i| whole(&a, *i) > most * 0.01).map(|i| off[i].abs()).fold(0.0, f64::max);
            println!(
                "{machine:?} {name:8} {:6} bytes, {louder:+.1} dB; colour of the whole within {worst:.1} dB, half of the levels in time within {middle:.1}",
                m.0.len()
            );
            assert!(louder.abs() < 1.0 && worst < 3.5 && middle < 3.0, "{machine:?} {name}");
            keep(&format!("music-{name}"), machine, &there.iter().map(|v| v * 0.3).collect::<Vec<_>>());
            if machine == Machine::A500 {
                keep(&format!("music-{name}-pc"), machine, &here.iter().map(|v| v * 0.3).collect::<Vec<_>>());
            }
        }
    }
}

/// Two sounds over a piece: both are heard, the piece comes back whole, and in the end nothing is read any more.
#[test]
fn sounds_borrow_channels() {
    let machine = Machine::A500;
    let (piece, bell, click) = (music("lamp", machine), sound("bell", machine), sound("click", machine));
    let run = |sounds: bool| {
        let mut quiet = 0;
        let s = play(2000, |t, p| {
            match t {
                0 => p.music(Some(piece)),
                300 if sounds => p.play(bell),
                310 if sounds => p.play(click),
                1700 => p.music(None),
                _ => {}
            }
            if quiet == 0 && t > 1700 && p.quiet() {
                quiet = t;
            }
        });
        assert!((1764..1770).contains(&quiet), "silent at {quiet}");
        s
    };
    let (with, without) = (run(true), run(false));
    let at = |s: &[f64], from: usize, to: usize| {
        let tick = RATE as usize * FINE / TICKS as usize;
        s[from * tick..to * tick].to_vec()
    };
    let more = |from, to| strong(&at(&with, from, to)) / strong(&at(&without, from, to));
    assert!(more(302, 330) > 1.5, "the bell is not heard");
    // Behind them the chord and the sea begin anew, so only the loudness is the same.
    assert!((more(700, 1700) - 1.0).abs() < 0.05, "the piece is another one: {}", more(700, 1700));
    assert!(at(&with, 1780, 1990).iter().all(|v| *v == 0.0));
}

#[test]
fn recordings_are_taken_too() {
    // A tone of a quarter of a second, at another speed than the PC's own ones, as loud as those.
    let tone = |seconds: f64, loud: f64| Heard {
        samples: (0..(seconds * 44_100.0) as usize).map(|i| ((TAU * 440.0 * i as f64 / 44_100.0).sin() * loud) as f32).collect(),
        rate: 44_100,
    };
    for machine in [Machine::A500, Machine::Aga] {
        let s = Sound(amiga_sound_make::recorded(&tone(0.25, 0.5), machine).unwrap().leak());
        assert!(s.volume() == 64 && s.samples().len() < 1100 && s.samples()[..2] == [0, 0]);
        assert_eq!(Sound(&amiga_sound_make::recorded(&tone(0.25, 0.25), machine).unwrap()).volume(), 32);
        // Music goes round and round without a gap: 110 turns of the tone.
        let m = Music(amiga_sound_make::round(&tone(0.25, 0.5), machine).unwrap().leak());
        let there = play(150, |t, p| {
            if t == 0 {
                p.music(Some(m))
            }
        });
        // Behind the slope, never quiet for a hundredth of a second.
        let part = (RATE / 100.0) as usize;
        let levels: Vec<f64> = there[there.len() / 2 + part..].chunks_exact(part).map(strong).collect();
        let most = levels.iter().fold(0.0f64, |m, v| m.max(*v));
        assert!(most > 0.1 && levels.iter().all(|v| *v > most * 0.7), "{machine:?} {levels:?}");
        // What is too long is said, not cut.
        assert!(amiga_sound_make::recorded(&tone(13.0, 0.5), machine).unwrap_err().contains("12 are the most"));
        assert!(amiga_sound_make::recorded(&tone(11.9, 0.5), machine).unwrap().len() <= 48 * 1024 + 10);
        assert!(amiga_sound_make::round(&tone(17.0, 0.5), machine).unwrap_err().contains("16 are the most"));
    }
}
