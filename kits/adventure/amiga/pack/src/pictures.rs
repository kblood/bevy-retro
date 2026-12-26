//! Rooms and figures as bitplanes.

use crate::{
    Made, Res,
    finer::{Finer, finer},
    palette::{self, Dots, Goal, Mixer, Palettes, Rgb, pointer},
    story::{Names, every},
};
use adv_contract::{Facing, Layer, Name, Room, Stmt, Story};
use adv_view::{
    art::{Art, Figure, frame, view},
    flat,
    pixels::{Ink, Pic, Rect},
};
use ami_contract::{
    BLACK, HERO, HERO_COLOURS, Machine, POINTER, ROOM_HIGH, SHARED, WIDE, WORDS,
    disk::Kind,
    figure::{self, View},
    room::{self, ANY},
    story::NO,
};
use std::collections::{BTreeMap, BTreeSet};

/// What became of the colours of a room.
pub struct Shown {
    pub name: String,
    pub before: usize,
    /// How far all is from the pictures of the PC; only to compare one try with another.
    pub cost: f64,
    /// What the A1200 makes of it.
    pub finer: Vec<Off>,
}

/// How far a ground, all small things of a room or a person are from the pictures of the PC.
pub struct Off {
    pub name: String,
    pub dots: usize,
    /// How many dots have another colour, of 100; by how much the colour of these is off where it is worst of red, green and blue,
    /// and the most of all.
    pub share: f64,
    pub by: f64,
    pub most: u8,
}

/// The colour of a dot, or none where nothing is.
fn solid(i: Ink) -> Option<Rgb> {
    (i[3] >= 128).then_some([i[0], i[1], i[2]])
}

/// Rows of all planes one after another.
fn planar(w: usize, h: usize, planes: usize, row: usize, number: impl Fn(usize, usize) -> u8) -> Vec<u8> {
    let mut out = vec![0; row * planes * h];
    for (x, y) in (0..h).flat_map(|y| (0..w).map(move |x| (x, y))) {
        let c = number(x, y);
        for p in (0..planes).filter(|p| c >> p & 1 != 0) {
            out[(y * planes + p) * row + x / 8] |= 0x80 >> (x % 8);
        }
    }
    out
}

/// The numbers of a room on both machines.
struct Colours {
    a500: Palettes,
    aga: Finer,
}

impl Colours {
    /// A picture, or one with holes, see `ami_contract::room::Cut`: what both machines have of it, and what only the A1200 has.
    fn cut(&self, d: &Dots) -> [Vec<u8>; 2] {
        let row = Machine::A500.row(d.w);
        let finer = d.numbers(&self.aga.numbers);
        [
            planar(d.w, d.h, SHARED, row, d.numbers(&self.a500.numbers)),
            planar(d.w, d.h, Machine::Aga.finer(), row, |x, y| finer(x, y) >> SHARED),
        ]
    }

    fn off<'a>(&self, name: &str, pictures: impl IntoIterator<Item = &'a Dots>) -> Off {
        let mut out = Off { name: name.into(), dots: 0, share: 0.0, by: 0.0, most: 0 };
        let mut wrong = 0;
        for nr in pictures.into_iter().flat_map(|d| d.all()) {
            let shown = self.aga.colours.iter().map(|p| p[self.aga.numbers[nr] as usize]);
            let one = |(g, c): (&Option<Rgb>, Rgb)| g.map_or(0, |g| (0..3).map(|k| g[k].abs_diff(c[k])).max().unwrap_or(0));
            let by = self.a500.shades[nr].goal.iter().zip(shown).map(one).max().unwrap_or(0);
            out.dots += 1;
            wrong += (by > 0) as usize;
            out.by += by as f64;
            out.most = out.most.max(by);
        }
        out.by /= wrong.max(1) as f64;
        out.share = wrong as f64 * 100.0 / out.dots.max(1) as f64;
        out
    }
}

