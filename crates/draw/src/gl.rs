//! What a 3D card, or a library on it, has to do. Numbers come in as `f32`; a machine without floating point takes their bits.
use crate::sprite::Sheet;
use alloc::{sync::Arc, vec::Vec};

/// Up to 65,535 corners; a mesh with more is split before it gets here.
#[derive(Clone, Debug, Default)]
pub struct Mesh {
    /// Metres, y up, as in Bevy.
    pub places: Vec<[f32; 3]>,
    pub faces: Vec<Face>,
}
/// Flat, convex, counter-clockwise seen from the side it looks to. A triangle has its last corner twice.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Face {
    pub at: [u16; 4],
    /// 1 is once across the texture, down for the second number; textures repeat.
    pub uv: [[f32; 2]; 4],
    /// Of length 1.
    pub normal: [f32; 3],
    /// Multiplied with the paint's; white if the mesh has none of its own.
    pub colour: [u8; 3],
}

/// Square, 8 to 256 texels wide, a power of two, with all its halvings down to 4, the largest first. 5-6-5.
/// It is drawn without smoothing: the nearest texel of the nearest size that is not finer than the screen.
#[derive(Clone, Debug, Default)]
pub struct Texture {
    pub size: u16,
    /// Texels that are 0 are not drawn, as between leaves. (Black ones are then sent as 0x0020.)
    pub holes: bool,
    pub levels: Vec<Vec<u16>>,
}

/// Turn, stretch and shift of a mesh: where its three axes and its middle go, as the columns of a matrix. The axes stand at right
/// angles to each other. They may be of different lengths; a normal's part along each is then divided by that axis' length, and
/// the whole made of length 1 again. If the matrix mirrors (its determinant is below 0), the corners go round the other way, and
/// whoever implements [`Gl`] takes that into account: the front stays the front.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Place {
    pub axes: [[f32; 3]; 3],
    pub middle: [f32; 3],
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Camera {
    /// Its axes are right, up and *back*, all of length 1.
    pub place: Place,
    /// Half the width and half the height of what is seen one metre ahead.
    pub half: [f32; 2],
    /// At least 0.2.
    pub near: f32,
    /// Nothing that begins farther away is drawn. With fog it is no more than where the fog ends.
    pub far: f32,
}

/// Colours are as on the screen (sRGB), 0 to 255.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Fog {
    pub colour: [u8; 3],
    /// Metres ahead of the eye: none before `start`, nothing else from `end` on, evenly between.
    pub start: f32,
    pub end: f32,
}

/// What there is where nothing is: a colour level with the eye and below, and one straight above, evenly between.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Sky {
    pub level: [u8; 3],
    pub above: [u8; 3],
}

/// Light is added up as a plain number; [`crate::light::shown`] makes of it how bright a colour gets.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Lights {
    /// Everywhere the same.
    pub ambient: f32,
    /// The direction *to* the light, of length 1, and its strength on a face that looks there.
    pub suns: Vec<([f32; 3], f32)>,
    pub lamps: Vec<Lamp>,
}
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Lamp {
    pub at: [f32; 3],
    /// Strength one metre away; it falls with the square of the distance.
    pub strength: f32,
    /// Nothing farther away gets any of it.
    pub reach: f32,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Paint {
    pub colour: [u8; 3],
    /// As sent with [`Gl::texture`]; 0 is none.
    pub texture: u16,
    /// Not lit: always at full brightness.
    pub bright: bool,
    /// Its faces are seen from behind too.
    pub both_sides: bool,
    /// 255 hides what is behind; less lets it through. Such things are drawn last, the farthest first; what is nearer hides them,
    /// but they hide nothing (depth is tested, not written).
    pub cover: u8,
    /// Whether fog lies over it. A sky of one's own is a bright mesh around the eye without fog.
    pub fog: bool,
}

/// A thing drawn as one of the pictures of its sheet.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Sprite {
    pub sheet: u16,
    /// Where its origin is, which stands on the ground.
    pub at: [f32; 3],
    /// Where its front looks to: x and z, of any length.
    pub ahead: [f32; 2],
    pub size: f32,
    pub step: u16,
    /// Of the inks that are paint.
    pub colour: [u8; 3],
    pub fog: bool,
    /// It hangs before the eye, in front of everything, as a windscreen does: `at` and `ahead` mean nothing.
    pub fixed: bool,
}

pub trait Gl {
    /// Keeps a texture under a number from 1 on, instead of the one that was there. `None` forgets it.
    fn texture(&mut self, id: u16, texture: Option<&Texture>);
    /// The same for a mesh.
    fn mesh(&mut self, id: u16, mesh: Option<&Mesh>);
    /// Begins a picture with nothing but the sky in it, far away.
    fn begin(&mut self, camera: &Camera, lights: &Lights, sky: &Sky, fog: Option<&Fog>);
    /// The solid ones come first, the nearest first. A colour is multiplied with the texture and with the light of
    /// [`crate::light`], which is never more than 1. `still` is 0, or a number that has stood for the same mesh, place and paint in
    /// every picture so far: what was worked out for it holds as long as the lights do.
    fn draw(&mut self, mesh: u16, place: &Place, paint: &Paint, still: u32);
    /// Keeps a sheet under a number from 1 on, or forgets it. `false`: this one does not draw sprites; the caller then draws meshes.
    fn sheet(&mut self, _id: u16, _sheet: Option<&Arc<Sheet>>) -> bool {
        false
    }
    /// Among the solid things, in the same order.
    fn sprite(&mut self, _sprite: &Sprite) {}
    /// Lays a tile of 64 x 64 dots over the picture, its upper left corner at a pixel; it may hang over the right and the lower
    /// edge. 4-4-4-4: red highest, cover lowest. `pixels` is there when tile `id` is new or has changed. Tiles have their own
    /// numbers, apart from the textures'. Only more tiles follow.
    fn flat(&mut self, id: u16, x: i32, y: i32, pixels: Option<&[u16]>);
    /// Shows the picture.
    fn end(&mut self);
    /// The picture as 5-6-5, for tests. Called between the last tile and `end`.
    fn read(&mut self) -> Option<Vec<u16>> {
        None
    }
    /// Counts for a log, such as how many polygons were sent.
    fn told(&self) -> Vec<(&'static str, u32)> {
        Vec::new()
    }
}
