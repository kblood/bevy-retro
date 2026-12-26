//! Any recording for the voices of the C64: picture by picture it looks for the tones and the noise that together come closest to what is
//! heard, so many as there are voices. An approximation: a bell or a bird does well, a voice or an orchestra stays a sketch.

use crate::curve::{Curve, Tick, Wave};
use crate::sid::TICKS;
use std::f32::consts::{PI, TAU};

pub const RATE: u32 = 22_050;
const SIZE: usize = 4096;
/// Dots of sound that are looked at in one piece: 70 thousandths of a second.
const PIECE: usize = 1536;
const DF: f32 = RATE as f32 / SIZE as f32;
pub const BANDS: usize = 30;

/// Fast Fourier transform in place.
fn fft(re: &mut [f32], im: &mut [f32]) {
    let n = re.len();
    let mut j = 0;
    for i in 1..n {
        let mut bit = n >> 1;
        while j & bit != 0 {
            j ^= bit;
            bit >>= 1;
        }
        j |= bit;
        if i < j {
            re.swap(i, j);
            im.swap(i, j);
        }
    }
    let mut len = 2;
    while len <= n {
        let turns: Vec<(f32, f32)> = (0..len / 2).map(|k| (TAU * k as f32 / len as f32).sin_cos()).collect();
        for start in (0..n).step_by(len) {
            for (k, (s, c)) in turns.iter().enumerate() {
                let (a, b) = (start + k, start + k + len / 2);
                let (r, i) = (re[b] * c + im[b] * s, im[b] * c - re[b] * s);
                (re[b], im[b]) = (re[a] - r, im[a] - i);
                re[a] += r;
                im[a] += i;
            }
        }
        len *= 2;
    }
}

/// The power at each pitch, so that a tone of height 1 has a sum of 1/2.
pub fn spectrum(sound: &[f32], middle: isize) -> Vec<f32> {
    let (mut re, mut im) = (vec![0f32; SIZE], vec![0f32; SIZE]);
    let first = middle - PIECE as isize / 2;
    for i in 0..PIECE {
        let s = usize::try_from(first + i as isize).ok().and_then(|k| sound.get(k)).copied().unwrap_or(0.0);
        re[i] = s * (0.5 - 0.5 * (TAU * i as f32 / PIECE as f32).cos());
    }
    fft(&mut re, &mut im);
    // Hann's window keeps 3/8 of the power.
    let to = 2.0 / (SIZE as f32 * PIECE as f32 * 0.375);
    (0..SIZE / 2).map(|k| (re[k] * re[k] + im[k] * im[k]) * to).collect()
}

/// A third of an octave each, from 50 on.
fn band(hz: f32) -> Option<usize> {
    let b = (hz / 50.0).log2() * 3.0 + 0.5;
    (b >= 0.0 && b < BANDS as f32).then_some(b as usize)
}
/// How much an ear makes of it (curve A).
fn ear(hz: f32) -> f32 {
    let f = hz * hz;
    let a = 148_693_636.0 * f * f / ((f + 424.36) * ((f + 11_599.29) * (f + 544_496.4)).sqrt() * (f + 148_693_636.0));
    // Not all of it: small loudspeakers and quiet rooms differ, and a tune wants its bass.
    a.max(0.02).sqrt()
}
fn middle_of(b: usize) -> f32 {
    50.0 * 2f32.powf(b as f32 / 3.0)
}
pub fn bands(power: &[f32]) -> [f32; BANDS] {
    let mut out = [0f32; BANDS];
    for (k, p) in power.iter().enumerate().skip(1) {
        if let Some(b) = band(k as f32 * DF) {
            out[b] += p;
        }
    }
    out
}

/// How high the overtones of a wave are, the first one first.
fn overtones(wave: Wave, n: usize) -> f32 {
    let h = n as f32;
    match wave {
        Wave::Tri => if n % 2 == 1 { 0.81 / (h * h) } else { 0.0 },
        Wave::Saw => 0.637 / h,
        Wave::Pulse(w) => 1.273 / h * (PI * h * w as f32 / 16.0).sin().abs(),
        _ => 0.0,
    }
}

