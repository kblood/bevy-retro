//! Surveys the states a player can reach in a story: the graph the DOS player would walk, with a mouse, from the start.
//!
//! From each settled state the survey tries every input the game offers there: a choice, the next line, or (when nothing is said
//! and nothing holds the player) each verb on each visible object, actor and held item, with and without a second thing. It keeps
//! the states it has not seen, by their saved game. Times, random numbers and counters that do not change the story are left out of
//! the key, so one state reached at two moments is one state.
//!
//! The survey walks no route in the rooms (`Go`): walking is the player's own, on the floor, and changes no story state.

use adv_contract::{Input, Name, Story};
use adv_core::Game;
use adv_script::{Step, parse_steps};
use serde_json::Value;
use std::{
    collections::{BTreeSet, VecDeque},
    sync::Arc,
};

use crate::Res;

/// Seconds ticked at a time while the game settles.
const TICK: f32 = 0.1;
/// The longest a state may take to settle; a state still busy after this is not kept.
const SETTLE_LIMIT: f32 = 900.0;
/// Fields that change with time or chance but not with the story: left out of the key.
const VOLATILE: &[&str] = &["random", "next", "look_by", "events", "fade", "shown_time", "stride", "clip", "walk", "look"];

/// What the survey found.
#[derive(Debug, Default, PartialEq)]
pub struct Survey {
    /// Distinct states reached, the start included.
    pub states: usize,
    /// Inputs that were done and led to a settled state (seen or not).
    pub edges: usize,
    /// States where the story has ended.
    pub ended: usize,
    /// The most inputs from the start to a state that was kept.
    pub deepest: usize,
    /// Faults the story reported while the survey ran.
    pub faults: usize,
    /// The survey stopped at its budget: more states exist.
    pub stopped: bool,
    /// Steps of the walkthrough that were done as inputs.
    pub steps: usize,
    /// Walkthrough steps whose state is one of the surveyed states (checked after each step).
    pub on_graph: usize,
    /// Lines of the walkthrough whose state the survey did not reach.
    pub missing: Vec<usize>,
}

/// Ticks until the game can act again or waits for a choice or a line. `false` if it is still busy after `SETTLE_LIMIT`.
fn settle(game: &mut Game) -> bool {
    let mut time = 0.0;
    while game.busy() && time < SETTLE_LIMIT {
        game.tick(TICK);
        time += TICK;
    }
    !game.busy()
}

/// The saved game without what changes with time or chance.
fn key(game: &Game) -> String {
    let mut saved: Value = serde_json::from_str(&game.save()).expect("a saved game is JSON");
    strip(&mut saved);
    saved.to_string()
}

fn strip(v: &mut Value) {
    match v {
        Value::Object(map) => {
            for name in VOLATILE {
                map.remove(*name);
            }
            map.values_mut().for_each(strip);
        }
        Value::Array(items) => items.iter_mut().for_each(strip),
        _ => {}
    }
}

/// The inputs the game offers in this state, all of them, in a fixed order.
fn offers(game: &Game, story: &Story) -> Vec<Input> {
    let now = game.scene();
    if !now.choices.is_empty() {
        return (0..now.choices.len()).map(Input::Choose).collect();
    }
    if !now.saying.is_empty() {
        return vec![Input::NextLine];
    }
    if now.locked {
        return vec![Input::SkipScene];
    }
    let mut things: Vec<Name> = now.objects.iter().filter(|o| o.visible).map(|o| o.id.clone()).collect();
    things.extend(now.actors.iter().map(|a| a.id.clone()).filter(|id| *id != now.hero));
    things.extend(now.items.iter().cloned());
    let mut out = vec![];
    for target in &things {
        out.push(Input::Act { verb: None, target: target.clone(), with: None });
        for verb in &story.verbs {
            out.push(Input::Act { verb: Some(verb.id.clone()), target: target.clone(), with: None });
            if verb.joiner.is_some() {
                for with in now.items.iter().filter(|w| *w != target) {
                    out.push(Input::Act { verb: Some(verb.id.clone()), target: target.clone(), with: Some(with.clone()) });
                }
            }
        }
    }
    out
}

/// The walkthrough as inputs, as the packer plays it: `Go` and checks are left out, a choice is found by its first words.
fn steps_of(walkthrough: &str) -> Res<Vec<(usize, Option<Step>)>> {
    let mut out = vec![];
    for (nr, text) in walkthrough.lines().enumerate() {
        let parsed = parse_steps(text).map_err(|f| format!("line {}: {f:?}", nr + 1))?;
        out.push((nr + 1, parsed.into_iter().next().map(|(_, step)| step)));
    }
    Ok(out)
}

/// Surveys the story from its start, keeping at most `budget` states. The walkthrough is then played over the same rules, and each
/// of its states is looked up among the surveyed ones.
pub fn survey(story: Story, walkthrough: &str, budget: usize) -> Res<Survey> {
    let story = Arc::new(story);
    let mut start = Game::new(story.clone(), 1);
    if !settle(&mut start) {
        return Err("the story's start does not settle".into());
    }
    let mut result = Survey::default();
    let mut seen: BTreeSet<String> = BTreeSet::new();
    seen.insert(key(&start));
    let mut queue: VecDeque<(Game, usize)> = VecDeque::from([(start, 0)]);
    'search: while let Some((game, depth)) = queue.pop_front() {
        result.deepest = result.deepest.max(depth);
        if game.scene().ended {
            result.ended += 1;
            continue;
        }
        for input in offers(&game, &story) {
            let mut next = game.clone();
            if !next.try_input(input) {
                continue;
            }
            if !settle(&mut next) {
                continue;
            }
            result.faults += next.faults().len();
            result.edges += 1;
            if seen.insert(key(&next)) {
                if seen.len() > budget {
                    result.stopped = true;
                    break 'search;
                }
                queue.push_back((next, depth + 1));
            }
        }
    }
    result.states = seen.len();

    // The walkthrough, with the same rules: each of its states must be one the survey reached.
    let mut game = Game::new(story.clone(), 1);
    settle(&mut game);
    for (line, step) in steps_of(walkthrough)? {
        let Some(step) = step else { continue };
        let input = match step {
            Step::Act { verb, target, with } => Input::Act { verb, target, with },
            Step::Next => Input::NextLine,
            Step::Skip => Input::SkipScene,
            Step::Choose(words) => {
                let at = game.scene().choices.iter().position(|c| c.text.starts_with(words.as_str()));
                match at {
                    Some(at) => Input::Choose(at),
                    None => {
                        result.missing.push(line);
                        continue;
                    }
                }
            }
            _ => continue,
        };
        result.steps += 1;
        if !game.try_input(input) || !settle(&mut game) {
            result.missing.push(line);
            break;
        }
        if seen.contains(&key(&game)) {
            result.on_graph += 1;
        } else {
            result.missing.push(line);
        }
    }
    Ok(result)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_story_has_states_past_the_start() {
        let story = crate::read_story(&adv_view::home().join("story/first")).unwrap();
        let walkthrough = std::fs::read_to_string(adv_view::home().join("story/first/walkthrough.txt")).unwrap();
        let found = survey(story, &walkthrough, 60).unwrap();
        assert!(found.states > 1, "{found:?}");
        assert!(found.edges >= found.states - 1, "{found:?}");
    }
}
