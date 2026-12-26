//! Runs on the PC: the story for the DOS player. Writes STORY.BIN and WORDS.BIN (the packed story, as the Amiga has it), and
//! SAVE0.BIN: the game after `begin` with the seed the player uses, as the rules save it. The player's own run must write the
//! same bytes to SAVE.BIN.
//!
//!   usage: packstory <story folder> <assets folder> <out folder> [walkthrough]
//!
//! With the walkthrough (`story/first/walkthrough.txt`), it also writes ORDERS.TXT: the orders the Amiga's test reads, made by
//! `adv_pack::orders` from the same steps, which the DOS player plays through the rules (dos/player).

mod clicks;
mod langs;
#[allow(dead_code)]
#[path = "../../shared/langs.rs"]
mod langs_format;
mod live;
#[allow(dead_code)]
#[path = "../../shared/live_core.rs"]
mod live_core;
#[allow(dead_code)]
#[path = "../../shared/mixer.rs"]
mod mixer;
mod sounds;

use adv_parts::story::{Story, Words};
use adv_rules::{Game, SAVED};
use std::{error::Error, path::Path};

/// The chance seed of the first game. The player begins with this seed too (`SEED_LO` in dos/play/play.asm).
const SEED: u64 = 1;
/// The most bytes of LETTERS.BIN the player can load (its LETTERS_CAP in dos/player/src/lib.rs).
const LETTERS_CAP: usize = 0x8000;
/// The most bytes of LANGS.BIN the player can load (its LANGS_CAP in dos/player/src/lib.rs).
const LANGS_CAP: usize = 0x30000;

fn main() -> Result<(), Box<dyn Error>> {
    let args: Vec<String> = std::env::args().collect();
    // Checks the records the DOS player wrote (SCENE.BIN) against the reference composition, in the folder of the run.
    if args.len() == 3 && args[1] == "check" {
        println!("live check: {}", live::check(Path::new(&args[2]))?);
        return Ok(());
    }
    if args.len() != 4 && args.len() != 5 {
        return Err(
            "usage: packstory <story folder> <assets folder> <out folder> [walkthrough]\n       packstory check <run folder>".into()
        );
    }
    let (story_dir, assets, out) = (Path::new(&args[1]), Path::new(&args[2]), Path::new(&args[3]));
    let (story, packed) = adv_pack::packed(story_dir, assets)?;
    let mut game = Box::new(Game::empty());
    game.begin(Story(packed.story.as_slice()), Words(packed.words.as_slice()), SEED);
    let mut save = vec![0u8; SAVED];
    let n = game.save(&mut save);
    std::fs::create_dir_all(out)?;
    std::fs::write(out.join("STORY.BIN"), &packed.story)?;
    std::fs::write(out.join("WORDS.BIN"), &packed.words)?;
    // The languages of a story in more than one: the flags, and the words of each language after the first (LANGS.BIN). A story in
    // one language has none; a file left from an earlier pack of this folder is removed.
    let codes = story.languages();
    if codes.len() > 1 {
        let mut tables = vec![vec![]];
        tables.extend(packed.translated.iter().map(|(_, bytes)| bytes.clone()));
        let file = langs::write(&codes, &tables)?;
        if file.len() > LANGS_CAP {
            return Err(format!("the languages are {} bytes, the player has {LANGS_CAP} for them", file.len()).into());
        }
        std::fs::write(out.join("LANGS.BIN"), &file)?;
        println!("languages {}: LANGS.BIN {} bytes", codes.join(" "), file.len());
    } else {
        let _ = std::fs::remove_file(out.join("LANGS.BIN"));
    }
    // The live screen's data: the rooms, grounds and figures as the Amiga's pictures have them (see live.rs).
    let (parts, _) = amiga_pack::make(&story, assets)?;
    println!("{}", live::write(&parts, packed.names.rooms.len(), packed.names.actors.len(), out)?);
    // The panel's letters: the Amiga's own blob (amiga_pack's panel), which the player reads as LETTERS.BIN (dos/player/src/panel.rs).
    let letters = parts.iter().find(|p| matches!(p.kind, adv_parts::disk::Kind::Letters)).ok_or("the parts have no letters")?;
    if letters.bytes.len() > LETTERS_CAP {
        return Err(format!("the letters are {} bytes, the player has {LETTERS_CAP} for them", letters.bytes.len()).into());
    }
    std::fs::write(out.join("LETTERS.BIN"), &letters.bytes)?;
    std::fs::write(out.join("SOUND.BIN"), sounds::file(&parts))?;
    if let Some(walkthrough) = args.get(4) {
        let steps = std::fs::read_to_string(walkthrough)?;
        let orders = adv_pack::orders::orders(&story, &packed.names, &steps, "")?;
        std::fs::write(out.join("ORDERS.TXT"), &orders)?;
        // The same steps as the mouse gives them (room clicks, the verb first): the player's second run (dos.yml, play job).
        let clicks = clicks::clicks(&orders);
        std::fs::write(out.join("CLICKS.TXT"), &clicks)?;
        println!("orders {} bytes, clicks {} bytes", orders.len(), clicks.len());
    }
    // Diagnosis: the game's own bytes after `begin`. Only comparable with the player's when both are 32-bit (the i686 run):
    // a 64-bit build has 64-bit pointers and a different layout. Written before the save check, so it survives a failed save.
    // SAFETY: reads the Game's bytes only; the padding bytes are whatever `empty` left, and the comparison ignores them.
    let raw = unsafe { std::slice::from_raw_parts(&*game as *const Game as *const u8, std::mem::size_of::<Game>()) };
    std::fs::write(out.join("GAME.BIN"), raw)?;
    println!("game state {} bytes", raw.len());
    if n == 0 {
        return Err("the first save does not fit in the save buffer, or the state does not save (rules_save returned 0)".into());
    }
    std::fs::write(out.join("SAVE0.BIN"), &save[..n])?;
    println!("story {} bytes, words {} bytes, first save {} bytes", packed.story.len(), packed.words.len(), n);
    Ok(())
}
