//! Turns a walkthrough into orders for `test/look.cpp`, which plays it on the emulated Amiga with the mouse. Here it is played with the
//! rules of the PC, and what must be true there after each step goes into the orders: room and satchel.

use crate::{Res, story::Names};
use adv_contract::{Input, Story};
use adv_core::Game;
use adv_script::{Step, parse_steps};
use ami_contract::scene::ThingKind;
use std::{fmt::Write, sync::Arc};

/// Longest rest between two steps, in ticks: a cutscene, or a walk through a wide room.
const REST: u32 = 6000;

/// `more`: orders to put in between. Behind `@ look lighthouse` stand those that follow this step, and `@ look lighthouse` again means
/// the next one like it; those before the first `@` come first.
pub fn orders(story: &Story, names: &Names, steps: &str, more: &str) -> Res<String> {
    orders_in(story, names, steps, more, None)
}

/// The same, with the lines read in the language `language` (a code of the story's translations); none: the language of the files.
pub fn orders_in(story: &Story, names: &Names, steps: &str, more: &str, language: Option<&str>) -> Res<String> {
    let mut game = Game::new(Arc::new(story.clone()), 1);
    game.set_language(language);
    let (mut out, mut more) = (String::new(), more.lines().filter(|l| !l.trim().is_empty() && !l.starts_with('#')).peekable());
    let mut insert = |out: &mut String, step: &str| {
        if step.is_empty() || more.peek().is_some_and(|l| l.strip_prefix('@').is_some_and(|l| l.trim() == step)) {
            more.next_if(|l| l.starts_with('@'));
            while let Some(l) = more.next_if(|l| !l.starts_with('@')) {
                out.push_str(l);
                out.push('\n');
            }
        }
    };
    insert(&mut out, "");
    for (nr, line) in steps.lines().enumerate() {
        let parsed = parse_steps(line).map_err(|f| format!("line {}: {f:?}", nr + 1))?;
        let Some((_, step)) = parsed.into_iter().next() else { continue };
        let words = line.split("  #").next().unwrap_or_default().trim();
        writeln!(out, "# {words}")?;
        if !quiet(&step) {
            let mut left = REST;
            while game.busy() && left > 0 {
                game.tick(0.02);
                left -= 1;
            }
            writeln!(out, "calm {REST}\n{}", state(&game, names)?)?;
        }
        let input = match step {
            Step::Act { verb, target, with } => {
                let number =
                    |list: &[String], name: &Option<String>| name.as_ref().map_or(Ok(0), |n| Names::nr(list, n).map(|n| n as u32 + 1));
                write!(out, "act {} {} {}", number(&names.verbs, &verb)?, names.thing(&target)?.0, number(&names.items, &with)?)?;
                writeln!(out, "{}", dots(story, names, &target)?)?;
                Some(Input::Act { verb, target, with })
            }
            Step::Choose(text) => {
                let all = game.scene().choices;
                let at = all.iter().position(|c| c.text.starts_with(&text)).ok_or(format!("line {}: no such choice", nr + 1))?;
                writeln!(out, "choose {at} {}", all.len())?;
                Some(Input::Choose(at))
            }
            Step::Go(at) => {
                writeln!(out, "go {} {}", at.x, at.y)?;
                Some(Input::Go(at))
            }
            Step::Expect(e) if !game.holds(&e) => return Err(format!("line {}: `{words}` does not hold on the PC", nr + 1).into()),
            Step::Expect(_) => None,
            Step::Next => {
                out.push_str("key 40\n");
                Some(Input::NextLine)
            }
            Step::Skip => {
                out.push_str("key 45\n");
                Some(Input::SkipScene)
            }
            Step::Wait(seconds) => {
                writeln!(out, "run {}", (seconds * 50.0) as u32)?;
                None
            }
            Step::Shot(name) => {
                writeln!(out, "picture {name} 20")?;
                None
            }
            Step::Set { what, to } if what == "language" => {
                set_language_step(&mut game, story, &to, nr)?;
                None
            }
            Step::Settings | Step::Set { .. } => return Err(format!("line {}: not on the Amiga", nr + 1).into()),
        };
        if let Some(input) = input
            && !game.try_input(input)
        {
            return Err(format!("line {}: `{words}` can not be done now", nr + 1).into());
        }
        insert(&mut out, words);
    }
    match more.next() {
        Some(l) => Err(format!("no step for `{l}`").into()),
        None => Ok(out),
    }
}

