//! Puts the example's program and what it shows into a cartridge: `retro-c64-example IMAGE FOLDER`. IMAGE is what make.py builds with
//! llvm-mos. FOLDER gets `example.crt`, and for test.py what the chip should show.

use retro_c64_cart::{BANK, Banks, Place};
use retro_c64_picture::{
    cells::{Cell, Dot, Grid, SCREEN, View},
    choose::between,
    fine,
    sprites::{FINE, Sprites, Style, shown},
};
use retro_c64_scroll::{HIGH, Numbers, ROWS, Scroll, Thing};
use retro_c64_sound::curve::{Tick, Wave, orders, read, registers};
use std::{error::Error, fs, path::Path};

type Res<T> = Result<T, Box<dyn Error>>;

/// The first bank of the data, and what is left free for saved games.
const DATA: usize = 3;
const SAVES: usize = 56;
/// Dots of the room, twice as wide as high.
const ROOM: usize = 60 * 4;

fn main() -> Res<()> {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let [image, folder] = args.as_slice() else { return Err("retro-c64-example IMAGE FOLDER".into()) };
    let folder = Path::new(folder);
    fs::create_dir_all(folder)?;

    // boot.s copies 8 KB of bank 0 and all of the banks 1 and 2 into memory; the upper half of bank 0 is what the machine starts.
    let image = fs::read(image)?;
    let (boot, memory) = image.split_at_checked(BANK / 2).filter(|(_, m)| m.len() == 0xa000).ok_or("no image of make.py")?;
    let (low, rest) = memory.split_at(BANK / 2);
    let first = vec![[low, boot].concat(), rest[..BANK].to_vec(), rest[BANK..].to_vec(), vec![0; 64]];
    let mut banks = Banks::new(first, DATA..SAVES);

    // For the test of what copies: each byte says where it lies.
    let pattern: Vec<u8> = (0x8000..0xc000u16).map(|at| (at.wrapping_mul(7) as u8) ^ (at >> 8) as u8).collect();
    let pattern = banks.whole(&pattern)?;

    // A picture for the whole screen, and a list of cells that change in it.
    let still: Vec<Dot> = (0..SCREEN * 200).map(|i| Dot::Is(still(i % SCREEN, i / SCREEN, false))).collect();
    let lit: Vec<Dot> = (0..SCREEN * 200).map(|i| Dot::Is(self::still(i % SCREEN, i / SCREEN, true))).collect();
    let (still, lit) = (View { wide: SCREEN, dots: still }, View { wide: SCREEN, dots: lit });
    let exact = between();
    let costs = |v: &View, cell: usize| -> Vec<[f32; 16]> {
        let at = |i: usize| (cell / 40 * 8 + i / 4) * SCREEN + cell % 40 * 4 + i % 4;
        (0..32).map(|i| if let Dot::Is(c) = v.dots[at(i)] { exact[c as usize] } else { [0.0; 16] }).collect()
    };
    let ground = 0;
    let cells: Vec<Cell> = (0..1000).map(|c| Cell::new(&costs(&still, c), ground)).collect();
    let mut bytes: Vec<u8> = cells.iter().flat_map(|c| c.dots).collect();
    bytes.extend(cells.iter().map(|c| c.two));
    bytes.extend(cells.iter().map(|c| c.third));
    let changed = still.differs(&lit);
    let list = bytes.len() as u16;
    bytes.extend((changed.len() as u16).to_le_bytes());
    for c in &changed {
        let cell = Cell::new(&costs(&lit, *c), ground);
        bytes.extend((*c as u16).to_le_bytes());
        bytes.extend(cell.dots);
        bytes.extend([cell.two, cell.third]);
    }
    let picture = banks.whole(&bytes)?;
    let list = Place { at: picture.at + list, ..picture };
    let flat = |v: &View| -> Vec<u8> { v.dots.iter().map(|d| if let Dot::Is(c) = d { *c } else { 0 }).collect() };
    fs::write(folder.join("picture.bin"), [flat(&still), flat(&lit)].concat())?;

    // Two figures with two pictures each.
    let style = Style::default();
    let mut places = [[Place::default(); 2]; 2];
    let mut changes = [Place::default(); 2];
    let mut corner = [(0, 0); 2];
    let mut seen = vec![];
    for who in 0..2 {
        let made = (0..2).map(|step| figure(who, step, &style)).collect::<Res<Vec<Sprites>>>()?;
        for (step, one) in made.iter().enumerate() {
            places[who][step] = banks.put(&one.dots)?;
            seen.extend(shown(one, &style).iter().map(|d| d.unwrap_or(255)));
        }
        if made[0].corner != made[1].corner || made[0].changes != made[1].changes {
            return Err("both pictures of a figure should change their colours in the same lines".into());
        }
        corner[who] = made[0].corner;
        // As sprites/lines.c wants them.
        let mut two: Vec<u8> = made[0].changes.iter().flat_map(|c| [c.may, c.must, c.sprite << 4 | c.colour]).collect();
        two.resize(6, 255);
        changes[who] = banks.put(&two)?;
    }
    fs::write(folder.join("figures.bin"), seen)?;

    // The room.
    let grid = |dot: &dyn Fn(usize, usize) -> Option<u8>| Grid { wide: ROOM, dots: (0..ROOM * HIGH).map(|i| dot(i % ROOM, i / ROOM)).collect() };
    let name = |s: &str| Some(s.to_string());
    let things = [
        Thing { of: name("lamp"), state: name("on"), ticks: 0, far: false, frames: vec![grid(&|x, y| inside(x, y, 118, 84, 10).then_some(7))] },
        Thing { of: name("moon"), state: name("up"), ticks: 0, far: true, frames: vec![grid(&|x, y| inside(x, y, 60, 24, 14).then_some(15))] },
    ];
    let far = ["moon".to_string()].into();
    let room = Scroll::new(&grid(&|x, y| Some(near(x, y).unwrap_or_else(|| hills(x, y)))), Some(&grid(&|x, y| Some(hills(x, y)))), &things, far)?;
    let find = |all: [&str; 2], n: &str| all.iter().position(|a| *a == n).map(|n| n as u8).ok_or_else(|| "no such name".into());
    let size = room.put(&Numbers { thing: &|n| find(["lamp", "moon"], n), state: &|n| find(["off", "on"], if n == "up" { "on" } else { n }) }, &mut banks)?;
    room.warnings.iter().for_each(|w| println!("{w}"));
    println!("the room: {} columns, {} bytes in {} banks, {} steps for a column", size.columns, size.bytes, size.banks, size.steps.0);
    let mut all = vec![];
    for (lamp, moon) in [("off", "down"), ("on", "down"), ("off", "up"), ("on", "up")] {
        let now = [("lamp".to_string(), lamp.to_string()), ("moon".to_string(), moon.to_string())];
        (0..=(size.columns as i32 - 1) * 8).for_each(|left| all.extend(room.seen(left, &now).0));
    }
    fs::write(folder.join("room.bin"), all)?;

    // A tune that goes round, and a sound.
    let tick = |note: f32, age: usize, wave: Wave| Tick { hz: 440.0 * ((note - 69.0) / 12.0).exp2(), level: 0.8 * 0.93f32.powi(age as i32), wave };
    let notes = [[57.0, 60.0, 64.0, 60.0], [53.0, 57.0, 60.0, 57.0], [48.0, 52.0, 55.0, 52.0], [55.0, 59.0, 62.0, 59.0]].concat();
    let mut tune = [Place::default(); 3];
    for (voice, to) in tune.iter_mut().enumerate() {
        let one = |i: usize| match voice {
            0 => tick(notes[i / 24 % 16] + 12.0, i % 24, Wave::Pulse(5)),
            1 => tick(notes[i / 96 % 4 * 4] - 12.0, i % 48, Wave::Tri),
            _ => tick(notes[i / 96 % 4 * 4 + 2], i % 96, Wave::Saw),
        };
        let mut code = orders(&registers(&(0..384).map(one).collect::<Vec<_>>())).concat();
        // 0: it goes on where the next three bytes say.
        let end = code.len();
        code.extend([0; 4]);
        *to = banks.put(&code)?;
        let [low, high] = to.at.to_le_bytes();
        banks.patch(Place { at: to.at + end as u16, ..*to }, &[0, to.bank, low, high]);
    }
    let regs = registers(&(0..40).map(|i| tick(if i < 8 { 84.0 } else { 91.0 }, i, Wave::Tri)).collect::<Vec<_>>());
    let mut code = orders(&regs).concat();
    let heard = read(&code);
    code.extend([0; 6]);
    let chime = banks.put(&code)?;
    fs::write(folder.join("sound.bin"), heard.iter().flat_map(|r| [r.freq as u8, (r.freq >> 8) as u8, r.width, r.ctrl, r.rate]).collect::<Vec<u8>>())?;
    let letter = banks.put(&[0x18, 0x3c, 0x66, 0x7e, 0x66, 0x66, 0x66, 0])?;

    // `Data` in example.h.
    let mut data = vec![];
    for p in [&[pattern, picture, list], &places.concat()[..], &changes, &tune, &[chime, letter]].concat() {
        data.push(p.bank);
        data.extend(p.at.to_le_bytes());
    }
    data.extend([ground, room.ground, size.bank]);
    data.extend(corner.map(|c| c.0 as u8));
    data.extend(corner.map(|c| c.1 as u8));
    banks.over(DATA, &data);
    fs::write(folder.join("example.crt"), banks.crt("bevy-retro example"))?;
    println!("{} banks of 64 are used", banks.used());
    Ok(())
}

