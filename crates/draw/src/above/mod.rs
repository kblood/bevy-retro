//! A north-up town drawn directly into a 320×200 indexed framebuffer.
//!
//! World coordinates are signed, in 256 units per tile, with east and south positive.
//! Ground and roofs are opaque row copies. Sprites use index zero for transparency.
//! The caller owns the art and palette. Build all variants in the same palette.
mod raster;

use alloc::{vec, vec::Vec};
pub use raster::{HEIGHT, WIDTH};
use raster::{Rect, Screen};

pub const TILE: i32 = 256;
/// Near, cruising and fast camera scales, in screen pixels per tile.
pub const TILE_SIDES: [usize; 3] = [32, 26, 22];
/// Seven four-shade paint ramps occupy palette entries 224 through 251.
pub const PAINT_FIRST: u8 = 224;
pub const PAINTS: u8 = 7;

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Point {
    pub x: i32,
    pub y: i32,
}

impl Point {
    pub const fn new(x: i32, y: i32) -> Self {
        Self { x, y }
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Zoom {
    #[default]
    Near,
    Cruise,
    Fast,
}

impl Zoom {
    pub const fn side(self) -> usize {
        TILE_SIDES[self as usize]
    }
}

#[derive(Clone, Copy, Debug, Default)]
pub struct Camera {
    pub at: Point,
    pub zoom: Zoom,
}

impl Camera {
    pub fn project(self, at: Point) -> Point {
        let side = self.zoom.side() as i32;
        // Divide the world coordinate first so that even a large map fits in i32.
        let scale = |p: i32| p.div_euclid(TILE) * side + p.rem_euclid(TILE) * side / TILE;
        Point::new(
            scale(at.x) - scale(self.at.x) + WIDTH as i32 / 2,
            scale(at.y) - scale(self.at.y) + HEIGHT as i32 / 2,
        )
    }
}

/// One square indexed bitmap per zoom, in the order of [TILE_SIDES].
#[derive(Clone, Copy)]
pub struct Tile(pub [&'static [u8]; 3]);

impl Tile {
    fn at(self, zoom: Zoom) -> &'static [u8] {
        self.0[zoom as usize]
    }
}

#[derive(Clone, Copy)]
pub struct Building {
    /// Northwest corner, in whole tile coordinates.
    pub tile: Point,
    pub wide: u8,
    pub deep: u8,
    /// Roof shift as a fraction of distance from screen centre, in 1/256ths.
    pub rise: u8,
    pub roof: Tile,
    /// East/west and north/south walls can use differently lit versions of the same art.
    pub wall_x: Tile,
    pub wall_y: Tile,
}

impl Building {
    fn footprint(self, camera: Camera) -> Rect {
        let base = camera.project(Point::new(self.tile.x.saturating_mul(TILE), self.tile.y.saturating_mul(TILE)));
        Rect::new(
            base,
            i32::from(self.wide) * camera.zoom.side() as i32,
            i32::from(self.deep) * camera.zoom.side() as i32,
        )
    }
}

/// Square frames in pose-major, direction-minor order. Zero degrees faces north.
/// Directions count clockwise and each angle is taken from the same model.
pub struct Sheet {
    pub sides: [usize; 3],
    pub directions: u8,
    pub poses: u8,
    pub pixels: [&'static [u8]; 3],
}

impl Sheet {
    fn frame(&self, zoom: Zoom, heading: u8, pose: u8) -> &[u8] {
        let side = self.sides[zoom as usize];
        let index = usize::from(pose % self.poses) * usize::from(self.directions) + direction(heading, self.directions);
        let start = index * side * side;
        &self.pixels[zoom as usize][start..start + side * side]
    }
}

/// Round an angle in 1/256ths of a turn to the nearest baked direction.
pub fn direction(heading: u8, directions: u8) -> usize {
    let directions = usize::from(directions);
    ((usize::from(heading) * directions + 128) >> 8) % directions
}

#[derive(Clone, Copy)]
pub struct Sprite<'a> {
    pub at: Point,
    pub sheet: &'a Sheet,
    pub heading: u8,
    pub pose: u8,
    /// Selects one of the shared paint ramps. Only source indices 224–227 are remapped.
    pub paint: u8,
}

struct Layer {
    bounds: Rect,
    distance: i32,
    order: usize,
}

/// Retains the framebuffer and visible-object ordering buffer between pictures.
pub struct Renderer {
    pixels: Vec<u8>,
    layers: Vec<Layer>,
}

impl Default for Renderer {
    fn default() -> Self {
        Self {
            pixels: vec![0; WIDTH * HEIGHT],
            layers: Vec::new(),
        }
    }
}

impl Renderer {
    pub fn pixels(&self) -> &[u8] {
        &self.pixels
    }

    pub fn pixels_mut(&mut self) -> &mut [u8] {
        &mut self.pixels
    }

    /// Bytes reserved for the framebuffer and painter ordering.
    pub fn buffer_bytes(&self) -> usize {
        self.pixels.capacity() + self.layers.capacity() * core::mem::size_of::<Layer>()
    }

    /// Paint elevated props such as tree crowns over a finished scene.
    pub fn overlay<'a>(&mut self, camera: Camera, sprites: impl IntoIterator<Item = Sprite<'a>>) {
        let mut screen = Screen(&mut self.pixels);
        for sprite in sprites {
            let bounds = sprite.bounds(camera);
            if bounds.visible() {
                screen.sprite(bounds, sprite.sheet.frame(camera.zoom, sprite.heading, sprite.pose), sprite.paint);
            }
        }
    }

    /// The ground callback receives signed tile coordinates, including outside the town.
    pub fn draw(&mut self, camera: Camera, ground: impl Fn(i32, i32) -> Tile, buildings: &[Building], sprites: &[Sprite<'_>], walls: bool) {
        let mut screen = Screen(&mut self.pixels);
        draw_ground(&mut screen, camera, ground);
        self.layers.clear();
        for (index, building) in buildings.iter().enumerate() {
            if building.wide == 0 || building.deep == 0 {
                continue;
            }
            let bounds = building.footprint(camera);
            let rise = if walls { building.rise } else { 0 };
            if bounds.swept(roof_shift(bounds, rise)).visible() {
                self.layers.push(Layer {
                    bounds,
                    distance: distance(bounds.center()),
                    order: index,
                });
            }
        }
        for (index, sprite) in sprites.iter().enumerate() {
            let bounds = sprite.bounds(camera);
            if bounds.visible() {
                self.layers.push(Layer {
                    bounds,
                    distance: distance(bounds.center()),
                    order: buildings.len() + index,
                });
            }
        }
        // Roofs overhang away from the viewer. Draw the far objects first, with stable ties.
        self.layers.sort_unstable_by_key(|layer| (-layer.distance, layer.order));
        for layer in &self.layers {
            if let Some(building) = buildings.get(layer.order) {
                draw_building(&mut screen, camera.zoom, *building, layer.bounds, walls);
            } else {
                let sprite = sprites[layer.order - buildings.len()];
                let frame = sprite.sheet.frame(camera.zoom, sprite.heading, sprite.pose);
                screen.sprite(layer.bounds, frame, sprite.paint);
            }
        }
    }
}

impl Sprite<'_> {
    fn bounds(self, camera: Camera) -> Rect {
        let at = camera.project(self.at);
        let side = self.sheet.sides[camera.zoom as usize] as i32;
        Rect::new(Point::new(at.x - side / 2, at.y - side / 2), side, side)
    }
}

fn distance(p: Point) -> i32 {
    // Approximate radial distance without a square root or a squared-coordinate overflow.
    let x = (p.x - WIDTH as i32 / 2).abs();
    let y = (p.y - HEIGHT as i32 / 2).abs();
    x.max(y) + x.min(y) / 2
}

fn draw_ground(screen: &mut Screen<'_>, camera: Camera, ground: impl Fn(i32, i32) -> Tile) {
    let side = camera.zoom.side() as i32;
    let tile_x = camera.at.x.div_euclid(TILE);
    let tile_y = camera.at.y.div_euclid(TILE);
    let origin = camera.project(Point::new(tile_x * TILE, tile_y * TILE));
    let first_x = (-origin.x).div_euclid(side);
    let first_y = (-origin.y).div_euclid(side);
    for row in first_y..(HEIGHT as i32 - 1 - origin.y).div_euclid(side) + 1 {
        for col in first_x..(WIDTH as i32 - 1 - origin.x).div_euclid(side) + 1 {
            let at = Point::new(origin.x + col * side, origin.y + row * side);
            screen.tile(at, side, ground(tile_x + col, tile_y + row).at(camera.zoom));
        }
    }
}

fn roof_shift(bounds: Rect, rise: u8) -> Point {
    let center = bounds.center();
    let lean = |p: i32| {
        let rise = i32::from(rise);
        (p / TILE) * rise + (p % TILE) * rise / TILE
    };
    Point::new(lean(center.x - WIDTH as i32 / 2), lean(center.y - HEIGHT as i32 / 2))
}

fn draw_building(screen: &mut Screen<'_>, zoom: Zoom, building: Building, base: Rect, walls: bool) {
    let shift = roof_shift(base, if walls { building.rise } else { 0 });
    let side = zoom.side() as i32;
    if shift.y != 0 {
        let y = if shift.y > 0 { base.top } else { base.bottom };
        screen.wall(
            base.left,
            y,
            base.right - base.left,
            shift.x,
            shift.y,
            side,
            building.wall_y.at(zoom),
            false,
        );
    }
    if shift.x != 0 {
        let x = if shift.x > 0 { base.left } else { base.right };
        screen.wall(
            base.top,
            x,
            base.bottom - base.top,
            shift.y,
            shift.x,
            side,
            building.wall_x.at(zoom),
            true,
        );
    }
    let roof = base.offset(shift);
    let first_x = roof.left + (-roof.left).div_euclid(side).max(0) * side;
    let first_y = roof.top + (-roof.top).div_euclid(side).max(0) * side;
    for y in (first_y..roof.bottom.min(HEIGHT as i32)).step_by(side as usize) {
        for x in (first_x..roof.right.min(WIDTH as i32)).step_by(side as usize) {
            screen.tile(Point::new(x, y), side, building.roof.at(zoom));
        }
    }
}

#[cfg(test)]
mod tests;