/// A part for both machines and the finer one of the A1200.
fn both(kinds: [Kind; 2], (id, sub): (u8, u8), name: &str, bytes: [Vec<u8>; 2]) -> [Made; 2] {
    let [a, b] = bytes;
    let made = |kind, bytes, only| Made { kind, id, sub, name: name.into(), bytes, only };
    [made(kinds[0], a, None), made(kinds[1], b, Some(Machine::Aga))]
}

/// The smallest box round all dots that are there: x, y, w, h.
fn bounds(w: i32, h: i32, full: impl Fn(i32, i32) -> bool) -> (i32, i32, usize, usize) {
    let (mut l, mut t, mut r, mut b) = (w, h, 0, 0);
    for (x, y) in (0..h).flat_map(|y| (0..w).map(move |x| (x, y))).filter(|d| full(d.0, d.1)) {
        (l, t, r, b) = (l.min(x), t.min(y), r.max(x + 1), b.max(y + 1));
    }
    if l < r { (l, t, (r - l) as usize, (b - t) as usize) } else { (0, 0, 1, 1) }
}

// ---------- people ----------

/// Which clips of an actor the story can show, by name and view: the rest would only take memory.
pub fn acts(story: &Story, actor: &str) -> BTreeSet<(Name, &'static str)> {
    let (mut hero, mut walks) = (story.hero == actor, false);
    let (mut clips, mut views) = (BTreeSet::from([Name::from("stand")]), BTreeSet::new());
    every(story, &mut |s| match s {
        Stmt::Hero(who) if who == actor => hero = true,
        Stmt::Walk { who, .. } if who == actor => walks = true,
        Stmt::Say { who, .. } if who == actor => {
            clips.insert("talk".into());
        }
        Stmt::Play { who, clip, .. } if who == actor => {
            clips.insert(clip.clone());
        }
        Stmt::Put { who, facing: to, .. } | Stmt::Face { who, to } if who == actor => {
            views.insert(view(*to));
        }
        _ => {}
    });
    if hero || walks {
        clips.insert("walk".into());
        views.extend([Facing::Front, Facing::Back, Facing::Left].map(view));
    }
    if hero {
        // Options of a talk are said by whoever leads.
        clips.insert("talk".into());
    }
    clips.iter().flat_map(|c| views.iter().map(move |v| (c.clone(), *v))).collect()
}

/// An actor's pictures before they have colours.
struct Person {
    wide: f32,
    tall: f32,
    clips: Vec<u8>,
    order: Vec<u8>,
    /// Left and top, seen from the foot.
    frames: Vec<(i32, i32, Dots)>,
}

/// A head counts for more than the rest: this many times, and so much of the figure is one.
const HEAD: (f64, usize) = (3.0, 4);

fn person(story: &Story, names: &Names, actor: &str, f: &Figure, mixer: &mut Mixer, group: usize, palettes: usize) -> Res<Person> {
    let sheet = &f.sheet;
    let foot = (sheet.foot[0].round() as i32, sheet.foot[1].round() as i32);
    let mut out = Person { wide: f.wide, tall: f.tall, clips: vec![], order: vec![], frames: vec![] };
    let mut known: BTreeMap<Vec<Ink>, u8> = BTreeMap::new();
    for (clip, view) in acts(story, actor) {
        // What the sheet does not have looks like standing, on the Amiga too.
        let Some(c) = sheet.clips.get(&format!("{clip}_{view}")).filter(|c| !c.frames.is_empty()) else { continue };
        let nr = names.clips.iter().position(|n| *n == clip).ok_or_else(|| format!("{actor}: a clip `{clip}`"))?;
        let rate = if clip == "walk" && sheet.pace > 0.0 { c.fps / sheet.pace } else { c.fps / 50.0 };
        let made = figure::Clip {
            clip: nr as u8,
            view: match view {
                "front" => View::Front,
                "back" => View::Back,
                _ => View::Side,
            } as u8,
            count: u8::try_from(c.frames.len())?,
            again: c.again as u8,
            first: out.order.len() as u16,
            rate: (rate as f64 * 65536.0).ceil().min(65535.0) as u16,
        };
        out.clips.extend(made.write());
        for n in &c.frames {
            let r = frame(sheet, *n);
            let mut pic = Pic::new(r.w, r.h);
            pic.lay(&f.pic, r, 0, 0);
            let next = u8::try_from(out.frames.len()).ok().filter(|n| *n < NO).ok_or("more than 254 pictures of one person")?;
            let nr = *known.entry(pic.dots.clone()).or_insert(next);
            out.order.push(nr);
            if nr < next {
                continue;
            }
            let (x0, y0, w, h) = bounds(r.w, r.h, |x, y| solid(pic.at(x, y)).is_some());
            let dots = mixer.picture(group, w, h, |x, y| {
                let c = solid(pic.at(x as i32 + x0, y as i32 + y0))?;
                Some((vec![Some(c); palettes], if y < h / HEAD.1 { HEAD.0 } else { 1.0 }))
            });
            out.frames.push((x0 - foot.0, y0 - foot.1, dots));
        }
    }
    if !out.order.len().is_multiple_of(2) {
        out.order.push(0);
    }
    Ok(out)
}

