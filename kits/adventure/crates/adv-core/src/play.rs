//! Plays a story from a list, without pictures and much faster than life.
use crate::*;
use serde::{Deserialize, Serialize};

/// One step of a walkthrough.
#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub enum Step {
    /// Does it and waits until the player can act again, has to choose, or the story has ended.
    Do(Input),
    /// Does it without waiting.
    Now(Input),
    /// Picks the first option with these words in it, then waits as `Do`.
    Pick(String),
    /// Lets seconds pass.
    Wait(f32),
    /// Must hold now.
    Expect(Expr),
    /// Somebody must have said this since the last `Do`, `Now` or `Pick` (or since the beginning).
    Heard(String),
    Ended,
}

fn settle(game: &mut Game, heard: &mut Vec<String>) -> Result<(), String> {
    let mut time = 0.0;
    while game.busy() && time < LONGEST {
        game.tick(PIECE);
        time += PIECE;
        listen(game, heard);
    }
    if game.busy() { Err(format!("the player can still not act after {LONGEST} seconds")) } else { Ok(()) }
}

fn listen(game: &mut Game, heard: &mut Vec<String>) {
    for e in game.events() {
        if let Event::Said(s) = e {
            heard.push(format!("{}: {}", s.who, s.line.text));
        }
    }
}

/// Plays all steps. The error tells which step went wrong and how things stood. A fault of the story is an error too.
pub fn play(game: &mut Game, steps: &[Step]) -> Result<(), String> {
    let mut heard = vec![];
    listen(game, &mut heard);
    settle(game, &mut heard).map_err(|e| format!("before step 1: {e}"))?;
    for (i, step) in steps.iter().enumerate() {
        if matches!(step, Step::Do(_) | Step::Now(_) | Step::Pick(_)) {
            heard.clear();
        }
        let done = one(game, step, &mut heard).and_then(|_| match game.faults().first() {
            Some(f) => Err(format!("fault in the story: {f}")),
            None => Ok(()),
        });
        if let Err(e) = done {
            let s = game.scene();
            let choices: Vec<&str> = s.choices.iter().map(|c| c.text.as_str()).collect();
            return Err(format!(
                "step {} {step:?}: {e}\n  room {}, items {:?}, choices {choices:?}, locked {}, ended {}\n  heard {heard:#?}",
                i + 1,
                s.room,
                s.items,
                s.locked,
                s.ended
            ));
        }
    }
    Ok(())
}

fn one(game: &mut Game, step: &Step, heard: &mut Vec<String>) -> Result<(), String> {
    let act = |game: &mut Game, input: &Input| match game.try_input(input.clone()) {
        true => Ok(()),
        false => Err("this can not be done now".to_string()),
    };
    match step {
        Step::Do(input) => {
            act(game, input)?;
            listen(game, heard);
            settle(game, heard)
        }
        Step::Now(input) => {
            act(game, input)?;
            listen(game, heard);
            Ok(())
        }
        Step::Pick(words) => {
            let n = game.scene().choices.iter().position(|c| c.text.contains(words.as_str()));
            act(game, &Input::Choose(n.ok_or("no such option")?))?;
            listen(game, heard);
            settle(game, heard)
        }
        Step::Wait(seconds) => {
            let mut left = *seconds;
            while left > 0.0 {
                game.tick(left.min(PIECE));
                left -= PIECE;
            }
            listen(game, heard);
            Ok(())
        }
        Step::Expect(when) => {
            if game.holds(when) {
                Ok(())
            } else {
                Err("this does not hold".into())
            }
        }
        Step::Heard(words) => {
            if heard.iter().any(|h| h.contains(words.as_str())) {
                Ok(())
            } else {
                Err("nobody said this".into())
            }
        }
        Step::Ended => {
            if game.scene().ended {
                Ok(())
            } else {
                Err("the story goes on".into())
            }
        }
    }
}
