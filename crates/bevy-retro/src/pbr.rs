//! Materials and fog, by the names they have in `bevy_pbr`.
use bevy::{
    asset::AsAssetId,
    color::{Alpha, Color, LinearRgba},
    ecs::reflect::ReflectComponent,
    prelude::{Asset, AssetId, Component, Deref, DerefMut, FromTemplate, Handle, Image, Reflect, ReflectDefault},
};
use crate::render::render_resource::Face;

/// What a mesh can be painted with. Only [`StandardMaterial`]: there are no shaders.
pub trait Material: Asset {}
impl Material for StandardMaterial {}

/// The paint of the mesh beside it.
#[derive(Component, FromTemplate, Debug, Deref, DerefMut, Reflect)]
#[reflect(Component, Default)]
pub struct MeshMaterial3d<M: Material>(pub Handle<M>);
impl<M: Material> Default for MeshMaterial3d<M> {
    fn default() -> Self {
        Self(Handle::default())
    }
}
// Derived ones would ask the same of the material.
impl<M: Material> Clone for MeshMaterial3d<M> {
    fn clone(&self) -> Self {
        Self(self.0.clone())
    }
}
impl<M: Material> PartialEq for MeshMaterial3d<M> {
    fn eq(&self, other: &Self) -> bool {
        self.0 == other.0
    }
}
impl<M: Material> Eq for MeshMaterial3d<M> {}
impl<M: Material> From<Handle<M>> for MeshMaterial3d<M> {
    fn from(handle: Handle<M>) -> Self {
        Self(handle)
    }
}
impl<M: Material> From<&MeshMaterial3d<M>> for AssetId<M> {
    fn from(material: &MeshMaterial3d<M>) -> Self {
        material.id()
    }
}
impl<M: Material> AsAssetId for MeshMaterial3d<M> {
    type Asset = M;
    fn as_asset_id(&self) -> AssetId<M> {
        self.id()
    }
}

/// What the transparency of a colour or a texture does. Bevy's own is in `bevy_material`, which would bring a whole compiler for shaders.
#[derive(Debug, Default, Reflect, Copy, Clone, PartialEq)]
#[reflect(Default, Debug, Clone)]
pub enum AlphaMode {
    /// Nothing.
    #[default]
    Opaque,
    /// Less than this is a hole, everything else is solid.
    Mask(f32),
    /// The more transparent, the more is seen of what is behind. The other kinds do the same here.
    Blend,
    Premultiplied,
    AlphaToCoverage,
    Add,
    Multiply,
}
impl Eq for AlphaMode {}

/// How a surface looks: flat light on each face, a colour, a texture. The fields in the second half are there so that a game made for
/// a GPU needs no change; they do nothing.
#[derive(Asset, Reflect, Debug, Clone)]
#[reflect(Default, Debug, Clone)]
pub struct StandardMaterial {
    pub base_color: Color,
    /// Multiplied with the colour. Repeats, and is made square with an edge of 8 to 256 texels. Transparent texels are left out, unless the
    /// material is opaque.
    pub base_color_texture: Option<Handle<Image>>,
    /// If any of it is above 0 the surface has this colour or its own, whichever is stronger, in full light.
    pub emissive: LinearRgba,
    /// Full brightness without any light.
    pub unlit: bool,
    pub fog_enabled: bool,
    /// Seen from behind too.
    pub double_sided: bool,
    /// `None`: seen from behind too.
    #[reflect(ignore, clone)]
    pub cull_mode: Option<Face>,
    /// `Blend` and its relatives become a pattern of dots.
    pub alpha_mode: AlphaMode,

    pub emissive_exposure_weight: f32,
    pub emissive_texture: Option<Handle<Image>>,
    pub perceptual_roughness: f32,
    pub metallic: f32,
    pub metallic_roughness_texture: Option<Handle<Image>>,
    pub reflectance: f32,
    pub specular_tint: Color,
    pub diffuse_transmission: f32,
    pub specular_transmission: f32,
    pub thickness: f32,
    pub ior: f32,
    pub normal_map_texture: Option<Handle<Image>>,
    pub flip_normal_map_y: bool,
    pub occlusion_texture: Option<Handle<Image>>,
    pub clearcoat: f32,
    pub clearcoat_perceptual_roughness: f32,
    pub anisotropy_strength: f32,
    pub anisotropy_rotation: f32,
    pub depth_bias: f32,
}

