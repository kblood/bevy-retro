//! The pieces of `adv_view::tone` for three voices: the tune, the lowest note of each chord, and its other notes one after the other, softly
//! like a harp, where the PC lets them swell all together. The sea is left out: it would cost one of the voices.

use crate::curve::{Curve, Tick, Wave};
use crate::sid::TICKS;
use adv_view::tone;

const T: f32 = TICKS as f32;

/// Voices by how much they are missed when a sound needs one: the tune, the bass, the chords.
pub fn music(name: &str) -> Option<Vec<Curve>> {
    let piece = &tone::PIECES.iter().find(|p| p.0 == name)?.1;
    let beats = piece.bar * piece.chords.len();
    let count = (beats as f32 * piece.beat * T).round() as usize;
    let at = |beat: f32| (beat * piece.beat * T).round() as usize;
    let pitch = |note: i32| 440.0 * 2f32.powf((note - 69) as f32 / 12.0);
    let mut voices = vec![vec![Tick::default(); count]; 3];
    // Each note until the next one begins; what is played over the end is played at the beginning.
    let mut pluck = |v: usize, from: f32, to: f32, note: i32, level: f32, dies: f32, bright: usize| {
        let (first, end) = (at(from), at(to));
        // One picture of rest, or the next note would not be struck but go on.
        for i in first..end.saturating_sub(1) {
            let t = (i - first) as f32 / T;
            let wave = if i - first < bright { Wave::Pulse(5) } else { Wave::Tri };
            voices[v][i % count] = Tick { hz: pitch(note), level: level * (-t * dies).exp(), wave };
        }
        voices[v][(end - 1) % count] = Tick { hz: pitch(note), level: 0.0, wave: Wave::Tri };
    };
    for (i, &(from, long, note)) in piece.tune.iter().enumerate() {
        let next = piece.tune.get(i + 1).map_or(beats as f32 + piece.tune[0].0, |n| n.0);
        // It rings on into a rest, but not for ever.
        pluck(0, from, next.min(from + long + 1.6 / piece.beat), note, 0.95, 1.43, if piece.bright > 0.7 { 6 } else { 3 });
    }
    for (nr, chord) in piece.chords.iter().enumerate() {
        let bar = (nr * piece.bar) as f32;
        pluck(1, bar, bar + piece.bar as f32, chord[0], 0.8, 0.45, 2);
        let high = &chord[1..];
        // Up and down again, two in a beat.
        let round: Vec<i32> = high.iter().chain(high.iter().rev().skip(1).take(high.len().saturating_sub(2))).copied().collect();
        for i in 0..piece.bar * 2 {
            let from = bar + i as f32 / 2.0;
            pluck(2, from, from + 0.5, round[i % round.len()], if i == 0 { 0.42 } else { 0.34 }, 2.0, 0);
        }
    }
    Some(voices)
}
