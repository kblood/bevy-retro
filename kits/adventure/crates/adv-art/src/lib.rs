//! Pictures and sounds of a story as plain dots and numbers: what the game on a PC and the packers for old machines both need. Flat rooms
//! and their people, letters, flags, tunes made by program, sound files. Nothing here knows Bevy or opens a window.

#![forbid(unsafe_code)]

pub mod art;
pub mod flags;
pub mod flat;
pub mod heard;
pub mod letters;
pub use retro_pixels as pixels;
pub mod tone;

/// The folder with `story/first` and `assets` for a program or a test that is told no other: the one in `ADVENTURE_HOME` (a whole path),
/// or the small ones of the kit's own.
pub fn home() -> std::path::PathBuf {
    let own = || std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../test");
    std::env::var_os("ADVENTURE_HOME").map_or_else(own, Into::into)
}

/// The story there that comes in two languages, Danish and English.
pub fn bilingual() -> std::path::PathBuf {
    let stories = home().join("story");
    Some(stories.join("xmas")).filter(|s| s.is_dir()).unwrap_or(stories.join("two"))
}

/// Size of the picture in dots.
pub const WIDE: i32 = 320;
pub const HIGH: i32 = 180;
