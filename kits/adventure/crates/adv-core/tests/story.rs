//! A small story built by hand, played to its end in several ways.
use adv_contract::*;
use adv_core::{Game, Step, play};
use std::sync::Arc;

fn at(x: f32, y: f32) -> Spot {
    Spot { x, y }
}

fn line(text: &str) -> Line {
    Line { key: String::new(), text: text.into() }
}

fn say(who: &str, text: &str) -> Stmt {
    Stmt::Say { who: who.into(), line: line(text) }
}

fn on(verb: &str, with: Option<&str>, body: Block) -> Answer {
    Answer { verb: verb.into(), with: with.map(Into::into), body }
}

fn set(var: &str, n: i32) -> Stmt {
    Stmt::Set { var: var.into(), to: Expr::Two { a: Box::new(Expr::Var(var.into())), op: Op::Plus, b: num(n) } }
}

fn num(n: i32) -> Box<Expr> {
    Box::new(Expr::Is(Value::Number(n)))
}

fn is(e: Expr, n: Value) -> Expr {
    Expr::Two { a: Box::new(e), op: Op::Same, b: Box::new(Expr::Is(n)) }
}

fn not(e: Expr) -> Expr {
    Expr::Not(Box::new(e))
}

fn walk(who: &str, x: f32, y: f32) -> Stmt {
    Stmt::Walk { who: who.into(), to: Place::Spot(at(x, y)), wait: true }
}

fn act(verb: Option<&str>, target: &str, with: Option<&str>) -> Input {
    Input::Act { verb: verb.map(Into::into), target: target.into(), with: with.map(Into::into) }
}

fn rect(x: f32, y: f32, w: f32, h: f32) -> Vec<Spot> {
    vec![at(x, y), at(x + w, y), at(x + w, y + h), at(x, y + h)]
}

fn object(area: [f32; 4], stand: Spot, answers: Vec<Answer>) -> Object {
    let [x, y, w, h] = area;
    Object { area: Area { x, y, w, h }, stand, facing: Facing::Back, state: "closed".into(), answers, ..Default::default() }
}

