//! Sounds and music, worked out from sums when they are first needed: no recordings. Names are those of the story.

use std::f32::consts::TAU;

/// Samples a second.
pub const RATE: u32 = 22_050;
/// How loud the PC plays sounds and music.
pub const LOUD: f32 = 0.6;
pub const MUSIC: f32 = 0.35;
const R: f32 = RATE as f32;

/// Chance that is the same each time.
struct Dice(u32);
impl Dice {
    /// From -1 to 1.
    fn roll(&mut self) -> f32 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 17;
        self.0 ^= self.0 << 5;
        self.0 as f32 / u32::MAX as f32 * 2.0 - 1.0
    }
}

struct Wave(Vec<f32>);

impl Wave {
    fn new(seconds: f32) -> Wave {
        Wave(vec![0.0; (seconds * R) as usize])
    }

    /// Adds `f(seconds since the start of this part, share of it)`.
    fn add(&mut self, from: f32, long: f32, mut f: impl FnMut(f32, f32) -> f32) {
        let first = (from * R) as usize;
        let count = (long * R) as usize;
        for i in 0..count {
            if let Some(s) = self.0.get_mut(first + i) {
                *s += f(i as f32 / R, i as f32 / count as f32);
            }
        }
    }

    /// A tone that rings out. `parts`: pitch as a multiple, loudness, and how fast it dies.
    fn ring(&mut self, from: f32, long: f32, pitch: f32, loud: f32, parts: &[(f32, f32, f32)]) {
        for &(times, share, dies) in parts {
            self.add(from, long, |t, _| (TAU * pitch * times * t).sin() * loud * share * (-t * dies).exp() * (t * 400.0).min(1.0));
        }
    }

    /// Rushing: noise through a filter whose edge moves from `low` to `high` dots a second, shaped by `shape(share)`.
    fn rush(&mut self, from: f32, long: f32, low: f32, high: f32, seed: u32, loud: f32, shape: impl Fn(f32) -> f32) {
        let mut dice = Dice(seed);
        let (mut a, mut b, mut slow) = (0.0f32, 0.0f32, 0.0f32);
        self.add(from, long, |_, share| {
            let edge = (TAU * (low + (high - low) * share) / R).min(0.9);
            a += (dice.roll() - a) * edge;
            b += (a - b) * edge;
            // Without the deepest part, which small speakers only rattle at.
            slow += (b - slow) * 0.01;
            (b - slow) * loud * shape(share)
        });
    }

    /// Wood or iron that sticks and slips.
    fn creak(&mut self, from: f32, long: f32, low: f32, high: f32, loud: f32) {
        let mut phase = 0.0f32;
        let mut soft = 0.0f32;
        self.add(from, long, |t, share| {
            let pitch = low + (high - low) * (share * std::f32::consts::PI).sin() + 9.0 * (t * 31.0).sin();
            phase = (phase + pitch / R).fract();
            let saw = (1.0 - phase).powi(6) - 0.14;
            soft += (saw - soft) * 0.35;
            soft * loud * (share * std::f32::consts::PI).sin().powf(0.6)
        });
    }

    fn thud(&mut self, from: f32, pitch: f32, loud: f32) {
        self.add(from, 0.3, |t, _| (TAU * pitch * t * (1.0 - t * 0.9)).sin() * loud * (-t * 17.0).exp());
        self.rush(from, 0.06, 900.0, 300.0, 77, loud * 1.2, |s| 1.0 - s);
    }

    /// So that the loudest place has this height.
    fn level(mut self, to: f32) -> Vec<f32> {
        let most = self.0.iter().fold(0.0f32, |m, s| m.max(s.abs())).max(1e-6);
        let count = self.0.len();
        for (i, s) in self.0.iter_mut().enumerate() {
            // The last hundredth of a second fades, or it would click.
            let end = ((count - i) as f32 / (R * 0.01)).min(1.0);
            *s *= to / most * end;
        }
        self.0
    }
}

const BELL: [(f32, f32, f32); 7] =
    [(0.5, 0.5, 1.1), (1.0, 1.0, 1.7), (1.19, 0.6, 2.2), (1.5, 0.35, 2.8), (2.0, 0.6, 3.2), (2.74, 0.3, 5.0), (4.1, 0.2, 9.0)];
/// How a string rings: see `Wave::ring`.
pub const PLUCK: [(f32, f32, f32); 4] = [(1.0, 1.0, 2.6), (2.0, 0.35, 4.5), (3.0, 0.14, 7.0), (4.02, 0.08, 10.0)];

