//! Pictures and sounds of a story as plain dots and numbers: what the game on a PC and the packers for old machines both need. Flat rooms
//! and their people, letters, flags, tunes made by program, sound files. Nothing here knows Bevy or opens a window.

#![forbid(unsafe_code)]

pub mod art;
pub mod flags;
pub mod flat;
pub mod heard;
pub mod letters;
pub mod pixels;
pub mod tone;

/// Size of the picture in dots.
pub const WIDE: i32 = 320;
pub const HIGH: i32 = 180;
