//! Translations. A file `lang/<code>.txt` beside the `.adv` files gives every text of the story in another language, by key:
//!
//! ```text
//! # Danish is the language of the files; this one is English.
//! title "The Star on Juniper Square"
//! verb.use.joiner "with"
//! actor.ida "Ida"
//! quay.bell.use.2 "The bell is cold. Nobody has rung it since Gran."
//! ui.go_to "Go to"
//! ```
//!
//! The keys are those of [`texts`]. A text without a translation is shown in the language of the files, and [`warnings`] says so.
//! Format: one line for each text; `#` begins a comment; the key, a space, and the text in straight quotes, with `\"`, `\n` and
//! `\\` as in the `.adv` files. docs/SCRIPT.md, Languages.
use crate::read::Build;
use crate::words;
use adv_contract::*;

/// One text the player can see, with the key that its translation is found by.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Text {
    pub key: String,
    /// In the language of the `.adv` files.
    pub source: String,
}

pub fn title_key() -> String {
    "title".into()
}
pub fn verb_key(id: &str) -> String {
    format!("verb.{id}")
}
pub fn joiner_key(id: &str) -> String {
    format!("verb.{id}.joiner")
}
pub fn actor_key(id: &str) -> String {
    format!("actor.{id}")
}
pub fn item_key(id: &str) -> String {
    format!("item.{id}")
}
pub fn object_key(id: &str) -> String {
    format!("object.{id}")
}

/// The language code of a file name `lang/<code>.txt`; `None` for any other name.
pub fn code_of(file: &str) -> Option<&str> {
    let code = file.strip_prefix("lang/")?.strip_suffix(".txt")?;
    (code.len() >= 2 && code.len() <= 3 && code.bytes().all(|b| b.is_ascii_lowercase())).then_some(code)
}

/// Every text the player can see, in the order of the story: the title, verbs, actors, items and objects, then the lines of
/// every block. Rooms have no text the player reads. Empty texts are left out: there is nothing to translate.
pub fn texts(story: &Story) -> Vec<Text> {
    let mut out = Vec::new();
    let mut put = |key: String, source: &str| {
        if !source.is_empty() {
            out.push(Text { key, source: source.to_owned() });
        }
    };
    put(title_key(), &story.title);
    for verb in &story.verbs {
        put(verb_key(&verb.id), &verb.label);
        if let Some(joiner) = &verb.joiner {
            put(joiner_key(&verb.id), joiner);
        }
    }
    for (id, actor) in &story.actors {
        put(actor_key(id), &actor.label);
    }
    for (id, item) in &story.items {
        put(item_key(id), &item.label);
    }
    for room in story.rooms.values() {
        for (id, object) in &room.objects {
            put(object_key(id), &object.label);
        }
    }
    let mut lines = Vec::new();
    lines_of(&story.start, &mut lines);
    for block in story.scripts.values().chain(story.fallback.values().flatten()) {
        lines_of(block, &mut lines);
    }
    for room in story.rooms.values() {
        lines_of(&room.enter, &mut lines);
        lines_of(&room.leave, &mut lines);
        for object in room.objects.values() {
            answers_of(&object.answers, &mut lines);
        }
    }
    for actor in story.actors.values() {
        answers_of(&actor.answers, &mut lines);
    }
    for item in story.items.values() {
        answers_of(&item.answers, &mut lines);
    }
    for talk in story.talks.values() {
        lines_of(&talk.open, &mut lines);
        for option in &talk.options {
            lines.push(&option.line);
            lines_of(&option.body, &mut lines);
        }
    }
    for line in lines {
        put(line.key.clone(), &line.text);
    }
    out
}

fn answers_of<'a>(answers: &'a [Answer], out: &mut Vec<&'a Line>) {
    for answer in answers {
        lines_of(&answer.body, out);
    }
}

/// The lines said by a block, and those in the blocks inside its statements.
fn lines_of<'a>(block: &'a Block, out: &mut Vec<&'a Line>) {
    for stmt in block {
        match stmt {
            Stmt::Say { line, .. } => out.push(line),
            Stmt::If { then, other, .. } => {
                lines_of(then, out);
                lines_of(other, out);
            }
            Stmt::While { body, .. } | Stmt::Cutscene(body) => lines_of(body, out),
            Stmt::Turns { blocks, .. } | Stmt::Any { blocks, .. } => blocks.iter().for_each(|b| lines_of(b, out)),
            _ => {}
        }
    }
}

