//! The languages of a story on the Amiga: each language has its words on the disk, the panel has a flag and a name for each one, and
//! a story with one language has neither. Both walkthroughs of a story in two languages hold on the PC,
//! the English one with the English words.
//! Runs on the PC.

use adv_parts::{
    Machine,
    disk::Kind,
    panel::{ICON_BYTES, Pictures},
};
use {adv_pack::{orders, packed, read_story}, amiga_pack::make};

/// How many words a table has: its first two bytes.
fn count(words: &[u8]) -> usize {
    u16::from_be_bytes([words[0], words[1]]) as usize
}

fn contains(bytes: &[u8], text: &[u8]) -> bool {
    bytes.windows(text.len()).any(|w| w == text)
}

#[test]
fn each_language_has_its_words() {
    let (home, two) = (adv_view::home(), adv_view::bilingual());
    let (story, packed) = packed(&two, &home.join("assets")).expect("the story can be packed");
    assert_eq!(packed.translated.len(), 1);
    let (code, english) = &packed.translated[0];
    assert_eq!(code, "en");
    // One text for each entry, in every language: the same number of words in each table.
    assert_eq!(count(english), count(&packed.words));
    // The English title is in the English words and not in those of the files.
    let title = story.texts["en"]["title"].as_bytes();
    assert!(contains(english, title));
    assert!(!contains(&packed.words, title));
    // The words of the other language are a part of their own, with the number of the language.
    let parts = packed.translations();
    assert_eq!(parts.len(), 1);
    assert_eq!(parts[0].kind, Kind::Words);
    assert_eq!(parts[0].id, 1);
    assert_eq!(&parts[0].bytes, english);
}

#[test]
fn the_panel_has_a_flag_and_a_name_for_each_language() {
    let (home, two) = (adv_view::home(), adv_view::bilingual());
    let story = read_story(&two).expect("the story");
    let (parts, _) = make(&story, &home.join("assets")).expect("it can be made");
    for machine in [Machine::A500, Machine::Aga] {
        let panel = parts.iter().find(|p| p.kind == Kind::Panel && p.only == Some(machine)).expect("a panel");
        let pictures = Pictures::new(&panel.bytes, machine);
        assert_eq!(pictures.languages(), 2);
        assert_eq!(pictures.language(0), b"Dansk");
        assert_eq!(pictures.language(1), b"English");
        // The items have their icons, then the flags.
        assert_eq!(pictures.icons(), story.items.len() + 2);
        assert_eq!(pictures.flag(0).len(), ICON_BYTES);
        assert_eq!(pictures.flag(1).len(), ICON_BYTES);
    }
}

#[test]
fn a_story_with_one_language_has_no_flags() {
    let home = adv_view::home();
    let story = read_story(&home.join("story/first")).expect("the first story");
    let (parts, _) = make(&story, &home.join("assets")).expect("it can be made");
    let panel = parts.iter().find(|p| p.kind == Kind::Panel && p.only == Some(Machine::A500)).expect("a panel");
    let pictures = Pictures::new(&panel.bytes, Machine::A500);
    assert_eq!(pictures.languages(), 0);
    assert_eq!(pictures.icons(), story.items.len());
}

/// Each walkthrough of that story, with the orders that play the whole story in its language (amiga/test): the Danish one, and
/// the English one that starts with `lang 1` (the English words and flags are the ones the game shows).
#[test]
fn both_walkthroughs_hold_on_the_pc() {
    let (home, two) = (adv_view::home(), adv_view::bilingual());
    let (story, packed) = packed(&two, &home.join("assets")).expect("the story can be packed");
    for (file, more, lang) in [
        ("walkthrough.txt", "", "lang 0"),
        ("walkthrough.en.txt", "-en", "lang 1"),
    ] {
        let steps = std::fs::read_to_string(two.join(file)).expect("a walkthrough");
        let more = format!("{}/../test/whole-{}{more}.txt", env!("CARGO_MANIFEST_DIR"), two.file_name().unwrap().display());
        let more = std::fs::read_to_string(more).expect("the orders of the walkthrough");
        let text = orders::orders(&story, &packed.names, &steps, &more).unwrap_or_else(|e| panic!("{file}: {e}"));
        assert!(text.contains("# set language"), "{file}: the language is not set");
        assert!(text.lines().any(|l| l == lang), "{file}: no `{lang}` after the language is set");
    }
}
