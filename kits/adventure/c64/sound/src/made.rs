//! The sounds that the program has itself, written once more for two voices of the C64: the same parts as in `adv_view::tone`, but each voice
//! can only do one thing at a time. The second voice also turns over the first one's triangle where that is wanted (`Wave::Ring`).

use crate::curve::{Curve, Tick, Wave};
use crate::sid::TICKS;
use std::f32::consts::PI;

const T: f32 = TICKS as f32;

fn hump(s: f32) -> f32 {
    (s.clamp(0.0, 1.0) * PI).sin().max(0.0)
}

struct Voice(Curve);
impl Voice {
    fn new(seconds: f32) -> Voice {
        Voice(vec![Tick::default(); (seconds * T).ceil() as usize])
    }
    /// `f(seconds since the start of this part, share of it)`; takes the place of whatever was there.
    fn put(&mut self, from: f32, long: f32, f: impl Fn(f32, f32) -> Tick) -> &mut Self {
        let (first, count) = ((from * T).round() as usize, (long * T).round().max(1.0) as usize);
        for i in 0..count {
            if let Some(t) = self.0.get_mut(first + i) {
                *t = f(i as f32 / T, i as f32 / count as f32);
            }
        }
        self
    }
    /// A tone that rings out.
    fn ring(&mut self, from: f32, long: f32, hz: f32, level: f32, dies: f32, wave: Wave) -> &mut Self {
        self.put(from, long, |t, _| Tick { hz, level: level * (-t * dies).exp(), wave })
    }
    /// Noise whose edge goes from `low` to `high`.
    fn rush(&mut self, from: f32, long: f32, low: f32, high: f32, shape: impl Fn(f32) -> f32) -> &mut Self {
        self.put(from, long, |_, s| Tick { hz: noise(low + (high - low) * s), level: shape(s), wave: Wave::Noise })
    }
    fn creak(&mut self, from: f32, long: f32, low: f32, high: f32, level: f32) -> &mut Self {
        // Sticks and slips: the pitch trembles, and a narrow pulse has all the overtones.
        self.put(from, long, |t, s| Tick { hz: low + (high - low) * hump(s) + 9.0 * (t * 31.0).sin(), level: level * hump(s).powf(0.6), wave: Wave::Pulse(2) })
    }
    fn thud(&mut self, from: f32, hz: f32, level: f32) -> &mut Self {
        self.put(from, 0.3, |t, _| Tick { hz: (hz * (1.0 - 1.8 * t)).max(24.0), level: level * (-t * 17.0).exp(), wave: Wave::Tri })
    }
}

/// The chip's noise with its middle where noise through two soft filters at `edge` has it.
fn noise(edge: f32) -> f32 {
    edge * 3.2 / 16.0
}