fn inside(x: usize, y: usize, middle: usize, height: usize, wide: usize) -> bool {
    // A dot is twice as wide as high.
    let (dx, dy) = (x.abs_diff(middle) * 2, y.abs_diff(height));
    dx * dx + dy * dy < wide * wide
}
/// The far layer: the sky, a row of hills.
fn hills(x: usize, y: usize) -> u8 {
    let top = 60 + (x as f32 / 9.0).sin().mul_add(12.0, (x as f32 / 23.0).cos() * 9.0) as usize;
    if y < top { 6 } else { 11 }
}
/// What stands before it: a meadow, posts, a fence.
fn near(x: usize, y: usize) -> Option<u8> {
    let meadow = 104 + (x / 7 + x / 11) % 3;
    if y >= meadow {
        return Some(if (x * 7 + y * 13) % 17 == 0 { 13 } else { 5 });
    }
    let post = x % 40 < 3 && y > 80;
    (post || (y > 90 && y < 94)).then_some(9)
}
/// Rings and stripes; `lit`: with a round thing in the middle.
fn still(x: usize, y: usize, lit: bool) -> u8 {
    if lit && inside(x, y, 80, 60, 26) {
        return if inside(x, y, 80, 60, 14) { 1 } else { 7 };
    }
    if y / 8 >= ROWS { [0, 11, 12][(x / 4 + y / 8) % 3] } else { [0, 6, 14, 4][(x / 16 + y / 24) % 4] }
}

/// A figure drawn dot for dot: hair, face, coat and trousers, in the second picture with the legs together.
fn figure(who: usize, step: usize, style: &Style) -> Res<Sprites> {
    let (hair, coat, legs) = [(7, 2, 6), (9, 14, 12)][who];
    let mut dots = vec![None; FINE.0 * FINE.1];
    let mut fill = |x: std::ops::Range<usize>, y: std::ops::Range<usize>, c: u8| {
        y.for_each(|y| x.clone().for_each(|x| dots[y * FINE.0 + x] = Some(c)));
    };
    fill(18..30, 2..12, style.shared[1]);
    fill(17..31, 1..5, hair);
    fill(14..34, 13..29, coat);
    fill(22..26, 14..28, style.shared[0]);
    // While the belt is drawn, in a colour of all sprites, the coat's becomes that of the trousers.
    fill(14..34, 25..30, style.shared[0]);
    if step == 0 {
        fill(14..20, 30..41, legs);
        fill(28..34, 30..41, legs);
    } else {
        fill(20..28, 30..41, legs);
    }
    let zones = [[0, coat, coat, hair], [28, legs, legs, hair]];
    fine::sprites(&dots, &zones, style).map_err(|e| format!("figure {who}: {}", e.join(", ")).into())
}
