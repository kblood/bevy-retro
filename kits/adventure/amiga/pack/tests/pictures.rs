//! The rooms are read back with the Amiga's readers. The A1200 has colours enough to show what the PC shows.

use adv_view::{
    art::Art,
    flat,
    pixels::{Pic, Rect},
};
use ami_contract::{
    Machine, ROOM_HIGH,
    disk::Kind,
    letters::{Face, Letters},
    long, panel, room,
};
use std::path::PathBuf;

/// The words of the program itself.
#[path = "../../game/src/pages.rs"]
#[expect(dead_code)]
mod pages;

/// Every page has its rows in sight, none too wide, and only letters that the story has brought to the disk.
fn pages_fit(letters: &Letters) {
    use pages::Page::*;
    for page in [Start, Menu, Sure, Help, About, End] {
        let mut rows = 0;
        pages::page(page, true, true, |text, _| {
            rows += 1;
            let wide = letters.width(Face::Big, text);
            assert!(wide <= panel::row(0).w as usize - 4, "{}: {wide}", String::from_utf8_lossy(text));
            assert!(text.iter().all(|c| *c == b' ' || letters.letter(Face::Big, *c).0 > 0));
        });
        assert!(rows <= panel::ROWS, "{page:?}");
    }
}

#[test]
fn the_same_rooms() {
    let home = std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from);
    let story = ami_pack::read_story(&home.join("story/first")).expect("a story");
    let mut art = Art::new(home.join("assets"));
    let (parts, _) = ami_pack::make(&story, &home.join("assets")).expect("it can be packed");
    let parts = ami_pack::of(&parts, Machine::Aga);
    pages_fit(&Letters(&parts.iter().find(|p| p.kind == Kind::Letters).expect("letters").bytes));
    for (nr, (id, r)) in story.rooms.iter().enumerate() {
        let find = |kind, sub| &parts.iter().find(|p| (p.kind, p.id, p.sub) == (kind, nr as u8, sub)).expect("a part").bytes;
        let packed = room::Room { shared: find(Kind::Room, 0), finer: find(Kind::FinerRoom, 0) };
        // As it is when no thing has changed it.
        let (ground, palette) = packed.ground(|_, _| false);
        let palette = packed.palette(palette, Machine::Aga);
        let mut dots = vec![0xff; Machine::Aga.ground(packed.width())];
        assert!(room::join(find(Kind::Ground, ground), find(Kind::FinerGround, ground), packed.width(), &mut dots));
        let mut pc = Pic::new(packed.width() as i32, ROOM_HIGH as i32);
        pc.fill([0, 0, 0, 255]);
        let back = art.backdrop(if r.look.is_empty() { id } else { &r.look });
        for (l, p) in back.layers.iter().filter(|(l, _)| flat::owner(l, r).is_none() && l.baseline.is_none() && l.frames <= 1) {
            let p = p.as_ref().expect("a picture");
            pc.lay(p, Rect::new(0, 0, p.w, p.h), l.at[0] as i32, l.at[1] as i32);
        }
        let row = Machine::Aga.row(packed.width());
        let mut wrong = 0;
        for (x, y) in (0..ROOM_HIGH).flat_map(|y| (0..packed.width()).map(move |x| (x, y))) {
            let number: usize = (0..8).map(|p| ((dots[(y * 8 + p) * row + x / 8] >> (7 - x % 8) & 1) as usize) << p).sum();
            let [_, c @ ..] = long(palette, number * 4).to_be_bytes();
            wrong += (c != pc.at(x as i32, y as i32)[..3]) as usize;
        }
        // Eight finer colours behind each of the A500's 32 have been enough for all of them so far.
        assert!(wrong * 200 < ROOM_HIGH * packed.width(), "{id}: {wrong} dots are not as on the PC");
    }
}
