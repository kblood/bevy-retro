//! A voice as somebody hears it, picture by picture, and the way from there to the registers.

use crate::sid::{Envelope, FRAME, Regs, number};

#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub enum Wave {
    #[default]
    Tri,
    Saw,
    /// Sixteenths that it is down.
    Pulse(u8),
    Noise,
    /// A triangle that the voice before it turns over, for bells: heard are the sum and the difference of both pitches.
    Ring,
}

/// `hz`: the pitch, for noise the sixteenth of what the chip draws numbers with. `level`: 0 to 1.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Tick {
    pub hz: f32,
    pub level: f32,
    pub wave: Wave,
}
pub type Curve = Vec<Tick>;

/// Three numbers for one level: where the chip's counter is when the player comes is not known, as pictures with an interrupt more or
/// less begin a little earlier or later.
const MAYBE: [u16; 3] = [0, 11, 5];

#[derive(Clone)]
struct Try {
    env: [Envelope; 3],
    on: bool,
    rate: (u8, u8),
    cost: f32,
    /// Where it comes from in `steps`.
    from: usize,
}

fn heard(level: f32) -> f32 {
    (level.max(0.0) + 0.012).ln()
}

/// The chip has no loudness for a voice, only envelopes that rise to the top or fall to nothing at sixteen paces each. So this looks for the
/// row of gates and paces that comes closest to the wanted levels: the best `WIDTH` beginnings go on from picture to picture.
fn envelope(levels: &[f32]) -> Vec<(bool, u8)> {
    const WIDTH: usize = 24;
    let start = Try { env: MAYBE.map(|c| Envelope { count: c, ..Envelope::default() }), on: false, rate: (0, 0), cost: 0.0, from: usize::MAX };
    let mut steps: Vec<(bool, u8, usize)> = vec![];
    let mut beams = vec![start];
    for (i, &want) in levels.iter().enumerate() {
        let next = levels.get(i + 1).copied().unwrap_or(0.0);
        let goals = [(FRAME / 2, want), (FRAME - FRAME / 2, (want + next) / 2.0)];
        let mut all: Vec<Try> = vec![];
        for b in &beams {
            for on in [false, true] {
                for pace in 0..16u8 {
                    let mut t = b.clone();
                    let rate = if on { (pace, b.rate.1) } else { (b.rate.0, pace) };
                    let same = on == b.on && rate == b.rate;
                    t.cost += if same { 0.0 } else { 0.004 };
                    for (k, e) in t.env.iter_mut().enumerate() {
                        e.gate(on);
                        // It never is a whole picture to the clock.
                        e.count = if e.count + 3 * (k as u16) < 32_767 { e.count + 3 * k as u16 } else { e.count };
                        for (clocks, goal) in goals {
                            e.run(clocks, rate);
                            let off = heard(e.level as f32 / 255.0) - heard(goal);
                            t.cost += off * off / 6.0 * (goal + 0.05);
                        }
                    }
                    (t.on, t.rate) = (on, rate);
                    t.from = steps.len();
                    steps.push((on, pace, b.from));
                    all.push(t);
                }
            }
        }
        all.sort_by(|a, b| a.cost.total_cmp(&b.cost));
        // Beginnings that lead to the same are kept once.
        beams.clear();
        for t in all {
            if beams.len() == WIDTH {
                break;
            }
            if !beams.iter().any(|b| b.env == t.env && b.on == t.on && b.rate == t.rate) {
                beams.push(t);
            }
        }
    }
    let mut out = vec![];
    let mut at = beams[0].from;
    while at != usize::MAX {
        let (on, pace, from) = steps[at];
        out.push((on, pace));
        at = from;
    }
    out.reverse();
    out
}

/// The registers for each picture.
pub fn registers(curve: &[Tick]) -> Vec<Regs> {
    // Long silence costs no search.
    let levels: Vec<f32> = curve.iter().map(|t| t.level.clamp(0.0, 1.0)).collect();
    let mut rate = (0u8, 0u8);
    envelope(&levels)
        .iter()
        .zip(curve)
        .map(|(&(on, pace), t)| {
            if on { rate.0 = pace } else { rate.1 = pace }
            let (kind, width) = match t.wave {
                Wave::Tri => (0x10, 0),
                Wave::Saw => (0x20, 0),
                Wave::Pulse(w) => (0x40, w.clamp(1, 15)),
                Wave::Noise => (0x80, 0),
                Wave::Ring => (0x14, 0),
            };
            Regs { freq: number(t.hz as f64), width, ctrl: kind | on as u8, rate: rate.0 << 4 | rate.1 }
        })
        .collect()
}

/// The registers as orders for `sound.s`, without what leads on or ends: see "Sound" in docs/C64.md. Each piece is one order; it can be
/// cut between any two. An order: how many pictures it lasts, 1 to 63; +64: the pitch follows; +128: gate and wave, paces and, for a
/// pulse, its width follow.
pub fn orders(regs: &[Regs]) -> Vec<Vec<u8>> {
    let mut out = vec![];
    let mut now: Option<Regs> = None;
    let mut i = 0;
    while i < regs.len() {
        let r = regs[i];
        let long = regs[i..].iter().take(63).take_while(|x| **x == r).count();
        let mut o = vec![long as u8];
        if now.is_none_or(|n| n.freq != r.freq) {
            o[0] |= 64;
            o.extend(r.freq.to_le_bytes());
        }
        if now.is_none_or(|n| (n.ctrl, n.rate, n.width) != (r.ctrl, r.rate, r.width)) {
            o[0] |= 128;
            o.extend([r.ctrl, r.rate]);
            if r.ctrl & 0x40 != 0 {
                o.push(r.width);
            }
        }
        out.push(o);
        now = Some(r);
        i += long;
    }
    out
}

/// What `sound.s` makes of orders: for tests and to listen to.
pub fn read(orders: &[u8]) -> Vec<Regs> {
    let (mut out, mut r, mut at) = (vec![], Regs::default(), orders.iter().copied());
    while let Some(o) = at.next() {
        let mut b = || at.next().unwrap_or_default();
        if o & 64 != 0 {
            r.freq = u16::from_le_bytes([b(), b()]);
        }
        if o & 128 != 0 {
            (r.ctrl, r.rate) = (b(), b());
            if r.ctrl & 0x40 != 0 {
                r.width = b();
            }
        }
        out.extend(std::iter::repeat_n(r, (o & 63) as usize));
    }
    out
}
