//! A walkthrough for `test/drive.py` on the C64. The language is chosen on the page of flags at the start (player/ui.c): a
//! `set language` line before the first step does that, and the orders of the PC read the lines in the same language. docs/C64.md.

use crate::Res;
use adv_contract::Story;

/// `P_LANG` in player/ui.c: the page of flags, which a story with more than one language begins on.
pub const LANGUAGE_PAGE: usize = 7;
/// `D_LANG` in player/ui.c: the action of the first flag; the next flags have the next numbers.
pub const LANGUAGE_ROW: usize = 208;

/// The steps with `set language` turned into comments, and the language that it chooses (`None`: the language of the files).
pub fn steps(story: &Story, text: &str) -> Res<(String, Option<String>)> {
    let mut out = String::new();
    let mut chosen = None;
    let mut begun = false;
    for (nr, line) in text.lines().enumerate() {
        let words = line.trim();
        if let Some(code) = words.strip_prefix("set language ") {
            let code = code.trim();
            if begun {
                return Err(format!("line {}: `set language` must come before the first step: a C64 chooses its language at the start", nr + 1).into());
            }
            if !story.languages().iter().any(|l| l.as_str() == code) {
                return Err(format!("line {}: the story has no language `{code}`", nr + 1).into());
            }
            chosen = Some(code.to_owned());
            out.push_str(&format!("# {words}\n"));
            continue;
        }
        if !words.is_empty() && !words.starts_with('#') {
            begun = true;
        }
        out.push_str(line);
        out.push('\n');
    }
    Ok((out, chosen))
}

/// The orders that come before all others: on a story with more than one language, the page of flags and the flag of the language.
pub fn start(story: &Story, language: Option<&str>) -> String {
    let all = story.languages();
    if all.len() < 2 {
        return String::new();
    }
    let code = language.unwrap_or(story.source_language());
    let nr = all.iter().position(|l| l.as_str() == code).unwrap_or(0);
    format!("page {LANGUAGE_PAGE}\nrow {}\n", LANGUAGE_ROW + nr)
}
