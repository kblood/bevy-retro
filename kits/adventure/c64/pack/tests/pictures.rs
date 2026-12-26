//! What the pictures of a game become, seen as the C64 shows them.

use adv_view::pixels::{Pic, Rect, ink};
use ami_pack::story::Names;
use c64_pack::{
    hand,
    look::{COLOURS, HIGH, PEPTO, WIDE},
    paint,
    preview::{self, Console},
    sheet,
    show::{self, Game},
};
use std::path::{Path, PathBuf};

fn home() -> PathBuf {
    std::env::var_os("ADVENTURE_HOME").map_or_else(|| Path::new(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from)
}
/// A folder of its own for each test.
fn folder(name: &str) -> PathBuf {
    let dir = std::env::temp_dir().join(format!("c64-pictures-{name}-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    dir
}

/// Every room in every state looks in the finished cartridge as the converter says, and nothing has more colours than it may.
fn same_in_the_cartridge(game: &str) {
    let story = c64_pack::read_story(&home().join("story").join(game)).unwrap();
    let assets = home().join("assets");
    let (crt, _) = c64_pack::cartridge(&story, &assets).unwrap();
    let console = Console::new(&crt).unwrap();
    let mut made = Game::new(&story, &assets);
    let names = Names::new(&story);
    let rooms = made.rooms(None);
    assert_eq!(rooms.len(), story.rooms.len());
    for room in &rooms {
        for shot in &room.shots {
            assert!(console.room(&names, &room.id, shot.left, &shot.states).as_ref() == Some(&shot.c64), "{}", shot.name);
            assert!(room.hand || shot.broken.is_empty(), "{}", shot.name);
        }
    }
    let to = folder(game);
    preview::write(&story, &crt, &to).unwrap();
    for name in story.rooms.keys().map(|r| format!("{r}-0.png")).chain(story.actors.keys().map(|a| format!("{a}.png"))) {
        assert!(to.join(&name).is_file(), "{name}");
    }
    std::fs::remove_dir_all(to).unwrap();
}
#[test]
fn the_first_game_looks_the_same_in_the_cartridge() {
    same_in_the_cartridge("first");
}
#[test]
fn a_game_in_two_languages_looks_the_same_in_the_cartridge() {
    same_in_the_cartridge("xmas");
}

/// The quay scrolls: the programs that the player runs bring every column onto the screen as it is when drawn anew.
#[test]
fn a_wide_room_scrolls_column_by_column() {
    let story = c64_pack::read_story(&home().join("story/first")).unwrap();
    let assets = home().join("assets");
    let (crt, told) = c64_pack::cartridge(&story, &assets).unwrap();
    println!("{:?}", told.sizes.iter().filter(|s| s.0.contains("quay") || s.0.contains("banks")).collect::<Vec<_>>());
    println!("{:?}", told.warnings.iter().filter(|w| w.contains("quay")).collect::<Vec<_>>());
    // Two variants (the lighthouse), 40 steps from end to end and back, two places of the far layer.
    assert_eq!(Console::new(&crt).unwrap().walk(&Names::new(&story), "quay").unwrap(), 160);
    let rooms = Game::new(&story, &assets).rooms(Some("quay"));
    let scroll = rooms[0].scroll.as_ref().unwrap();
    assert_eq!(scroll.far.iter().map(String::as_str).collect::<Vec<_>>(), ["gannets", "lighthouse"]);
    assert_eq!(rooms[0].shots.iter().filter(|s| s.other.is_none()).map(|s| s.left).collect::<Vec<_>>(), [0, 80, 160]);
}

/// Black with a wall of grey, and `more` on it.
fn drawn(more: &[(Rect, usize)]) -> Pic {
    let mut pic = Pic::new(WIDE as i32, HIGH as i32);
    pic.fill(ink(COLOURS[0]));
    pic.rect(Rect::new(0, 16, 160, 104), ink(COLOURS[15]));
    more.iter().for_each(|(r, c)| pic.rect(*r, ink(COLOURS[*c])));
    pic
}
fn dots(pic: &Pic) -> Vec<u8> {
    hand::grid(pic).0.dots.into_iter().map(Option::unwrap).collect()
}
/// The bakery with pictures of its own for the C64.
fn bakery(name: &str, files: &[(&str, &Pic)]) -> PathBuf {
    let assets = folder(name);
    let to = assets.join("rooms/bakery");
    std::fs::create_dir_all(to.join("c64")).unwrap();
    for f in std::fs::read_dir(home().join("assets/rooms/bakery")).unwrap().map(|f| f.unwrap().path()).filter(|p| p.is_file()) {
        std::fs::copy(&f, to.join(f.file_name().unwrap())).unwrap();
    }
    files.iter().for_each(|(name, pic)| pic.save(&to.join("c64").join(name)).unwrap());
    assets
}

#[test]
fn a_drawn_room_is_taken_dot_for_dot() {
    let oven = Rect::new(30, 60, 30, 50);
    let star = Rect::new(105, 60, 7, 11);
    let base = drawn(&[(oven, 6), (star, 1)]);
    let lit = drawn(&[(oven, 6), (star, 1), (Rect::new(37, 71, 9, 13), 7)]);
    let gone = drawn(&[(oven, 6)]);
    let assets = bakery("drawn", &[("base.png", &base), ("oven-lit.png", &lit), ("cutters-empty.png", &gone)]);
    let story = c64_pack::read_story(&home().join("story/xmas")).unwrap();
    let mut game = Game::new(&story, &assets);
    let rooms = game.rooms(Some("bakery"));
    assert!(game.told.faults.is_empty(), "{:?}", game.told.faults);
    assert!(rooms[0].hand);
    let shot = |name: &str| rooms[0].shots.iter().find(|s| s.name == name).unwrap_or_else(|| panic!("no {name}"));
    assert!(shot("bakery").c64 == dots(&base));
    assert!(shot("bakery-oven-lit").c64 == dots(&lit));
    // The PC has no picture for this one.
    assert!(shot("bakery-cutters-empty").c64 == dots(&gone));
    assert!(rooms[0].shots.iter().all(|s| s.broken.is_empty()));
    // Both at once: each changes only what is its own.
    let both = [("oven", "lit"), ("cutters", "empty")].map(|(o, s)| (o.to_owned(), s.to_owned())).to_vec();
    let want = drawn(&[(oven, 6), (Rect::new(37, 71, 9, 13), 7)]);
    assert!(rooms[0].seen(0, &both).0 == dots(&want));
    std::fs::remove_dir_all(assets).unwrap();
}

#[test]
fn a_cell_with_too_many_colours_is_told_with_its_place() {
    // Beside the wall and the black, in the cell at 40, 40: three more.
    let wrong =
        drawn(&[(Rect::new(40, 40, 1, 2), 2), (Rect::new(41, 40, 1, 2), 5), (Rect::new(42, 40, 1, 2), 6), (Rect::new(43, 40, 1, 2), 0)]);
    let (_, faults, broken) = paint::check(&wrong, WIDE, None);
    assert_eq!((faults.len(), broken.len()), (1, 1), "{faults:?}");
    let assets = bakery("broken", &[("base.png", &wrong)]);
    let story = c64_pack::read_story(&home().join("story/xmas")).unwrap();
    let to = assets.join("look");
    let report = show::look(&story, &assets, Some("bakery"), &to).unwrap();
    let shot = &report.rooms[0].shots[0];
    assert_eq!(
        shot.broken.iter().map(|b| (b.column, b.row)).collect::<Vec<_>>(),
        broken.iter().map(|b| (b.column, b.row)).collect::<Vec<_>>()
    );
    assert_eq!((shot.broken[0].column, shot.broken[0].row), (10, 5));
    assert!(to.join("bakery-marked.png").is_file() && to.join("bakery-pc.png").is_file());
    let read: serde_json::Value = serde_json::from_slice(&std::fs::read(to.join("report.json")).unwrap()).unwrap();
    assert_eq!(read["rooms"][0]["shots"][0]["broken"][0]["column"], 10);
    assert!(read["rooms"][0]["files"].as_array().unwrap().iter().any(|f| f["name"] == "cutters-empty" && f["there"] == false));
    // The PC's shapes say nothing about a drawn room; how much a state changes does, and where things can be clicked.
    assert!(shot.clear.is_empty() && shot.dots.is_none() && shot.things.contains_key("oven"));
    assert!(to.join("bakery-things.png").is_file());
    std::fs::remove_dir_all(assets).unwrap();
}

#[test]
fn a_drawn_room_of_the_wrong_size_is_refused_and_says_what_to_do() {
    let assets = bakery("size", &[("base.png", &Pic::new(320, 180))]);
    let story = c64_pack::read_story(&home().join("story/xmas")).unwrap();
    let mut game = Game::new(&story, &assets);
    assert!(game.rooms(Some("bakery")).is_empty());
    let fault = &game.told.faults[0];
    assert!(fault.contains("320 x 180") && fault.contains("160 x 144") && fault.contains("c64-pack paint"), "{fault}");
    std::fs::remove_dir_all(assets).unwrap();
}

#[test]
fn a_painting_of_any_size_becomes_one_that_passes() {
    // Many colours in one place, large and soft.
    let mut pic = Pic::new(640, 576);
    for (i, d) in pic.dots.iter_mut().enumerate() {
        let (x, y) = (i % 640, i / 640);
        *d = [(x * 255 / 640) as u8, (y * 255 / 576) as u8, ((x + y) % 256) as u8, 255];
    }
    let done = paint::paint(&pic, &options());
    assert_eq!(done.inks.list, None);
    assert!(done.warnings.iter().any(|w| w.contains("not in the sixteen colours")), "{:?}", done.warnings);
    let (_, faults, _) = paint::check(&paint::picture(&done.dots, done.wide), WIDE, None);
    assert!(faults.is_empty(), "{faults:?}");
}
fn options() -> paint::Options {
    paint::Options { wide: WIDE, settings: Default::default(), base: None, only: None }
}

#[test]
fn colours_of_another_list_are_taken_by_their_number_and_told() {
    let mut pic = Pic::new(1600, 1440);
    for (c, rgb) in PEPTO.iter().enumerate() {
        pic.rect(Rect::new(c as i32 % 4 * 400, c as i32 / 4 * 360, 400, 360), ink(*rgb));
    }
    let done = paint::paint(&pic, &options());
    assert_eq!(done.inks.list, Some("pepto"));
    for c in 0..16 {
        assert_eq!(done.dots[(c / 4 * 36 + 9) * WIDE + c % 4 * 40 + 20], c as u8);
    }
    assert!(done.warnings.iter().any(|w| w.contains("`pepto`") && w.contains("other shades")), "{:?}", done.warnings);
    // The same in the build's colours is right, and nothing is said.
    let right = paint::picture(&done.dots, done.wide);
    assert!(hand::grid(&right).1.right());
    assert!(paint::paint(&right, &options()).warnings.is_empty());
    assert!(paint::paint(&right, &options()).dots == done.dots);
    // What is shown is what the build has.
    assert_eq!(sheet::shown(&done.dots, WIDE).dots, right.dots);
}

#[test]
fn a_state_differs_from_its_base_only_where_it_may() {
    let base = drawn(&[(Rect::new(30, 60, 30, 50), 6)]);
    // It differs in its box, and by accident elsewhere.
    let state = drawn(&[(Rect::new(30, 60, 30, 50), 6), (Rect::new(36, 64, 12, 16), 7), (Rect::new(120, 40, 12, 16), 2)]);
    let to = paint::Options { base: Some(hand::grid(&base).0), only: Some([56.0, 70.0, 64.0, 60.0]), ..options() };
    let done = paint::paint(&state, &to);
    let want = dots(&drawn(&[(Rect::new(30, 60, 30, 50), 6), (Rect::new(36, 64, 12, 16), 7)]));
    assert!(done.dots == want);
    assert!((4..=9).contains(&done.outside), "{}", done.outside);
    // A picture that has holes already comes out as it is, at any size.
    let holed = paint::over(&done.dots, &hand::grid(&base).0);
    let mut large = Pic::new(640, 576);
    large.dots.iter_mut().enumerate().for_each(|(i, d)| *d = holed.at(i as i32 % 640 / 4, i as i32 / 640 / 4));
    for pic in [&holed, &large] {
        assert!(paint::paint(pic, &to).dots == done.dots);
    }
    // The file has holes where nothing changes, and is right over its base only.
    let (base, over) = (hand::grid(&base).0, paint::over(&done.dots, &hand::grid(&base).0));
    assert_eq!(over.dots.iter().filter(|d| d[3] == 255).count(), 12 * 16);
    assert!(paint::check(&over, WIDE, Some(&base)).1.is_empty());
    assert!(paint::check(&over, WIDE, None).1[0].contains("holes"));
}

#[test]
fn a_game_that_does_not_fit_says_why_and_how_much() {
    let mut story = c64_pack::read_story(&home().join("story/xmas")).unwrap();
    let mut told = c64_pack::Told::default();
    c64_pack::cartridge_told(&story, &home().join("assets"), &mut told).unwrap();
    assert!(told.faults.is_empty() && told.limits.iter().all(|l| l.used <= l.most), "{told:?}");
    assert!(told.limits.iter().any(|l| l.what == "the whole cartridge" && l.used > 6));
    // Each screen of this one is a picture that fills a bank.
    let square = story.rooms.get_mut("square").unwrap();
    square.width = 160.0 * 60.0;
    // Any other than its own: that is drawn for the C64, as wide as one screen.
    square.look = "none".into();
    let mut told = c64_pack::Told::default();
    assert!(c64_pack::cartridge_told(&story, &home().join("assets"), &mut told).is_err());
    assert!(told.faults[0].contains("square 59") && told.faults[0].contains("narrower"), "{:?}", told.faults);
    let full = told.limits.iter().find(|l| l.used > l.most).unwrap();
    assert_eq!((full.what, full.used), ("whole pictures of rooms", 61));
}