/// The room of the hero after each step of the walkthrough, as the rules of the PC play it: what the splitter of the disks
/// needs. The steps are run as in `orders`, without the orders.
pub fn visits(story: &Story, names: &Names, steps: &str) -> Res<Vec<u8>> {
    let mut game = Game::new(Arc::new(story.clone()), 1);
    let mut out = vec![];
    for (nr, line) in steps.lines().enumerate() {
        let parsed = parse_steps(line).map_err(|f| format!("line {}: {f:?}", nr + 1))?;
        let Some((_, step)) = parsed.into_iter().next() else { continue };
        if !quiet(&step) {
            let mut left = REST;
            while game.busy() && left > 0 {
                game.tick(0.02);
                left -= 1;
            }
        }
        let input = match step {
            Step::Act { verb, target, with } => Some(Input::Act { verb, target, with }),
            Step::Choose(text) => {
                let all = game.scene().choices;
                let at = all.iter().position(|c| c.text.starts_with(&text)).ok_or(format!("line {}: no such choice", nr + 1))?;
                Some(Input::Choose(at))
            }
            Step::Go(at) => Some(Input::Go(at)),
            Step::Expect(e) if !game.holds(&e) => return Err(format!("line {}: does not hold on the PC", nr + 1).into()),
            Step::Expect(_) | Step::Wait(_) | Step::Shot(_) => None,
            Step::Next => Some(Input::NextLine),
            Step::Skip => Some(Input::SkipScene),
            Step::Set { what, to } if what == "language" => {
                set_language_step(&mut game, story, &to, nr)?;
                None
            }
            Step::Settings | Step::Set { .. } => return Err(format!("line {}: not on the Amiga", nr + 1).into()),
        };
        if let Some(input) = input
            && !game.try_input(input)
        {
            return Err(format!("line {}: can not be done now", nr + 1).into());
        }
        out.push(Names::nr(&names.rooms, &game.scene().room)?);
    }
    Ok(out)
}

/// Steps that the emulator does not wait for: nothing happens in the game for them.
fn quiet(step: &Step) -> bool {
    match step {
        Step::Wait(_) | Step::Shot(_) => true,
        Step::Set { what, .. } => what == "language",
        _ => false,
    }
}

/// `set language`: the lines are read in that language from here on, as the flags let the player choose on the Amiga. The
/// language of the files is `None` for the game, as on the PC.
fn set_language_step(game: &mut Game, story: &Story, to: &str, nr: usize) -> Res<()> {
    if !story.languages().iter().any(|code| code == to) {
        return Err(format!("line {}: the story has no language `{to}`", nr + 1).into());
    }
    game.set_language((to != story.source_language()).then_some(to));
    Ok(())
}

/// Where the hero is and what they carry.
fn state(game: &Game, names: &Names) -> Res<String> {
    let scene = game.scene();
    let mut out = format!("is {}", Names::nr(&names.rooms, &scene.room)?);
    for i in &scene.items {
        write!(out, " {}", Names::nr(&names.items, i)?)?;
    }
    Ok(out)
}

/// Dots of an object where a click may find it, the best first: far from its rim and not in a smaller one that lies before it.
fn dots(story: &Story, names: &Names, thing: &str) -> Res<String> {
    let mut out = String::new();
    if names.thing(thing)?.kind() != ThingKind::Object {
        return Ok(out);
    }
    let room = story.rooms.values().find(|r| r.objects.contains_key(thing)).ok_or("an object without a room")?;
    let large = |id: &str| {
        let a = &room.objects[id].area;
        a.w * a.h
    };
    let a = &room.objects[thing].area;
    for part in [(4, 4), (3, 5), (5, 3), (2, 2), (6, 6), (2, 6), (6, 2), (1, 4), (7, 4), (4, 1), (4, 7), (1, 1), (7, 7), (1, 7), (7, 1)] {
        let (x, y) = (a.x + a.w * part.0 as f32 / 8.0, a.y + a.h * part.1 as f32 / 8.0);
        let hidden = room.objects.iter().any(|(id, o)| {
            id != thing
                && large(id) < large(thing)
                && (o.area.x..o.area.x + o.area.w).contains(&x)
                && (o.area.y..o.area.y + o.area.h).contains(&y)
        });
        if !hidden && (1.0..179.0).contains(&y) {
            write!(out, " {} {}", x as i32, y as i32)?;
        }
    }
    Ok(out)
}
