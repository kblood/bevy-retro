//! People drawn for the C64, dot for dot.

use adv_view::{
    art::Art,
    bilingual, home,
    pixels::{Pic, ink},
};
use c64_pack::{
    figure, fine,
    look::{self, COLOURS},
    people::{self, Person},
    preview,
};

type Dots = Vec<Option<u8>>;
fn mirrored(dots: &Dots) -> Dots {
    dots.chunks(dots.len() / 42).flat_map(|r| r.iter().rev().copied()).collect()
}
fn shown(dots: &Dots) -> Dots {
    preview::person(&look::exact(dots))
}

/// Dots by chance that keep the rules: L, M and R for each half.
fn drawn(dice: &mut u32, three: [[u8; 3]; 2]) -> Dots {
    (0..24 * 42)
        .map(|i| {
            let (x, [l, m, r]) = (i % 24, three[i / 24 / 21]);
            let mut may = vec![None, Some(0), Some(10), Some(if x < 12 { l } else { r })];
            if (6..18).contains(&x) {
                may.push(Some(m));
            }
            *dice = dice.wrapping_mul(1_103_515_245).wrapping_add(12_345);
            may[(*dice >> 16) as usize % may.len()]
        })
        .collect()
}
fn pic(dots: &Dots) -> Pic {
    Pic { w: 24, h: 42, dots: dots.iter().map(|d| d.map_or([0; 4], |c| ink(COLOURS[c as usize]))).collect() }
}
const JSON: &[u8] = br#"{"w":24,"h":42,"columns":1,"foot":[12,42],"clips":{"stand_side":{"frames":[0],"fps":1}}}"#;

#[test]
fn what_keeps_the_rules_is_shown_dot_for_dot() {
    let mut dice = 7;
    for n in 0..60u8 {
        let c = |k: u8| ((n as u32 * k as u32 + k as u32) % 16) as u8;
        let dots = drawn(&mut dice, [[c(3), c(5), c(7)], [c(9), c(11), c(13)]]);
        assert!(shown(&dots) == people::single(&dots));
        assert!(shown(&mirrored(&dots)) == people::single(&mirrored(&dots)));
        assert!(figure::check(JSON, &pic(&dots), None).faults.is_empty());
    }
}
#[test]
fn what_breaks_them_is_named() {
    let mut dots: Dots = vec![Some(0); 24 * 42];
    (dots[0], dots[1], dots[2]) = (Some(2), Some(2), Some(5));
    let faults = figure::check(JSON, &pic(&dots), None).faults;
    assert!(
        faults.len() == 1 && faults[0].contains("frame 0 (stand_side), upper half: 2 dots") && faults[0].contains("0-5: red+green"),
        "{faults:?}"
    );
    // Two colours outside, both halves of a body: fine. In the lines of the other half everything is free again.
    (dots[2], dots[23], dots[24 * 21]) = (Some(2), Some(5), Some(7));
    assert!(figure::check(JSON, &pic(&dots), None).faults.is_empty());
    let mut strange = pic(&dots);
    strange.dots[30] = [1, 2, 3, 255];
    strange.dots[31] = [0, 0, 0, 100];
    let faults = figure::check(JSON, &strange, Some(&["talk_side".into()])).faults;
    assert!(
        ["talk_side", "dot 6,1 #010203", "half transparent, the first is dot 7,1"].iter().all(|w| faults.iter().any(|f| f.contains(w))),
        "{faults:?}"
    );
    assert!(!figure::check(&String::from_utf8_lossy(JSON).replace("42]", "41]").into_bytes(), &pic(&dots), None).faults.is_empty());
}

