//! Pictures from the assets folder, read when first needed. What is missing or broken gets a coloured stand-in and one warning.

use crate::{
    letters::{self, Face},
    pixels::{Ink, Pic, Rect, colour_of, ink, mix},
};
use adv_contract::{ActorNow, Facing, Layer, Layers, Name, Sheet, SheetClip, Story};
use serde_json::{Value, json};
use std::{
    collections::{BTreeMap, BTreeSet},
    io::Read,
    path::{Path, PathBuf},
    sync::Arc,
};

/// An actor for flat rooms.
#[derive(Debug, Default)]
pub struct Figure {
    /// Its folder: `barnaby`, or `nell/painted` when there are looks to choose from.
    pub name: Name,
    pub pic: Pic,
    pub sheet: Sheet,
    /// Size of the standing figure in dots, from the feet up; for clicks and for words above the head.
    pub wide: f32,
    pub tall: f32,
}

/// The layers of a flat room. `None` in place of a picture: that file is missing.
#[derive(Debug, Default)]
pub struct Backdrop {
    pub layers: Vec<(Layer, Option<Pic>)>,
    /// False: there is no `room.json` at all, so the room is drawn from what the story says about it.
    pub found: bool,
}

pub struct Art {
    pub folder: PathBuf,
    /// The look the player wants, for everybody who has it. Set by [`Art::wear`].
    pub look: Option<Name>,
    /// The looks there are, by folder of the actor, the usual one first.
    looks: BTreeMap<Name, Vec<Name>>,
    figures: BTreeMap<Name, Arc<Figure>>,
    backdrops: BTreeMap<Name, Arc<Backdrop>>,
    icons: BTreeMap<Name, Arc<Pic>>,
    told: BTreeSet<String>,
    /// Files that are there instead of those in the folder, by their names in it with `/`: what an editor has not saved yet. An
    /// empty one stands for none at all.
    over: BTreeMap<String, Arc<[u8]>>,
    /// Pictures of rooms already read. Only kept for whoever lays files over, as rooms are then read again and again.
    read: BTreeMap<String, Pic>,
    /// New since the owner last took them out.
    pub warnings: Vec<String>,
}

/// The look of somebody for whom the player has chosen none.
const USUAL: &str = "painted";
const ICON_FOLDERS: [&str; 3] = ["icons", "items", "inventory"];

impl Art {
    pub fn new(folder: impl Into<PathBuf>) -> Art {
        let folder = folder.into();
        Art {
            looks: find_looks(&folder.join("actors"), &BTreeMap::new()),
            look: None,
            folder,
            figures: BTreeMap::new(),
            backdrops: BTreeMap::new(),
            icons: BTreeMap::new(),
            told: BTreeSet::new(),
            over: BTreeMap::new(),
            read: BTreeMap::new(),
            warnings: Vec::new(),
        }
    }

    /// Takes these files instead of those in the folder. What was made from others before is made anew.
    pub fn lay_over(&mut self, files: BTreeMap<String, Arc<[u8]>>) {
        let before = std::mem::replace(&mut self.over, files);
        let differs = |name: &&String| before.get(*name) != self.over.get(*name);
        let changed: Vec<String> = before.keys().chain(self.over.keys()).filter(differs).cloned().collect();
        if changed.is_empty() {
            return;
        }
        changed.iter().for_each(|name| drop(self.read.remove(name)));
        if changed.iter().any(|name| name.starts_with("actors/")) {
            self.looks = find_looks(&self.folder.join("actors"), &self.over);
            self.figures.clear();
        }
        self.backdrops.clear();
        self.icons.clear();
        self.told.clear();
    }

