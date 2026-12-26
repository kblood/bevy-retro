//! Turns sounds into orders for the SID, the sound chip of the C64. A recording is analysed ([`heard`]); a version written by hand or
//! from notes, given as curves ([`curve`]), is measured against it, and [`convert`] takes the one that comes closest to the original.
//! [`digi`] plays a recording as it is. No C64 and no compiler is needed, and an editor can call this for one sound:
//! [`Converted::listen`] is what it will sound like.

pub mod curve;
pub mod digi;
pub mod file;
pub mod heard;
pub mod sid;

use curve::{Curve, orders, read, registers};
use heard::{RATE, difference, hear};

/// A tune stays behind the sounds.
const TUNES: f32 = 0.6;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Kind {
    /// Heard once, for one or two voices.
    Sound,
    /// Goes round, for three voices.
    Music,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Way {
    /// Written for the chip by hand or from notes.
    Written,
    /// Analysed picture by picture.
    Analysed,
}

/// For each voice its orders one by one, see [`curve::orders`]. A tune: the voice that is missed most comes first.
#[derive(Clone, Debug)]
pub struct Converted {
    pub kind: Kind,
    pub way: Way,
    pub voices: Vec<Vec<Vec<u8>>>,
    /// Of each way that was possible, see [`heard::difference`].
    pub measured: Vec<(Way, f32)>,
    pub original: Vec<f32>,
}

impl Converted {
    pub fn bytes(&self) -> usize {
        self.voices.iter().flatten().map(Vec::len).sum()
    }
    /// At `heard::RATE`; a tune once.
    pub fn listen(&self) -> Vec<f32> {
        render(self.kind, &self.voices)
    }
}

fn render(kind: Kind, voices: &[Vec<Vec<u8>>]) -> Vec<f32> {
    let regs: Vec<Vec<sid::Regs>> = voices.iter().map(|v| read(&v.concat())).collect();
    let get = |i: usize| regs.get(i).map_or(&[][..], Vec::as_slice);
    // As the player gives them out: a tune begins at the first voice, a sound at the third, which its second one turns over.
    match kind {
        Kind::Music => sid::play([get(0), get(1), get(2)], RATE),
        Kind::Sound => sid::play([&[], get(1), get(0)], RATE),
    }
}

/// `sound`: the original at [`heard::RATE`]. `written`: the same made by hand for the chip, if somebody did.
pub fn convert(kind: Kind, sound: Vec<f32>, written: Option<Vec<Curve>>) -> Converted {
    // A piece that has notes keeps them: analysed it is never as clean.
    let analysed = (written.is_none() || kind == Kind::Sound).then(|| hear(&sound, if kind == Kind::Music { 3 } else { 2 }));
    let mut found: Vec<(Way, f32, Vec<Vec<Vec<u8>>>)> = vec![];
    for (way, curves) in [(Way::Written, written), (Way::Analysed, analysed)] {
        let Some(mut curves) = curves else { continue };
        if kind == Kind::Music {
            curves.iter_mut().flatten().for_each(|t| t.level *= TUNES);
        }
        let voices: Vec<Vec<Vec<u8>>> = std::thread::scope(|s| {
            let work: Vec<_> = curves.iter().map(|c: &Curve| s.spawn(|| orders(&registers(c)))).collect();
            work.into_iter().map(|w| w.join().expect("a voice")).collect()
        });
        found.push((way, difference(&sound, &render(kind, &voices)), voices));
    }
    let measured = found.iter().map(|f| (f.0, f.1)).collect();
    let (way, _, voices) = found.into_iter().min_by(|a, b| a.1.total_cmp(&b.1)).expect("one way is always possible");
    Converted { kind, way, voices, measured, original: sound }
}
