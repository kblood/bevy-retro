//! Letters, icons and pointers.

use crate::{
    Made, Res,
    colours::{self, pointer},
};
use adv_contract::Story;
use adv_view::{
    art::Art,
    flags,
    letters::{self, Face},
    pixels::{Pic, Rect, ink},
};
use ami_contract::{
    Machine, PANEL_PLANES,
    disk::Kind,
    letters::{ABOVE, FIRST, ROWS},
    panel::{DIM, ICON, LINE, NIGHT, PALE, POINTER_ROWS, WARM},
};
use retro_amiga_picture::palette::{Dots, Mixer};

/// Where a flag sits in its icon: the middle, a little above the foot, as on the PC's pages.
const FLAG: Rect = Rect::new(2, 5, 16, 10);

/// ASCII, then those of the story that are not in it, see `story::Codes`.
pub fn letters(more: &[char]) -> Res<Made> {
    let all: Vec<char> = (FIRST..127).map(char::from).chain(more.iter().copied()).collect();
    let mut bytes = vec![FIRST, u8::try_from(all.len())?, 0, 0];
    for face in [Face::Big, Face::Small] {
        let mut rows = vec![];
        for c in &all {
            let text = c.to_string();
            bytes.push(letters::width(face, &text) as u8);
            let mut pic = Pic::new(8, ROWS as i32);
            letters::write(&mut pic, face, 0, ABOVE as i32, &text, ink(0xffffff));
            rows.extend((0..ROWS as i32).map(|y| (0..8).fold(0u8, |b, x| b << 1 | (pic.at(x, y)[3] > 0) as u8)));
        }
        bytes.extend(rows);
    }
    Ok(Made { kind: Kind::Letters, id: 0, sub: 0, name: "letters".into(), bytes, only: None })
}

/// `.` nothing, `#` edge, `o` fill, `x` mark. The first number is the dot that points.
const POINTERS: [((u8, u8), [&str; POINTER_ROWS]); 2] = [
    (
        (0, 0),
        [
            "#...............",
            "##..............",
            "#o#.............",
            "#oo#............",
            "#ooo#...........",
            "#oooo#..........",
            "#ooooo#.........",
            "#oooooo#........",
            "#ooooooo#.......",
            "#oooo####.......",
            "#o#oo#..........",
            "##.#oo#.........",
            "#..#oo#.........",
            "....##..........",
            "................",
            "................",
        ],
    ),
    (
        (5, 7),
        [
            "###########.....",
            "#ooooooooo#.....",
            "###########.....",
            ".#xxxxxxx#......",
            ".#oxxxxxo#......",
            "..#oxxxo#.......",
            "...#oxo#........",
            "....#x#.........",
            "...#oxo#........",
            "..#ooxoo#.......",
            ".#oooxooo#......",
            ".#ooxxxoo#......",
            "###########.....",
            "#ooooooooo#.....",
            "###########.....",
            "................",
        ],
    ),
];

pub fn panel(story: &Story, art: &mut Art, machine: Machine) -> Res<Made> {
    let fixed = [
        (NIGHT, [0x14, 0x12, 0x2a]),
        (LINE, [0x4a, 0x44, 0x70]),
        (DIM, [0xa0, 0x98, 0xb0]),
        (PALE, [0xe8, 0xe0, 0xd0]),
        (WARM, [0xff, 0xc8, 0x60]),
    ];
    let mut mixer = Mixer::new(colours::of(machine), 32, 1);
    let mut picture = |pic: &Pic| {
        let group = mixer.group(1.0, false);
        mixer.picture(group, ICON, ICON, |x, y| {
            let d = pic.at(x as i32, y as i32);
            (d[3] >= 128).then(|| (vec![Some([d[0], d[1], d[2]])], 1.0))
        })
    };
    // One icon for each item, then one flag for each language when the story has more than one.
    let codes = story.languages();
    let flags = codes.len() > 1;
    let mut icons: Vec<Dots> = story.items.keys().map(|item| picture(&art.icon(story, item))).collect();
    if flags {
        for code in &codes {
            let mut pic = Pic::new(ICON as i32, ICON as i32);
            flags::draw(&mut pic, code, FLAG);
            icons.push(picture(&pic));
        }
    }
    let fixed: Vec<_> = fixed.into_iter().chain(pointer()).collect();
    let free: Vec<u8> = (1..32).filter(|n| fixed.iter().all(|f| f.0 != *n)).collect();
    let colours = mixer.solve(&fixed, &free);
    let languages = if flags { codes.len() } else { 0 };
    let mut bytes = vec![icons.len() as u8, POINTERS.len() as u8, languages as u8, 0];
    bytes.extend(colours.bytes());
    for ((x, y), rows) in POINTERS {
        bytes.extend([x, y, 0, 0]);
        for row in rows {
            // Colour 1 of the sprite is the edge, 2 the fill, 3 the mark.
            for plane in 0..2 {
                let bit = |c| (".#ox".find(c).unwrap_or(0) >> plane & 1) as u16;
                bytes.extend(row.chars().fold(0u16, |w, c| w << 1 | bit(c)).to_be_bytes());
            }
        }
    }
    let planes = PANEL_PLANES;
    for icon in &icons {
        for y in 0..ICON {
            let numbers: Vec<u8> = (0..ICON).map(|x| icon.numbers(&colours.numbers)(x, y)).collect();
            for p in 0..planes {
                let bits = numbers.iter().enumerate().fold(0u32, |w, (x, n)| w | ((n >> p & 1) as u32) << (31 - x));
                bytes.extend(bits.to_be_bytes());
            }
        }
    }
    // The names of the languages, after the icons: each a length and its letters.
    for code in codes.iter().take(languages) {
        let name = adv_script::language_name(code);
        if !name.is_ascii() || name.len() > 255 {
            return Err(format!("language {code}: the name `{name}` is not short ASCII").into());
        }
        bytes.push(name.len() as u8);
        bytes.extend(name.bytes());
    }
    Ok(Made { kind: Kind::Panel, id: 0, sub: 0, name: "panel".into(), bytes, only: Some(machine) })
}
