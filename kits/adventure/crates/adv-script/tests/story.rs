use adv_contract::*;
use adv_script::*;
use std::path::PathBuf;

/// The folder `name` of `story`. Where `story` and `assets` are: the folder in ADVENTURE_HOME, or the kit itself.
fn folder(name: &str) -> PathBuf {
    std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from).join("story").join(name)
}

fn faults(text: &str) -> Vec<String> {
    parse(&[("a.adv".into(), text.into())]).err().unwrap_or_default().iter().map(Fault::to_string).collect()
}

/// A story that ships has no faults and nothing out of reach, and its lists of steps speak of things it has.
fn sound(name: &str, lists: &[&str]) -> Story {
    let mut files = Vec::new();
    for entry in std::fs::read_dir(folder(name)).unwrap() {
        let path = entry.unwrap().path();
        if path.extension().is_some_and(|e| e == "adv") {
            files.push((path.file_name().unwrap().to_string_lossy().into_owned(), std::fs::read_to_string(&path).unwrap()));
        }
    }
    let lang = folder(name).join("lang");
    if lang.is_dir() {
        for entry in std::fs::read_dir(&lang).unwrap() {
            let path = entry.unwrap().path();
            let file = path.file_name().unwrap().to_string_lossy().into_owned();
            files.push((format!("lang/{file}"), std::fs::read_to_string(&path).unwrap()));
        }
    }
    let story = parse(&files).unwrap_or_else(|f| panic!("{}", f.iter().map(|f| format!("{f}\n")).collect::<String>()));
    assert_eq!(warnings(&story), Vec::<String>::new());
    for file in lists {
        let steps = parse_steps(&std::fs::read_to_string(folder(name).join(file)).unwrap()).unwrap_or_else(|f| panic!("{file}: {f:#?}"));
        assert_eq!(check_steps(&story, file, &steps), vec![], "{file}");
    }
    story
}

/// One story keeps one style: the first is painted, `space` keeps the other half of the engine in use.
#[test]
fn the_stories_are_sound() {
    let first = sound("first", &["walkthrough.txt", "shots.txt", "looks.txt"]);
    assert_eq!(first.rooms.len(), 3);
    assert!(first.rooms.values().all(|r| r.kind == RoomKind::Flat));
    let space = sound("space", &["shots.txt"]);
    assert!(space.rooms.values().all(|r| r.kind == RoomKind::Space));
}

/// The Christmas story is written in Danish and comes in English too: each list has its own language, and every line has its English.
#[test]
fn the_christmas_story_speaks_two_languages() {
    let xmas = sound("xmas", &["walkthrough.txt", "shots.txt", "walkthrough.en.txt", "shots.en.txt"]);
    assert_eq!(xmas.source_language(), "da");
    assert_eq!(xmas.languages(), vec!["da".to_string(), "en".to_string()]);
    let english = &xmas.texts["en"];
    assert_eq!(english["title"], "The Star on Juniper Square");
    for text in texts(&xmas) {
        assert!(english.contains_key(&text.key), "no English for {}", text.key);
    }
}

/// One of everything the contract knows.
const ALL: &str = r##"
story "All" hero ann
start { put ann in hall at 10,160 right }
verb look "Look" joiner "and"  verb use "Use" joiner "with"
var n = -2  var on = yes  var said = "a \"b\""
fallback look { { ann: "One." } { ann: "Two." } }
actor ann "Ann" { look "ann" color "#ff8000" speed 70 default look }
actor bob "Bob" { }
item cup "cup" { icon "cup" on use with cup { return } }
room hall "Hall" flat {
  look "hall" width 400 walk (0,150) (400,150) (400,180) scale 150:0.8 180:1 hole (1,1) (2,1) (2,2)
  object box "box" { area 1,2,3,4 tall 5 stand 6,160 left look "b" state shut hidden default use
    on look, use with cup, pin { turns { { ann: "x" } } }
  }
  exit out "out" { area 1,2,3,4 stand 6,160 to roof -1.5,2 right }
  enter { while n < 3 and not (on or has cup) { set n to n + 1 - 2 } }
  leave { stop job }
}
item pin "pin" { }
room roof "Roof" space { walk (-3,-3) (3,-3) (0,3) camera from 0,3,-7.5 to 0,1,0 fov 40 }
talk chat { open { bob: "Well?" } option "Yes." if visited roof and n > 1 once silent { end talk } }
script job {
  walk ann to 5,5 walk bob to box nowait face ann back play ann take hold nowait
  get cup lose cup if state box is not shut { } else if ann in roof { } else { hero bob }
  any { { } { } } remove bob state box to open show box hide box wait 0.5 cutscene { }
  start job call job talk chat sound bong music tune music off look at 5 look at 5,6 look at hero
  fade out 1 fade in 0.5 end story
}
"##;

