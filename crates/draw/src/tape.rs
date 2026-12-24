//! Everything a game tells its renderer, kept as numbers: to draw the same pictures again on another machine, without the game.
use crate::{gl::*, sprite::Sheet};
use alloc::{boxed::Box, sync::Arc, vec, vec::Vec};

const TEXTURE: u32 = 1;
const MESH: u32 = 2;
const BEGIN: u32 = 3;
const DRAW: u32 = 4;
const FLAT: u32 = 5;
const END: u32 = 6;
const SHEET: u32 = 7;
const SPRITE: u32 = 8;

/// Passes everything on and keeps it.
pub struct Tape {
    to: Box<dyn Gl>,
    pub words: Vec<u32>,
}

impl Tape {
    pub fn new(to: Box<dyn Gl>) -> Tape {
        Tape { to, words: Vec::new() }
    }
    /// For a file: the lowest byte first.
    pub fn bytes(&self) -> Vec<u8> {
        self.words.iter().flat_map(|w| w.to_le_bytes()).collect()
    }
    fn floats(&mut self, all: &[f32]) {
        self.words.extend(all.iter().map(|f| f.to_bits()));
    }
    fn place(&mut self, p: &Place) {
        self.floats(p.axes.as_flattened());
        self.floats(&p.middle);
    }
    /// Two to a word.
    fn shorts(&mut self, all: &[u16]) {
        self.words.push(all.len() as u32);
        self.words.extend(all.chunks(2).map(|c| c[0] as u32 | (*c.get(1).unwrap_or(&0) as u32) << 16));
    }
}

fn packed([r, g, b]: [u8; 3], more: u8) -> u32 {
    u32::from_le_bytes([r, g, b, more])
}

impl Gl for Tape {
    fn texture(&mut self, id: u16, texture: Option<&Texture>) {
        self.words.extend([TEXTURE, id as u32, texture.map_or(0, |t| t.levels.len() as u32 + 1)]);
        if let Some(t) = texture {
            self.words.extend([t.size as u32, t.holes as u32]);
            for level in &t.levels {
                self.shorts(level);
            }
        }
        self.to.texture(id, texture);
    }
    fn mesh(&mut self, id: u16, mesh: Option<&Mesh>) {
        self.words.extend([MESH, id as u32, mesh.is_some() as u32]);
        if let Some(m) = mesh {
            self.words.extend([m.places.len() as u32, m.faces.len() as u32]);
            self.floats(m.places.as_flattened());
            for f in &m.faces {
                self.words.extend(f.at.map(u32::from));
                self.floats(f.uv.as_flattened());
                self.floats(&f.normal);
                self.words.push(packed(f.colour, 0));
            }
        }
        self.to.mesh(id, mesh);
    }
    fn begin(&mut self, camera: &Camera, lights: &Lights, sky: &Sky, fog: Option<&Fog>) {
        self.words.push(BEGIN);
        self.place(&camera.place);
        self.floats(&[camera.half[0], camera.half[1], camera.near, camera.far, lights.ambient]);
        self.words.extend([lights.suns.len() as u32, lights.lamps.len() as u32]);
        for (to, strength) in &lights.suns {
            self.floats(&[to[0], to[1], to[2], *strength]);
        }
        for l in &lights.lamps {
            self.floats(&[l.at[0], l.at[1], l.at[2], l.strength, l.reach]);
        }
        self.words.extend([packed(sky.level, 0), packed(sky.above, 0), fog.map_or(0, |f| packed(f.colour, 1))]);
        self.floats(&fog.map_or([0.0; 2], |f| [f.start, f.end]));
        self.to.begin(camera, lights, sky, fog);
    }
    fn draw(&mut self, mesh: u16, place: &Place, paint: &Paint, still: u32) {
        let flags = paint.bright as u32 | (paint.both_sides as u32) << 1 | (paint.fog as u32) << 2;
        self.words.extend([DRAW, mesh as u32 | (paint.texture as u32) << 16, packed(paint.colour, paint.cover), flags, still]);
        self.place(place);
        self.to.draw(mesh, place, paint, still);
    }
    fn sheet(&mut self, id: u16, sheet: Option<&Arc<Sheet>>) -> bool {
        let file = sheet.map(|s| s.write()).unwrap_or_default();
        self.words.extend([SHEET, id as u32, file.len() as u32]);
        self.words.extend(file.chunks(4).map(|c| u32::from_le_bytes(core::array::from_fn(|i| *c.get(i).unwrap_or(&0)))));
        self.to.sheet(id, sheet)
    }
    fn sprite(&mut self, s: &Sprite) {
        self.words.extend([SPRITE, s.sheet as u32 | (s.step as u32) << 16, packed(s.colour, s.fog as u8 | (s.fixed as u8) << 1)]);
        self.floats(&[s.at[0], s.at[1], s.at[2], s.ahead[0], s.ahead[1], s.size]);
        self.to.sprite(s);
    }
    fn flat(&mut self, id: u16, x: i32, y: i32, pixels: Option<&[u16]>) {
        self.words.extend([FLAT, id as u32, x as u32, y as u32]);
        self.shorts(pixels.unwrap_or_default());
        self.to.flat(id, x, y, pixels);
    }
    fn end(&mut self) {
        self.words.push(END);
        self.to.end();
    }
    fn read(&mut self) -> Option<Vec<u16>> {
        self.to.read()
    }
    fn told(&self) -> Vec<(&'static str, u32)> {
        self.to.told()
    }
}

/// Reads a tape.
pub struct Player<'a> {
    words: &'a [u32],
}