/// Every person of both games: the sheets that `start` makes of them pass, and the packer takes one of them, dot for dot, for the C64 alone.
#[test]
fn a_sheet_beside_the_pictures_is_taken_for_the_c64_alone() {
    let to = std::env::temp_dir().join(format!("c64-figures-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&to);
    let games = [home().join("story/first"), bilingual()].map(|f| c64_pack::read_story(&f).unwrap());
    for (story, actor) in games.iter().flat_map(|s| s.actors.keys().map(move |a| (s, a))) {
        let folder = Art::new(home().join("assets")).figure(story, actor).name.clone();
        let (pcs, mine) = (home().join("assets/actors").join(&folder), to.join("actors").join(&folder));
        std::fs::create_dir_all(mine.join("c64")).unwrap();
        for f in ["sheet.json", "sheet.png"] {
            std::fs::copy(pcs.join(f), mine.join(f)).unwrap();
        }
        let made = figure::start(story, &mut Art::new(&to), actor).unwrap();
        let faults = figure::check(&made.json, &made.sheet, Some(&figure::needs(story, actor))).faults;
        assert!(faults.is_empty(), "{actor}: {faults:?}");
        std::fs::write(mine.join("c64/sheet.json"), &made.json).unwrap();
        made.sheet.save(&mine.join("c64/sheet.png")).unwrap();

        let mut art = Art::new(&to);
        assert_eq!(art.figure(story, actor).name, folder, "the PC's pictures stay the PC's");
        let who = Person::new(story, &mut art, &to, actor).unwrap();
        assert!(who.exact, "{actor}");
        for clip in who.figure.sheet.clips.values() {
            for nr in &clip.frames {
                let sprites = who.sprites(*nr, false);
                assert!(preview::person(&sprites) == people::single(&people::cell(&who.picture(*nr, false).0)));
                assert_eq!(sprites.corner, (-24, -42));
            }
        }
    }
    std::fs::remove_dir_all(to).unwrap();
}

/// The cast in single dots, drawn by art/c64/people/fine/fine.py: every cell comes out as it is drawn, both ways round.
#[test]
fn the_fine_cast_is_shown_dot_for_dot() {
    let cast = home().join("art/c64/people/fine");
    // The kit's own people have no such drawings.
    assert!(cast.is_dir() || std::env::var_os("ADVENTURE_HOME").is_none(), "{}", cast.display());
    for folder in std::fs::read_dir(cast).into_iter().flatten().map(|f| f.unwrap().path()).filter(|f| f.is_dir()) {
        let name = folder.file_name().unwrap().to_string_lossy().into_owned();
        let (json, pic) = (std::fs::read(folder.join("sheet.json")).unwrap(), Pic::load(&folder.join("sheet.png")).unwrap());
        let told = figure::check(&json, &pic, None);
        assert!(told.faults.is_empty(), "{name}: {:?}", told.faults);
        let whole = people::cell(&pic);
        for (nr, zones) in fine::zones(&json).unwrap() {
            let (x0, y0) = (nr as usize % 8 * 48, nr as usize / 8 * 42);
            let dots: Dots = (0..48 * 42).map(|i| whole[(y0 + i / 48) * pic.w as usize + x0 + i % 48]).collect();
            for dots in [mirrored(&dots), dots] {
                let made = fine::sprites(&dots, &zones).unwrap();
                assert!(preview::person(&made) == dots, "{name} {nr}");
                let lines = |c: &fine::Change| c.must - c.may >= fine::SLACK && c.may / 21 == c.must / 21;
                assert!(made.changes.len() <= fine::CHANGES && made.changes.iter().all(lines), "{name} {nr}: {:?}", made.changes);
            }
        }
    }
}
#[test]
fn what_single_dots_can_not_show_is_named() {
    let zones = [[0, 2, 5, 9], [10, 2, 7, 9]];
    let with = |set: &[(usize, usize, u8)]| {
        let mut dots: Dots = vec![None; 48 * 42];
        set.iter().for_each(|(x, y, c)| dots[y * 48 + x] = Some(*c));
        fine::sprites(&dots, &zones).map_err(|e| e.join("; "))
    };
    // One hires dot over a pair whose other half is seen, and a colour that changes in time.
    let good = with(&[(20, 3, 9), (21, 3, 2), (20, 4, 5), (21, 4, 5), (20, 12, 7), (21, 12, 7)]).unwrap();
    assert_eq!(good.changes, [fine::Change { sprite: 2, colour: 7, may: 5, must: 12 }]);
    for (set, word) in [
        (&[(20, 3, 2), (21, 3, 5)][..], "line 3, dots 20 and 21"),
        (&[(20, 3, 2)], "belong together"),
        (&[(20, 3, 7), (21, 3, 7)], "yellow is no colour of that line"),
        (&[(0, 3, 9), (25, 3, 9)], "hires sprite would reach from dot 0 to 25"),
        (&[(20, 9, 5), (21, 9, 5), (20, 10, 7), (21, 10, 7)], "at least 3 lines"),
    ] {
        let told = with(set).unwrap_err();
        assert!(told.contains(word), "{told}");
    }
    assert!(fine::zones(br#"{"fine":{"0":[[0,2,5,2]]}}"#).is_err() && fine::zones(br#"{"fine":{"0":[[3,2,5,9]]}}"#).is_err());
}