    /// The same for every file in a folder and the folders in it.
    pub fn lay_folder_over(&mut self, folder: &Path) {
        fn all(folder: &Path, name: &str, out: &mut BTreeMap<String, Arc<[u8]>>) {
            for entry in std::fs::read_dir(folder).into_iter().flatten().flatten() {
                let name = format!("{name}{}", entry.file_name().to_string_lossy());
                if entry.path().is_dir() {
                    all(&entry.path(), &format!("{name}/"), out);
                } else if let Ok(bytes) = std::fs::read(entry.path()) {
                    out.insert(name, bytes.into());
                }
            }
        }
        let mut files = BTreeMap::new();
        all(folder, "", &mut files);
        self.lay_over(files);
    }

    fn has(&self, name: &str) -> bool {
        self.over.get(name).map_or_else(|| self.folder.join(name).is_file(), |b| !b.is_empty())
    }

    /// The file with the first of these endings that is there: `sounds/bell`, `["ogg", "wav"]`.
    pub fn first_of(&self, name: &str, endings: &[&str]) -> Option<(String, Arc<[u8]>)> {
        let file = endings.iter().map(|e| format!("{name}.{e}")).find(|f| self.has(f))?;
        self.bytes(&file).ok().map(|b| (file, b))
    }

    /// The text of a file of the folder, in memory first; `None` when it is not there or is not text.
    pub fn text(&self, name: &str) -> Option<String> {
        String::from_utf8(self.bytes(name).ok()?.to_vec()).ok()
    }

    fn bytes(&self, name: &str) -> Result<Arc<[u8]>, String> {
        let path = self.folder.join(name);
        match self.over.get(name) {
            Some(bytes) if bytes.is_empty() => Err(format!("{}: it was taken away", path.display())),
            Some(bytes) => Ok(bytes.clone()),
            None => std::fs::read(&path).map(Into::into).map_err(|e| format!("{}: {e}", path.display())),
        }
    }

    fn pic(&mut self, name: &str) -> Result<Pic, String> {
        if let Some(pic) = self.read.get(name) {
            return Ok(pic.clone());
        }
        let pic = Pic::decode(&self.bytes(name)?).map_err(|e| format!("{}: {e}", self.folder.join(name).display()))?;
        if !self.over.is_empty() {
            self.read.insert(name.into(), pic.clone());
        }
        Ok(pic)
    }

    fn layers(&self, name: &str) -> Result<Layers, String> {
        read_layers(&self.bytes(name)?).map_err(|e| format!("{}: {e}", self.folder.join(name).display()))
    }

    pub fn warn(&mut self, text: String) {
        if self.told.insert(text.clone()) {
            self.warnings.push(text);
        }
    }

    /// The looks one can choose from; none for an actor with a single sheet.
    pub fn looks(&self, story: &Story, actor: &str) -> &[Name] {
        self.looks.get(folder_of(story, actor)).map_or(&[], Vec::as_slice)
    }

    /// The look that is shown: the wanted one if this actor has it.
    pub fn look_of(&self, story: &Story, actor: &str) -> Option<&Name> {
        let list = self.looks(story, actor);
        list.iter().find(|l| self.look.as_ref() == Some(l)).or(list.first())
    }

    pub fn wear(&mut self, look: Option<Name>) {
        self.look = look;
        self.figures.clear();
    }

    pub fn figure(&mut self, story: &Story, actor: &str) -> Arc<Figure> {
        let mut name = folder_of(story, actor).to_owned();
        if let Some(look) = self.look_of(story, actor) {
            name = format!("{name}/{look}");
        }
        // By what is shown and not by who it is: in an editor somebody may get another folder or another colour.
        let colour = story.actors.get(actor).map_or(0, |a| a.color);
        let stand_in = format!("{name}#{colour:06x}");
        if let Some(f) = self.figures.get(&name).or_else(|| self.figures.get(&stand_in)) {
            return f.clone();
        }
        let mut key = name.clone();
        let mut made = self.read_figure(&format!("actors/{name}")).unwrap_or_else(|e| {
            self.warn(format!("actor {name}: {e}; a stand-in is shown"));
            key = stand_in;
            stand_in_figure(colour)
        });
        for clip in made.sheet.clips.values() {
            let last = clip.frames.iter().max().copied().unwrap_or(0);
            let part = frame(&made.sheet, last);
            if part.y + part.h > made.pic.h || part.x + part.w > made.pic.w {
                self.warn(format!("actor {name}: sheet.json has frame {last}, but sheet.png is only {} x {}", made.pic.w, made.pic.h));
            }
        }
        made.name = name;
        let made = Arc::new(made);
        self.figures.insert(key, made.clone());
        made
    }

