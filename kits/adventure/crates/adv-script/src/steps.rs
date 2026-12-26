//! A list of things a player does, for playing a story without a player: `walkthrough.txt` and `shots.txt`.
use crate::check::{faults_in, target};
use crate::read::{Kind, expression};
use adv_contract::*;

/// One line of the list. Whoever runs it lets the story come to rest before every input and every `Expect`: nobody speaks,
/// walks or is in a cutscene, or something must be chosen. `Wait` and `Shot` do not wait for that, so that a
/// picture can be taken in the middle of a sentence.
#[derive(Clone, Debug, PartialEq)]
pub enum Step {
    /// `go x y`
    Go(Spot),
    /// `look bell`, `use lens with red_glass`; `click bell` leaves the verb open
    Act { verb: Option<Name>, target: Name, with: Option<Name> },
    /// `choose Will you take me across?`: the option with these words, or the first one that begins with them
    Choose(String),
    /// `next`: ends the line that is being said, at once
    Next,
    /// `skip`: to the end of the cutscene, at once
    Skip,
    /// `wait 1.5`
    Wait(f32),
    /// `expect has oil and not cat_moved`
    Expect(Expr),
    /// `shot quay-bell`: a picture of this moment
    Shot(String),
    /// `settings`: opens the page of settings, until the next input or `expect`
    Settings,
    /// `set look code`: chooses this on the page of settings, at once
    Set { what: Name, to: Name },
}

/// One step a line, with its line number; `#` begins a comment, after `choose` only with two spaces before it. The names are checked by [`check_steps`].
pub fn parse_steps(text: &str) -> Result<Vec<(usize, Step)>, Vec<Fault>> {
    let (mut steps, mut faults) = (Vec::new(), Vec::new());
    for (index, whole) in text.trim_start_matches('\u{feff}').lines().enumerate() {
        let line = index + 1;
        // An option may have a `#` in its words.
        let mark = if whole.trim_start().starts_with("choose") { "  #" } else { "#" };
        let words = whole.split(mark).next().unwrap_or_default().trim();
        if words.is_empty() {
            continue;
        }
        match step(words) {
            Ok(Some(step)) => steps.push((line, step)),
            Ok(None) => {
                let mut inner = Vec::new();
                let expr = expression("steps", words.trim_start_matches("expect"), &mut inner);
                steps.extend(expr.map(|e| (line, Step::Expect(e))));
                faults.extend(inner.into_iter().map(|f| Fault { line, ..f }));
            }
            Err(text) => faults.push(Fault { file: "steps".into(), line, text }),
        }
    }
    if faults.is_empty() { Ok(steps) } else { Err(faults) }
}

/// `None` stands for `expect`, which has faults of its own.
fn step(words: &str) -> Result<Option<Step>, String> {
    let (first, rest) = words.split_once(char::is_whitespace).unwrap_or((words, ""));
    let rest = rest.trim();
    let parts: Vec<&str> = rest.split_whitespace().collect();
    let number = |text: &str| text.parse::<f32>().ok().filter(|n| n.is_finite()).ok_or(format!("`{text}` is not a number"));
    Ok(Some(match (first, parts.as_slice()) {
        ("expect", [_, ..]) => return Ok(None),
        ("go", [x, y]) => Step::Go(Spot { x: number(x.trim_end_matches(','))?, y: number(y)? }),
        ("wait", [seconds]) => Step::Wait(number(seconds)?),
        ("shot", [name]) => Step::Shot(name.to_string()),
        ("choose", [_, ..]) => Step::Choose(rest.trim_matches('"').to_string()),
        ("next", []) => Step::Next,
        ("skip", []) => Step::Skip,
        ("settings", []) => Step::Settings,
        ("set", [what, to]) => Step::Set { what: what.to_string(), to: to.to_string() },
        ("go", _) => return Err("write `go x y`".into()),
        ("expect" | "wait" | "shot" | "choose" | "next" | "skip" | "settings" | "set", _) => {
            return Err(format!("`{first}` has too much or too little after it"));
        }
        (verb, [target]) => Step::Act { verb: verb_of(verb), target: target.to_string(), with: None },
        (verb, [target, "with", item]) => Step::Act { verb: verb_of(verb), target: target.to_string(), with: Some(item.to_string()) },
        _ => return Err(format!("`{words}` is not a step; a player can `go x y`, or `verb thing`, or `verb thing with item`")),
    }))
}

fn verb_of(word: &str) -> Option<Name> {
    (word != "click").then(|| word.to_string())
}

/// Names in the steps that the story does not have.
pub fn check_steps(story: &Story, file: &str, steps: &[(usize, Step)]) -> Vec<Fault> {
    let mut faults = Vec::new();
    for (line, step) in steps {
        let texts = match step {
            Step::Expect(expr) => faults_in(story, expr),
            Step::Act { verb, target: thing, with } => {
                let mut texts = Vec::new();
                texts.extend(verb.as_ref().and_then(|v| target(story, &[Kind::Verb], v)));
                texts.extend(target(story, &[Kind::Object, Kind::Actor, Kind::Item], thing));
                texts.extend(with.as_ref().and_then(|w| target(story, &[Kind::Item], w)));
                texts
            }
            Step::Choose(words) => {
                // In the language of the files, or in one of the translations: a list of steps may be played in either.
                let begins = |text: &str| text.starts_with(words.as_str());
                let known = story.talks.values().flat_map(|t| &t.options).any(|c| {
                    begins(&c.line.text) || story.texts.values().any(|t| t.get(&c.line.key).is_some_and(|text| begins(text)))
                });
                if known { Vec::new() } else { vec![format!("no talk has an option that begins with \"{words}\"")] }
            }
            Step::Set { what, to } if what == "language" => {
                if story.languages().contains(to) { Vec::new() } else { vec![format!("the story has no language `{to}`")] }
            }
            _ => Vec::new(),
        };
        faults.extend(texts.into_iter().map(|text| Fault { file: file.into(), line: *line, text }));
    }
    faults
}