#[test]
fn the_whole_language_is_read() {
    let story = parse(&[("all.adv".into(), ALL.into())]).unwrap_or_else(|f| panic!("{f:#?}"));
    let text = |t: &str| Expr::Is(Value::Text(t.into()));
    let two = |a, op, b| Expr::Two { a: Box::new(a), op, b: Box::new(b) };
    let script = &story.scripts["job"];
    assert_eq!(script.len(), 26);
    assert_eq!(script[1], Stmt::Walk { who: "bob".into(), to: Place::Near("box".into()), wait: false });
    assert_eq!(script[3], Stmt::Play { who: "ann".into(), clip: "take".into(), hold: true, wait: false });
    let Stmt::If { when, other, .. } = &script[6] else { panic!() };
    assert_eq!(*when, two(Expr::StateOf("box".into()), Op::Differs, text("shut")));
    assert!(matches!(&other[0], Stmt::If { when: Expr::In { .. }, other, .. } if other.len() == 1));
    assert_eq!(script[19], Stmt::Music(None));
    assert_eq!(script[20], Stmt::Look(Some(Spot { x: 5.0, y: 0.0 })));
    assert_eq!(script[22], Stmt::Look(None));

    let hall = &story.rooms["hall"];
    assert_eq!((hall.width, hall.walk[0].len(), hall.holes.len(), hall.scale.len()), (400.0, 3, 1, 2));
    let Stmt::While { when, body } = &hall.enter[0] else { panic!() };
    assert!(matches!(when, Expr::Two { op: Op::And, .. }));
    // Read from the left: (n + 1) - 2.
    let sum = two(Expr::Var("n".into()), Op::Plus, Expr::Is(Value::Number(1)));
    assert_eq!(body[0], Stmt::Set { var: "n".into(), to: two(sum, Op::Minus, Expr::Is(Value::Number(2))) });

    let hole = &hall.objects["box"];
    assert_eq!((hole.facing, hole.hidden, hole.state.as_str(), hole.answers.len()), (Facing::Left, true, "shut", 4));
    let Stmt::Turns { blocks, .. } = &hole.answers[0].body[0] else { panic!() };
    let Stmt::Say { line, .. } = &blocks[0][0] else { panic!() };
    assert_eq!(line.key, "hall.box.look.with.cup.1");
    assert_eq!(hall.objects["out"].exit.as_ref().unwrap().at, Spot { x: -1.5, y: 2.0 });
    assert_eq!(story.rooms["roof"].camera.unwrap().from, [0.0, 3.0, -7.5]);
    assert_eq!((story.actors["ann"].color, &story.vars["n"]), (0xff8000, &Value::Number(-2)));
    let option = &story.talks["chat"].options[0];
    assert!(option.once && option.silent && option.when.is_some());
    assert_eq!(story.fallback["look"].len(), 2);
}

/// Every fault is found in one go, at its own line, and one mistake does not hide or cause others.
#[test]
fn faults_have_the_right_lines() {
    let broken = r#"story "Broken" hero ann
start { put ann in hal at 1,160 }
verb look "Look"
var n = 0
var open = no
actor ann "Ann" { look "ann" speeed 4 }
item cup "cup" { }
room hall "Hall" flat {
  walk (0,150) (320,150) (320,180)
  object box "box" {
    area 1,2,3  stand 5,160
    area 1,2,3,4
    state shut
    on look {
      wlak ann to 3,3
      ann "No colon."
      if state box is shutt { ann: "x" } else { ben: "y" }
      set n to yes
      walk ann to
      get box
      if n { }
      ann: "Never closed.
    }
  }
  object box "again" { area 1,2,3,4 stand 5,160 on look { ann: "x"
  }
  exit door "door" { area 1,2,3,4 stand 5,160 }
}
}
talk t { option "a" twice { }
option "b" { talk u } }
"#;
    let found = faults(broken);
    let wanted = [
        "a.adv:2: there is no room `hal`, did you mean `hall`?",
        "a.adv:6: an actor has no `speeed`, did you mean `speed`?",
        "a.adv:11: expected `,` in an area `x,y,w,h`, found `stand`",
        "a.adv:15: `wlak` is nothing one can do, did you mean `walk`?",
        "a.adv:16: a `:` is missing after `ann`",
        "a.adv:17: there is no actor `ben`",
        "a.adv:17: `box` never gets the state `shutt`, did you mean `shut`?",
        "a.adv:18: `n` holds a number, this is yes or no",
        "a.adv:19: a place, an object or an actor is missing at the end of this line",
        "a.adv:20: there is no item `box`, that is the name of an object",
        "a.adv:21: a condition must be yes or no, this is a number",
        "a.adv:22: the closing `\"` is missing",
        "a.adv:25: `box` is already the name of the object in a.adv:10",
        "a.adv:27: `exit` cannot stand in here: a `}` is missing before it, for the `{` in line 25",
        "a.adv:27: the exit `door` leads nowhere: `to room x,y` is missing",
        "a.adv:29: there is a `}` too many",
        "a.adv:30: expected `once`, `silent`, `if` or `{`, found `twice`",
        "a.adv:31: there is no talk `u`",
    ];
    for line in &found {
        assert!(wanted.contains(&line.as_str()), "not wanted: {line}\nall: {found:#?}");
    }
    for line in wanted {
        assert!(found.iter().any(|f| f == line), "missing: {line}\nall: {found:#?}");
    }
    assert!(found.is_sorted_by_key(|f| f.split(':').nth(1).unwrap().parse::<usize>().unwrap()));

    let unclosed = faults("story \"A\" hero ann\nactor ann \"Ann\" {\n  on look {\n    ann: \"x\"\n");
    assert!(unclosed.contains(&"a.adv:3: the `{` in this line is never closed".to_string()), "{unclosed:#?}");
}

