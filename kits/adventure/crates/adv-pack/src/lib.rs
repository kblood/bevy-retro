//! Runs on the PC. Turns a story into numbers and words, which `adv-rules` runs on every old machine, and its walkthrough into orders
//! for the tests. Pictures, sounds and files are the machine's own: see `amiga/pack`, `c64/pack` and `dos/packstory`.

mod floor;
pub mod language;
pub mod orders;
pub mod story;

use adv_contract::{Facing, Name, Stmt, Story};
use adv_view::art::{Art, view};
use adv_parts::disk::Kind;
use std::{collections::BTreeSet, path::Path};
use story::every;

pub use amiga_bare_pack::Res;
/// A part before it goes to the disk.
pub type Made = amiga_bare_pack::Made<Kind>;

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

