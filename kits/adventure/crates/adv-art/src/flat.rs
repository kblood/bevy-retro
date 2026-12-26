//! Draws a flat room: layers from back to front, actors between them by the y of their feet.

use crate::{
    HIGH, WIDE,
    art::{Art, chessboard, frame, frame_at, since},
    letters::{self, Face},
    pixels::{Pic, Rect, colour_of, ink, mix, thin},
};
use adv_contract::{Facing, Layer, Name, Room, Scene, Story};

/// How a room is looked at.
#[derive(Clone, Copy, Debug)]
pub struct Eye {
    /// Left edge of the picture in the room.
    pub x: f32,
    /// Seconds since the room was entered, for layers that move by themselves.
    pub clock: f32,
    /// Dots of the canvas for one of the room: 1 for the usual picture, more for the full resolution.
    pub zoom: i32,
}

/// Where the left edge wants to be: hero, or the point looked at, in the middle.
pub fn wanted_x(room: &Room, scene: &Scene) -> f32 {
    let hero = scene.actors.iter().find(|a| a.id == scene.hero).map(|a| a.at.x);
    let middle = scene.look.map(|s| s.x).or(hero).unwrap_or(room.width / 2.0);
    (middle - WIDE as f32 / 2.0).clamp(0.0, (room.width - WIDE as f32).max(0.0))
}

/// The object a layer belongs to: the one with the name in `of`, or else with that look.
pub fn owner<'a>(layer: &Layer, room: &'a Room) -> Option<&'a Name> {
    let of = layer.of.as_ref()?;
    let named = room.objects.get_key_value(of).map(|o| o.0);
    named.or_else(|| room.objects.iter().find(|(_, o)| o.look.as_ref() == Some(of)).map(|o| o.0))
}

/// Whether a layer is to be seen, by the state of the object it belongs to. `None`: the room has no such object.
pub fn layer_shows(layer: &Layer, room: &Room, scene: &Scene) -> Option<bool> {
    if layer.of.is_none() {
        return Some(true);
    }
    let id = owner(layer, room)?;
    let now = scene.objects.iter().find(|o| &o.id == id)?;
    Some(now.visible && layer.state.as_ref().is_none_or(|s| *s == now.state))
}

pub fn draw(out: &mut Pic, story: &Story, scene: &Scene, art: &mut Art, eye: Eye) {
    draw_more(out, story, scene, art, eye, eye.x, &|_| true);
}

/// The same with more of the room than the player sees at once: the picture begins at `left` in the room, while layers farther away
/// lie as they do when seen from `eye`. `with` says which layers are drawn.
pub fn draw_more(out: &mut Pic, story: &Story, scene: &Scene, art: &mut Art, eye: Eye, left: f32, with: &dyn Fn(&Layer) -> bool) {
    out.fill(ink(0x05050c));
    let Some(room) = story.rooms.get(&scene.room) else { return };
    let zoom = eye.zoom.max(1) as f32;
    // Whole dots of the canvas, or layer and actor would tremble against one another.
    let snap = |v: f32| (v * zoom).round() / zoom;
    let look = if room.look.is_empty() { &scene.room } else { &room.look };
    let backdrop = art.backdrop(look);
    if !backdrop.found {
        sketch(out, room, scene, snap(left), eye.zoom.max(1));
    }

    enum Piece {
        Layer(usize),
        Actor(usize),
    }
    let mut pieces: Vec<(f32, u8, Piece)> = Vec::new();
    for (i, (layer, _)) in backdrop.layers.iter().enumerate() {
        let shows = layer_shows(layer, room, scene).unwrap_or_else(|| {
            let of = layer.of.as_deref().unwrap_or_default();
            art.warn(format!("room {look}: {} belongs to \"{of}\", but the room has no such object; it is always shown", layer.file));
            true
        });
        if shows && with(layer) {
            pieces.push((layer.baseline.unwrap_or(f32::NEG_INFINITY), 0, Piece::Layer(i)));
        }
    }
    pieces.extend(scene.actors.iter().enumerate().map(|(i, a)| (a.at.y, 1, Piece::Actor(i))));
    // Feet right on the baseline stand before the layer.
    pieces.sort_by(|a, b| a.0.total_cmp(&b.0).then(a.1.cmp(&b.1)));

    for (_, _, piece) in &pieces {
        match piece {
            Piece::Layer(i) => {
                let (layer, pic) = &backdrop.layers[*i];
                let x = snap(layer.at[0] - eye.x * layer.drift + (eye.x - left));
                let y = snap(layer.at[1]);
                let Some(pic) = pic else {
                    let r = Rect::new((x * zoom) as i32, (y * zoom) as i32, 24 * zoom as i32, 24 * zoom as i32);
                    chessboard(out, r, &layer.file);
                    continue;
                };
                let frames = layer.frames.max(1) as i32;
                let wide = pic.w / frames;
                let nr = (eye.clock * layer.fps.max(0.0)) as i32 % frames;
                let part = Rect::new(nr * wide, 0, wide, pic.h);
                if eye.zoom <= 1 {
                    out.lay(pic, part, x as i32, y as i32);
                } else {
                    out.stretch(pic, part, x * zoom, y * zoom, wide as f32 * zoom, pic.h as f32 * zoom, false);
                }
            }
            Piece::Actor(i) => {
                let actor = &scene.actors[*i];
                let figure = art.figure(story, &actor.id);
                let size = if actor.scale > 0.0 { actor.scale } else { 1.0 };
                let (x, y) = (snap(actor.at.x) - snap(left), snap(actor.at.y));
                shadow(out, x * zoom, y * zoom, figure.wide.min(30.0) * 0.42 * size * zoom);
                let Some(clip) = art.clip(&figure, &actor.clip, actor.facing) else { continue };
                let part = frame(&figure.sheet, frame_at(clip, since(&figure.sheet, actor)));
                let mirror = actor.facing == Facing::Left;
                let (w, h) = (figure.sheet.w as f32, figure.sheet.h as f32);
                let foot = if mirror { w - figure.sheet.foot[0] } else { figure.sheet.foot[0] };
                let k = size * zoom;
                out.stretch(&figure.pic, part, x * zoom - foot * k, y * zoom - figure.sheet.foot[1] * k, w * k, h * k, mirror);
            }
        }
    }
}