/// Accepted without a word once, and then nothing happened in the game.
#[test]
fn faults_that_would_only_be_seen_in_the_game() {
    let text = ALL.replace(" joiner \"and\"", "").replace("speed 70", "speed 0").replace("fov 40", "fov 0");
    let text = text.replace("cutscene { }", "if on is \"yes\" { } if n is yes { } if n and on { } set said to said + \"!\"");
    let found = faults(&text.replace("actor bob", "item 2nd \"b\" { } actor bob"));
    let wanted = [
        "a.adv:7: `0` cannot be a speed, it must be more than 0",
        "a.adv:8: `2nd`: a name cannot begin with a digit",
        "a.adv:13: the verb `look` has no `joiner`, so `on look with cup` can never happen",
        "a.adv:20: `fov 0`: the angle must be more than 0 and less than 180, 30 to 60 is usual",
        "a.adv:25: yes or no is compared with a text",
        "a.adv:25: a number is compared with yes or no",
        "a.adv:25: `and` is for what is yes or no, this is a number",
        "a.adv:25: `+` is for numbers, this is a text",
    ];
    assert_eq!(found, wanted);
    // One mistake, one fault.
    let one = |from: &str, to: &str| faults(&ALL.replace(from, to));
    assert_eq!(one("area 1,2,3,4 tall", "aera 1,2,3,4 tall"), ["a.adv:12: an object has no `aera`, did you mean `area`?"]);
    assert_eq!(one("\"Hall\" flat", "\"Hall\""), ["a.adv:10: expected `flat` or `space`, found `{`"]);
    assert_eq!(one("start { put", "strat { put"), ["a.adv:3: `strat` cannot stand here, did you mean `start`?"]);
    assert!(parse(&[("a.adv".into(), ALL.replace("150:0.8", "-2:0.8 -1:0.9"))]).is_ok());
    // Lines in two files never share a key.
    let more = |n: &str| (format!("{n}.adv"), format!("fallback look {{ {{ ann: \"{n}\" }} }}"));
    let story = parse(&[("all.adv".into(), ALL.into()), more("b"), more("c")]).unwrap();
    let keys: Vec<_> =
        story.fallback["look"].iter().map(|b| if let Stmt::Say { line, .. } = &b[0] { &line.key } else { panic!() }).collect();
    assert_eq!(keys, ["fallback.look.1", "fallback.look.2", "fallback.look.3", "fallback.look.4"]);
}

#[test]
fn warnings_name_what_nobody_can_reach() {
    let story = parse(&[("a.adv".into(), ALL.replace("to roof", "to hall").replace("get cup", ""))]).unwrap();
    let warned = warnings(&story).join("\n");
    assert!(warned.contains("room `roof`: no way leads there"), "{warned}");
    assert!(warned.contains("item `cup`: nobody can get it"), "{warned}");
    let text = ALL.replace("once silent { end talk }", "{ ann: \"I stay.\" return bob: \"What?\" }");
    let text = text.replace("to roof -1.5,2 right }", "to roof -1.5,2 right default use on use { get cup ann: \"Mine.\" lose cup } }");
    let warned = warnings(&parse(&[("a.adv".into(), text)]).unwrap());
    for wanted in [
        "talk `chat`: has no option that is always there and ends it",
        "talk `chat`: option \"Yes.\": what stands after `return` is never done",
        "exit `out`: a plain click does `on use`, which never puts the hero anywhere, so nobody gets out",
        "`out`: `on use`: the next click can cut it off between two changes; put these side by side or in a `cutscene`",
    ] {
        assert!(warned.iter().any(|w| w == wanted), "missing: {wanted}\nall: {warned:#?}");
    }
}

#[test]
fn steps_are_read() {
    let steps =
        parse_steps("go 10 20 # there\n\nuse lens with glass\nclick bell\nchoose Yes, #2 sir.  # so\nexpect n > 1\nshot a-b\n").unwrap();
    assert_eq!(steps[1], (3, Step::Act { verb: Some("use".into()), target: "lens".into(), with: Some("glass".into()) }));
    assert_eq!(steps[2], (4, Step::Act { verb: None, target: "bell".into(), with: None }));
    assert_eq!(steps[3].1, Step::Choose("Yes, #2 sir.".into()));
    assert_eq!(steps.len(), 6);
    let faults = parse_steps("go 1\nwait x\nexpect n >\n").unwrap_err();
    assert_eq!(faults.iter().map(|f| f.line).collect::<Vec<_>>(), [1, 2, 3]);
}