impl Person {
    /// See `ami_contract::figure`.
    fn part(&self, colours: &Colours) -> Res<[Vec<u8>; 2]> {
        let (mut frames, mut dots, mut finer) = (vec![], vec![], vec![]);
        for (x, y, pic) in &self.frames {
            frames.extend((dots.len() as u32).to_be_bytes());
            let corner = |v: i32| i8::try_from(v).map(|v| v as u8);
            frames.extend([corner(*x)?, corner(*y)?, u8::try_from(pic.w.div_ceil(16))?, u8::try_from(pic.h)?]);
            let [a, b] = colours.cut(pic);
            dots.extend(a);
            finer.extend(b);
        }
        let order_at = 16 + self.clips.len();
        let frames_at = order_at + self.order.len();
        let dots_at = frames_at + frames.len();
        let mut out = vec![(self.clips.len() / figure::CLIP) as u8, 0];
        out.extend((self.frames.len() as u16).to_be_bytes());
        out.extend([self.wide.round() as u8, self.tall.round() as u8]);
        out.extend((order_at as u16).to_be_bytes());
        out.extend((frames_at as u16).to_be_bytes());
        out.extend([0, 0]);
        out.extend((dots_at as u32).to_be_bytes());
        for more in [&self.clips, &self.order, &frames, &dots] {
            out.extend(more);
        }
        Ok([out, finer])
    }

    fn pictures(&self) -> impl Iterator<Item = &Dots> {
        self.frames.iter().map(|f| &f.2)
    }
}

/// The hero is in every room, so the hero's colours have the same numbers in all of them: one figure for all rooms, on the disk
/// and in memory. Gives these too, for each machine.
pub fn hero(story: &Story, names: &Names, art: &mut Art) -> Res<(Own, [Made; 2], Shown)> {
    let f = art.figure(story, &story.hero);
    let mut mixer = Mixer::new(Machine::A500, 32, 1);
    let group = mixer.group(1.0, false);
    let person = person(story, names, &story.hero, &f, &mut mixer, group, 1)?;
    let own: Vec<u8> = (HERO..).take(HERO_COLOURS).collect();
    let before = mixer.colours();
    let a500 = mixer.solve(&pointer(), &own);
    let aga = finer(&a500.shades, &a500.numbers, &pointer(), 1);
    let numbers: BTreeSet<u8> = aga.numbers.iter().copied().filter(|n| pointer().iter().all(|p| p.0 != *n)).collect();
    let own = Own {
        a500: own.iter().map(|nr| (*nr, a500.colours[0][*nr as usize])).collect(),
        aga: numbers.into_iter().map(|nr| (nr, aga.colours[0][nr as usize])).collect(),
    };
    let colours = Colours { a500, aga };
    let id = Names::nr(&names.actors, &story.hero)?;
    let made = both([Kind::Figure, Kind::FinerFigure], (id, ANY), &story.hero, person.part(&colours)?);
    let finer = vec![colours.off(&story.hero, person.pictures())];
    Ok((own, made, Shown { name: story.hero.clone(), before, cost: colours.a500.cost, finer }))
}

