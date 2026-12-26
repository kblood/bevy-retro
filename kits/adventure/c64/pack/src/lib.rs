//! Runs on the PC: turns a story, its pictures and the finished player into a cartridge for the Commodore 64, see docs/C64.md.
//! No compiler for the C64 is needed: `player.bin` is in the repository, and [`cartridge`] puts it together with everything else.

pub mod cart;
pub mod choose;
pub mod figure;
pub mod fine;
pub mod hand;
mod language;
pub mod look;
pub mod paint;
pub mod people;
pub mod preview;
pub mod rooms;
pub mod scroll;
pub mod sheet;
pub mod show;
mod sounds;
pub mod walk;
mod words;

use adv_contract::Story;
use adv_view::art::Art;
use cart::{Banks, Place};
use std::path::Path;

pub type Res<T> = Result<T, Box<dyn std::error::Error>>;

/// The player as CI has built it, too: see `make.py`.
pub const PLAYER: &[u8] = include_bytes!("../../player.bin");

/// What became of it, for whoever asked.
#[derive(Debug, Default, serde::Serialize)]
pub struct Told {
    /// Bytes by what they are for.
    pub sizes: Vec<(String, usize)>,
    pub warnings: Vec<String>,
    /// Why there can be no cartridge.
    pub faults: Vec<String>,
    /// What there is a most of, as far as the packer came.
    pub limits: Vec<Limit>,
    /// In the order of the player's table; the last sound is that for things that are taken. A silent one has no length.
    #[serde(skip)]
    pub sounds: Vec<Sound>,
}
/// So much of something is used, and so much there can be.
#[derive(Debug, serde::Serialize)]
pub struct Limit {
    pub what: &'static str,
    pub used: usize,
    pub most: usize,
    pub unit: &'static str,
}
impl Told {
    /// Notes how much is used, and says whether it fits.
    pub(crate) fn limit(&mut self, what: &'static str, used: usize, most: usize, unit: &'static str) -> bool {
        self.limits.push(Limit { what, used, most, unit });
        used <= most
    }
}
#[derive(Debug)]
pub struct Sound {
    pub kind: c64_sound::Kind,
    pub name: String,
    pub seconds: f32,
    pub way: Option<c64_sound::Way>,
}

/// The words of a table, the way round that a 6502 likes.
#[derive(Clone, Default, Debug)]
pub(crate) struct Bytes(pub Vec<u8>);
impl Bytes {
    pub fn b(&mut self, n: u8) -> &mut Self {
        self.0.push(n);
        self
    }
    pub fn w(&mut self, n: u16) -> &mut Self {
        self.0.extend(n.to_le_bytes());
        self
    }
    pub fn at(&mut self, p: Place) -> &mut Self {
        self.b(p.bank).w(p.at)
    }
    pub fn all(&mut self, more: &[u8]) -> &mut Self {
        self.0.extend(more);
        self
    }
}

/// The story of a folder as the PC reads it: its `.adv` files, and the translations in `lang/` (docs/SCRIPT.md, Languages).
pub fn read_story(folder: &Path) -> Res<adv_contract::Story> {
    let mut files = vec![];
    let read = |dir: &Path, ext: &str, prefix: &str, files: &mut Vec<(String, String)>| -> Res<()> {
        for f in std::fs::read_dir(dir)? {
            let path = f?.path();
            if path.extension().is_some_and(|e| e == ext) {
                let name = path.file_name().unwrap_or_default().to_string_lossy().into_owned();
                files.push((format!("{prefix}{name}"), std::fs::read_to_string(&path)?));
            }
        }
        Ok(())
    };
    read(folder, "adv", "", &mut files)?;
    if folder.join("lang").is_dir() {
        read(&folder.join("lang"), "txt", "lang/", &mut files)?;
    }
    files.sort();
    adv_script::parse(&files).map_err(|faults| faults.iter().map(|f| f.to_string()).collect::<Vec<_>>().join("\n").into())
}

