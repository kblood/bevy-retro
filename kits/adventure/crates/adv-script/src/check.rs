//! What can only be seen when the whole story is read: names, kinds of values, and things no player can reach.
use crate::did_you_mean;
use crate::read::{At, Build, Kind, Want};
use adv_contract::*;
use std::collections::{BTreeMap, BTreeSet};

pub fn names(build: &mut Build) {
    let mut faults = Vec::new();
    let mut fault = |at: &At, text: String| faults.push(Fault { file: at.0.clone(), line: at.1, text });
    let known: Vec<(Kind, &str)> = build.names.keys().map(|(kind, name)| (*kind, name.as_str())).collect();
    let story = &build.story;
    let nowhere = (String::new(), 0);

    for (at, kinds, name) in &build.uses {
        if let Some(text) = missing(&known, kinds, name) {
            fault(at, text);
        }
    }
    for (at, verb, item) in &build.pairs {
        if story.verbs.iter().any(|v| v.id == *verb && v.joiner.is_none()) {
            fault(at, format!("the verb `{verb}` has no `joiner`, so `on {verb} with {item}` can never happen"));
        }
    }
    for (at, want, expr) in &build.exprs {
        for text in expr_faults(&known, expr) {
            fault(at, text);
        }
        // Without the names nothing can be said about the kinds.
        let mut mixed = Vec::new();
        let found = kind_of(story, expr, &mut mixed);
        mixed.into_iter().for_each(|text| fault(at, text));
        let Ok(found) = found else { continue };
        match want {
            Want::Condition if found != "yes or no" => fault(at, format!("a condition must be yes or no, this is {found}")),
            Want::LikeVar(var) => match story.vars.get(var).map(kind_of_value) {
                Some(kind) if kind != found => fault(at, format!("`{var}` holds {kind}, this is {found}")),
                _ => {}
            },
            _ => {}
        }
        states(expr, &mut |object, state| {
            let Some(all) = build.states.get(object) else { return };
            if !all.iter().any(|s| s == state) {
                let hint = did_you_mean(state, all.iter().map(String::as_str));
                fault(at, format!("`{object}` never gets the state `{state}`{hint}"));
            }
        });
    }

    let first = build.names.values().next().unwrap_or(&nowhere);
    let whole = (first.0.clone(), 1);
    // Not when the word is there, only written wrong.
    let meant = |word: &str| build.faults.iter().any(|f| f.text.contains(&format!("did you mean `{word}`")));
    if !build.has_story && !meant("story") {
        fault(&whole, "the story has no `story \"title\" hero name` line".into());
    }
    if !build.has_start && !meant("start") || build.has_start && story.start.is_empty() && build.faults.is_empty() {
        fault(&whole, "the story has no `start { ... }`, or nothing in it".into());
    }
    if !build.names.keys().any(|k| k.0 == Kind::Verb) && !meant("verb") {
        fault(&whole, "the story has no `verb`".into());
    }
    build.faults.append(&mut faults);
}

/// What is wrong with a name that must be one of `kinds`.
fn missing(known: &[(Kind, &str)], kinds: &[Kind], name: &str) -> Option<String> {
    if known.iter().any(|(kind, n)| *n == name && kinds.contains(kind)) {
        return None;
    }
    let what = kinds.iter().map(|k| k.noun()).collect::<Vec<_>>().join(" or ");
    if let Some((other, _)) = known.iter().find(|(_, n)| *n == name) {
        let article = if matches!(other, Kind::Object | Kind::Actor | Kind::Item) { "an" } else { "a" };
        return Some(format!("there is no {what} `{name}`, that is the name of {article} {}", other.noun()));
    }
    let hint = did_you_mean(name, known.iter().filter(|(kind, _)| kinds.contains(kind)).map(|(_, n)| *n));
    Some(format!("there is no {what} `{name}`{hint}"))
}

/// Unknown names in an expression.
fn expr_faults(known: &[(Kind, &str)], expr: &Expr) -> Vec<String> {
    let mut out = Vec::new();
    each_name(expr, &mut |kind, name| out.extend(missing(known, &[kind], name)));
    out
}