    fn read_figure(&self, folder: &str) -> Result<Figure, String> {
        let path = |file: &str| self.folder.join(folder).join(file).display().to_string();
        let sheet = read_sheet(&self.bytes(&format!("{folder}/sheet.json"))?).map_err(|e| format!("{}: {e}", path("sheet.json")))?;
        let pic = Pic::decode(&self.bytes(&format!("{folder}/sheet.png"))?).map_err(|e| format!("{}: {e}", path("sheet.png")))?;
        Ok(measured(pic, sheet))
    }

    /// Seconds that the clips of an actor last in rooms in space. Read from the file itself, long before Bevy has the model: the
    /// story must not run differently on a slow machine.
    pub fn model_clips(&mut self, story: &Story, actor: &str) -> BTreeMap<Name, f32> {
        let file = model_file(story, actor);
        let path = self.folder.join(&file);
        if !path.is_file() {
            return BTreeMap::new();
        }
        model_lengths(&path).unwrap_or_else(|| {
            self.warn(format!("{file}: the lengths of its clips can not be read"));
            BTreeMap::new()
        })
    }

    /// The clip for this moment, or `stand` of the same look when there is none of that name.
    pub fn clip<'a>(&mut self, figure: &'a Figure, clip: &str, facing: Facing) -> Option<&'a SheetClip> {
        let view = view(facing);
        let clips = &figure.sheet.clips;
        let wanted = format!("{clip}_{view}");
        if let Some(found) = clips.get(&wanted).filter(|c| !c.frames.is_empty()) {
            return Some(found);
        }
        if !clip.is_empty() {
            self.warn(format!("actor {}: no clip {wanted}, stand is shown", figure.name));
        }
        [format!("stand_{view}"), "stand_front".into(), "stand_side".into()]
            .iter()
            .find_map(|name| clips.get(name))
            .or(clips.values().next())
            .filter(|c| !c.frames.is_empty())
    }

    pub fn backdrop(&mut self, look: &str) -> Arc<Backdrop> {
        if let Some(b) = self.backdrops.get(look) {
            return b.clone();
        }
        let made = match self.layers(&format!("rooms/{look}/room.json")) {
            Ok(layers) => {
                let mut all = self.pictures(look, "rooms", layers);
                // Things made apart from the room's own pictures: each lies on the layers that are as far away as it is.
                let file = format!("things/{look}/things.json");
                if self.has(&file) {
                    match self.layers(&file) {
                        Ok(more) => {
                            for thing in self.pictures(look, "things", more) {
                                let nearer = |(l, _): &(Layer, Option<Pic>)| l.drift > thing.0.drift || l.baseline.is_some();
                                let at = all.iter().position(nearer).unwrap_or(all.len());
                                all.insert(at, thing);
                            }
                        }
                        Err(e) => self.warn(format!("room {look}: {e}")),
                    }
                }
                Backdrop { layers: all, found: true }
            }
            Err(e) => {
                self.warn(format!("room {look}: {e}; it is drawn from what the story says"));
                Backdrop::default()
            }
        };
        let made = Arc::new(made);
        self.backdrops.insert(look.into(), made.clone());
        made
    }

    fn pictures(&mut self, look: &str, folder: &str, layers: Layers) -> Vec<(Layer, Option<Pic>)> {
        let layers = layers.layers.into_iter().map(|layer| {
            let pic = self.pic(&format!("{folder}/{look}/{}", layer.file)).map_err(|e| self.warn(format!("room {look}: {e}"))).ok();
            (layer, pic)
        });
        layers.collect()
    }

    pub fn icon(&mut self, story: &Story, item: &str) -> Arc<Pic> {
        let name = story.items.get(item).map(|i| i.icon.as_str()).filter(|i| !i.is_empty()).unwrap_or(item);
        let label = story.items.get(item).map_or(item, |i| &i.label);
        let stand_in = format!("{name}#{label}");
        if let Some(i) = self.icons.get(name).or_else(|| self.icons.get(&stand_in)) {
            return i.clone();
        }
        let mut key = name.to_owned();
        let file = format!("{name}.png");
        let found = ICON_FOLDERS.iter().map(|f| format!("{f}/{file}")).find(|f| self.has(f));
        let made = match found.map(|f| self.pic(&f)) {
            Some(Ok(pic)) => pic,
            other => {
                let why = other.and_then(Result::err).unwrap_or_else(|| format!("assets/icons/{file} is missing"));
                self.warn(format!("item {item}: {why}; a stand-in is shown"));
                key = stand_in;
                stand_in_icon(label)
            }
        };
        let made = Arc::new(made);
        self.icons.insert(key, made.clone());
        made
    }
}