/// Everything [`music`] knows.
pub const TUNES: [(&str, &str); 5] = [
    ("carol", "the ending carol: Højt fra træets grønne top"),
    ("harbour", "a quiet night by the water"),
    ("home", "coming home, warm and slow"),
    ("lamp", "up in the lamp room"),
    ("square", "a small tune for the Christmas square, looping"),
];

/// Everything [`sound`] knows, and what a player hears in it.
pub const SOUNDS: [(&str, &str); 13] = [
    ("bell", "a brass bell, rung once"),
    ("cat", "a cat that answers"),
    ("click", "a small switch"),
    ("door", "a wooden door"),
    ("fire", "a fire that crackles"),
    ("lamp", "a large lamp takes light"),
    ("oars", "two strokes with the oars"),
    ("pickup", "one gets something; it comes by itself with every item"),
    ("pour", "something is poured"),
    ("splash", "something falls into the water"),
    ("trapdoor", "a heavy flap falls shut"),
    ("winch", "a winch turns by one notch"),
    ("wind", "a gust of wind"),
];

/// A sound that is heard once. `None`: nobody has made one of this name.
pub fn sound(name: &str) -> Option<Vec<f32>> {
    let hump = |s: f32| (s * std::f32::consts::PI).sin();
    let mut w = Wave::new(match name {
        "bell" => 3.0,
        "wind" => 2.8,
        "oars" => 2.4,
        "lamp" => 2.6,
        "pour" | "splash" | "winch" | "fire" => 1.4,
        _ => 0.9,
    });
    match name {
        "bell" => w.ring(0.0, 3.0, 640.0, 1.0, &BELL),
        "click" => {
            w.ring(0.0, 0.1, 2100.0, 0.8, &[(1.0, 1.0, 70.0), (1.7, 0.5, 90.0)]);
            w.ring(0.07, 0.1, 1500.0, 0.5, &[(1.0, 1.0, 70.0)]);
        }
        "pickup" => {
            w.ring(0.0, 0.5, 587.0, 0.7, &PLUCK);
            w.ring(0.09, 0.7, 880.0, 0.8, &PLUCK);
        }
        "door" => {
            w.creak(0.0, 0.55, 90.0, 170.0, 1.0);
            w.thud(0.55, 95.0, 1.6);
        }
        "trapdoor" => {
            w.creak(0.0, 0.35, 60.0, 110.0, 0.9);
            w.thud(0.36, 70.0, 2.2);
            w.thud(0.52, 82.0, 0.8);
        }
        "splash" => {
            w.rush(0.0, 0.25, 4500.0, 1500.0, 5, 2.0, |s| (1.0 - s) * (s * 30.0).min(1.0));
            w.rush(0.12, 1.1, 1700.0, 350.0, 6, 2.4, |s| (1.0 - s).powi(2));
        }
        "fire" => {
            w.rush(0.0, 0.7, 300.0, 1600.0, 9, 2.6, hump);
            let mut dice = Dice(31);
            for i in 0..9 {
                let at = 0.35 + i as f32 * 0.1 + dice.roll() * 0.04;
                w.rush(at, 0.02, 5000.0, 2000.0, 40 + i, 1.4, |s| 1.0 - s);
            }
        }
        "pour" => {
            w.rush(0.0, 1.3, 900.0, 1500.0, 12, 0.8, |s| hump(s).powf(0.4));
            let mut dice = Dice(8);
            for i in 0..22 {
                // Bubbles: short tones that rise, higher as the vessel fills.
                let pitch = 380.0 + i as f32 * 22.0 + dice.roll() * 90.0;
                w.add(0.05 + i as f32 * 0.055, 0.05, |t, s| (TAU * pitch * t * (1.0 + 6.0 * t)).sin() * 0.45 * hump(s));
            }
        }
        "oars" => {
            for at in [0.0, 1.15] {
                w.creak(at, 0.4, 70.0, 120.0, 0.7);
                w.rush(at + 0.3, 0.8, 1500.0, 400.0, 21, 2.2, |s| (1.0 - s) * (s * 12.0).min(1.0));
            }
        }
        "winch" => {
            for i in 0..9 {
                w.ring(0.02 + i as f32 * 0.12, 0.09, 900.0 + 60.0 * (i % 2) as f32, 0.7, &[(1.0, 1.0, 60.0), (2.6, 0.6, 80.0)]);
            }
            w.creak(0.0, 1.15, 45.0, 70.0, 0.35);
        }
        "lamp" => {
            for (i, pitch) in [146.8, 220.0, 293.7, 440.0, 587.3].iter().enumerate() {
                let late = i as f32 * 0.14;
                w.add(late, 2.4 - late, |t, s| (TAU * pitch * t).sin() * 0.4 * hump(s.powf(0.6)));
            }
            w.rush(0.0, 0.8, 200.0, 900.0, 15, 1.2, hump);
        }
        "wind" => {
            w.rush(0.0, 1.6, 350.0, 900.0, 3, 2.4, hump);
            w.rush(0.9, 1.9, 850.0, 300.0, 4, 2.4, hump);
        }
        "cat" => {
            let mut phase = 0.0f32;
            let (mut a, mut b) = (0.0f32, 0.0f32);
            w.add(0.0, 0.62, |t, s| {
                let pitch = 470.0 + 260.0 * hump(s.powf(0.7)) - 90.0 * s + 10.0 * (t * 38.0).sin();
                phase = (phase + pitch / R).fract();
                // The mouth opens and closes again.
                let edge = TAU * (700.0 + 2300.0 * hump(s)) / R;
                a += (phase * 2.0 - 1.0 - a) * edge.min(0.9);
                b += (a - b) * edge.min(0.9);
                b * hump(s).powf(0.5)
            });
        }
        _ => return None,
    }
    Some(w.level(0.5))
}

