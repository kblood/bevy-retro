//! Plays the stories that ship, with the rules of adv-core, and tries every pair of thing and item.
use adv_contract::*;
use adv_core::Game;
use adv_script::*;
use std::collections::BTreeSet;
use std::path::PathBuf;
use std::sync::{Arc, LazyLock};

/// Where the stories are: `story` in the folder in ADVENTURE_HOME, or in the kit itself.
fn stories() -> PathBuf {
    std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from).join("story")
}

/// `file` with its folder below `story`.
fn read(file: &str) -> String {
    std::fs::read_to_string(stories().join(file)).unwrap()
}

static FIRST: LazyLock<Arc<Story>> = LazyLock::new(|| {
    let files = ["story", "people", "items", "quay", "shed", "lamproom"].map(|f| (f.to_string(), read(&format!("first/{f}.adv"))));
    Arc::new(parse(&files).unwrap_or_else(|f| panic!("{f:#?}")))
});

fn story() -> Arc<Story> {
    FIRST.clone()
}

/// The Christmas story: its `.adv` files and its translations.
static XMAS: LazyLock<Arc<Story>> = LazyLock::new(|| {
    let folder = stories().join("xmas");
    let mut files = Vec::new();
    for entry in std::fs::read_dir(&folder).unwrap() {
        let path = entry.unwrap().path();
        if path.extension().is_some_and(|e| e == "adv") {
            files.push((path.file_name().unwrap().to_string_lossy().into_owned(), std::fs::read_to_string(&path).unwrap()));
        }
    }
    for entry in std::fs::read_dir(folder.join("lang")).unwrap() {
        let path = entry.unwrap().path();
        files.push((format!("lang/{}", path.file_name().unwrap().to_string_lossy()), std::fs::read_to_string(&path).unwrap()));
    }
    Arc::new(parse(&files).unwrap_or_else(|f| panic!("{f:#?}")))
});

fn rest(game: &mut Game) -> Vec<Event> {
    let mut events = game.events();
    for _ in 0..4000 {
        if !game.busy() {
            break;
        }
        game.tick(0.1);
        events.extend(game.events());
        off_the_hatch(game);
    }
    assert!(!game.busy(), "nothing comes to an end in `{}`", game.scene().room);
    assert_eq!(game.faults(), Vec::<String>::new());
    events
}

/// Nobody walks over the open stairs of the painted lamp room.
fn off_the_hatch(game: &Game) {
    let scene = game.scene();
    if scene.room == "lamproom" {
        let hatch = FIRST.rooms["lamproom"].objects["stairs"].area;
        let over = |s: Spot| s.x > hatch.x && s.x < hatch.x + hatch.w && s.y > hatch.y && s.y < hatch.y + hatch.h;
        assert!(scene.actors.iter().all(|a| !over(a.at)), "{:?}", scene.actors);
    }
}

/// Every input and every `expect` waits until the story has come to rest.
fn run(game: &mut Game, file: &str, mut after: impl FnMut(&Game)) {
    for (line, step) in parse_steps(&read(file)).unwrap_or_else(|f| panic!("{file}: {f:#?}")) {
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

/// The Christmas story plays to the end in Danish and in English, and the English list chooses by its English words.
#[test]
fn the_christmas_story_plays_in_both_languages() {
    for (file, language) in [("walkthrough.txt", "da"), ("walkthrough.en.txt", "en"), ("shots.en.txt", "en")] {
        let mut game = Game::new(XMAS.clone(), 1);
        run(&mut game, &format!("xmas/{file}"), |_| {});
        assert!(game.scene().ended, "{file} does not reach the end: {:#?}", game.scene());
        assert_eq!(game.language(), language, "{file}");
    }
}

#[test]
fn all_lists_play_to_the_end() {
    let story = story();
    for file in ["walkthrough.txt", "shots.txt"] {
        let mut game = Game::new(story.clone(), 1);
        run(&mut game, &format!("first/{file}"), |_| {});
        assert!(game.scene().ended, "{file} does not reach the end: {:#?}", game.scene());
    }
    let space = parse(&[("space".into(), read("space/space.adv"))]).unwrap_or_else(|f| panic!("{f:#?}"));
    let mut game = Game::new(Arc::new(space), 1);
    run(&mut game, "space/shots.txt", |_| {});
    assert!(game.scene().ended);
}

/// At every `expect` of the walkthrough: each verb on each thing, and each item on each thing, gets an answer in words
/// or does something, and leaves no fault behind.
#[test]
fn nothing_goes_unanswered() {
    let story = story();
    let mut game = Game::new(story.clone(), 1);
    let (mut tried, mut fallbacks, mut pairs) = (BTreeSet::new(), BTreeSet::new(), 0);
    run(&mut game, "first/walkthrough.txt", |game| {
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
    let story = story();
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