/// Folder of an actor under assets/actors.
fn folder_of<'a>(story: &'a Story, actor: &'a str) -> &'a str {
    story.actors.get(actor).map(|a| a.look.as_str()).filter(|l| !l.is_empty()).unwrap_or(actor)
}

/// The model of an actor, in the assets folder.
pub fn model_file(story: &Story, actor: &str) -> String {
    format!("actors/{}/model.glb", folder_of(story, actor))
}

/// A `.glb` begins with a part in JSON; a clip is as long as the last time in it.
fn model_lengths(path: &Path) -> Option<BTreeMap<Name, f32>> {
    let mut file = std::fs::File::open(path).ok()?;
    let mut head = [0; 20];
    file.read_exact(&mut head).ok()?;
    if !head.starts_with(b"glTF") {
        return None;
    }
    let mut text = Vec::new();
    file.take(u32::from_le_bytes([head[12], head[13], head[14], head[15]]).into()).read_to_end(&mut text).ok()?;
    let all: Value = serde_json::from_slice(&text).ok()?;
    let length = |clip: &Value| {
        let end = |s: &Value| all["accessors"][s["input"].as_u64()? as usize]["max"][0].as_f64();
        Some((clip["name"].as_str()?.to_owned(), clip["samplers"].as_array()?.iter().filter_map(end).fold(0.0, f64::max) as f32))
    };
    Some(all["animations"].as_array().into_iter().flatten().filter_map(length).collect())
}

/// Seconds that the clips of a sheet last, by name without the view.
pub fn sheet_clips(sheet: &Sheet) -> BTreeMap<Name, f32> {
    let mut out = BTreeMap::new();
    for (name, clip) in sheet.clips.iter().filter(|c| c.1.fps > 0.0) {
        let name = name.rsplit_once('_').map_or(name.as_str(), |n| n.0);
        let long: &mut f32 = out.entry(name.to_owned()).or_default();
        *long = long.max(clip.frames.len() as f32 / clip.fps);
    }
    out
}

/// Pictures of a person for the Commodore 64 alone, beside those for all others: no look.
const C64: &str = "c64";