fn each_name(expr: &Expr, found: &mut dyn FnMut(Kind, &str)) {
    match expr {
        Expr::Is(_) => {}
        Expr::Var(n) => found(Kind::Var, n),
        Expr::Has(n) => found(Kind::Item, n),
        Expr::StateOf(n) => found(Kind::Object, n),
        Expr::In { who, room } => {
            found(Kind::Actor, who);
            found(Kind::Room, room);
        }
        Expr::Visited(n) => found(Kind::Room, n),
        Expr::Not(a) => each_name(a, found),
        Expr::Two { a, b, .. } => {
            each_name(a, found);
            each_name(b, found);
        }
    }
}

/// Every comparison of an object with a state.
fn states(expr: &Expr, found: &mut dyn FnMut(&str, &str)) {
    match expr {
        Expr::Not(a) => states(a, found),
        Expr::Two { a, b, .. } => {
            if let (Expr::StateOf(object), Expr::Is(Value::Text(state))) = (&**a, &**b) {
                found(object, state);
            }
            states(a, found);
            states(b, found);
        }
        _ => {}
    }
}

fn kind_of_value(value: &Value) -> &'static str {
    match value {
        Value::Flag(_) => "yes or no",
        Value::Number(_) => "a number",
        Value::Text(_) => "a text",
    }
}

/// What an expression gives. `Err` when a name in it is unknown, or when it takes two kinds of things for one: `mixed` tells.
fn kind_of(story: &Story, expr: &Expr, mixed: &mut Vec<String>) -> Result<&'static str, ()> {
    const SO: &str = "yes or no";
    let must = |mixed: &mut Vec<String>, word: &str, wanted: &str, found: &str| {
        if found == wanted {
            return Ok(());
        }
        let wanted = if wanted == SO { "what is yes or no" } else { "numbers" };
        mixed.push(format!("`{word}` is for {wanted}, this is {found}"));
        Err(())
    };
    Ok(match expr {
        Expr::Is(value) => kind_of_value(value),
        Expr::Var(name) => kind_of_value(story.vars.get(name).ok_or(())?),
        Expr::StateOf(_) => "a text",
        Expr::Has(_) | Expr::In { .. } | Expr::Visited(_) => SO,
        Expr::Not(a) => {
            let a = kind_of(story, a, mixed)?;
            must(mixed, "not", SO, a)?;
            SO
        }
        Expr::Two { a, op, b } => {
            let (a, b) = (kind_of(story, a, mixed), kind_of(story, b, mixed));
            let (a, b) = (a?, b?);
            let (word, wanted, gives) = match op {
                Op::And => ("and", SO, SO),
                Op::Or => ("or", SO, SO),
                Op::Less => ("<", "a number", SO),
                Op::More => (">", "a number", SO),
                Op::Plus => ("+", "a number", "a number"),
                Op::Minus => ("-", "a number", "a number"),
                Op::Same | Op::Differs if a == b => return Ok(SO),
                Op::Same | Op::Differs => {
                    mixed.push(format!("{a} is compared with {b}"));
                    return Err(());
                }
            };
            must(mixed, word, wanted, a)?;
            must(mixed, word, wanted, b)?;
            gives
        }
    })
}

/// The names in an expression that a story does not have, for a list of steps.
pub fn faults_in(story: &Story, expr: &Expr) -> Vec<String> {
    let mut out = expr_faults(&known(story), expr);
    if out.is_empty() && kind_of(story, expr, &mut out).is_ok_and(|kind| kind != "yes or no") {
        out.push("this is not something that is so or not so".into());
    }
    out
}

pub fn target(story: &Story, kinds: &[Kind], name: &str) -> Option<String> {
    missing(&known(story), kinds, name)
}

fn known(story: &Story) -> Vec<(Kind, &str)> {
    fn all<T>(kind: Kind, names: &BTreeMap<Name, T>) -> impl Iterator<Item = (Kind, &str)> {
        names.keys().map(move |n| (kind, n.as_str()))
    }
    let mut out: Vec<(Kind, &str)> = all(Kind::Room, &story.rooms).collect();
    out.extend(story.rooms.values().flat_map(|r| all(Kind::Object, &r.objects)));
    out.extend(all(Kind::Actor, &story.actors));
    out.extend(all(Kind::Item, &story.items));
    out.extend(all(Kind::Talk, &story.talks));
    out.extend(all(Kind::Script, &story.scripts));
    out.extend(all(Kind::Var, &story.vars));
    out.extend(story.verbs.iter().map(|v| (Kind::Verb, v.id.as_str())));
    out
}