impl Default for StandardMaterial {
    fn default() -> Self {
        StandardMaterial {
            base_color: Color::WHITE,
            base_color_texture: None,
            emissive: LinearRgba::BLACK,
            unlit: false,
            fog_enabled: true,
            double_sided: false,
            cull_mode: Some(Face::Back),
            alpha_mode: AlphaMode::Opaque,
            emissive_exposure_weight: 0.0,
            emissive_texture: None,
            perceptual_roughness: 0.5,
            metallic: 0.0,
            metallic_roughness_texture: None,
            reflectance: 0.5,
            specular_tint: Color::WHITE,
            diffuse_transmission: 0.0,
            specular_transmission: 0.0,
            thickness: 0.0,
            ior: 1.5,
            normal_map_texture: None,
            flip_normal_map_y: false,
            occlusion_texture: None,
            clearcoat: 0.0,
            clearcoat_perceptual_roughness: 0.5,
            anisotropy_strength: 0.0,
            anisotropy_rotation: 0.0,
            depth_bias: 0.0,
        }
    }
}
impl From<Color> for StandardMaterial {
    fn from(base_color: Color) -> Self {
        let alpha_mode = if base_color.alpha() < 1.0 { AlphaMode::Blend } else { AlphaMode::Opaque };
        StandardMaterial { base_color, alpha_mode, ..Default::default() }
    }
}
impl From<Handle<Image>> for StandardMaterial {
    fn from(texture: Handle<Image>) -> Self {
        StandardMaterial { base_color_texture: Some(texture), ..Default::default() }
    }
}

/// Beside a camera: fog over all it sees.
#[derive(Component, Clone, Debug, Reflect)]
#[reflect(Component, Default, Debug, Clone)]
pub struct DistanceFog {
    pub color: Color,
    pub falloff: FogFalloff,
    /// Does nothing here.
    pub directional_light_color: Color,
    /// Does nothing here.
    pub directional_light_exponent: f32,
}
impl Default for DistanceFog {
    fn default() -> Self {
        DistanceFog { color: Color::WHITE, falloff: FogFalloff::default(), directional_light_color: Color::NONE, directional_light_exponent: 8.0 }
    }
}
/// Fog here always grows evenly from a start to an end; the other kinds are turned into that as well as it goes. From the end on
/// nothing is drawn at all, which is what makes large worlds possible.
#[derive(Clone, Copy, Debug, Reflect)]
#[reflect(Clone)]
pub enum FogFalloff {
    Linear { start: f32, end: f32 },
    Exponential { density: f32 },
    ExponentialSquared { density: f32 },
}
impl Default for FogFalloff {
    fn default() -> Self {
        FogFalloff::Linear { start: 0.0, end: 100.0 }
    }
}
impl FogFalloff {
    /// As in Bevy: 5 % are left at this distance.
    pub fn from_visibility(visibility: f32) -> FogFalloff {
        FogFalloff::Exponential { density: 2.9957323 / visibility }
    }
    pub fn from_visibility_squared(visibility: f32) -> FogFalloff {
        FogFalloff::ExponentialSquared { density: 1.7308183 / visibility }
    }
    /// Where it begins and where nothing else is left, in metres.
    pub fn ends(&self) -> (f32, f32) {
        match *self {
            FogFalloff::Linear { start, end } => (start, end),
            // The straight line that meets the curve at a half, and as dense as it at the far end.
            FogFalloff::Exponential { density } => (0.0, 2.0 / density.max(1e-6)),
            FogFalloff::ExponentialSquared { density } => (0.25 / density.max(1e-6), 1.5 / density.max(1e-6)),
        }
    }
}

/// Beside a camera: the colour of the sky straight above. Level with the eye it is the fog's, or else that of [`ClearColor`].
///
/// [`ClearColor`]: bevy::prelude::ClearColor
#[derive(Component, Clone, Copy, Debug, Default, Reflect)]
#[reflect(Component, Default, Debug, Clone)]
pub struct SkyAbove(pub Color);