/// What one voice gives in each band, tones and noise apart, as power for level 1.
type Both = [[f32; BANDS]; 2];
fn gives(hz: f32, wave: Wave) -> Both {
    let mut out = [[0f32; BANDS]; 2];
    if wave == Wave::Noise {
        // Numbers drawn `rate` times a second and held.
        let rate = hz * 16.0;
        for k in 0..400 {
            let f = 50.0 * 2f32.powf(k as f32 / 40.0);
            let x = PI * f / rate;
            let s = if x < 0.01 { 1.0 } else { (x.sin() / x).powi(2) };
            if let Some(b) = band(f) {
                out[1][b] += 0.333 * 2.0 / rate * s * f * 0.01733;
            }
        }
    } else {
        for n in 1..40 {
            let f = hz * n as f32;
            if f > RATE as f32 / 2.0 {
                break;
            }
            if let Some(b) = band(f) {
                out[0][b] += overtones(wave, n).powi(2) / 2.0;
            }
        }
    }
    out
}

/// How far two of these are apart for an ear: heights, not powers, and small ones count.
fn apart(want: &Both, have: &Both, ears: &[f32; BANDS]) -> f32 {
    (0..2).map(|k| (0..BANDS).map(|b| ((want[k][b].sqrt()).powf(0.7) - (have[k][b].sqrt()).powf(0.7)).powi(2) * ears[b]).sum::<f32>()).sum()
}

fn with(have: &Both, more: &Both, level: f32) -> Both {
    std::array::from_fn(|k| std::array::from_fn(|b| have[k][b] + more[k][b] * level * level))
}

/// Up to `voices` curves for a sound at `RATE`.
pub fn hear(sound: &[f32], voices: usize) -> Vec<Curve> {
    let long = RATE as f64 / TICKS;
    let count = (sound.len() as f64 / long).ceil() as usize;
    let ears: [f32; BANDS] = std::array::from_fn(|b| ear(middle_of(b)));
    let noises: Vec<(Tick, Both)> = (0..26)
        .map(|i| 30.0 * 2f32.powf(i as f32 / 3.0))
        .map(|hz| (Tick { hz, level: 0.0, wave: Wave::Noise }, gives(hz, Wave::Noise)))
        .collect();
    let most = (0..count).map(|t| bands(&spectrum(sound, (t as f64 * long) as isize)).iter().sum::<f32>()).fold(1e-9, f32::max);
    // The loudest place asks for all that so many voices have.
    let scale = 0.3 * (voices as f32).sqrt() / most;
    let mut out = vec![vec![Tick::default(); count]; voices];
    for t in 0..count {
        let power: Vec<f32> = spectrum(sound, ((t as f64 + 0.5) * long) as isize).iter().map(|p| p * scale).collect();
        let whole: f32 = power.iter().sum();
        if whole < 1e-5 {
            continue;
        }
        // Tones stand out of what is around them; the rest is noise.
        let mut tones = vec![0f32; power.len()];
        let mut peaks: Vec<(f32, f32)> = vec![];
        for k in 8..power.len() - 8 {
            let p = power[k];
            if p < power[k - 1] || p <= power[k + 1] || (1..=6).any(|d| power[k - d] > p || power[k + d] > p) {
                continue;
            }
            let (from, to) = (k.saturating_sub(24), (k + 25).min(power.len()));
            let mut around: Vec<f32> = power[from..to].to_vec();
            around.sort_by(f32::total_cmp);
            if p < 14.0 * around[around.len() / 3] || p < whole * 1e-4 {
                continue;
            }
            for (d, tone) in tones[k - 6..=k + 6].iter_mut().enumerate() {
                *tone = power[k - 6 + d];
            }
            let (l, m, r) = (power[k - 1].max(1e-12).ln(), p.ln(), power[k + 1].max(1e-12).ln());
            let off = 0.5 * (l - r) / (l - 2.0 * m + r).min(-1e-6);
            peaks.push(((k as f32 + off.clamp(-0.5, 0.5)) * DF, power[k - 4..=k + 4].iter().sum()));
        }
        let rest: Vec<f32> = power.iter().zip(&tones).map(|(p, t)| p - t).collect();
        let want: Both = [bands(&tones), bands(&rest)];
        peaks.sort_by(|a, b| (b.1 * ear(b.0).powi(2)).total_cmp(&(a.1 * ear(a.0).powi(2))));
        peaks.truncate(7);
        let mut can: Vec<(Tick, Both)> = noises.clone();
        for &(hz, _) in &peaks {
            for part in [1.0, 2.0, 3.0] {
                let hz = hz / part;
                if hz < 40.0 || hz > 3900.0 {
                    continue;
                }
                for wave in [Wave::Tri, Wave::Saw, Wave::Pulse(8), Wave::Pulse(3)] {
                    can.push((Tick { hz, level: 0.0, wave }, gives(hz, wave)));
                }
            }
        }
        let before: Vec<Tick> = (0..voices).map(|v| if t > 0 { out[v][t - 1] } else { Tick::default() }).collect();
        let fits = |a: &Tick, b: &Tick| a.wave == b.wave && (a.hz / b.hz.max(1.0)).log2().abs() < 0.12;
        let mut taken: Vec<(Tick, Both)> = vec![];
        let nothing: Both = [[0.0; BANDS]; 2];
        // One after the other, then each once more beside the others.
        for turn in 0..voices * 2 {
            if turn >= voices {
                if taken.is_empty() {
                    break;
                }
                taken.remove(0);
            }
            let have = taken.iter().fold(nothing, |sum, (t, g)| with(&sum, g, t.level));
            let now = apart(&want, &have, &ears);
            let (mut best, mut found) = (now * 0.985, None);
            for (tick, g) in &can {
                // What went on before goes on, unless something else is clearly better.
                let calm = if before.iter().any(|b| b.level > 0.0 && fits(tick, b)) { 0.9 } else { 1.0 };
                for i in 0..16 {
                    let level = 2f32.powf(-i as f32 / 2.5);
                    let a = apart(&want, &with(&have, g, level), &ears) * calm;
                    if a < best {
                        best = a;
                        found = Some((Tick { level, ..*tick }, *g));
                    }
                }
            }
            if let Some(f) = found {
                taken.push(f);
            }
        }
        // Who went on with something goes on with it.
        let mut free: Vec<usize> = (0..voices).collect();
        let mut left = vec![];
        for (tick, _) in taken {
            match free.iter().position(|v| before[*v].level > 0.0 && fits(&tick, &before[*v])) {
                Some(i) => out[free.remove(i)][t] = tick,
                None => left.push(tick),
            }
        }
        left.sort_by(|a, b| b.level.total_cmp(&a.level));
        for tick in left {
            out[free.remove(0)][t] = tick;
        }
        // What is silent keeps its pitch while it rings out.
        for v in free {
            out[v][t] = Tick { level: 0.0, ..before[v] };
        }
    }
    out.retain(|c| c.iter().any(|t| t.level > 0.0));
    out
}