/// Things that are allowed but probably not meant: rooms nobody can reach, items nobody can get, words nobody can hear.
///
/// A place counts as reachable when some way leads there, whatever its conditions are.
pub fn warnings(story: &Story) -> Vec<String> {
    let mut reach = Reach { heroes: BTreeSet::from([story.hero.clone()]), ..Default::default() };
    // Whoever is made the hero anywhere brings the player along.
    every_block(story, &mut |block| {
        each(block, &mut |s| {
            if let Stmt::Hero(who) = s {
                reach.heroes.insert(who.clone());
            }
        })
    });
    let mut todo: Vec<&Block> = vec![&story.start];
    todo.extend(story.fallback.values().flatten());
    while let Some(block) = todo.pop() {
        let mut next = Vec::new();
        each(block, &mut |s| reach.statement(s, &mut next));
        while let Some((kind, name)) = next.pop() {
            if !reach.seen.insert((kind, name.clone())) {
                continue;
            }
            match kind {
                Kind::Room => {
                    let Some(room) = story.rooms.get(&name) else { continue };
                    todo.extend([&room.enter, &room.leave]);
                    todo.extend(room.objects.values().flat_map(|o| &o.answers).map(|a| &a.body));
                    next.extend(room.objects.values().filter_map(|o| o.exit.as_ref()).map(|e| (Kind::Room, e.room.clone())));
                }
                Kind::Actor => todo.extend(story.actors.get(&name).iter().flat_map(|a| &a.answers).map(|a| &a.body)),
                Kind::Item => todo.extend(story.items.get(&name).iter().flat_map(|i| &i.answers).map(|a| &a.body)),
                Kind::Script => todo.extend(story.scripts.get(&name)),
                Kind::Talk => {
                    let Some(talk) = story.talks.get(&name) else { continue };
                    todo.push(&talk.open);
                    todo.extend(talk.options.iter().map(|c| &c.body));
                }
                _ => {}
            }
        }
    }

    let mut out = Vec::new();
    let lost = |kind, name: &Name| !reach.seen.contains(&(kind, name.clone()));
    for room in story.rooms.keys().filter(|n| lost(Kind::Room, n)) {
        out.push(format!("room `{room}`: no way leads there"));
    }
    for actor in story.actors.keys().filter(|n| lost(Kind::Actor, n)) {
        out.push(format!("actor `{actor}`: is never put in a room"));
    }
    for item in story.items.keys().filter(|n| lost(Kind::Item, n)) {
        out.push(format!("item `{item}`: nobody can get it"));
    }
    for talk in story.talks.keys().filter(|n| lost(Kind::Talk, n)) {
        out.push(format!("talk `{talk}`: is never started"));
    }
    for script in story.scripts.keys().filter(|n| lost(Kind::Script, n)) {
        out.push(format!("script `{script}`: is never run"));
    }
    if !reach.ends {
        out.push("the story has no `end story` that can be reached".into());
    }
    used(story, &mut out);
    places(story, &mut out);
    exits(story, &reach.heroes, &mut out);
    talks(story, &mut out);
    for (place, block, talks) in blocks(story) {
        rest(&place, block, talks, &mut out);
    }
    answers(story, &mut out);

    let look =
        |of: &str, answers: &[Answer]| (!answers.iter().any(|a| a.verb == "look")).then(|| format!("`{of}`: has no answer to `look`"));
    if story.verbs.iter().any(|v| v.id == "look") {
        out.extend(story.actors.iter().filter_map(|(id, a)| look(id, &a.answers)));
        out.extend(story.items.iter().filter_map(|(id, i)| look(id, &i.answers)));
        out.extend(story.rooms.values().flat_map(|r| &r.objects).filter_map(|(id, o)| look(id, &o.answers)));
    }
    for verb in &story.verbs {
        if !story.fallback.contains_key(&verb.id) {
            out.push(format!("verb `{}`: has no `fallback`", verb.id));
        }
    }
    // Missing translations: the game shows the text of the files then, so they are said here, not faults.
    out.extend(crate::lang::warnings(story));
    out
}

