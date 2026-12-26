//! Checks a story folder and plays its walkthrough without a window:
//! `cargo run -q -p adv-script --example check -- story/<name>`
use adv_contract::*;
use adv_core::Game;
use adv_script::*;
use std::path::Path;
use std::process::ExitCode;
use std::sync::Arc;

fn rest(game: &mut Game) -> Result<(), String> {
    game.events();
    for _ in 0..4000 {
        if !game.busy() {
            break;
        }
        game.tick(0.1);
        game.events();
    }
    if game.busy() {
        return Err(format!("nothing comes to an end in `{}`", game.scene().room));
    }
    match game.faults() {
        f if f.is_empty() => Ok(()),
        f => Err(format!("{f:?}")),
    }
}

fn play(game: &mut Game, steps: Vec<(usize, Step)>) -> Result<(), String> {
    for (line, step) in steps {
        let at = |e: String| format!("walkthrough.txt:{line}: {e}");
        let input = match step {
            Step::Go(to) => Input::Go(to),
            Step::Act { verb, target, with } => Input::Act { verb, target, with },
            Step::Choose(words) => {
                rest(game).map_err(at)?;
                let choices = game.scene().choices;
                match choices.iter().position(|c| c.text.starts_with(&words)) {
                    Some(i) => Input::Choose(i),
                    None => {
                        let offered: Vec<_> = choices.iter().map(|c| c.text.clone()).collect();
                        return Err(at(format!("no option `{words}`; offered now: {offered:?}")));
                    }
                }
            }
            Step::Next => {
                game.input(Input::NextLine);
                continue;
            }
            Step::Skip => {
                game.input(Input::SkipScene);
                continue;
            }
            Step::Wait(seconds) => {
                game.tick(seconds);
                continue;
            }
            Step::Expect(when) => {
                rest(game).map_err(at)?;
                if !game.holds(&when) {
                    return Err(at(format!("expect does not hold in room `{}`: {when:?}", game.scene().room)));
                }
                continue;
            }
            Step::Set { what, to } if what == "language" => {
                game.set_language(Some(&to));
                continue;
            }
            Step::Shot(_) | Step::Settings | Step::Set { .. } => continue,
        };
        rest(game).map_err(at)?;
        if !game.try_input(input.clone()) {
            return Err(at(format!("{input:?} cannot be done now, in room `{}`", game.scene().room)));
        }
    }
    rest(game)
}

fn check(folder: &Path) -> Result<(), String> {
    let mut files = Vec::new();
    for entry in std::fs::read_dir(folder).map_err(|e| e.to_string())? {
        let path = entry.map_err(|e| e.to_string())?.path();
        if path.extension().is_some_and(|e| e == "adv") {
            let text = std::fs::read_to_string(&path).map_err(|e| e.to_string())?;
            files.push((path.file_name().unwrap().to_string_lossy().into_owned(), text));
        }
    }
    let lines = |f: Vec<Fault>| f.iter().map(Fault::to_string).collect::<Vec<_>>().join("\n");
    let story = parse(&files).map_err(lines)?;
    let warnings = warnings(&story);
    if !warnings.is_empty() {
        return Err(warnings.join("\n"));
    }
    let text = std::fs::read_to_string(folder.join("walkthrough.txt")).map_err(|e| format!("walkthrough.txt: {e}"))?;
    let steps = parse_steps(&text).map_err(lines)?;
    let faults = check_steps(&story, "walkthrough.txt", &steps);
    if !faults.is_empty() {
        return Err(lines(faults));
    }
    let rooms = story.rooms.len();
    let mut game = Game::new(Arc::new(story), 1);
    play(&mut game, steps)?;
    if !game.scene().ended {
        return Err(format!("the walkthrough stops in `{}` without reaching the end of the story", game.scene().room));
    }
    println!("OK: {rooms} rooms, no faults, no warnings, the walkthrough reaches the end");
    Ok(())
}

fn main() -> ExitCode {
    let Some(folder) = std::env::args().nth(1) else {
        eprintln!("usage: check <story folder>");
        return ExitCode::FAILURE;
    };
    match check(Path::new(&folder)) {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            println!("{e}");
            ExitCode::FAILURE
        }
    }
}
