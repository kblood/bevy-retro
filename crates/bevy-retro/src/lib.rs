//! Bevy on machines without a GPU: DOS, the Amiga, and a window on the PC to work in.
//!
//! In a game's `Cargo.toml` it takes the place of Bevy, and the game's source stays as it is:
//!
//! ```toml
//! bevy = { package = "bevy-retro", path = "../bevy-retro/crates/bevy-retro" }
//! ```
//!
//! Everything of Bevy that does not need its renderer is Bevy itself. What does (`bevy_pbr`, `bevy_ui`, `bevy_render`) is replaced by
//! a few parts of the same names: see [`pbr`], [`ui`] and [`render`].
pub use bevy::*;

mod canvas;
mod convert;
mod keys;
pub mod pbr;
mod picture;
pub mod render;
mod run;
pub mod sound;
pub mod sprite;
pub mod ui;
/// Text is part of [`ui`] here.
pub mod text {
    pub use crate::ui::{FontSize, TextColor, TextFont};
}

pub use retro_draw as draw;
pub use retro_platform as platform;
pub use canvas::Canvas;
pub use run::{DefaultPlugins, RetroPlugin, Told, Trial};

pub mod prelude {
    pub use crate::{
        Canvas, DefaultPlugins, RetroPlugin, Trial,
        pbr::{AlphaMode, DistanceFog, FogFalloff, Material, MeshMaterial3d, SkyAbove, StandardMaterial},
        sound::{Beep, Sound, Wave},
        sprite::{Sheet, Sprite3d, Sprites},
        ui::{
            AlignItems, BackgroundColor, Display, FlexDirection, FontSize, JustifyContent, Node, PositionType, Text, TextColor, TextFont, UiRect,
            Val, auto, percent, px, vh, vw,
        },
    };
    pub use bevy::prelude::*;
}

use retro_machine as machine;
