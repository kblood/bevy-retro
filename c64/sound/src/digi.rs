//! The third way, a short recording played as it is: the loudness register of the SID as a converter of four bits, 7,820 times a second.
//! Only to listen to and to compare by now; see "Sound" in docs/C64.md for what it would cost the game.

use crate::file::resample;
use crate::heard::RATE;

/// Every second line of a PAL picture.
pub const DIGI: f64 = crate::sid::CLOCK / 126.0;

pub fn samples(sound: &[f32]) -> Vec<u8> {
    let small = resample(sound, RATE as f64, DIGI);
    let most = small.iter().fold(1e-6f32, |m, s| m.max(s.abs()));
    // What is lost in one sample is given to the next: the hiss moves up, where it is less heard.
    let mut owed = 0f32;
    small
        .iter()
        .map(|s| {
            let want = 7.5 + s / most * 7.0 + owed;
            let n = want.round().clamp(0.0, 15.0);
            owed = (want - n).clamp(-1.0, 1.0);
            n as u8
        })
        .collect()
}

/// Each number held until the next one comes, as the chip does it.
pub fn listen(samples: &[u8]) -> Vec<f32> {
    let step = DIGI / RATE as f64;
    (0..(samples.len() as f64 / step) as usize).map(|i| samples[((i as f64 * step) as usize).min(samples.len() - 1)] as f32 / 7.5 - 1.0).collect()
}
