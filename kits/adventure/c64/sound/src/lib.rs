//! The sounds and tunes of a story for the SID. The conversion itself is `retro-c64-sound` of bevy-retro; here is what knows the
//! story: the program's own sounds are written once more for the chip ([`made`]) and its tunes are taken from their notes ([`tune`]).

pub mod made;
pub mod tune;

pub use retro_c64_sound::{Converted, Kind, Way, curve, digi, file, heard, sid};

use adv_view::tone;
use std::path::Path;

/// The sound as the PC has it: a file if there is one, else the program's own. `None`: nobody has made it.
pub fn original(assets: &Path, kind: Kind, name: &str) -> Result<Option<(Vec<f32>, bool)>, String> {
    let folder = assets.join(if kind == Kind::Music { "music" } else { "sounds" });
    if let Some(path) = ["ogg", "wav"].map(|end| folder.join(format!("{name}.{end}"))).into_iter().find(|p| p.is_file()) {
        return file::read(&path).map(|s| Some((s, true))).map_err(|e| format!("{}: {e}", path.display()));
    }
    Ok(if kind == Kind::Music { tone::music(name) } else { tone::sound(name) }.map(|s| (s, false)))
}

/// `own`: whether `sound` is the program's own one of this name, or else a recording.
pub fn convert(kind: Kind, name: &str, sound: Vec<f32>, own: bool) -> Converted {
    let written = match kind {
        _ if !own => None,
        Kind::Music => tune::music(name),
        Kind::Sound => made::sound(name),
    };
    retro_c64_sound::convert(kind, sound, written)
}