/// The first voice, and the second one if there is any. `None`: this name is not made by hand.
pub fn sound(name: &str) -> Option<Vec<Curve>> {
    let long = match name {
        "bell" => 3.0,
        "wind" => 2.8,
        "oars" => 2.4,
        "lamp" => 2.4,
        "pour" | "splash" | "winch" | "fire" => 1.4,
        _ => 0.9,
    };
    let (mut a, mut b) = (Voice::new(long), Voice::new(long));
    match name {
        "bell" => {
            // Hum, strike and what rings above: 320 and 1600 beside 640.
            a.ring(0.0, 3.0, 960.0, 0.8, 1.6, Wave::Ring);
            b.ring(0.0, 3.0, 640.0, 1.0, 1.7, Wave::Tri);
        }
        "click" => {
            a.ring(0.0, 0.06, 2100.0, 1.0, 70.0, Wave::Tri).ring(0.06, 0.1, 1500.0, 0.6, 70.0, Wave::Tri);
        }
        "pickup" => {
            a.ring(0.0, 0.5, 587.0, 0.8, 3.0, Wave::Tri).put(0.0, 0.04, |_, _| Tick { hz: 587.0, level: 0.8, wave: Wave::Pulse(4) });
            b.ring(0.09, 0.7, 880.0, 0.9, 3.0, Wave::Tri).put(0.09, 0.04, |_, _| Tick { hz: 880.0, level: 0.9, wave: Wave::Pulse(4) });
        }
        "door" => {
            a.creak(0.0, 0.52, 90.0, 170.0, 0.5).thud(0.55, 95.0, 1.0);
            b.rush(0.55, 0.08, 1200.0, 300.0, |s| 0.8 * (1.0 - s));
        }
        "trapdoor" => {
            a.creak(0.0, 0.33, 60.0, 110.0, 0.4).thud(0.36, 70.0, 1.0);
            b.rush(0.36, 0.08, 1200.0, 300.0, |s| 0.8 * (1.0 - s)).thud(0.52, 82.0, 0.45);
        }
        "splash" => {
            a.rush(0.0, 0.25, 4500.0, 1500.0, |s| (1.0 - s) * (s * 30.0).min(1.0) * 0.9);
            b.rush(0.12, 1.1, 1700.0, 350.0, |s| 0.8 * (1.0 - s).powi(2));
        }
        "fire" => {
            a.rush(0.0, 0.7, 300.0, 1600.0, |s| 0.8 * hump(s));
            for (i, off) in [0.01f32, -0.02, 0.03, 0.0, -0.03, 0.02, -0.01, 0.03, 0.0].iter().enumerate() {
                b.rush(0.35 + i as f32 * 0.1 + off, 0.04, 5000.0, 2000.0, |s| 0.8 * (1.0 - s));
            }
        }
        "pour" => {
            a.rush(0.0, 1.3, 900.0, 1500.0, |s| 0.35 * hump(s).powf(0.4));
            // Bubbles: each a short tone that rises, higher as the vessel fills.
            b.put(0.05, 1.21, |t, s| {
                let (nr, part) = ((t / 0.06).floor(), (t / 0.06).fract());
                let chance = ((nr * 12.99).sin() * 437.5).fract() * 90.0;
                Tick { hz: (380.0 + nr * 22.0 + chance) * (1.0 + 0.6 * part), level: 0.6 * (0.35 + 0.65 * hump(part)) * (s * 12.0).min(1.0), wave: Wave::Tri }
            });
        }
        "oars" => {
            for at in [0.0, 1.15] {
                a.creak(at, 0.4, 70.0, 120.0, 0.4);
                b.rush(at + 0.3, 0.8, 1500.0, 400.0, |s| 0.9 * (1.0 - s) * (s * 12.0).min(1.0));
            }
        }
        "winch" => {
            for i in 0..9 {
                a.ring(0.02 + i as f32 * 0.12, 0.09, 900.0 + 60.0 * (i % 2) as f32, 1.0, 60.0, Wave::Pulse(6));
            }
            b.creak(0.0, 1.15, 45.0, 70.0, 0.3);
        }
        "lamp" => {
            // The five notes come one after the other: each voice takes every other one, the last ones stay.
            for (i, hz) in [146.8, 220.0, 293.7, 440.0, 587.3].into_iter().enumerate() {
                let (late, v) = (i as f32 * 0.14, if i % 2 == 0 { &mut a } else { &mut b });
                let to = if i < 3 { 0.28 } else { 2.4 - late };
                v.put(late, to, |t, _| Tick { hz, level: (0.25 + 0.15 * i as f32) * hump(((t + late) / 2.4).powf(0.6)).max(0.3 * (1.0 - t / 2.4)), wave: Wave::Tri });
            }
        }
        "wind" => {
            a.rush(0.0, 1.6, 350.0, 900.0, |s| 0.8 * hump(s));
            b.rush(0.9, 1.9, 850.0, 300.0, |s| 0.8 * hump(s));
        }
        "cat" => {
            a.put(0.0, 0.62, |t, s| Tick {
                hz: 470.0 + 260.0 * hump(s.powf(0.7)) - 90.0 * s + 10.0 * (t * 38.0).sin(),
                level: 0.9 * hump(s).powf(0.5),
                // The mouth opens and closes again.
                wave: if (0.25..0.7).contains(&s) { Wave::Saw } else { Wave::Tri },
            });
        }
        _ => return None,
    }
    Some(if b.0.iter().any(|t| t.level > 0.0) { vec![a.0, b.0] } else { vec![a.0] })
}