/// Every folder in the folder of an actor that has a sheet is a look, but for that of the C64. `over`: files that are not in the folder yet.
fn find_looks(actors: &Path, over: &BTreeMap<String, Arc<[u8]>>) -> BTreeMap<Name, Vec<Name>> {
    let inside = |folder: &Path| -> Vec<(Name, PathBuf)> {
        let list = std::fs::read_dir(folder).into_iter().flatten().flatten();
        list.map(|e| (e.file_name().to_string_lossy().into_owned(), e.path())).collect()
    };
    let whole = |p: &Path| p.join("sheet.json").is_file() && p.join("sheet.png").is_file();
    let mut out: BTreeMap<Name, Vec<Name>> = BTreeMap::new();
    for (actor, folder) in inside(actors) {
        for (look, _) in inside(&folder).into_iter().filter(|l| l.0 != C64 && whole(&l.1)) {
            out.entry(actor.clone()).or_default().push(look);
        }
    }
    for (name, bytes) in over {
        if let ["actors", actor, look, "sheet.json"] = name.split('/').collect::<Vec<_>>()[..]
            && look != C64
        {
            let list = out.entry(actor.into()).or_default();
            list.retain(|l| l != look);
            if !bytes.is_empty() {
                list.push(look.into());
            }
        }
    }
    out.retain(|_, list| !list.is_empty());
    out.values_mut().for_each(|list| list.sort_by_key(|l| (l != USUAL, l.clone())));
    out
}

/// How far into its clip an actor is, in seconds of the sheet. A walk goes by the way, not by the clock, so that feet do not slide.
pub fn since(sheet: &Sheet, actor: &ActorNow) -> f32 {
    if actor.clip == "walk" && sheet.pace > 0.0 { actor.stride / sheet.pace } else { actor.clip_time }
}

pub fn view(facing: Facing) -> &'static str {
    match facing {
        Facing::Front => "front",
        Facing::Back => "back",
        Facing::Left | Facing::Right => "side",
    }
}

/// Where a frame lies in the picture.
pub fn frame(sheet: &Sheet, nr: u32) -> Rect {
    let columns = sheet.columns.max(1);
    Rect::new((nr % columns * sheet.w) as i32, (nr / columns * sheet.h) as i32, sheet.w as i32, sheet.h as i32)
}

/// The frame of a clip so many seconds after it began.
pub fn frame_at(clip: &SheetClip, seconds: f32) -> u32 {
    let step = (seconds.max(0.0) * clip.fps.max(0.0) + 0.001) as usize;
    let count = clip.frames.len().max(1);
    let step = if clip.again { step % count } else { step.min(count - 1) };
    clip.frames.get(step).copied().unwrap_or(0)
}

fn json_of(bytes: &[u8]) -> Result<Value, String> {
    serde_json::from_slice(bytes.strip_prefix(b"\xef\xbb\xbf").unwrap_or(bytes)).map_err(|e| e.to_string())
}

/// Adds what is left out, so that small files stay small.
fn fill(value: &mut Value, usual: Value) {
    if let (Some(object), Value::Object(usual)) = (value.as_object_mut(), usual) {
        for (key, v) in usual {
            object.entry(key).or_insert(v);
        }
    }
}

fn read_layers(bytes: &[u8]) -> Result<Layers, String> {
    let mut value = json_of(bytes)?;
    for layer in value.get_mut("layers").and_then(Value::as_array_mut).into_iter().flatten() {
        fill(layer, json!({ "at": [0.0, 0.0], "drift": 1.0, "frames": 1, "fps": 0.0 }));
    }
    serde_json::from_value(value).map_err(|e| e.to_string())
}

/// What a `sheet.json` says.
pub fn read_sheet(bytes: &[u8]) -> Result<Sheet, String> {
    let mut value = json_of(bytes)?;
    for clip in value.get_mut("clips").and_then(Value::as_object_mut).into_iter().flat_map(|c| c.values_mut()) {
        fill(clip, json!({ "fps": 8.0, "loop": false }));
    }
    let sheet: Sheet = serde_json::from_value(value).map_err(|e| e.to_string())?;
    if sheet.w == 0 || sheet.h == 0 { Err("frames without a size".into()) } else { Ok(sheet) }
}

