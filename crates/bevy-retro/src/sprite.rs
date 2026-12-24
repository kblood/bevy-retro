//! Pictures drawn beforehand in place of a mesh, for people, cars, trees and posts on a machine without a 3D card.
//!
//! `retro bake` makes a [`Sheet`] of a model: a ring of pictures around it. The camera may turn as it likes to the left and right, but
//! its height above the ground and its tilt should be those the sheet was made for.
use bevy::{
    asset::{Asset, RenderAssetUsages},
    color::Alpha,
    mesh::{Mesh, PrimitiveTopology},
    prelude::*,
    reflect::TypePath,
};
use std::sync::Arc;

/// Clones share their pictures.
#[derive(Asset, TypePath, Clone, Debug)]
pub struct Sheet(pub Arc<retro_draw::sprite::Sheet>);
impl Sheet {
    /// What `retro bake` has written. `None` if it is something else or damaged.
    pub fn new(bytes: &[u8]) -> Option<Sheet> {
        retro_draw::sprite::Sheet::read(bytes).map(|s| Sheet(Arc::new(s)))
    }
}

/// The thing is drawn as a picture. Its origin stands on the ground and its front looks to -z, as with every thing in Bevy; only its turn
/// around y and one size for all directions count.
///
/// If it has a [`Mesh3d`] too, that is drawn wherever sprites are not: on a 3D card, and when [`Sprites`] says so.
#[derive(Component, Clone, Debug, Default)]
#[require(Transform, Visibility)]
pub struct Sprite3d {
    pub sheet: Handle<Sheet>,
    /// The colour of the parts that are called paint in the model.
    pub paint: Color,
    /// Of its movement; it begins again after the last one.
    pub step: u16,
    /// Not a thing in the world but in front of it, such as a cockpit; made with `retro bake --inside`.
    pub fixed: bool,
}

/// Whether [`Sprite3d`] is drawn, or the meshes beside it.
#[derive(Resource, Clone, Copy, Debug, PartialEq, Eq)]
pub struct Sprites(pub bool);
impl Default for Sprites {
    fn default() -> Self {
        Sprites(true)
    }
}

/// A mesh from the text of an `.obj` and its `.mtl`, with the colours in its corners: the same model that a sheet is made of. The material
/// for it is white. `None` if it cannot be read.
pub fn model(obj: &str, mtl: &str, paint: Color) -> Option<Mesh> {
    let m = retro_draw::obj::read(obj, mtl)?;
    let own = paint.to_srgba();
    let (mut places, mut normals, mut colours) = (Vec::new(), Vec::new(), Vec::new());
    for (f, is_paint) in m.mesh.faces.iter().zip(&m.paint) {
        let [r, g, b] = f.colour.map(|c| c as f32 / 255.0);
        let colour = if *is_paint { Srgba::rgb(r * own.red, g * own.green, b * own.blue) } else { Srgba::rgb(r, g, b) };
        let colour = LinearRgba::from(colour).with_alpha(1.0).to_f32_array();
        let [a, b, c, d] = f.at;
        let three = [a, b, c, a, c, d];
        for i in &three[..if c == d { 3 } else { 6 }] {
            places.push(m.mesh.places[*i as usize]);
            normals.push(f.normal);
            colours.push(colour);
        }
    }
    Some(
        Mesh::new(PrimitiveTopology::TriangleList, RenderAssetUsages::default())
            .with_inserted_attribute(Mesh::ATTRIBUTE_POSITION, places)
            .with_inserted_attribute(Mesh::ATTRIBUTE_NORMAL, normals)
            .with_inserted_attribute(Mesh::ATTRIBUTE_COLOR, colours),
    )
}