/// How different two sounds are: the middle of the differences in all bands over time, in decibels, with quiet places cut off 45 below the
/// loudest one. Both are brought to the same loudness first. 0: the same, 45: one of them is silent.
pub fn difference(a: &[f32], b: &[f32]) -> f32 {
    let step = RATE as usize / 100;
    let count = a.len().max(b.len()) / step + 1;
    let parts = |s: &[f32]| -> Vec<[f32; BANDS]> {
        (0..count)
            .map(|t| {
                let b = bands(&spectrum(s, (t * step) as isize));
                std::array::from_fn(|k| b[k] * ear(middle_of(k)).powi(4))
            })
            .collect()
    };
    let (a, b) = (parts(a), parts(b));
    let loud = |p: &[[f32; BANDS]]| p.iter().flatten().sum::<f32>().max(1e-12);
    let (la, lb) = (loud(&a), loud(&b));
    let top = a.iter().map(|p| p.iter().sum::<f32>()).fold(0.0, f32::max) / la;
    let db = |x: f32| (10.0 * (x / top).max(1e-9).log10() + 45.0).max(0.0);
    // Loud places count more than quiet ones.
    let (mut sum, mut weight) = (0.0, 0.0);
    for (x, y) in a.iter().flatten().zip(b.iter().flatten()) {
        let (x, y) = (db(x / la), db(y / lb));
        let w = x.max(y) / 45.0;
        sum += (x - y).abs() * w;
        weight += w;
    }
    sum / f32::max(weight, 1e-6)
}