#[derive(Default)]
struct Reach {
    heroes: BTreeSet<Name>,
    seen: BTreeSet<(Kind, Name)>,
    ends: bool,
}

impl Reach {
    fn statement(&mut self, statement: &Stmt, next: &mut Vec<(Kind, Name)>) {
        match statement {
            Stmt::Put { who, room, .. } => {
                next.push((Kind::Actor, who.clone()));
                if self.heroes.contains(who) {
                    next.push((Kind::Room, room.clone()));
                }
            }
            Stmt::Get(item) => next.push((Kind::Item, item.clone())),
            Stmt::Start(script) | Stmt::Call(script) => next.push((Kind::Script, script.clone())),
            Stmt::Talk(talk) => next.push((Kind::Talk, talk.clone())),
            Stmt::End => self.ends = true,
            _ => {}
        }
    }
}

/// Exits whose plain click has an answer that leads nobody out.
fn exits(story: &Story, heroes: &BTreeSet<Name>, out: &mut Vec<String>) {
    for (id, o) in story.rooms.values().flat_map(|r| &r.objects).filter(|(_, o)| o.exit.is_some()) {
        let answer = o.default_verb.as_ref().and_then(|v| o.answers.iter().find(|a| a.verb == *v && a.with.is_none()));
        let Some(Answer { verb, body, .. }) = answer else { continue };
        if !does(story, body, &mut |s| matches!(s, Stmt::Put { who, .. } if heroes.contains(who)) || *s == Stmt::End) {
            out.push(format!("exit `{id}`: a plain click does `on {verb}`, which never puts the hero anywhere, so nobody gets out"));
        }
    }
}

/// Talks that nobody gets out of, and rooms in space whose scripts turn a view that stands still.
fn talks(story: &Story, out: &mut Vec<String>) {
    for (id, talk) in &story.talks {
        let ends = |c: &Choice| does(story, &c.body, &mut |s| matches!(s, Stmt::EndTalk | Stmt::Talk(_) | Stmt::End));
        let always = |c: &&Choice| !c.once && c.when.is_none();
        // One whose options are all gone some day ends by itself.
        if talk.options.iter().any(|c| !c.once) && !talk.options.iter().filter(always).any(ends) {
            out.push(format!("talk `{id}`: has no option that is always there and ends it"));
        }
    }
    for (id, room) in story.rooms.iter().filter(|(_, r)| r.kind == RoomKind::Space) {
        let answers = room.objects.values().flat_map(|o| &o.answers).map(|a| &a.body);
        if answers.chain([&room.enter, &room.leave]).any(|b| does(story, b, &mut |s| matches!(s, Stmt::Look(Some(_))))) {
            out.push(format!("room `{id}`: `look at` does nothing in a room in space, its camera stands still"));
        }
    }
}

/// Whether a block, or a script it calls, has such a statement anywhere.
fn does<'a>(story: &'a Story, block: &'a [Stmt], found: &mut dyn FnMut(&Stmt) -> bool) -> bool {
    let (mut todo, mut seen, mut yes) = (vec![block], BTreeSet::new(), false);
    while let Some(block) = todo.pop() {
        each(block, &mut |s| {
            yes |= found(s);
            if let Stmt::Call(name) = s
                && seen.insert(name)
            {
                todo.extend(story.scripts.get(name).map(Vec::as_slice));
            }
        });
    }
    yes
}

/// Statements after one that does not go on. `talks`: this is a block of a talk.
fn rest(place: &str, block: &[Stmt], talks: bool, out: &mut Vec<String>) {
    for (i, statement) in block.iter().enumerate() {
        inner(statement).into_iter().for_each(|b| rest(place, b, talks, out));
        let word = match statement {
            Stmt::Return => "return",
            Stmt::End => "end story",
            Stmt::EndTalk if talks => "end talk",
            Stmt::Talk(_) if talks => "talk",
            _ => continue,
        };
        if i + 1 < block.len() {
            out.push(format!("{place}: what stands after `{word}` is never done"));
        }
    }
}