/// The hero's colours.
pub struct Own {
    a500: Vec<(u8, Rgb)>,
    aga: Vec<(u8, Rgb)>,
}

// ---------- rooms ----------

/// Layers with an owner that cover more than this share of the room make a ground of their own.
const LARGE: f32 = 0.5;

/// All layers of a room and what they do here.
struct Layers<'a> {
    list: Vec<(&'a Layer, &'a Pic, [u8; 2])>,
    wide: i32,
    /// Object and state of each ground; the last one is always there.
    grounds: Vec<[u8; 2]>,
}

impl Layers<'_> {
    fn still(&self, i: usize) -> bool {
        let (l, _, owner) = self.list[i];
        owner == [ANY; 2] && l.baseline.is_none() && l.frames <= 1
    }
    fn large(&self, i: usize) -> bool {
        let (_, p, owner) = self.list[i];
        owner[0] != ANY && (p.w * p.h) as f32 > LARGE * (self.wide * ROOM_HIGH as i32) as f32
    }
    /// Whether a layer is part of a ground.
    fn belongs(&self, i: usize, ground: usize) -> bool {
        self.still(i) || self.large(i) && self.list[i].2 == self.grounds[ground]
    }
    /// A ground as the PC shows it, perhaps with one small thing in its place.
    fn draw(&self, ground: usize, with: Option<(usize, i32)>) -> Pic {
        let mut pic = Pic::new(self.wide, ROOM_HIGH as i32);
        pic.fill([0, 0, 0, 255]);
        let mut lay = |i: usize, frame: i32| {
            let (l, p, _) = self.list[i];
            let w = p.w / l.frames.max(1) as i32;
            pic.lay(p, Rect::new(frame * w, 0, w, p.h), l.at[0].round() as i32, l.at[1].round() as i32);
        };
        let stands = with.filter(|w| self.list[w.0].0.baseline.is_some());
        for i in 0..self.list.len() {
            match with {
                Some((nr, frame)) if nr == i && stands.is_none() => lay(i, frame),
                _ if self.belongs(i, ground) => lay(i, 0),
                _ => {}
            }
        }
        stands.into_iter().for_each(|(i, frame)| lay(i, frame));
        pic
    }
}

/// A small thing before it has colours.
struct Piece {
    nr: usize,
    x: i32,
    y: i32,
    frames: Vec<Dots>,
}