/// A piece that goes round: chords with a melody over them. Each number is a half tone, 69 is the tuning A.
pub struct Piece {
    pub beat: f32,
    /// Beats a chord lasts, and its notes.
    pub bar: usize,
    pub chords: &'static [&'static [i32]],
    /// Beat, length in beats, note.
    pub tune: &'static [(f32, f32, i32)],
    /// How bright the tune is, and how much sea there is.
    pub bright: f32,
    pub sea: f32,
}

pub const PIECES: [(&str, Piece); 5] = [
    (
        "harbour",
        Piece {
            beat: 0.86,
            bar: 4,
            chords: &[&[38, 57, 62, 65], &[34, 58, 62, 65], &[36, 55, 60, 64], &[33, 57, 61, 64]],
            tune: &[
                (1.0, 1.0, 69),
                (2.0, 1.5, 65),
                (3.5, 0.5, 64),
                (4.0, 3.0, 62),
                (9.0, 1.0, 67),
                (10.0, 1.5, 64),
                (11.5, 0.5, 60),
                (12.0, 3.0, 61),
            ],
            bright: 0.5,
            sea: 1.0,
        },
    ),
    (
        "lamp",
        Piece {
            beat: 0.62,
            bar: 6,
            chords: &[&[43, 62, 67, 71], &[40, 59, 64, 67], &[36, 60, 64, 67], &[38, 57, 62, 66]],
            tune: &[
                (0.0, 2.0, 79),
                (2.0, 1.0, 78),
                (3.0, 3.0, 74),
                (7.0, 1.0, 71),
                (8.0, 1.0, 74),
                (9.0, 3.0, 76),
                (12.0, 2.0, 72),
                (14.0, 1.0, 76),
                (15.0, 3.0, 79),
                (19.0, 1.0, 78),
                (20.0, 1.0, 76),
                (21.0, 3.0, 74),
            ],
            bright: 0.8,
            sea: 0.25,
        },
    ),
    (
        "home",
        Piece {
            beat: 0.5,
            bar: 3,
            chords: &[
                &[38, 57, 62, 66],
                &[43, 59, 62, 67],
                &[38, 57, 62, 66],
                &[45, 57, 61, 64],
                &[47, 59, 62, 66],
                &[43, 59, 62, 67],
                &[45, 57, 61, 64],
                &[38, 57, 62, 66],
            ],
            tune: &[
                (0.0, 1.0, 74),
                (1.0, 1.0, 76),
                (2.0, 1.0, 78),
                (3.0, 2.0, 79),
                (5.0, 1.0, 78),
                (6.0, 2.0, 74),
                (8.0, 1.0, 69),
                (9.0, 3.0, 73),
                (12.0, 1.0, 74),
                (13.0, 1.0, 76),
                (14.0, 1.0, 78),
                (15.0, 2.0, 71),
                (17.0, 1.0, 74),
                (18.0, 2.0, 73),
                (20.0, 1.0, 76),
                (21.0, 3.0, 74),
            ],
            bright: 0.6,
            sea: 0.5,
        },
    ),
    (
        "square",
        Piece {
            beat: 0.5,
            bar: 4,
            chords: &[&[43, 59, 62, 67], &[40, 59, 64, 67], &[36, 60, 64, 67], &[38, 57, 62, 66], &[43, 59, 62, 67], &[38, 57, 62, 66]],
            tune: &[
                (0.0, 1.0, 74),
                (1.0, 1.0, 71),
                (2.0, 2.0, 67),
                (4.0, 1.0, 69),
                (5.0, 1.0, 71),
                (6.0, 2.0, 72),
                (8.0, 1.0, 71),
                (9.0, 1.0, 69),
                (10.0, 2.0, 67),
                (12.0, 1.0, 64),
                (13.0, 1.0, 67),
                (14.0, 2.0, 69),
                (16.0, 1.0, 71),
                (17.0, 1.0, 69),
                (18.0, 2.0, 67),
                (20.0, 1.0, 66),
                (21.0, 1.0, 69),
                (22.0, 2.0, 74),
            ],
            bright: 0.6,
            sea: 0.0,
        },
    ),
    // The carol "Højt fra træets grønne top" (Emil Horneman, 1848, public domain), once through; the setting is ours.
    // Where the notes come from: story/xmas/NEEDS.md.
    (
        "carol",
        Piece {
            beat: 0.7,
            bar: 2,
            chords: &[
                &[43, 59, 62, 67],
                &[40, 59, 64, 67],
                &[36, 60, 64, 67],
                &[43, 59, 62, 67],
                &[38, 57, 62, 66],
                &[40, 59, 64, 67],
                &[38, 57, 62, 66],
                &[38, 57, 62, 66],
                &[40, 59, 64, 67],
                &[43, 59, 62, 67],
                &[45, 57, 60, 64],
                &[36, 60, 64, 67],
                &[45, 57, 60, 64],
                &[43, 59, 62, 67],
                &[38, 57, 62, 66],
                &[43, 59, 62, 67],
            ],
            tune: &[
                (0.0, 0.5, 71),
                (0.5, 0.5, 74),
                (1.0, 0.5, 72),
                (1.5, 0.5, 69),
                (2.0, 0.5, 71),
                (2.5, 0.5, 79),
                (3.0, 1.0, 74),
                (4.0, 0.5, 76),
                (4.5, 0.5, 74),
                (5.0, 0.5, 71),
                (5.5, 0.5, 67),
                (6.0, 1.0, 69),
                (7.0, 1.0, 71),
                (8.0, 0.5, 69),
                (8.5, 0.5, 74),
                (9.0, 0.5, 78),
                (9.5, 0.5, 69),
                (10.0, 0.75, 69),
                (10.75, 0.25, 67),
                (11.0, 1.0, 66),
                (12.0, 0.5, 66),
                (12.5, 0.5, 69),
                (13.0, 0.5, 74),
                (13.5, 0.5, 66),
                (14.0, 1.0, 64),
                (15.0, 1.0, 62),
                (16.0, 0.5, 64),
                (16.5, 0.5, 66),
                (17.0, 0.5, 67),
                (17.5, 0.5, 71),
                (18.0, 0.75, 74),
                (18.75, 0.25, 72),
                (19.0, 1.0, 71),
                (20.0, 0.5, 69),
                (20.5, 0.5, 71),
                (21.0, 0.5, 72),
                (21.5, 0.5, 76),
                (22.0, 0.75, 79),
                (22.75, 0.25, 77),
                (23.0, 1.0, 76),
                (24.0, 0.5, 74),
                (24.5, 0.5, 79),
                (25.0, 0.5, 76),
                (25.5, 0.5, 72),
                (26.0, 1.0, 69),
                (27.0, 1.0, 71),
                (28.0, 0.5, 72),
                (28.5, 0.5, 76),
                (29.0, 0.5, 72),
                (29.5, 0.5, 69),
                (30.0, 1.0, 66),
                (31.0, 1.0, 67),
            ],
            bright: 0.6,
            sea: 0.0,
        },
    ),
];

