//! Reads `.adv` files into a [`Story`] and reports every fault with file and line. The language: docs/SCRIPT.md.
mod check;
mod lang;
mod lex;
mod read;
mod steps;
mod words;

pub use check::warnings;
pub use lang::{Text, actor_key, code_of, item_key, joiner_key, object_key, texts, title_key, verb_key};
pub use lex::{Tok, Token, tokens};
pub use read::{Body, Deed, RESERVED, STATEMENTS, TOP, expression, outline};
pub use steps::{Step, check_steps, parse_steps};
pub use words::{BUILT_IN, Word, WORDS, language_name, word};

use adv_contract::{Fault, Story};

/// Reads a whole story from `(file name, text)` pairs; their order does not matter. All faults are collected, sorted by place.
/// The files `lang/<code>.txt` are the translations (docs/SCRIPT.md, Languages); the others are `.adv` files.
pub fn parse(files: &[(String, String)]) -> Result<Story, Vec<Fault>> {
    let (story, faults) = parse_all(files);
    if faults.is_empty() { Ok(story) } else { Err(faults) }
}

/// The same for somebody who is in the middle of writing: as much of the story as could be read, and its faults. A story with
/// faults must not be played.
pub fn parse_all(files: &[(String, String)]) -> (Story, Vec<Fault>) {
    let mut build = read::Build::default();
    // The translations are read after the files of the story: they are checked against its language.
    for (file, text) in files.iter().filter(|(file, _)| !file.starts_with("lang/")) {
        read::file(&mut build, file, text);
    }
    for (file, text) in files.iter().filter(|(file, _)| file.starts_with("lang/")) {
        lang::file(&mut build, file, text);
    }
    check::names(&mut build);
    let order = |f: &Fault| files.iter().position(|(name, _)| *name == f.file);
    build.faults.sort_by_key(|f| (order(f), f.line));
    build.faults.dedup();
    (build.story, build.faults)
}

/// `", did you mean ...?"` for the nearest known name, or nothing.
pub(crate) fn did_you_mean<'a>(word: &str, known: impl IntoIterator<Item = &'a str>) -> String {
    let letters = word.chars().count();
    let nearest = known.into_iter().map(|k| (distance(word, k), k)).min();
    match nearest {
        Some((far, name)) if far > 0 && far < letters && far <= 1 + letters / 4 => format!(", did you mean `{name}`?"),
        _ => String::new(),
    }
}

/// How many letters to add, drop, change or swap with the next to turn one word into the other.
fn distance(a: &str, b: &str) -> usize {
    let (a, b): (Vec<char>, Vec<char>) = (a.to_lowercase().chars().collect(), b.to_lowercase().chars().collect());
    let mut table = vec![vec![0; b.len() + 1]; a.len() + 1];
    for i in 0..=a.len() {
        for j in 0..=b.len() {
            table[i][j] = if i == 0 || j == 0 {
                i + j
            } else {
                let changed = table[i - 1][j - 1] + usize::from(a[i - 1] != b[j - 1]);
                let mut best = changed.min(table[i - 1][j] + 1).min(table[i][j - 1] + 1);
                if i > 1 && j > 1 && a[i - 1] == b[j - 2] && a[i - 2] == b[j - 1] {
                    best = best.min(table[i - 2][j - 2] + 1);
                }
                best
            };
        }
    }
    table[a.len()][b.len()]
}
