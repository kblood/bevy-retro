//! What can be said without a packer. The packers themselves are run by the automatic tests of the kit, by the command.

use adv_build::{AMIGA_NOT_READY, C64_NOT_READY, DOS_NOT_READY, Game, Machine, Tools, Weight, files};
use std::path::{Path, PathBuf};

fn own() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../test")
}

fn folder(name: &str) -> PathBuf {
    let folder = std::env::temp_dir().join(format!("adv-build-{name}-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&folder);
    folder
}

#[test]
fn a_story_is_read_with_its_translations_and_nothing_else() {
    let two = Game::read(&own().join("story/two"), &own().join("assets")).unwrap();
    assert_eq!(two.name, "two");
    assert_eq!(two.files.iter().map(|f| f.0.as_str()).collect::<Vec<_>>(), ["story.adv", "lang/en.txt"]);
    assert!(Game::read(&own().join("assets"), &own().join("assets")).unwrap_err().contains("no .adv file"));
}

#[test]
fn without_its_packer_nothing_is_written() {
    let (game, out) = (Game::read(&own().join("story/first"), &own().join("assets")).unwrap(), folder("none"));
    for (machine, why) in [(Machine::Amiga, AMIGA_NOT_READY), (Machine::AmigaHdf, AMIGA_NOT_READY), (Machine::Dos, DOS_NOT_READY), (Machine::C64, C64_NOT_READY)] {
        let done = game.build(machine, &Tools::default(), &out);
        assert!(done.made.is_none() && !out.exists());
        assert_eq!((done.said.len(), done.said[0].weight, done.said[0].text.as_str()), (1, Weight::Fault, why));
    }
}

#[test]
fn files_over_the_others_are_taken_instead() {
    let mut game = Game::read(&own().join("story/first"), &own().join("assets")).unwrap();
    game.over = vec![("icons/crank.png".into(), b"new".to_vec()), ("icons/match.png".into(), vec![]), ("sounds/own.wav".into(), b"more".to_vec())];
    let mut lay = PathBuf::new();
    game.staged("test", &|name| !name.starts_with("rooms/"), |work| {
        lay = work.to_path_buf();
        assert_eq!(std::fs::read(work.join("assets/icons/crank.png")).unwrap(), b"new");
        assert_eq!(std::fs::read(work.join("assets/sounds/own.wav")).unwrap(), b"more");
        assert!(!work.join("assets/icons/match.png").exists() && !work.join("assets/rooms").exists());
        assert!(work.join("assets/icons/grease.png").is_file() && work.join("story/mill.adv").is_file());
        Ok(())
    })
    .unwrap();
    assert!(!lay.exists(), "the work folder goes away");
}

#[test]
fn only_what_was_built_is_cleared() {
    let place = folder("clear");
    files::write(&place.join("mine.txt"), b"x").unwrap();
    assert!(files::clear(&place).unwrap_err().contains("was not made by the editor"));
    files::write(&place.join("data/old.bin"), b"x").unwrap();
    files::write(&place.join(files::LIST), b"data/old.bin\n../mine.txt\n").unwrap();
    files::clear(&place).unwrap();
    assert!(place.join("mine.txt").is_file() && !place.join("data/old.bin").exists());
    std::fs::remove_dir_all(place).unwrap();
}