/// The whole cartridge as a `.crt` file.
pub fn cartridge(story: &Story, assets: &Path) -> Res<(Vec<u8>, Told)> {
    let mut told = Told::default();
    Ok((cartridge_told(story, assets, &mut told)?, told))
}
/// The same, and `told` has what is known when there can be none, too.
pub fn cartridge_told(story: &Story, assets: &Path, told: &mut Told) -> Res<Vec<u8>> {
    let mut art = Art::new(assets);
    let made = put_together(story, assets, &mut art, told);
    told.warnings.append(&mut art.warnings);
    if let Err(e) = &made
        && told.faults.is_empty()
    {
        told.faults.push(e.to_string());
    }
    made
}
fn put_together(story: &Story, assets: &Path, art: &mut Art, told: &mut Told) -> Res<Vec<u8>> {
    // The checks for the Amiga would refuse it in words of the Amiga.
    let space = story.rooms.iter().filter(|r| r.1.kind == adv_contract::RoomKind::Space);
    told.faults.extend(space.map(|r| format!("room {}: it is a room in space (3D), and a C64 shows only flat rooms", r.0)));
    if !told.faults.is_empty() {
        return Err(told.faults.join("\n").into());
    }
    let packed = ami_pack::story::pack(story, &ami_pack::story::told(story, art))?;
    ami_rules::fits(ami_contract::story::Story(&packed.story))?;
    if !told.limit("rules of the story", packed.story.len(), cart::HALF, "bytes") {
        return Err(
            format!("the story is too long for a C64: its rules take {} bytes, {} are the most", packed.story.len(), cart::HALF).into()
        );
    }
    told.sizes.push(("rules of the story".into(), packed.story.len()));
    let mut banks = Banks::new(PLAYER, &packed.story)?;
    if !told.limit("people", story.actors.len(), 8, "") {
        return Err(format!("the game has {} people, a C64 can have 8 at most", story.actors.len()).into());
    }
    // The letters of the translations come after those of the files, so that the letters of the files keep their numbers.
    let mut codes = packed.codes.0.clone();
    let plans = language::plan(story, &packed, &mut codes)?;
    if !told.limit("languages", plans.len() + 1, 4, "") {
        return Err(format!("the game has {} languages, a C64 can have 4 at most", plans.len() + 1).into());
    }

    // The home bank: the tables that the player looks at all the time, and at its end where those are.
    let words = words::make(story, &packed, &codes, &mut banks, told)?;
    let people = people::make(story, &packed.names, art, &mut banks, told, assets)?;
    let painted = rooms::paint(story, &packed.names, art, assets, None, told);
    if !told.faults.is_empty() {
        return Err(told.faults.join("\n").into());
    }
    let rooms = rooms::make(&packed.names, &painted, &mut banks, told)?;
    let sounds = sounds::make(&packed.names, assets, &mut banks, told)?;
    let mut home = vec![];
    let mut heads = Bytes::default();
    for table in [&words.index, &words.letters, &people, &rooms, &sounds] {
        heads.w(cart::WINDOW + home.len() as u16);
        home.extend(table);
    }
    // The language of the files first, then the others: where each one's index lies, and its code.
    let mut langs = vec![(story.source_language().to_owned(), cart::WINDOW)];
    for (code, index) in language::place(&plans, &words.places, &mut banks, told)? {
        if code.len() != 2 {
            return Err(format!("the language `{code}` needs a code of two letters on a C64").into());
        }
        langs.push((code, cart::WINDOW + home.len() as u16));
        home.extend(index);
    }
    if !told.limit("tables of texts, people and rooms", home.len(), cart::HALF - cart::HEADS, "bytes") {
        return Err(format!(
            "too many texts, people and rooms for a C64: their tables take {} bytes, {} are the most",
            home.len(),
            cart::HALF - cart::HEADS
        )
        .into());
    }
    told.sizes.push(("tables".into(), home.len()));
    home.resize(cart::HALF - cart::HEADS, 0xff);
    heads.all(&words.stamp).all(&words.title);
    if heads.0.len() > 64 {
        return Err("the title of the story is too long for a C64".into());
    }
    heads.0.resize(64, 0);
    heads.b(langs.len() as u8).0.resize(66, 0);
    for (_, at) in &langs {
        heads.w(*at);
    }
    heads.0.resize(74, 0);
    for (code, _) in &langs {
        heads.all(code.as_bytes());
    }
    heads.0.resize(cart::HEADS, 0);
    home.extend(&heads.0);
    banks.tables(&home);
    told.sizes.push(("banks used".into(), banks.used()));
    told.limit("the whole cartridge", banks.used(), cart::SAVES, "banks of 16 KB");
    Ok(banks.crt(&story.title))
}