/// Answers that change something, take their time and change something else: a click in between leaves it half done.
fn answers(story: &Story, out: &mut Vec<String>) {
    /// What happened so far: nothing, a change, a pause after a change.
    fn torn(story: &Story, block: &[Stmt], so_far: &mut u8, deep: u8) -> bool {
        for s in block {
            let change = |s: &Stmt| {
                matches!(s, Stmt::Get(_) | Stmt::Lose(_) | Stmt::Set { .. } | Stmt::State { .. } | Stmt::Show(_) | Stmt::Hide(_))
            };
            match s {
                Stmt::Cutscene(body) if !does(story, body, &mut |s| change(s)) => {}
                Stmt::Cutscene(_) => {
                    if *so_far == 2 {
                        return true;
                    }
                    *so_far = 1;
                }
                s if change(s) => {
                    if *so_far == 2 {
                        return true;
                    }
                    *so_far = 1;
                }
                Stmt::Say { .. } | Stmt::Wait(_) | Stmt::Fade { .. } | Stmt::Walk { wait: true, .. } | Stmt::Play { wait: true, .. } => {
                    if *so_far == 1 {
                        *so_far = 2;
                    }
                }
                Stmt::Call(name) if deep < 20 => {
                    if story.scripts.get(name).is_some_and(|b| torn(story, b, so_far, deep + 1)) {
                        return true;
                    }
                }
                _ => {
                    let before = *so_far;
                    for body in inner(s) {
                        let mut then = before;
                        if torn(story, body, &mut then, deep) {
                            return true;
                        }
                        *so_far = then.max(*so_far);
                    }
                }
            }
        }
        false
    }
    let things = story.rooms.values().flat_map(|r| &r.objects).map(|(id, o)| (id, &o.answers));
    let others = story.actors.iter().map(|(id, a)| (id, &a.answers)).chain(story.items.iter().map(|(id, i)| (id, &i.answers)));
    for (id, a) in things.chain(others).flat_map(|(id, list)| list.iter().map(move |a| (id, a))) {
        if torn(story, &a.body, &mut 0, 0) {
            let place = answer_name(id, a);
            out.push(format!("{place}: the next click can cut it off between two changes; put these side by side or in a `cutscene`"));
        }
    }
}

/// Vars that are never read or never changed, items that are good for nothing, hidden objects that never appear.
fn used(story: &Story, out: &mut Vec<String>) {
    let (mut read, mut set, mut shown) = (BTreeSet::new(), BTreeSet::new(), BTreeSet::new());
    let mut note = |expr: &Expr| {
        each_name(expr, &mut |kind, name| {
            read.insert((kind, name.to_string()));
        })
    };
    story.talks.values().flat_map(|t| &t.options).filter_map(|c| c.when.as_ref()).for_each(&mut note);
    every_block(story, &mut |block| {
        each(block, &mut |s| match s {
            Stmt::If { when, .. } | Stmt::While { when, .. } => note(when),
            Stmt::Set { var, to } => {
                note(to);
                set.insert(var.clone());
            }
            Stmt::Show(object) => {
                shown.insert(object.clone());
            }
            _ => {}
        })
    });
    for var in story.vars.keys() {
        if !read.contains(&(Kind::Var, var.clone())) {
            out.push(format!("var `{var}`: is never asked for"));
        }
        if !set.contains(var) {
            out.push(format!("var `{var}`: never changes"));
        }
    }
    let things = story.rooms.values().flat_map(|r| r.objects.values()).map(|o| &o.answers);
    let answers = things.chain(story.actors.values().map(|a| &a.answers)).chain(story.items.values().map(|i| &i.answers));
    let with: BTreeSet<&Name> = answers.flatten().filter_map(|a| a.with.as_ref()).collect();
    for item in story.items.keys() {
        if !with.contains(item) && !read.contains(&(Kind::Item, item.clone())) {
            out.push(format!("item `{item}`: cannot be used on anything"));
        }
    }
    for (id, _) in story.rooms.values().flat_map(|r| &r.objects).filter(|(id, o)| o.hidden && !shown.contains(*id)) {
        out.push(format!("`{id}`: is hidden and never shown"));
    }
}

