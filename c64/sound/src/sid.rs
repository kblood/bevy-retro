//! What the SID, the sound chip, makes of numbers in its registers: enough of it to choose them and to let somebody hear the result
//! without a C64. Written from what is known of the chip in public: it leaves out the filter, which the player does not use since no two
//! chips have the same, and the ways in which the 6581 is not exact. `test/hear.py` compares it with VICE.

/// Of a PAL machine: steps of the clock in a second and in a picture; `TICKS` pictures in a second.
pub const CLOCK: f64 = 985_248.0;
pub const FRAME: u32 = 19_656;
pub const TICKS: f64 = CLOCK / FRAME as f64;

/// Steps of the clock from one level of an envelope to the next while it rises; falling takes three times as long and slows down.
pub const PACE: [u16; 16] = [9, 32, 63, 95, 149, 220, 267, 313, 392, 977, 1954, 3126, 3907, 11_720, 19_532, 31_251];

/// The number for a pitch, and back.
pub fn number(hz: f64) -> u16 {
    (hz * 16_777_216.0 / CLOCK).round().clamp(0.0, 65_535.0) as u16
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash)]
pub struct Envelope {
    pub level: u8,
    /// Counts up to the pace; if it is beyond that already, it goes all the way round (the "delay bug").
    pub count: u16,
    pub slow: u8,
    pub rises: bool,
}

/// Every how many steps it falls, by its level: that makes the fall a curve.
fn slow(level: u8) -> u8 {
    match level {
        94.. => 1,
        55.. => 2,
        27.. => 4,
        15.. => 8,
        7.. => 16,
        1.. => 30,
        0 => 1,
    }
}

impl Envelope {
    pub fn gate(&mut self, on: bool) {
        self.rises = on;
    }
    /// `rate`: which pace, for a rise and for a fall. While it is held at the top nothing happens.
    pub fn run(&mut self, mut clocks: u32, rate: (u8, u8)) {
        loop {
            let pace = PACE[if self.rises { rate.0 } else { rate.1 } as usize] as u32;
            let count = self.count as u32;
            let still = (self.rises && self.level == 255) || (!self.rises && self.level == 0);
            if still {
                // Only the counter matters.
                self.count = if count < pace { (count + clocks) % pace } else { (count + clocks).checked_sub(32_768).map_or(count + clocks, |c| c % pace) } as u16;
                return;
            }
            let step = if count < pace { pace - count } else { 32_768 - count + pace };
            if step > clocks {
                self.count = ((count + clocks) % 32_768) as u16;
                return;
            }
            clocks -= step;
            self.count = 0;
            if self.rises {
                self.level += 1;
                self.slow = 0;
            } else {
                self.slow += 1;
                if self.slow >= slow(self.level) {
                    self.slow = 0;
                    self.level -= 1;
                }
            }
        }
    }
}

/// The registers of a voice as the player writes them, once in a picture.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Regs {
    pub freq: u16,
    /// The upper four bits of the width of a pulse.
    pub width: u8,
    pub ctrl: u8,
    /// Upper half: how fast it rises, lower half: how fast it falls.
    pub rate: u8,
}

struct Voice {
    phase: u32,
    noise: u32,
    env: Envelope,
}

/// What three voices sound like: numbers from -1 to 1 or so, `rate` in a second. For each voice its registers in every picture.
pub fn play(voices: [&[Regs]; 3], rate: u32) -> Vec<f32> {
    let frames = voices.iter().map(|v| v.len()).max().unwrap_or(0);
    let mut v = [(); 3].map(|()| Voice { phase: 0, noise: 0x7f_ffff, env: Envelope::default() });
    let mut out = Vec::with_capacity((frames as f64 / TICKS * rate as f64) as usize + 1);
    // Eight steps of the clock at once: 123,000 a second, then the middle of those that belong to one number.
    const STEP: u32 = 8;
    let long = CLOCK / STEP as f64 / rate as f64;
    let (mut sum, mut many, mut next) = (0f32, 0u32, long);
    let mut nr = 0f64;
    // Slow swings are not heard, and the chip's own output lets none through either.
    let mut rest = 0f32;
    for f in 0..frames {
        let regs: [Regs; 3] = std::array::from_fn(|i| voices[i].get(f).copied().unwrap_or_default());
        for i in 0..3 {
            v[i].env.gate(regs[i].ctrl & 1 != 0);
        }
        for _ in 0..FRAME / STEP {
            let before = [v[0].phase, v[1].phase, v[2].phase];
            let mut all = 0f32;
            for i in 0..3 {
                let r = regs[i];
                v[i].env.run(STEP, (r.rate >> 4, r.rate & 15));
                v[i].phase = (v[i].phase + r.freq as u32 * STEP) & 0xff_ffff;
                let turns = (v[i].phase >> 20).wrapping_sub(before[i] >> 20) & 15;
                // The noise moves on each time bit 19 goes up.
                let ups = turns / 2 + u32::from(turns & 1 == 1 && v[i].phase >> 19 & 1 == 1) + u32::from(turns == 0 && before[i] >> 19 & 1 == 0 && v[i].phase >> 19 & 1 == 1);
                for _ in 0..ups {
                    let bit = (v[i].noise >> 22 ^ v[i].noise >> 17) & 1;
                    v[i].noise = (v[i].noise << 1 | bit) & 0x7f_ffff;
                }
            }
            for i in 0..3 {
                let (r, p) = (regs[i], v[i].phase);
                let other = v[(i + 2) % 3].phase;
                let wave = match r.ctrl >> 4 {
                    1 => {
                        let down = (p ^ if r.ctrl & 4 != 0 { other } else { 0 }) & 0x80_0000 != 0;
                        (if down { !p } else { p } >> 11) & 0xfff
                    }
                    2 => p >> 12,
                    4 => {
                        if p >> 20 >= r.width as u32 {
                            0xfff
                        } else {
                            0
                        }
                    }
                    8 => {
                        let n = v[i].noise;
                        let bit = |from: u32, to: u32| (n >> from & 1) << to;
                        bit(20, 11) | bit(18, 10) | bit(14, 9) | bit(11, 8) | bit(9, 7) | bit(5, 6) | bit(2, 5) | bit(0, 4)
                    }
                    _ => 0x800,
                };
                all += (wave as f32 / 2047.5 - 1.0) * v[i].env.level as f32 / 255.0;
            }
            sum += all;
            many += 1;
            nr += 1.0;
            if nr >= next {
                next += long;
                let s = sum / many as f32;
                rest += (s - rest) * (62.8 / rate as f32);
                out.push(s - rest);
                (sum, many) = (0.0, 0);
            }
        }
    }
    out
}