/// A yard with a cat that wanders on its own, a gate that wants oil, a guard to talk to, and a hill in space.
fn story() -> Story {
    let yard = Room {
        label: "Yard".into(),
        width: 320.0,
        walk: vec![rect(0.0, 100.0, 320.0, 80.0)],
        holes: vec![rect(140.0, 90.0, 40.0, 60.0)],
        scale: vec![(100.0, 0.5), (180.0, 1.0)],
        objects: [
            (
                "gate".into(),
                Object {
                    default_verb: Some("use".into()),
                    exit: Some(Exit { room: "hill".into(), at: at(0.0, 1.0), facing: Facing::Back }),
                    ..object(
                        [280.0, 60.0, 30.0, 60.0],
                        at(290.0, 120.0),
                        vec![
                            on(
                                "use",
                                Some("oil"),
                                vec![
                                    Stmt::Play { who: "nell".into(), clip: "use".into(), hold: false, wait: true },
                                    Stmt::State { object: "gate".into(), to: "open".into() },
                                    Stmt::Lose("oil".into()),
                                ],
                            ),
                            on(
                                "use",
                                None,
                                vec![Stmt::If {
                                    when: is(Expr::StateOf("gate".into()), Value::Text("open".into())),
                                    then: vec![Stmt::Put {
                                        who: "nell".into(),
                                        room: "hill".into(),
                                        at: at(0.0, 1.0),
                                        facing: Facing::Back,
                                    }],
                                    other: vec![say("nell", "Rusted shut.")],
                                }],
                            ),
                        ],
                    )
                },
            ),
            ("wall".into(), object([0.0, 0.0, 320.0, 100.0], at(20.0, 120.0), vec![])),
        ]
        .into(),
        enter: vec![
            Stmt::If {
                when: not(Expr::Visited("yard".into())),
                then: vec![Stmt::Cutscene(vec![
                    Stmt::Fade { out: false, seconds: 0.5 },
                    walk("nell", 60.0, 140.0),
                    say("nell", "A yard, a guard and a gate."),
                    set("seen", 1),
                ])],
                other: vec![],
            },
            Stmt::Start("cat".into()),
        ],
        leave: vec![Stmt::Stop("cat".into()), set("left", 1)],
        ..Default::default()
    };
    let hill = Room {
        label: "Hill".into(),
        kind: RoomKind::Space,
        walk: vec![rect(-3.0, -3.0, 6.0, 6.0)],
        objects: [("lamp".into(), object([-0.5, -2.5, 1.0, 1.0], at(0.0, -1.0), vec![on("use", None, vec![Stmt::Call("win".into())])]))]
            .into(),
        ..Default::default()
    };
    let choice = |text: &str, once: bool, when: Option<Expr>, body: Block| Choice { line: line(text), when, once, silent: false, body };
    let has = |i: &str| Expr::Has(i.into());
    Story {
        title: "Test".into(),
        language: "en".into(),
        texts: Default::default(),
        hero: "nell".into(),
        start: vec![
            Stmt::Put { who: "tom".into(), room: "yard".into(), at: at(220.0, 160.0), facing: Facing::Left },
            Stmt::Put { who: "cat".into(), room: "yard".into(), at: at(30.0, 170.0), facing: Facing::Left },
            Stmt::Put { who: "nell".into(), room: "yard".into(), at: at(-20.0, 140.0), facing: Facing::Right },
            set("started", 1),
        ],
        verbs: vec![
            Verb { id: "look".into(), label: "Look at".into(), joiner: None },
            Verb { id: "use".into(), label: "Use".into(), joiner: Some("with".into()) },
            Verb { id: "talk".into(), label: "Talk to".into(), joiner: None },
        ],
        vars: ["seen", "left", "started", "paws"].map(|v| (v.into(), Value::Number(0))).into(),
        actors: [
            ("nell".into(), Actor { speed: 70.0, ..Default::default() }),
            ("cat".into(), Actor { speed: 40.0, ..Default::default() }),
            (
                "tom".into(),
                Actor {
                    speed: 50.0,
                    default_verb: Some("talk".into()),
                    answers: vec![on("talk", None, vec![Stmt::Talk("guard".into())])],
                    ..Default::default()
                },
            ),
        ]
        .into(),
        items: [
            ("can".into(), Item::default()),
            (
                "seed".into(),
                Item {
                    answers: vec![on(
                        "use",
                        Some("can"),
                        vec![Stmt::Lose("seed".into()), Stmt::Lose("can".into()), Stmt::Get("oil".into())],
                    )],
                    ..Default::default()
                },
            ),
            ("oil".into(), Item::default()),
        ]
        .into(),
        rooms: [("yard".into(), yard), ("hill".into(), hill)].into(),
        talks: [(
            "guard".into(),
            Talk {
                open: vec![say("tom", "Yes?")],
                options: vec![
                    choice("Have you a can?", true, None, vec![Stmt::Get("can".into()), say("tom", "Here.")]),
                    choice("And seed?", true, Some(has("can")), vec![Stmt::Get("seed".into())]),
                    choice("Bye.", false, None, vec![say("tom", "Bye."), Stmt::EndTalk, set("never", 1)]),
                ],
            },
        )]
        .into(),
        scripts: [
            (
                "cat".into(),
                vec![Stmt::While {
                    when: Expr::Is(Value::Flag(true)),
                    body: vec![
                        Stmt::Any {
                            id: 1,
                            blocks: vec![vec![walk("cat", 30.0, 170.0)], vec![walk("cat", 70.0, 170.0)], vec![walk("cat", 110.0, 175.0)]],
                        },
                        set("paws", 1),
                        Stmt::Wait(0.7),
                    ],
                }],
            ),
            (
                "win".into(),
                vec![Stmt::Cutscene(vec![
                    say("nell", "Light."),
                    Stmt::Turns { id: 2, blocks: vec![vec![say("nell", "Once more.")], vec![Stmt::End]] },
                ])],
            ),
        ]
        .into(),
        fallback: [
            ("look".into(), vec![vec![say("nell", "First.")], vec![say("nell", "Second.")]]),
            ("use".into(), vec![vec![say("nell", "No.")]]),
        ]
        .into(),
    }
}