/// Grounds, pieces, palettes and figures of a room. `actors`: without the hero, whose colours are `own`.
pub fn room(story: &Story, names: &Names, art: &mut Art, nr: u8, actors: &[&String], own: &Own) -> Res<(Vec<Made>, Shown)> {
    let id = &names.rooms[nr as usize];
    let room = &story.rooms[id];
    let look = if room.look.is_empty() { id } else { &room.look };
    // A room that is still one in space has no width.
    let wide = if room.width > 0.0 { room.width as i32 } else { 320 };
    let back = art.backdrop(look);
    let layers = layers(names, room, wide, &back.layers);
    let count = layers.grounds.len();

    let mut mixer = Mixer::new(Machine::A500, 32, count);
    let mut grounds = vec![];
    for g in 0..count {
        let group = mixer.group(1.0, true);
        let pic = layers.draw(g, None);
        let goal =
            |x: usize, y: usize| -> Goal { (0..count).map(|k| (k == g).then(|| solid(pic.at(x as i32, y as i32))).flatten()).collect() };
        grounds.push(mixer.picture(group, wide as usize, ROOM_HIGH, |x, y| Some((goal(x, y), 1.0))));
    }
    let mut pieces = vec![];
    let mut things = BTreeMap::new();
    for i in (0..layers.list.len()).filter(|i| !layers.still(*i) && !layers.large(*i)) {
        // All states of a thing together, and a large one counts for more.
        let (l, p, owner) = layers.list[i];
        let share = (p.w / l.frames.max(1) as i32 * p.h) as f64 / (WIDE * ROOM_HIGH) as f64;
        let group = *things.entry(owner[0]).or_insert_with(|| mixer.group((share.powf(0.25) * 1.3).clamp(0.4, 1.0), false));
        pieces.push(piece(&layers, i, &mut mixer, group));
    }
    let mut people = vec![];
    for a in actors {
        let group = mixer.group(1.0, false);
        let f = art.figure(story, a);
        people.push((*a, person(story, names, a, &f, &mut mixer, group, count)?));
    }

    let taken = |n: u8| n == BLACK || (POINTER..POINTER + 3).contains(&n) || WORDS.contains(&n) || own.a500.iter().any(|o| o.0 == n);
    let free: Vec<u8> = (0..32).filter(|n| !taken(*n)).collect();
    let fixed: Vec<(u8, Rgb)> = pointer().into_iter().chain(own.a500.iter().copied()).collect();
    let before = mixer.colours();
    let mut a500 = mixer.solve(&fixed, &free);
    let fixed: Vec<(u8, Rgb)> = pointer().into_iter().chain(own.aga.iter().copied()).collect();
    let aga = finer(&a500.shades, &a500.numbers, &fixed, count);
    // `ami-screen` sets these two; until then they can be read.
    a500.colours.iter_mut().for_each(|p| WORDS.iter().for_each(|w| p[*w as usize] = p[POINTER as usize + 1]));
    let colours = Colours { a500, aga };

    let (mut made, mut off) = (vec![], vec![]);
    for (i, g) in grounds.iter().enumerate() {
        let name = format!("{id} {i}");
        made.extend(both([Kind::Ground, Kind::FinerGround], (nr, i as u8), &name, colours.cut(g)));
        off.push(colours.off(&name, [g]));
    }
    let bytes = small_things(wide, &layers, &pieces, &colours)?;
    made.extend(both([Kind::Room, Kind::FinerRoom], (nr, 0), id, bytes));
    off.push(colours.off("small things", pieces.iter().flat_map(|p| &p.frames)));
    for (a, p) in &people {
        let name = format!("{a} in {id}");
        made.extend(both([Kind::Figure, Kind::FinerFigure], (Names::nr(&names.actors, a)?, nr), &name, p.part(&colours)?));
        off.push(colours.off(&name, p.pictures()));
    }
    Ok((made, Shown { name: id.clone(), before, cost: colours.a500.cost, finer: off }))
}

fn layers<'a>(names: &Names, room: &Room, wide: i32, list: &'a [(Layer, Option<Pic>)]) -> Layers<'a> {
    let owner = |l: &Layer| -> [u8; 2] {
        let nr = |list: &[Name], n: &Name| list.iter().position(|o| o == n).map(|i| i as u8);
        // A layer of something that the room does not have is always there, as on the PC.
        let Some(object) = flat::owner(l, room).and_then(|o| nr(&names.objects, o)) else { return [ANY; 2] };
        // A state that the story never uses is no name of it: such a layer is never seen.
        [object, l.state.as_ref().map_or(ANY, |s| nr(&names.states, s).unwrap_or(ANY - 1))]
    };
    let list = list.iter().filter_map(|(l, p)| Some((l, p.as_ref()?, owner(l)))).filter(|l| l.2[1] != ANY - 1).collect();
    let mut out = Layers { list, wide, grounds: vec![] };
    for i in 0..out.list.len() {
        let owner = out.list[i].2;
        if out.large(i) && !out.grounds.contains(&owner) {
            out.grounds.push(owner);
        }
    }
    out.grounds.push([ANY; 2]);
    out
}

