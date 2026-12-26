//! Runs on the PC. Turns the story, its pictures and the program into one disk for both Amigas.

pub mod adf;
pub mod elf;
pub mod hdf;
pub mod language;
pub mod ofs;
mod finer;
mod floor;
pub mod orders;
mod palette;
mod panel;
pub mod pictures;
pub mod preview;
pub mod report;
pub mod split;
pub mod story;

use adv_contract::{Stmt, Story};
use adv_view::art::Art;
use ami_contract::{Machine, disk::Kind, sound::GOT};
use std::{collections::BTreeSet, error::Error, path::Path};

pub type Res<T> = Result<T, Box<dyn Error>>;

const BOTH: [Machine; 2] = [Machine::A500, Machine::Aga];

/// 0xRRGGBB.
fn read_big(c: u32) -> [u8; 3] {
    [(c >> 16) as u8, (c >> 8) as u8, c as u8]
}

/// A part before it goes to the disk.
#[derive(Clone, Debug)]
pub struct Made {
    pub kind: Kind,
    pub id: u8,
    pub sub: u8,
    /// For people.
    pub name: String,
    pub bytes: Vec<u8>,
    /// None: both machines have it.
    pub only: Option<Machine>,
}

/// The files of a folder as one story: the `.adv` files, and the translations in `lang/<code>.txt` (named `lang/<code>.txt` too).
pub fn read_story(folder: &Path) -> Res<Story> {
    let mut files = vec![];
    for f in std::fs::read_dir(folder)? {
        let path = f?.path();
        if path.extension().is_some_and(|e| e == "adv") {
            files.push((path.file_name().unwrap_or_default().to_string_lossy().into_owned(), std::fs::read_to_string(&path)?));
        }
    }
    let lang = folder.join("lang");
    if lang.is_dir() {
        for f in std::fs::read_dir(&lang)? {
            let path = f?.path();
            if path.extension().is_some_and(|e| e == "txt") {
                let name = format!("lang/{}", path.file_name().unwrap_or_default().to_string_lossy());
                files.push((name, std::fs::read_to_string(&path)?));
            }
        }
    }
    files.sort();
    adv_script::parse(&files).map_err(|faults| faults.iter().map(|f| f.to_string()).collect::<Vec<_>>().join("\n").into())
}

/// Only story and words, which is all that a test of the rules needs.
pub fn packed(story: &Path, assets: &Path) -> Res<(Story, story::Packed)> {
    let story = read_story(story)?;
    let told = story::told(&story, &mut Art::new(assets));
    let packed = story::pack(&story, &told)?;
    Ok((story, packed))
}

/// Who can be seen in which room: whoever the story puts there.
pub fn cast(story: &Story) -> BTreeSet<(String, String)> {
    let mut out = BTreeSet::new();
    story::every(story, &mut |s| {
        if let Stmt::Put { who, room, .. } = s {
            out.insert((who.clone(), room.clone()));
        }
    });
    out
}

/// The sounds and tunes that the story names, and the one for a thing that was got. As on the PC a file in assets/sounds or
/// assets/music goes first, and a name that nobody has made is silent.
fn heard(names: &story::Names, art: &Art, machine: Machine) -> Res<(Vec<Made>, Vec<Made>)> {
    let made = |kind: Kind, id: u8, name: &str| -> Res<Option<Made>> {
        let folder = if kind == Kind::Music { "music" } else { "sounds" };
        let bytes = match art.first_of(&format!("{folder}/{name}"), &["ogg", "wav"]) {
            Some((file, bytes)) => {
                let read = adv_view::heard::read(&bytes);
                let made = read.and_then(|h| match kind {
                    Kind::Music => ami_sound_make::round(&h, machine),
                    _ => ami_sound_make::recorded(&h, machine),
                });
                Some(made.map_err(|e| format!("{file}: {e}"))?)
            }
            None if kind == Kind::Music => ami_sound_make::music(name, machine),
            None => ami_sound_make::sound(name, machine),
        };
        if bytes.is_none() {
            eprintln!("warning: nobody has made {kind:?} `{name}`");
        }
        Ok(bytes.map(|bytes| Made { kind, id, sub: 0, name: name.into(), bytes, only: Some(machine) }))
    };
    let sounds = (0..).zip(names.sounds.iter().map(String::as_str)).chain([(GOT, "pickup")]);
    let sounds = sounds.filter_map(|(id, n)| made(Kind::Sound, id, n).transpose()).collect::<Res<_>>()?;
    let music = (0..).zip(&names.music).filter_map(|(id, n)| made(Kind::Music, id, n).transpose()).collect::<Res<_>>()?;
    Ok((sounds, music))
}

/// What one machine has of it, in the same order.
pub fn of(parts: &[Made], machine: Machine) -> Vec<Made> {
    parts.iter().filter(|p| p.only.is_none_or(|m| m == machine)).cloned().collect()
}

/// Everything that goes to the disk but the programs, for both machines, and what became of the colours.
pub fn make(story: &Story, assets: &Path) -> Res<(Vec<Made>, Vec<pictures::Shown>)> {
    let mut art = Art::new(assets);
    let words = story::pack(story, &story::told(story, &mut art))?;
    ami_rules::fits(ami_contract::story::Story(&words.story))?;
    let names = &words.names;
    let cast = cast(story);
    let mut parts = words.parts().to_vec();
    // Each other language has its words on the disk too: the program picks the one that was chosen.
    parts.extend(words.translations());
    parts.extend([panel::letters(&words.codes.0)?]);
    for machine in BOTH {
        parts.push(panel::panel(story, &mut art, machine)?);
    }
    let (own, made, hero) = pictures::hero(story, names, &mut art)?;
    parts.extend(made);
    // What stays in memory from the beginning lies together, and each room with its people.
    let heard = [heard(names, &art, Machine::A500)?, heard(names, &art, Machine::Aga)?];
    parts.extend(heard.iter().flat_map(|h| h.0.clone()));
    let mut shown = vec![hero];
    for (nr, id) in names.rooms.iter().enumerate() {
        let actors: Vec<&String> = cast.iter().filter(|c| c.1 == *id && c.0 != story.hero).map(|c| &c.0).collect();
        let (made, colours) = pictures::room(story, names, &mut art, nr as u8, &actors, &own)?;
        parts.extend(made);
        shown.push(colours);
    }
    parts.extend(heard.into_iter().flat_map(|h| h.1));
    for w in &art.warnings {
        eprintln!("warning: {w}");
    }
    Ok((parts, shown))
}
