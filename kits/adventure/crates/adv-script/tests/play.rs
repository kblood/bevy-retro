//! Plays the stories that ship, with the rules of adv-core, and tries every pair of thing and item.
use adv_contract::*;
use adv_core::Game;
use adv_script::*;
use std::collections::BTreeSet;
use std::path::{Path, PathBuf};
use std::sync::Arc;

/// Every `.adv` file of a folder, and the translations in `lang`.
fn read(folder: &Path) -> Arc<Story> {
    let mut files = Vec::new();
    for (inner, ending) in [("", "adv"), ("lang", "txt")] {
        for path in std::fs::read_dir(folder.join(inner)).into_iter().flatten().map(|e| e.unwrap().path()) {
            if path.extension().is_some_and(|e| e == ending) {
                let name = path.file_name().unwrap().to_string_lossy();
                let name = if inner.is_empty() { name.into_owned() } else { format!("{inner}/{name}") };
                files.push((name, std::fs::read_to_string(&path).unwrap()));
            }
        }
    }
    Arc::new(parse(&files).unwrap_or_else(|f| panic!("{f:#?}")))
}

fn first() -> PathBuf {
    adv_art::home().join("story/first")
}

fn rest(game: &mut Game) -> Vec<Event> {
    let mut events = game.events();
    for _ in 0..4000 {
        if !game.busy() {
            break;
        }
        game.tick(0.1);
        events.extend(game.events());
    }
    assert!(!game.busy(), "nothing comes to an end in `{}`", game.scene().room);
    assert_eq!(game.faults(), Vec::<String>::new());
    events
}

/// Every input and every `expect` waits until the story has come to rest.
fn run(game: &mut Game, file: &Path, mut after: impl FnMut(&Game)) {
    let text = std::fs::read_to_string(file).unwrap();
    let file = file.display();
    for (line, step) in parse_steps(&text).unwrap_or_else(|f| panic!("{file}: {f:#?}")) {
        let input = match step {
            Step::Go(to) => Input::Go(to),
            Step::Act { verb, target, with } => Input::Act { verb, target, with },
            Step::Choose(words) => {
                rest(game);
                let choices = game.scene().choices;
                let found = choices.iter().position(|c| c.text.starts_with(&words));
                Input::Choose(found.unwrap_or_else(|| panic!("{file}:{line}: no `{words}` in {choices:#?}")))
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
                rest(game);
                assert!(game.holds(&when), "{file}:{line}: {when:?} does not hold\n{:#?}", game.scene());
                after(game);
                continue;
            }
            Step::Set { what, to } if what == "language" => {
                game.set_language(Some(&to));
                continue;
            }
            Step::Shot(_) | Step::Settings | Step::Set { .. } => continue,
        };
        rest(game);
        assert!(game.try_input(input.clone()), "{file}:{line}: {input:?} cannot be done now\n{:#?}", game.scene());
    }
    rest(game);
}

/// Nothing is out of reach, the lists speak of things that are there, and they play to the end, each in its language.
#[test]
fn the_stories_are_sound_and_play_to_the_end() {
    for (folder, lists) in [(first(), &[("walkthrough.txt", "en")][..]), (adv_art::bilingual(), &[("walkthrough.txt", "da"), ("walkthrough.en.txt", "en")])] {
        let story = read(&folder);
        assert_eq!(warnings(&story), Vec::<String>::new());
        for (list, language) in lists {
            let file = folder.join(list);
            assert_eq!(check_steps(&story, list, &parse_steps(&std::fs::read_to_string(&file).unwrap()).unwrap()), vec![], "{list}");
            let mut game = Game::new(story.clone(), 1);
            run(&mut game, &file, |_| {});
            assert!(game.scene().ended, "{list} does not reach the end: {:#?}", game.scene());
            assert_eq!(game.language(), *language, "{list}");
        }
    }
}

/// At every `expect` of the walkthrough: each verb on each thing, and each item on each thing, gets an answer in words
/// or does something, and leaves no fault behind.
#[test]
fn nothing_goes_unanswered() {
    let story = read(&first());
    let mut game = Game::new(story.clone(), 1);
    let (mut tried, mut fallbacks, mut pairs) = (BTreeSet::new(), BTreeSet::new(), 0);
    run(&mut game, &first().join("walkthrough.txt"), |game| {
        let scene = game.scene();
        if scene.ended || !scene.choices.is_empty() {
            return;
        }
        let mut things: Vec<Name> = scene.objects.iter().filter(|o| o.visible).map(|o| o.id.clone()).collect();
        things.extend(scene.actors.iter().map(|a| a.id.clone()));
        things.extend(scene.items.clone());
        for target in &things {
            let plain = story.verbs.iter().map(|v| (Some(v.id.clone()), None)).chain([(None, None)]);
            let with = scene.items.iter().filter(|i| *i != target).map(|i| (Some("use".to_string()), Some(i.clone())));
            for (verb, with) in plain.chain(with) {
                let mut trial = game.clone();
                trial.events();
                let input = Input::Act { verb: verb.clone(), target: target.clone(), with: with.clone() };
                assert!(trial.try_input(input.clone()), "{input:?} cannot be done");
                let events = rest(&mut trial);
                let answered = events.iter().any(|e| !matches!(e, Event::Sound(_))) || !trial.scene().choices.is_empty();
                assert!(answered, "nothing happens on {input:?}");
                let new = tried.insert((target.clone(), with.clone()));
                if let (Some(with), true) = (&with, new) {
                    pairs += 1;
                    let by_default = |e: &Event| matches!(e, Event::Said(s) if s.line.key.starts_with("fallback."));
                    if events.iter().any(by_default) {
                        fallbacks.insert(format!("{target}+{with}"));
                    }
                }
            }
        }
    });
    println!("{pairs} pairs of thing and item, {} with a common answer: {fallbacks:?}", fallbacks.len());
}

/// Players without any idea what they do, who also interrupt themselves, all get to the end sooner or later: whatever one
/// does, and in whatever order, the story can still be finished.
#[test]
fn nobody_gets_stuck() {
    let story = read(&first());
    for seed in 1..=6 {
        let mut game = Game::new(story.clone(), seed);
        let mut dice = seed;
        let mut roll = |sides: usize| {
            dice ^= dice << 13;
            dice ^= dice >> 7;
            dice ^= dice << 17;
            (dice % sides as u64) as usize
        };
        let mut inputs = 0;
        while !game.scene().ended {
            inputs += 1;
            assert!(inputs < 60_000, "player {seed} is stuck: {:#?}\n{}", game.scene(), game.save());
            if roll(4) == 0 {
                game.tick(0.3);
            } else {
                rest(&mut game);
            }
            let scene = game.scene();
            if !scene.choices.is_empty() {
                game.input(Input::Choose(roll(scene.choices.len())));
                continue;
            }
            let objects = scene.objects.iter().filter(|o| o.visible).map(|o| &o.id);
            let things: Vec<&Name> = objects.chain(scene.actors.iter().map(|a| &a.id)).chain(&scene.items).collect();
            let target = things[roll(things.len())].clone();
            let with = (!scene.items.is_empty() && roll(2) == 0).then(|| scene.items[roll(scene.items.len())].clone());
            let verb = if with.is_some() { "use" } else { ["look", "use", "take", "talk"][roll(4)] };
            game.input(Input::Act { verb: Some(verb.into()), target, with });
        }
        println!("player {seed} reached the end after {inputs} inputs");
    }
}
