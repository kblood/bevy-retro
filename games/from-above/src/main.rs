mod art;
mod game;
mod motion;
mod play;
mod png;
mod town;
mod traffic;
mod trial;
mod ui;

use std::path::Path;

const USAGE: &str = "from-above [--bench N | --frames N --check | --shots DIR]";

fn main() {
    if let Err(message) = run() {
        eprintln!("{message}");
        std::process::exit(1);
    }
}

fn run() -> Result<(), String> {
    let words: Vec<_> = std::env::args().skip(1).collect();
    let words: Vec<_> = words.iter().map(String::as_str).collect();
    match words.as_slice() {
        [] => play::run(),
        ["--bench", count] => Ok(trial::run(frames(count)?, true)),
        ["--frames", count, "--check"] => Ok(trial::run(frames(count)?, false)),
        ["--shots", dir] => trial::pictures(Path::new(dir)).map_err(|error| format!("{dir}: {error}")),
        ["--help" | "-h"] => {
            println!("{USAGE}");
            Ok(())
        }
        _ => Err(USAGE.to_string()),
    }
}

fn frames(count: &str) -> Result<u32, String> {
    count
        .parse::<std::num::NonZeroU32>()
        .map(std::num::NonZeroU32::get)
        .map_err(|_| "Frame count must be a positive whole number.".into())
}