/// A piece of music that can be repeated without a seam.
pub fn music(name: &str) -> Option<Vec<f32>> {
    let mut out = mix(name)?;
    let most = out.iter().fold(0.0f32, |m, s| m.max(s.abs())).max(1e-6);
    out.iter_mut().for_each(|s| *s *= 0.4 / most);
    Some(out)
}

/// The same, as loud as its parts add up to.
pub fn mix(name: &str) -> Option<Vec<f32>> {
    let piece = &PIECES.iter().find(|p| p.0 == name)?.1;
    let long = piece.beat * (piece.bar * piece.chords.len()) as f32;
    let count = (long * R) as usize;
    let mut out = vec![0.0f32; count];
    let pitch = |note: i32| 440.0 * 2f32.powf((note - 69) as f32 / 12.0);
    // What still rings at the end goes on at the beginning.
    let mut note = |from: f32, seconds: f32, f: &dyn Fn(f32) -> f32| {
        let first = (from * R) as usize;
        for i in 0..(seconds * R) as usize {
            out[(first + i) % count] += f(i as f32 / R);
        }
    };
    let bar = piece.bar as f32 * piece.beat;
    for (nr, chord) in piece.chords.iter().enumerate() {
        for (i, &n) in chord.iter().enumerate() {
            let (p, loud) = (pitch(n), if i == 0 { 0.34 } else { 0.13 });
            let hold = bar + 1.2;
            note(nr as f32 * bar, hold, &|t| {
                let shape = (t / 0.9).min(1.0) * ((hold - t) / 1.2).clamp(0.0, 1.0);
                let voice = |p: f32| (TAU * p * t).sin() + 0.25 * (TAU * p * 2.0 * t).sin();
                // Two that are not quite in tune sound like more than two.
                (voice(p) + voice(p * 1.003)) * 0.5 * loud * shape
            });
        }
    }
    for &(at, beats, n) in piece.tune {
        let p = pitch(n);
        let rings = beats * piece.beat + 1.6;
        note(at * piece.beat, rings, &|t| {
            let end = ((rings - t) / 0.3).min(1.0);
            PLUCK.iter().enumerate().fold(0.0, |sum, (i, (times, share, dies))| {
                let share = if i == 0 { *share } else { share * piece.bright };
                sum + (TAU * p * times * t).sin() * share * (-t * dies * 0.55).exp()
            }) * 0.3
                * (t * 90.0).min(1.0)
                * end
        });
    }
    // The sea breathes twice in a round; its two ends meet because the noise fades out there.
    let mut dice = Dice(1234);
    let (mut a, mut b) = (0.0f32, 0.0f32);
    for (i, s) in out.iter_mut().enumerate() {
        let share = i as f32 / count as f32;
        let swell = (share * TAU).sin().abs().powf(1.4);
        a += (dice.roll() - a) * (0.05 + 0.1 * swell);
        b += (a - b) * 0.2;
        *s += b * swell * 0.7 * piece.sea;
    }
    Some(out)
}