fn var(name: &str, n: i32) -> Step {
    Step::Expect(is(Expr::Var(name.into()), Value::Number(n)))
}

fn heard(text: &str) -> Step {
    Step::Heard(text.into())
}

fn walkthrough() -> Vec<Step> {
    let has = |i: &str| Expr::Has(i.into());
    vec![
        heard("A yard"),
        var("seen", 1),
        var("started", 1),
        Step::Expect(Expr::Visited("yard".into())),
        Step::Do(act(None, "gate", None)),
        heard("Rusted"),
        Step::Do(act(Some("look"), "wall", None)),
        heard("First."),
        Step::Do(act(Some("look"), "wall", None)),
        heard("Second."),
        Step::Do(act(Some("look"), "tom", None)),
        heard("First."),
        Step::Do(act(None, "tom", None)),
        heard("Yes?"),
        Step::Pick("a can".into()),
        Step::Pick("seed".into()),
        Step::Pick("Bye".into()),
        heard("tom: Bye."),
        // The answer is written at the seed, the player drags it the other way.
        Step::Do(act(None, "can", Some("seed"))),
        Step::Expect(has("oil")),
        Step::Expect(not(has("can"))),
        Step::Do(act(None, "gate", Some("oil"))),
        Step::Expect(not(has("oil"))),
        Step::Do(act(None, "gate", None)),
        Step::Expect(Expr::In { who: "nell".into(), room: "hill".into() }),
        var("left", 1),
        Step::Do(act(Some("use"), "lamp", None)),
        heard("Once more."),
        Step::Do(act(Some("use"), "lamp", None)),
        Step::Ended,
    ]
}

#[test]
fn played_to_its_end() {
    let mut game = Game::new(Arc::new(story()), 7);
    assert_eq!(game.scene().fade, 1.0, "a fade in begins in the dark");
    assert!(game.scene().locked);
    play(&mut game, &walkthrough()).unwrap();
}

/// The same input at the same ticks; `reload` saves and loads before each of them.
fn run(seed: u64, reload: bool) -> (String, Vec<Event>, usize) {
    let story = Arc::new(story());
    let mut game = Game::new(story.clone(), seed);
    let mut events = vec![];
    let mut inputs = walkthrough().into_iter().filter(|s| matches!(s, Step::Do(_) | Step::Pick(_)));
    let mut ticks = 0;
    while !game.scene().ended {
        assert!(ticks < 20_000, "the story does not end");
        if reload {
            let text = game.save();
            let next = Game::load(story.clone(), &text).unwrap();
            assert_eq!(next.scene(), game.scene());
            assert_eq!(next.save(), text, "tick {ticks}");
            game = next;
        }
        // An impatient player: acts as soon as it is allowed, cutting lines short; every seventh step slowly.
        let s = game.scene();
        let ready =
            !s.choices.is_empty() || (!s.locked && s.saying.is_empty() && s.actors.iter().all(|a| a.id != "nell" || a.clip == "stand"));
        if ready && ticks % 7 == 0 {
            match inputs.next() {
                Some(Step::Do(i)) => assert!(game.try_input(i.clone()), "{i:?}"),
                Some(Step::Pick(p)) => {
                    let n = s.choices.iter().position(|c| c.text.contains(&p)).expect(&p);
                    game.input(Input::Choose(n));
                }
                _ => panic!("nothing left to do"),
            }
        }
        game.tick(1.0 / 30.0);
        events.extend(game.events());
        assert_eq!(game.faults(), Vec::<String>::new());
        ticks += 1;
    }
    (game.save(), events, ticks)
}

