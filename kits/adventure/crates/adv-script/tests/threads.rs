//! Small stories in which several scripts want something at the same moment.
use adv_contract::*;
use adv_core::Game;
use adv_script::*;
use std::sync::Arc;

const PEOPLE: &str = r#"
story "Small" hero nell
verb look "Look"
verb use "Use" joiner "with"
actor nell "Nell" { speed 100 }
actor barnaby "Barnaby" { on use { barnaby: "Here I am." } }
item coin "coin" { }
var told = 0
"#;

fn read(rest: &str) -> Arc<Story> {
    Arc::new(parse(&[("a.adv".into(), format!("{PEOPLE}{rest}"))]).unwrap_or_else(|f| panic!("{f:#?}")))
}

fn click(target: &str) -> Input {
    Input::Act { verb: Some("use".into()), target: target.into(), with: None }
}

fn nell(game: &Game) -> ActorNow {
    game.scene().actors.into_iter().find(|a| a.id == "nell").unwrap()
}

/// All that is said from now on, for so many seconds, and by where the hero stands then.
fn listen(game: &mut Game, seconds: f32) -> Vec<(String, f32)> {
    let mut out: Vec<(String, f32)> = Vec::new();
    for _ in 0..(seconds / 0.05) as u32 {
        for said in game.scene().saying {
            if out.last().is_none_or(|l| l.0 != said.line.text) {
                out.push((said.line.text, nell(game).at.x));
            }
        }
        game.tick(0.05);
    }
    out
}

fn words(said: &[(String, f32)]) -> Vec<&str> {
    said.iter().map(|s| s.0.as_str()).collect()
}

const FLOOR: &str = "walk (0,100) (400,100) (400,180) (0,180)";

#[test]
fn cutscenes_lead_through_several_rooms() {
    let game = |start: &str| {
        let text = format!(
            r#"start {{ {start} }}
            room coach "Coach" flat {{ {FLOOR} enter {{ cutscene {{ wait 1 put nell in quay at 9,150 }} }} }}
            room quay "Quay" flat {{ {FLOOR} enter {{ cutscene {{ nell: "The quay." }} }} }}"#
        );
        Game::new(read(&text), 1)
    };
    for start in ["cutscene { put nell in coach at 5,150 set told to 1 }", "put nell in coach at 5,150 set told to 1"] {
        let mut game = game(start);
        assert_eq!(words(&listen(&mut game, 8.0)), ["The quay."]);
        assert!(!game.scene().locked, "{start}");
        assert!(game.holds(&parse_expr("told is 1")));
    }
}

fn parse_expr(text: &str) -> Expr {
    match parse_steps(&format!("expect {text}")).unwrap().remove(0).1 {
        Step::Expect(e) => e,
        _ => unreachable!(),
    }
}

/// One room with a bell far to the right.
fn bell(more: &str, on_use: &str, room: &str) -> Arc<Story> {
    read(&format!(
        r#"start {{ put barnaby in quay at 200,150 put nell in quay at 10,150 }}
        room quay "Quay" flat {{ {FLOOR} {room}
          object bell "bell" {{ area 290,90,20,20 stand 300,150 on use {{ {on_use} }} }}
        }}
        room shed "Shed" flat {{ {FLOOR} }}
        {more}"#
    ))
}

#[test]
fn an_action_is_answered_at_the_spot() {
    for trouble in ["walk nell to 20,150", "play nell wave", "walk nell to 60,170 nowait"] {
        let mut game = Game::new(bell("", "nell: \"Ding.\"", &format!("enter {{ wait 0.5 {trouble} }}")), 1);
        assert!(game.try_input(click("bell")));
        assert_eq!(listen(&mut game, 12.0), [("Ding.".to_owned(), 300.0)], "{trouble}");
    }
    // Barnaby has gone on when she gets there.
    let mut game = Game::new(bell("", "", "enter { walk barnaby to 380,150 }"), 1);
    assert!(game.try_input(click("barnaby")));
    let said = listen(&mut game, 12.0);
    assert!(said.len() == 1 && said[0].1 > 300.0, "{said:?}");
}

#[test]
fn lines_wait_for_each_other() {
    let side = "enter { wait 3.5 nell: \"Cold here.\" nell: \"Very cold.\" }";
    let mut game = Game::new(bell("", "nell: \"Ding, says the bell, loudly.\" nell: \"Dong.\"", side), 1);
    game.input(click("bell"));
    let said = listen(&mut game, 14.0);
    assert_eq!(words(&said), ["Ding, says the bell, loudly.", "Dong.", "Cold here.", "Very cold."]);
    // A script that the action waits for may speak all the same.
    let mut game = Game::new(
        bell(
            "script echo { barnaby: \"Who rings?\" nell: \"I do.\" set told to 1 }",
            "cutscene { start echo while told is 0 { wait 0.1 } } nell: \"Good.\"",
            "",
        ),
        1,
    );
    game.input(click("bell"));
    assert_eq!(words(&listen(&mut game, 14.0)), ["Who rings?", "I do.", "Good."]);
}

#[test]
fn nobody_takes_the_stage_from_a_cutscene_or_a_leave() {
    let tide = "script tide { wait 4 put nell in shed at 50,150 }";
    let mut game = Game::new(bell(tide, "cutscene { wait 3 get coin nell: \"Mine.\" }", "enter { start tide }"), 1);
    game.input(click("bell"));
    assert_eq!(words(&listen(&mut game, 12.0)), ["Mine."]);
    assert_eq!((game.scene().room.as_str(), game.scene().items.len()), ("shed", 1));

    let mut game = Game::new(bell("", "put nell in shed at 50,150", "leave { set told to told + 1 wait 1 set told to told + 1 }"), 1);
    game.input(click("bell"));
    while !game.scene().locked {
        game.tick(0.05);
    }
    assert!(!game.try_input(Input::Go(Spot { x: 20.0, y: 150.0 })), "she is as good as gone");
    listen(&mut game, 2.0);
    assert!(game.scene().room == "shed" && game.holds(&parse_expr("told is 2")));
}

#[test]
fn a_save_fits_after_an_answer_was_written_above() {
    let old = "on look { nell: \"A bell.\" }";
    let story = |answers: &str| {
        let bell = format!("object bell \"bell\" {{ area 1,1,9,9 stand 12,150 {answers} on use {{ nell: \"Ding.\" nell: \"Dong.\" }} }}");
        read(&format!("start {{ put nell in quay at 10,150 }} room quay \"Quay\" flat {{ {FLOOR} {bell} }}"))
    };
    let mut game = Game::new(story(old), 1);
    game.input(click("bell"));
    game.tick(0.5);
    let saved = game.save();
    let mut later = Game::load(story("on use with coin { }").clone(), &saved).unwrap();
    assert_eq!(words(&listen(&mut later, 5.0)), ["Ding.", "Dong."]);
    let mut later = Game::load(story(&format!("on use with coin {{ }} {old}")), &saved).unwrap();
    assert_eq!(words(&listen(&mut later, 5.0)), ["Ding.", "Dong."]);
    let gone = read(&format!(
        "start {{ put nell in quay at 1,150 }} room quay \"Quay\" flat {{ {FLOOR} object bell \"bell\" {{ area 1,1,9,9 stand 12,150 {old} }} }}"
    ));
    assert_eq!(Game::load(gone, &saved).err().unwrap(), "the story has changed since in room quay, object bell, which was running");
}