/// As a file that any player reads: one channel, sixteen bits.
pub fn wav(samples: &[f32]) -> Vec<u8> {
    let bytes = samples.len() as u32 * 2;
    let mut out = Vec::with_capacity(44 + bytes as usize);
    out.extend(b"RIFF");
    out.extend((36 + bytes).to_le_bytes());
    out.extend(b"WAVEfmt ");
    out.extend(16u32.to_le_bytes());
    out.extend(1u16.to_le_bytes());
    out.extend(1u16.to_le_bytes());
    out.extend(RATE.to_le_bytes());
    out.extend((RATE * 2).to_le_bytes());
    out.extend(2u16.to_le_bytes());
    out.extend(16u16.to_le_bytes());
    out.extend(b"data");
    out.extend(bytes.to_le_bytes());
    for s in samples {
        out.extend(((s.clamp(-1.0, 1.0) * 32_767.0) as i16).to_le_bytes());
    }
    out
}

#[cfg(test)]
mod tests {
    #[test]
    fn every_name_in_the_lists_is_made() {
        assert!(super::SOUNDS.iter().all(|s| super::sound(s.0).is_some()));
        assert!(super::TUNES.iter().all(|s| super::music(s.0).is_some()) && super::TUNES.len() == super::PIECES.len());
    }

    #[test]
    fn all_sounds_are_there() {
        for name in ["bell", "cat", "door", "trapdoor", "splash", "fire", "pour", "oars", "winch", "click", "lamp", "wind", "pickup"] {
            let s = super::sound(name).unwrap_or_else(|| panic!("no {name}"));
            assert!(s.iter().all(|v| v.is_finite() && v.abs() <= 0.51), "{name}");
            assert!(s.iter().any(|v| v.abs() > 0.4), "{name} is silent");
        }
        for name in ["harbour", "lamp", "home", "square", "carol"] {
            let s = super::music(name).unwrap();
            assert!(s.len() > 5 * super::RATE as usize && s.iter().all(|v| v.is_finite()), "{name}");
        }
        assert!(super::sound("nothing").is_none());
    }
}