#[test]
fn saved_and_loaded_at_every_tick() {
    let whole = run(3, false);
    assert_eq!(whole, run(3, false), "same seed, same game");
    assert_eq!(whole, run(3, true), "saving changes nothing");
    assert_ne!(whole.0, run(4, false).0, "another seed, another cat");
}

#[test]
fn walks_round_the_well_and_answers_only_there() {
    let mut game = Game::new(Arc::new(story()), 1);
    play(&mut game, &[]).unwrap();
    game.input(act(Some("use"), "gate", None));
    let mut turned = false;
    while game.scene().actors.iter().any(|a| a.id == "nell" && a.clip == "walk") {
        let nell = game.scene().actors.into_iter().find(|a| a.id == "nell").unwrap();
        assert!(!(nell.at.x > 140.01 && nell.at.x < 179.99 && nell.at.y < 149.99), "in the well: {:?}", nell.at);
        assert!(game.scene().saying.is_empty(), "spoke on the way");
        turned |= nell.at.y > 149.0;
        game.tick(0.02);
    }
    let nell = game.scene().actors.into_iter().find(|a| a.id == "nell").unwrap();
    assert!(turned);
    assert_eq!((nell.at, nell.facing), (at(290.0, 120.0), Facing::Back));
    assert_eq!(nell.scale, 0.625);
    assert_eq!(game.scene().saying[0].line.text, "Rusted shut.");
    // The next action ends the line at once.
    game.input(Input::Go(at(1000.0, 170.0)));
    assert!(game.scene().saying.is_empty());
    game.tick(10.0);
    let nell = game.scene().actors.into_iter().find(|a| a.id == "nell").unwrap();
    assert_eq!(nell.at, at(320.0, 170.0));
    assert_eq!(game.hit(at(290.0, 80.0)).as_deref(), Some("gate"), "the smaller object lies on top");
    assert_eq!(game.hit(at(220.0, 130.0)).as_deref(), Some("tom"));
    assert_eq!(game.hit(at(320.0, 160.0)), None, "the hero is not in the way");
}

#[test]
fn a_skipped_cutscene_ends_as_a_watched_one() {
    let mut skipped = Game::new(Arc::new(story()), 1);
    assert!(!skipped.try_input(Input::Go(at(200.0, 170.0))), "one can only watch");
    assert!(skipped.try_input(Input::SkipScene));
    let mut watched = Game::new(Arc::new(story()), 1);
    while watched.scene().locked {
        watched.tick(0.05);
    }
    assert!(!skipped.events().iter().any(|e| matches!(e, Event::Said(_))));
    let (a, b) = (skipped.scene(), watched.scene());
    assert_eq!((a.actors, a.locked, a.fade, a.saying), (b.actors, false, 0.0, vec![]));
    play(&mut skipped, &[var("seen", 1), var("started", 1)]).unwrap();
    assert!(!skipped.try_input(Input::SkipScene));
}

