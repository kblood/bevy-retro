//! `retro build dos|amiga|pc`: the same words for every machine. What it takes to build for an old one is in that machine's own
//! repository; PLATFORM.md says how it is asked.
use std::path::{Path, PathBuf};
use std::process::Command;

const USAGE: &str = "usage: retro <command> dos|amiga|pc [folder of the game] [--cpu NAME] [--disk]
  retro build  the finished program and what belongs beside it, into <folder of the game>/retro/<machine>
  retro test   the same, and then thirty pictures without window or sound
  retro run    pc only: builds and starts the game; what follows -- is for the game
--disk (dos only) makes a hard disk image too, which starts by itself.
The folder is the one you are in if you name none. rust-dos and rust-amiga are looked for beside bevy-retro, or where
RETRO_DOS and RETRO_AMIGA say.";

fn main() {
    let words: Vec<String> = std::env::args().skip(1).collect();
    if let Err(e) = go(&words) {
        eprintln!("{e}");
        std::process::exit(1);
    }
}

fn done(c: &mut Command) -> Result<(), String> {
    match c.status() {
        Ok(s) if s.success() => Ok(()),
        Ok(s) => Err(format!("{:?}: {s}", c.get_program())),
        Err(e) => Err(format!("{:?}: {e}", c.get_program())),
    }
}

/// A cargo without the settings of the one that may have started us.
fn cargo() -> Command {
    let mut c = Command::new("cargo");
    ["CARGO", "RUSTC", "RUSTUP_TOOLCHAIN", "CARGO_MANIFEST_DIR"].iter().for_each(|name| _ = c.env_remove(name));
    c
}

fn go(words: &[String]) -> Result<(), String> {
    let (ours, for_game) = words.split_at(words.iter().position(|w| w == "--").unwrap_or(words.len()));
    let (command, machine) = match ours {
        [c, m, ..] if ["build", "test", "run"].contains(&c.as_str()) => (c.as_str(), m.as_str()),
        _ => return Err(USAGE.into()),
    };
    let (mut folder, mut options) = (None, Vec::new());
    let mut rest = ours[2..].iter();
    while let Some(word) = rest.next() {
        if word == "--cpu" {
            options.extend([word.clone(), rest.next().ok_or("--cpu needs a name")?.clone()]);
        } else if word == "--disk" && machine == "dos" {
            options.push(word.clone());
        } else if word.starts_with('-') || folder.is_some() {
            return Err(format!("{word}?\n{USAGE}"));
        } else {
            folder = Some(PathBuf::from(word));
        }
    }
    let folder = std::path::absolute(folder.unwrap_or(".".into())).map_err(|e| e.to_string())?;
    if !folder.join("Cargo.toml").is_file() {
        return Err(format!("{}: no Cargo.toml in it", folder.display()));
    }
    let out = folder.join("retro").join(machine);
    match (machine, command) {
        ("pc", _) => pc(&folder, &out, command, for_game.get(1..).unwrap_or(&[])),
        ("dos" | "amiga", "build" | "test") => {
            let name = format!("RETRO_{}", machine.to_uppercase());
            let beside = Path::new(env!("CARGO_MANIFEST_DIR")).ancestors().nth(3).unwrap().join(format!("rust-{machine}"));
            let repo = std::env::var_os(&name).map_or(beside, PathBuf::from);
            let tool = repo.join("tools/retro/Cargo.toml");
            if !tool.is_file() {
                return Err(format!("{}: not there. Fetch the repository rust-{machine} and put it beside bevy-retro, or say in {name} where it is.", tool.display()));
            }
            let mut c = cargo();
            c.args(["run", "--quiet", "--release", "--manifest-path"]).arg(tool).arg("--").arg(&folder).arg(&out).args(options);
            if command == "test" {
                c.arg("--test");
            }
            done(&mut c)
        }
        _ => Err(USAGE.into()),
    }
}

fn pc(folder: &Path, out: &Path, command: &str, for_game: &[String]) -> Result<(), String> {
    let in_folder = |words: &[&str]| {
        let mut c = cargo();
        c.current_dir(folder).args(words);
        c
    };
    match command {
        "run" => return done(in_folder(&["run", "--release", "--"]).args(for_game)),
        "test" => return done(&mut in_folder(&["run", "--release", "--", "--frames", "30", "--check"])),
        _ => {}
    }
    std::fs::create_dir_all(out).map_err(|e| format!("{}: {e}", out.display()))?;
    // cargo itself knows best where the program is.
    done(in_folder(&["install", "--quiet", "--force", "--no-track", "--path", ".", "--root"]).arg(out))?;
    println!("{}", out.join("bin").display());
    let assets = folder.join("assets");
    if assets.is_dir() {
        copy(&assets, &out.join("bin/assets"))?;
        println!("{}", out.join("bin/assets").display());
    }
    Ok(())
}

fn copy(from: &Path, to: &Path) -> Result<(), String> {
    let err = |e: std::io::Error| format!("{}: {e}", from.display());
    std::fs::create_dir_all(to).map_err(err)?;
    for entry in std::fs::read_dir(from).map_err(err)? {
        let entry = entry.map_err(err)?;
        let new = to.join(entry.file_name());
        if entry.path().is_dir() { copy(&entry.path(), &new)? } else { std::fs::copy(entry.path(), new).map(drop).map_err(err)? }
    }
    Ok(())
}