impl<'a> Player<'a> {
    pub fn new(words: &'a [u32]) -> Player<'a> {
        Player { words }
    }
    /// How many pictures are left on it.
    pub fn left(&self) -> usize {
        let mut p = Player { words: self.words };
        core::iter::from_fn(|| p.picture(None, false).then_some(())).count()
    }
    fn word(&mut self) -> u32 {
        let (first, rest) = self.words.split_first().expect("the tape ends too early");
        self.words = rest;
        *first
    }
    fn floats<const N: usize>(&mut self) -> [f32; N] {
        core::array::from_fn(|_| f32::from_bits(self.word()))
    }
    fn place(&mut self) -> Place {
        Place { axes: [self.floats(), self.floats(), self.floats()], middle: self.floats() }
    }
    fn shorts(&mut self) -> Vec<u16> {
        let n = self.word() as usize;
        let mut all = vec![0; n.next_multiple_of(2)];
        for pair in all.chunks_mut(2) {
            let w = self.word();
            (pair[0], pair[1]) = (w as u16, (w >> 16) as u16);
        }
        all.truncate(n);
        all
    }
    fn colour(&mut self) -> [u8; 4] {
        self.word().to_le_bytes()
    }

    /// Draws the next picture up to its end, which the caller makes with [`Gl::end`]. Without `draw` only its textures, meshes and
    /// tiles are passed on, for a later one. `false` when there is none left.
    pub fn picture(&mut self, mut to: Option<&mut dyn Gl>, draw: bool) -> bool {
        while !self.words.is_empty() {
            match self.word() {
                TEXTURE => {
                    let (id, levels) = (self.word() as u16, self.word());
                    let texture = (levels > 0).then(|| {
                        let (size, holes) = (self.word() as u16, self.word() != 0);
                        Texture { size, holes, levels: (1..levels).map(|_| self.shorts()).collect() }
                    });
                    if let Some(to) = &mut to {
                        to.texture(id, texture.as_ref());
                    }
                }
                MESH => {
                    let (id, some) = (self.word() as u16, self.word() != 0);
                    let mesh = some.then(|| {
                        let (places, faces) = (self.word(), self.word());
                        let places = (0..places).map(|_| self.floats()).collect();
                        let mut face = |_| {
                            let at = core::array::from_fn(|_| self.word() as u16);
                            let uv = [self.floats(), self.floats(), self.floats(), self.floats()];
                            let (normal, [r, g, b, _]) = (self.floats(), self.colour());
                            Face { at, uv, normal, colour: [r, g, b] }
                        };
                        Mesh { places, faces: (0..faces).map(&mut face).collect() }
                    });
                    if let Some(to) = &mut to {
                        to.mesh(id, mesh.as_ref());
                    }
                }
                BEGIN => {
                    let (place, half, [near, far, ambient]) = (self.place(), self.floats(), self.floats());
                    let (suns, lamps) = (self.word(), self.word());
                    let suns = (0..suns).map(|_| (self.floats(), self.floats::<1>()[0])).collect();
                    let lamp = |_| {
                        let (at, [strength, reach]) = (self.floats(), self.floats());
                        Lamp { at, strength, reach }
                    };
                    let lamps = (0..lamps).map(lamp).collect();
                    let ([a, b, c, _], [d, e, f, _], [r, g, h, fog]) = (self.colour(), self.colour(), self.colour());
                    let [start, end] = self.floats();
                    let fog = (fog != 0).then_some(Fog { colour: [r, g, h], start, end });
                    if let Some(to) = to.as_mut().filter(|_| draw) {
                        let sky = Sky { level: [a, b, c], above: [d, e, f] };
                        to.begin(&Camera { place, half, near, far }, &Lights { ambient, suns, lamps }, &sky, fog.as_ref());
                    }
                }
                DRAW => {
                    let (which, [r, g, b, cover], flags, still) = (self.word(), self.colour(), self.word(), self.word());
                    let (bright, both_sides, fog) = (flags & 1 != 0, flags & 2 != 0, flags & 4 != 0);
                    let paint = Paint { colour: [r, g, b], texture: (which >> 16) as u16, bright, both_sides, cover, fog };
                    let place = self.place();
                    if let Some(to) = to.as_mut().filter(|_| draw) {
                        to.draw(which as u16, &place, &paint, still);
                    }
                }
                FLAT => {
                    let (id, x, y) = (self.word() as u16, self.word() as i32, self.word() as i32);
                    let pixels = self.shorts();
                    if let Some(to) = to.as_mut().filter(|_| draw || !pixels.is_empty()) {
                        to.flat(id, x, y, (!pixels.is_empty()).then_some(&pixels));
                    }
                }
                SHEET => {
                    let (id, long) = (self.word() as u16, self.word() as usize);
                    let mut file: Vec<u8> = (0..long.div_ceil(4)).flat_map(|_| self.word().to_le_bytes()).collect();
                    file.truncate(long);
                    if let Some(to) = &mut to {
                        to.sheet(id, Sheet::read(&file).map(Arc::new).as_ref());
                    }
                }
                SPRITE => {
                    let (which, [r, g, b, flags]) = (self.word(), self.colour());
                    let (at, ahead, [size]) = (self.floats(), self.floats(), self.floats());
                    let s = Sprite { sheet: which as u16, at, ahead, size, step: (which >> 16) as u16, colour: [r, g, b], fog: flags & 1 != 0, fixed: flags & 2 != 0 };
                    if let Some(to) = to.as_mut().filter(|_| draw) {
                        to.sprite(&s);
                    }
                }
                END => return true,
                other => panic!("{other} means nothing on a tape"),
            }
        }
        false
    }
}
