//! The few names of `bevy_render` that games use to make pictures of their own.
pub mod render_resource {
    pub use wgpu_types::{Extent3d, Face, TextureDimension, TextureFormat};
}
pub use bevy::asset::RenderAssetUsages;