/// Places to stand that are not on the floor.
fn places(story: &Story, out: &mut Vec<String>) {
    let mut check = |what: String, room: &str, at: Spot| {
        if let Some(r) = story.rooms.get(room)
            && !on_floor(r, at)
        {
            out.push(format!("{what} {},{} is not on the floor of `{room}`", at.x, at.y));
        }
    };
    for (id, room) in &story.rooms {
        for (name, object) in &room.objects {
            check(format!("`{name}`: its `stand`"), id, object.stand);
            if let Some(exit) = &object.exit {
                check(format!("`{name}`: its way out to"), &exit.room, exit.at);
            }
        }
    }
    every_block(story, &mut |block| {
        each(block, &mut |s| {
            if let Stmt::Put { who, room, at, .. } = s {
                check(format!("`put {who} in {room}`:"), room, *at);
            }
        })
    });
}

fn on_floor(room: &Room, at: Spot) -> bool {
    // A point on the very edge is good enough: half a pixel, or two centimetres.
    let near = if room.kind == RoomKind::Flat { 0.5 } else { 0.02 };
    let edge = |p: &Vec<Spot>| edges(p).any(|(a, b)| distance(at, a, b) <= near);
    room.walk.iter().any(|p| inside(p, at) || edge(p)) && !room.holes.iter().any(|h| inside(h, at) && !edge(h))
}

fn edges(polygon: &[Spot]) -> impl Iterator<Item = (Spot, Spot)> {
    polygon.iter().copied().zip(polygon.iter().copied().cycle().skip(1))
}

fn inside(polygon: &[Spot], at: Spot) -> bool {
    edges(polygon).filter(|(a, b)| (a.y > at.y) != (b.y > at.y) && at.x < a.x + (at.y - a.y) / (b.y - a.y) * (b.x - a.x)).count() % 2 == 1
}

fn distance(at: Spot, a: Spot, b: Spot) -> f32 {
    let (dx, dy) = (b.x - a.x, b.y - a.y);
    let along = (((at.x - a.x) * dx + (at.y - a.y) * dy) / (dx * dx + dy * dy).max(1e-9)).clamp(0.0, 1.0);
    (at.x - a.x - along * dx).hypot(at.y - a.y - along * dy)
}

/// Every statement of a block, also those in blocks inside it.
fn each<'a>(block: &'a [Stmt], found: &mut dyn FnMut(&'a Stmt)) {
    for statement in block {
        found(statement);
        inner(statement).into_iter().for_each(|b| each(b, found));
    }
}

/// The blocks inside a statement.
fn inner(statement: &Stmt) -> Vec<&Block> {
    match statement {
        Stmt::If { then, other, .. } => vec![then, other],
        Stmt::While { body, .. } | Stmt::Cutscene(body) => vec![body],
        Stmt::Turns { blocks, .. } | Stmt::Any { blocks, .. } => blocks.iter().collect(),
        _ => vec![],
    }
}

fn answer_name(id: &str, a: &Answer) -> String {
    let with = a.with.as_ref().map_or(String::new(), |w| format!(" with {w}"));
    format!("`{id}`: `on {}{with}`", a.verb)
}

/// Every block of the story, what it is called, and whether it belongs to a talk.
fn blocks(story: &Story) -> Vec<(String, &Block, bool)> {
    let mut out = vec![("`start`".to_string(), &story.start, false)];
    out.extend(story.fallback.iter().flat_map(|(v, list)| list.iter().map(move |b| (format!("`fallback {v}`"), b, false))));
    out.extend(story.scripts.iter().map(|(n, b)| (format!("script `{n}`"), b, false)));
    for (id, talk) in &story.talks {
        out.push((format!("talk `{id}`: `open`"), &talk.open, true));
        out.extend(talk.options.iter().map(|c| (format!("talk `{id}`: option \"{}\"", c.line.text), &c.body, true)));
    }
    for (id, room) in &story.rooms {
        out.push((format!("room `{id}`: `enter`"), &room.enter, false));
        out.push((format!("room `{id}`: `leave`"), &room.leave, false));
    }
    let things = story.rooms.values().flat_map(|r| &r.objects).map(|(id, o)| (id, &o.answers));
    let others = story.actors.iter().map(|(id, a)| (id, &a.answers)).chain(story.items.iter().map(|(id, i)| (id, &i.answers)));
    out.extend(things.chain(others).flat_map(|(id, list)| list.iter().map(move |a| (answer_name(id, a), &a.body, false))));
    out
}

fn every_block<'a>(story: &'a Story, found: &mut dyn FnMut(&'a Block)) {
    blocks(story).into_iter().for_each(|b| found(b.1));
}
