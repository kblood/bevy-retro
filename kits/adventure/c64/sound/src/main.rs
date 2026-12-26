//! `cargo run --release -p c64-sound -- FOLDER [--assets FOLDER] [FILE.wav|FILE.ogg ...]`: writes all sounds that the program has itself, or
//! these files, as they are and as a C64 plays them, with a page to compare them. Plays nothing itself.

use adv_view::tone;
use c64_sound::{Converted, Kind, Way, convert, digi, file, heard::RATE, heard::difference, sid::TICKS};
use std::{fmt::Write, fs, path::PathBuf};

const SOUNDS: [&str; 13] = ["bell", "cat", "door", "trapdoor", "splash", "fire", "pour", "oars", "winch", "click", "lamp", "wind", "pickup"];

fn level(s: &[f32]) -> Vec<f32> {
    let most = s.iter().fold(1e-6f32, |m, x| m.max(x.abs()));
    s.iter().map(|x| x * 0.5 / most).collect()
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut args = std::env::args().skip(1);
    let to = PathBuf::from(args.next().ok_or("where to?")?);
    fs::create_dir_all(&to)?;
    let files: Vec<PathBuf> = args.map(PathBuf::from).collect();
    let mut work: Vec<(Kind, String, Vec<f32>, bool)> = vec![];
    if files.is_empty() {
        work.extend(SOUNDS.iter().filter_map(|n| Some((Kind::Sound, n.to_string(), tone::sound(n)?, true))));
        work.extend(tone::PIECES.iter().filter_map(|p| Some((Kind::Music, p.0.to_string(), tone::music(p.0)?, true))));
    }
    for f in files {
        let s = file::read(&f)?;
        // What is longer than a sound of a game is a tune.
        let kind = if s.len() > 8 * RATE as usize { Kind::Music } else { Kind::Sound };
        work.push((kind, f.file_stem().unwrap_or_default().to_string_lossy().into(), s, false));
    }
    let done: Vec<(String, Converted)> = std::thread::scope(|s| {
        let all: Vec<_> = work.into_iter().map(|(kind, name, sound, own)| s.spawn(move || (name.clone(), convert(kind, &name, sound, own)))).collect();
        all.into_iter().map(|w| w.join().expect("a sound")).collect()
    });
    let mut page = String::from(
        "<!doctype html><meta charset=utf-8><title>Sounds on the C64</title><style>body{font:16px system-ui;margin:2em;max-width:75em}td,th{padding:.3em .8em;text-align:left}audio{width:15em}</style>\
         <h1>Sounds on the C64</h1><p>Left the original. &ldquo;C64&rdquo; is worked out by the converter's own model of the sound chip; the last two are the real player in VICE, with both kinds of the chip, if CI has made them. \
         Difference: 0 is the same, 45 is silence.</p><table><tr><th>Name<th>Way<th>Bytes<th>Difference<th>Original<th>C64<th>4-bit recording<th>VICE, 6581<th>VICE, 8580</tr>",
    );
    for (name, c) in &done {
        let file = if c.kind == Kind::Music { format!("music-{name}") } else { name.clone() };
        let heard = c.listen();
        let small = digi::listen(&digi::samples(&c.original));
        for (what, s) in [("original", &c.original), ("c64", &heard)] {
            fs::write(to.join(format!("{file}-{what}.wav")), tone::wav(&level(s)))?;
        }
        let digi = (c.kind == Kind::Sound).then(|| difference(&c.original, &small));
        if digi.is_some() {
            fs::write(to.join(format!("{file}-digi.wav")), tone::wav(&level(&small)))?;
        }
        let measured: Vec<String> = c.measured.iter().map(|(w, d)| format!("{} {d:.1}", if *w == Way::Written { "written" } else { "analysed" })).collect();
        let way = if c.way == Way::Written { "written for the chip" } else { "analysed" };
        println!("{file:14} {:5} bytes {:5.1} s  {way:21} {}  digi {:.1}", c.bytes(), c.original.len() as f64 / RATE as f64, measured.join(", "), digi.unwrap_or(f32::NAN));
        // What test/hear.py has recorded of the player, against the original and against the model here.
        for chip in ["6581", "8580"] {
            if let Ok(s) = file::read(&to.join(format!("{file}-{chip}.wav"))) {
                println!("    in VICE, {chip}: {:.1}, from the model {:.1}", difference(&c.original, &s), difference(&heard, &s));
            }
        }
        let cell = |what: &str| format!("<td><audio controls preload=none src='{file}-{what}.wav'></audio>");
        write!(page, "<tr><td>{file}<td>{way}<td>{}<td>{}<br>recording {}", c.bytes(), measured.join("<br>"), digi.map_or("-".into(), |d| format!("{d:.1}")))?;
        for what in ["original", "c64", "digi", "6581", "8580"] {
            page += &if what == "digi" && digi.is_none() { "<td>".into() } else { cell(what) };
        }
    }
    page += "</table>";
    fs::write(to.join("index.html"), page)?;
    println!("{:.2} pictures a second; {}", TICKS, to.join("index.html").display());
    Ok(())
}