#[test]
fn faults_are_told_and_do_not_hang() {
    let mut s = story();
    let forever = |body| Stmt::While { when: Expr::Is(Value::Flag(true)), body };
    s.scripts.insert("win".into(), vec![Stmt::Cutscene(vec![forever(vec![set("left", 1)])])]);
    s.rooms.get_mut("yard").unwrap().objects.get_mut("wall").unwrap().answers = vec![on("use", None, vec![Stmt::Call("win".into())])];
    let mut game = Game::new(Arc::new(s.clone()), 1);
    let e = play(&mut game, &[Step::Do(act(Some("use"), "wall", None))]).unwrap_err();
    assert!(e.contains("script win") && e.contains("without waiting"), "{e}");
    assert!(!game.scene().locked, "the game goes on");
    // A cutscene that waits forever can not be skipped, but does not hang either.
    s.scripts.insert("win".into(), vec![Stmt::Cutscene(vec![forever(vec![Stmt::Wait(0.0)])])]);
    let mut game = Game::new(Arc::new(s.clone()), 1);
    play(&mut game, &[Step::Now(act(Some("use"), "wall", None)), Step::Wait(5.0)]).unwrap();
    let text = game.save();
    game.input(Input::SkipScene);
    assert!(game.faults()[0].contains("does not end"));
    // A save made inside a script that is different now is refused; other changes are welcome.
    s.scripts.insert("win".into(), vec![]);
    let e = Game::load(Arc::new(s.clone()), &text).err().unwrap();
    assert!(e.contains("script win"), "{e}");
    s.scripts.insert("win".into(), vec![Stmt::Cutscene(vec![forever(vec![Stmt::Wait(0.0)])])]);
    s.rooms.get_mut("hill").unwrap().label = "Top".into();
    assert!(Game::load(Arc::new(s), &text).is_ok());
    assert!(Game::load(Arc::new(story()), "{}").is_err());
}

#[test]
fn a_pair_never_gets_the_answer_of_one_alone() {
    let mut game = Game::new(Arc::new(story()), 1);
    let talk = [Step::Do(act(None, "tom", None)), Step::Pick("a can".into()), Step::Pick("seed".into()), Step::Pick("Bye".into())];
    play(&mut game, &talk).unwrap();
    for (target, with) in [("gate", "seed"), ("seed", "gate"), ("can", "gate")] {
        play(&mut game, &[Step::Do(act(Some("use"), target, Some(with))), heard("nell: No.")]).unwrap();
    }
    play(&mut game, &[Step::Do(act(Some("use"), "gate", None)), heard("Rusted")]).unwrap();
}

#[test]
fn told_lengths_and_parts_of_lines() {
    let mut s = story();
    let tap = Stmt::Play { who: "nell".into(), clip: "use".into(), hold: false, wait: true };
    s.rooms.get_mut("yard").unwrap().objects.get_mut("wall").unwrap().answers =
        vec![on("use", None, vec![tap, say("nell", "One. Two. Three.")])];
    let mut game = Game::new(Arc::new(s), 1);
    game.set_parts(|t| t.split_inclusive(". ").map(|p| p.trim().to_owned()).collect());
    game.set_clips("nell", RoomKind::Flat, [("use".into(), 2.0)].into());
    game.set_clips("nell", RoomKind::Space, [("use".into(), 9.0)].into());
    let hero = |s: &Scene, clip: &str| s.actors.iter().any(|a| a.id == "nell" && a.clip == clip);
    let wait = |game: &mut Game, until: &dyn Fn(&Scene) -> bool| {
        let mut time = 0.0;
        while !until(&game.scene()) && time < 60.0 {
            game.tick(0.05);
            time += 0.05;
        }
        time
    };
    wait(&mut game, &|s| !s.locked);
    game.input(act(Some("use"), "wall", None));
    wait(&mut game, &|s| hero(s, "use"));
    let long = wait(&mut game, &|s| !hero(s, "use"));
    assert!((1.9..2.1).contains(&long), "{long}");
    let part = |game: &Game| game.scene().saying.first().map(|s| s.line.text.clone());
    assert_eq!(part(&game).as_deref(), Some("One."));
    game.input(Input::NextLine);
    assert_eq!(part(&game).as_deref(), Some("Two."));
    let long = wait(&mut game, &|s| s.saying.iter().all(|s| s.line.text != "Two."));
    assert!((1.1..1.3).contains(&long), "{long}");
    assert_eq!(part(&game).as_deref(), Some("Three."));
    game.input(Input::NextLine);
    assert_eq!(part(&game), None);
}