/// Works out how large the standing figure is.
fn measured(pic: Pic, sheet: Sheet) -> Figure {
    let nr = ["stand_front", "stand_side"].iter().find_map(|c| sheet.clips.get(*c)?.frames.first().copied()).unwrap_or(0);
    let part = frame(&sheet, nr);
    let (wide, tall) = pic.seen(part).map_or((sheet.w as f32 * 0.5, sheet.foot[1]), |r| {
        // Twice the farther side: the box for clicks lies evenly round the feet.
        let foot = part.x as f32 + sheet.foot[0];
        let side = (foot - r.x as f32).max((r.x + r.w) as f32 - foot);
        (side * 2.0, part.y as f32 + sheet.foot[1] - r.y as f32)
    });
    Figure { name: Name::new(), pic, sheet, wide: wide.clamp(6.0, 200.0), tall: tall.clamp(6.0, 200.0) }
}

/// A person like a chess piece: legs that change when walking, a face that shows where they look.
fn stand_in_figure(colour: u32) -> Figure {
    let colour = if colour == 0 { 0xd050d0 } else { colour };
    let (w, h) = (24, 54);
    let coat = ink(mix(colour, 0x101020, 0.25));
    let dark = ink(mix(colour, 0x101020, 0.8));
    let face = ink(0xe8c0a0);
    let mut pic = Pic::new(w * 4, h * 3);
    for (row, view) in ["side", "front", "back"].iter().enumerate() {
        for step in 0..4 {
            let (x, y) = (step * w, row as i32 * h);
            let swing = [0, 3, 0, -3][step as usize];
            for leg in [-1, 1] {
                pic.rect(Rect::new(x + 10 + leg * 3 + swing * leg - 1, y + 38, 5, 14), dark);
            }
            pic.rect(Rect::new(x + 5, y + 15, 14, 25), dark);
            pic.rect(Rect::new(x + 6, y + 16, 12, 23), coat);
            pic.rect(Rect::new(x + 6, y + 1, 12, 14), dark);
            pic.rect(Rect::new(x + 7, y + 2, 10, 12), if *view == "back" { coat } else { face });
            match *view {
                "side" => pic.rect(Rect::new(x + 14, y + 6, 2, 2), dark),
                "front" => {
                    pic.rect(Rect::new(x + 9, y + 6, 2, 2), dark);
                    pic.rect(Rect::new(x + 13, y + 6, 2, 2), dark);
                }
                _ => {}
            }
        }
    }
    let mut clips = BTreeMap::new();
    for (row, view) in ["side", "front", "back"].iter().enumerate() {
        let from = row as u32 * 4;
        clips.insert(format!("stand_{view}"), SheetClip { frames: vec![from], fps: 1.0, again: true });
        clips.insert(format!("walk_{view}"), SheetClip { frames: (from..from + 4).collect(), fps: 8.0, again: true });
        for other in ["talk", "take", "low", "use", "shrug"] {
            clips.insert(format!("{other}_{view}"), SheetClip { frames: vec![from], fps: 1.0, again: true });
        }
    }
    measured(pic, Sheet { w: w as u32, h: h as u32, columns: 4, foot: [12.0, 52.0], pace: 0.0, clips })
}

fn stand_in_icon(name: &str) -> Pic {
    let mut pic = Pic::new(20, 20);
    let colour = colour_of(name);
    pic.rect(Rect::new(1, 1, 18, 18), ink(mix(colour, 0x101020, 0.7)));
    pic.rect(Rect::new(2, 2, 16, 16), ink(colour));
    let first: String = name.chars().take(2).collect();
    let x = 10 - letters::width(Face::Small, &first) / 2;
    letters::write(&mut pic, Face::Small, x, 7, &first, ink(0x14121e));
    pic
}

/// A missing layer: a chessboard in a loud colour.
pub fn chessboard(pic: &mut Pic, r: Rect, name: &str) {
    let colour = colour_of(name);
    let inks: [Ink; 2] = [ink(colour), ink(mix(colour, 0x101020, 0.6))];
    for j in 0..(r.h + 3) / 4 {
        for i in 0..(r.w + 3) / 4 {
            let cell = Rect::new(r.x + i * 4, r.y + j * 4, 4.min(r.w - i * 4), 4.min(r.h - j * 4));
            pic.rect(cell, inks[((i + j) & 1) as usize]);
        }
    }
}