/// Reads one file `lang/<code>.txt` into the story. Faults are written down in the build, with the line.
pub(crate) fn file(build: &mut Build, name: &str, text: &str) {
    let Some(code) = code_of(name) else {
        build.faults.push(Fault { file: name.into(), line: 1, text: "a translation is named by its language code, such as `lang/en.txt`".into() });
        return;
    };
    if code == build.story.source_language() {
        build.faults.push(Fault {
            file: name.into(),
            line: 1,
            text: format!("`{code}` is the language of the story's own files: a translation must be in another language"),
        });
        return;
    }
    let mut entries: Vec<(usize, String, String)> = Vec::new();
    for (index, whole) in text.trim_start_matches('\u{feff}').lines().enumerate() {
        let line = index + 1;
        let whole = whole.trim();
        if whole.is_empty() || whole.starts_with('#') {
            continue;
        }
        let (key, quoted) = whole.split_once(char::is_whitespace).unwrap_or((whole, ""));
        if !valid_key(key) {
            let text = format!("`{key}` is not a key of a text; it is written like `quay.bell.use.2` or `ui.go_to`");
            build.faults.push(Fault { file: name.into(), line, text });
            continue;
        }
        match unquote(quoted.trim()) {
            Ok(words) if words.is_empty() => {
                build.faults.push(Fault { file: name.into(), line, text: format!("the translation of `{key}` is empty") })
            }
            Ok(words) => entries.push((line, key.to_owned(), words)),
            Err(why) => build.faults.push(Fault { file: name.into(), line, text: format!("the translation of `{key}` {why}") }),
        }
    }
    let mut seen = std::collections::BTreeSet::new();
    for (line, key, words) in entries {
        if !seen.insert(key.clone()) {
            build.faults.push(Fault { file: name.into(), line, text: format!("`{key}` is translated twice") });
            continue;
        }
        build.story.texts.entry(code.to_owned()).or_default().insert(key, words);
    }
}

fn valid_key(key: &str) -> bool {
    !key.is_empty()
        && !key.starts_with('.')
        && !key.ends_with('.')
        && !key.contains("..")
        && key.chars().all(|c| c.is_ascii_alphanumeric() || c == '_' || c == '.')
}

/// The text between its quotes, with its escapes read; or why it is not a text.
fn unquote(quoted: &str) -> Result<String, &'static str> {
    let inner = quoted.strip_prefix('"').and_then(|q| q.strip_suffix('"')).ok_or("needs its text in straight quotes")?;
    let mut out = String::new();
    let mut chars = inner.chars();
    while let Some(c) = chars.next() {
        match c {
            '\\' => match chars.next() {
                Some('"') => out.push('"'),
                Some('n') => out.push('\n'),
                Some('\\') => out.push('\\'),
                _ => return Err("has an escape that is not `\\\"`, `\\n` or `\\\\`"),
            },
            '"' => return Err("has a quote in it that must be written as \\\""),
            other => out.push(other),
        }
    }
    Ok(out)
}

/// What the reader says about the translations: a text with none, a translation that no text of the story has, and the words
/// of the program that a language must give because the program has none in it.
pub fn warnings(story: &Story) -> Vec<String> {
    let mut out = Vec::new();
    let all = texts(story);
    let mut known: Vec<String> = all.iter().map(|t| t.key.clone()).collect();
    known.extend(words::WORDS.iter().map(|w| format!("ui.{}", w.key)));
    for (code, table) in &story.texts {
        let file = format!("lang/{code}.txt");
        for text in all.iter().filter(|t| !table.contains_key(&t.key)) {
            out.push(format!("{file}: no translation of `{}`, which says {}", text.key, brief(&text.source)));
        }
        for key in table.keys().filter(|k| !known.contains(k)) {
            out.push(format!("{file}: `{key}` is translated, but no text of the story has this key"));
        }
        let missing = words::missing(story, code);
        if !missing.is_empty() {
            out.push(format!("{file}: the program has no words for `{code}`; give `ui.<key>` for: {}", missing.join(", ")));
        }
    }
    out
}

/// The start of a text, for a message.
fn brief(text: &str) -> String {
    let short: String = text.chars().take(48).collect();
    let dots = if text.chars().count() > 48 { "..." } else { "" };
    format!("\"{}{dots}\"", short.replace('\n', " "))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_file_is_named_by_its_code() {
        assert_eq!(code_of("lang/en.txt"), Some("en"));
        assert_eq!(code_of("lang/de.txt"), Some("de"));
        assert_eq!(code_of("en.txt"), None);
        assert_eq!(code_of("lang/EN.txt"), None);
        assert_eq!(code_of("lang/english.txt"), None);
        assert_eq!(code_of("lang/en.adv"), None);
    }

    #[test]
    fn escapes_are_read_as_in_the_files_of_the_story() {
        assert_eq!(unquote(r#""a \"b\"\nc\\d""#), Ok("a \"b\"\nc\\d".to_owned()));
        assert!(unquote(r#""a "b"""#).is_err(), "an unescaped quote is a fault");
        assert!(unquote(r#""a \t""#).is_err(), "an unknown escape is a fault");
        assert!(unquote("no quotes").is_err());
    }
}