fn piece(layers: &Layers, nr: usize, mixer: &mut Mixer, group: usize) -> Piece {
    let (l, p, owner) = layers.list[nr];
    let count = l.frames.max(1) as i32;
    let (w, h) = (p.w / count, p.h);
    let (x0, y0) = (l.at[0].round() as i32, l.at[1].round() as i32);
    let cover = |i: usize, x: i32, y: i32| {
        let (l, p, _) = layers.list[i];
        p.at(x - l.at[0].round() as i32, y - l.at[1].round() as i32)[3]
    };
    // Under which grounds it can be seen at all: not under one that belongs to another state of the same thing.
    let met: Vec<bool> = layers.grounds.iter().map(|g| g[0] != owner[0] || g[1] == owner[1] || g[0] == ANY).collect();
    // A dot, unless something hides it for good.
    let there = |frame: i32, x: i32, y: i32| {
        let (rx, ry) = (x0 + x, y0 + y);
        let hidden =
            |g: usize| l.baseline.is_none() && (nr + 1..layers.list.len()).any(|i| layers.belongs(i, g) && cover(i, rx, ry) >= 128);
        let least = if l.baseline.is_some() { 128 } else { 8 };
        p.at(frame * w + x, y)[3] >= least
            && (0..layers.wide).contains(&rx)
            && (0..ROOM_HIGH as i32).contains(&ry)
            && !(0..met.len()).all(|g| !met[g] || hidden(g))
    };
    // All frames in the box of all of them.
    let (l0, t0, wide, high) = bounds(w, h, |x, y| (0..count).any(|f| there(f, x, y)));
    let one = |f: i32| {
        let pics: Vec<Pic> = (0..met.len()).map(|g| layers.draw(g, Some((nr, f)))).collect();
        mixer.picture(group, wide, high, |x, y| {
            let (x, y) = (x as i32 + l0, y as i32 + t0);
            let goal = || pics.iter().zip(&met).map(|(p, met)| met.then(|| solid(p.at(x0 + x, y0 + y))).flatten()).collect();
            there(f, x, y).then(|| (goal(), 1.0))
        })
    };
    Piece { nr, x: x0 + l0, y: y0 + t0, frames: (0..count).map(one).collect() }
}

/// The parts of kinds `Room` and `FinerRoom`, see `ami_contract::room`.
fn small_things(wide: i32, layers: &Layers, pieces: &[Piece], colours: &Colours) -> Res<[Vec<u8>; 2]> {
    let (mut table, mut dots) = (vec![], vec![]);
    let mut finer = palette::bytes(Machine::Aga, &colours.aga.colours);
    for p in pieces {
        let (l, _, [object, state]) = layers.list[p.nr];
        let layer = room::Layer {
            object,
            state,
            frames: u8::try_from(p.frames.len())?,
            ticks: if l.fps > 0.0 { (50.0 / l.fps).round().min(255.0) as u8 } else { 0 },
            x: p.x as i16,
            y: p.y as i16,
            baseline: l.baseline.map_or(0, |b| b.round() as i16),
            words: u8::try_from(p.frames[0].w.div_ceil(16))?,
            rows: p.frames[0].h as u8,
            at: dots.len() as u32,
        };
        table.extend(layer.write());
        for f in &p.frames {
            let [a, b] = colours.cut(f);
            dots.extend(a);
            finer.extend(b);
        }
    }
    let count = layers.grounds.len();
    let palettes_at = 16 + count * 4;
    let bytes = colours.a500.bytes();
    let layers_at = palettes_at + bytes.len();
    let mut out = vec![];
    out.extend((wide as u16).to_be_bytes());
    out.extend([count as u8, count as u8, u8::try_from(pieces.len())?, 0]);
    out.extend((palettes_at as u16).to_be_bytes());
    out.extend((layers_at as u16).to_be_bytes());
    out.extend([0, 0]);
    out.extend(((layers_at + table.len()) as u32).to_be_bytes());
    for (i, [object, state]) in layers.grounds.iter().enumerate() {
        out.extend([*object, *state, i as u8, 0]);
    }
    for more in [bytes, table, dots] {
        out.extend(more);
    }
    Ok([out, finer])
}