/// A flat dark patch under the feet, so that nobody floats.
fn shadow(out: &mut Pic, x: f32, y: f32, half: f32) {
    let high = (half * 0.28).max(1.0);
    for j in (-high.ceil() as i32)..=(high.ceil() as i32) {
        let share = 1.0 - (j as f32 / (high + 0.5)).powi(2);
        if share > 0.0 {
            let w = half * share.sqrt();
            out.rect(Rect::new((x - w).round() as i32, y.round() as i32 + j, (2.0 * w).round() as i32, 1), thin(0x080614, 80));
        }
    }
}

/// A room without pictures: floor, things and their names. Enough to play a story before anybody has painted it.
fn sketch(out: &mut Pic, room: &Room, scene: &Scene, x: f32, zoom: i32) {
    let k = zoom as f32;
    let colour = colour_of(&room.label);
    for y in 0..out.h {
        let shade = mix(0x1a1a34, mix(colour, 0x141428, 0.75), y as f32 / out.h as f32);
        out.rect(Rect::new(0, y, out.w, 1), ink(shade));
    }
    let shape = |list: &[adv_contract::Spot]| list.iter().map(|s| ((s.x - x) * k, s.y * k)).collect::<Vec<_>>();
    for w in &room.walk {
        out.poly(&shape(w), ink(mix(colour, 0x404058, 0.6)));
    }
    for h in &room.holes {
        out.poly(&shape(h), ink(0x201c30));
    }
    for now in scene.objects.iter().filter(|o| o.visible) {
        let Some(o) = room.objects.get(&now.id) else { continue };
        let r = Rect::new(((o.area.x - x) * k) as i32, (o.area.y * k) as i32, (o.area.w * k) as i32, (o.area.h * k) as i32);
        let own = colour_of(&now.id);
        out.rect(r, thin(own, if o.exit.is_some() { 60 } else { 130 }));
        out.frame(r, ink(own));
        let state = if now.state.is_empty() { String::new() } else { format!(" {}", now.state) };
        letters::write(out, Face::Small, r.x + 2, r.y + 2, &format!("{}{state}", now.id), ink(0xffffff));
    }
}

/// The glass over a room: how large it is drawn when only whole multiples are allowed, and where it begins.
pub fn fit(window: (f32, f32)) -> (f32, f32, f32) {
    let k = (window.0 / WIDE as f32).min(window.1 / HIGH as f32).floor().max(1.0);
    (k, ((window.0 - WIDE as f32 * k) / 2.0).floor(), ((window.1 - HIGH as f32 * k) / 2.0).floor())
}

/// The dot of the picture under a place in the window. In the black border it is the nearest one: the pointer must not get lost
/// there.
pub fn dot(fit: (f32, f32, f32), at: (f32, f32)) -> (f32, f32) {
    let (k, left, top) = fit;
    (((at.0 - left) / k).clamp(0.0, WIDE as f32 - 0.5), ((at.1 - top) / k).clamp(0.0, HIGH as f32 - 0.5))
}
