//! `retro build dos|amiga|pc`: the same words for every machine. What it takes to build for an old one is in that machine's own
//! repository; PLATFORM.md says how it is asked.
mod bake;
mod names;
mod notices;

use std::path::{Path, PathBuf};
use std::process::Command;

const USAGE: &str = "usage: retro <command> dos|amiga|pc [folder of the game] [--cpu NAME] [--disk]
  retro build  the finished program and what belongs beside it, into <folder of the game>/retro/<machine>
  retro test   the same, and then thirty pictures without window or sound
  retro run    pc only: builds and starts the game; what follows -- is for the game
  retro build a500|dos|c64 --story FOLDER   a story of the adventure kit (kits/adventure) for an old machine; without FOLDER it says more
  retro bake   makes a sheet of pictures of a model, for Sprite3d; `retro bake` alone says more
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
    plain("cargo")
}
fn plain(program: &str) -> Command {
    let mut c = Command::new(program);
    ["CARGO", "RUSTC", "RUSTUP_TOOLCHAIN", "CARGO_MANIFEST_DIR"].iter().for_each(|name| _ = c.env_remove(name));
    c
}

fn go(words: &[String]) -> Result<(), String> {
    if words.first().is_some_and(|w| w == "bake") {
        return bake::go(&words[1..]);
    }
    // A kit is asked only for what is its own: this builds and runs without the folder kits.
    if words.first().is_some_and(|w| w == "build") && words.iter().any(|w| w == "--story") {
        let kit = Path::new(env!("CARGO_MANIFEST_DIR")).ancestors().nth(2).unwrap().join("kits/adventure/Cargo.toml");
        return done(cargo().args(["run", "--quiet", "--release", "--manifest-path"]).arg(kit).args(["-p", "adv-build", "--"]).args(words));
    }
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
            // First, because a disk image takes it along.
            notices::write(cargo(), &folder, &out, Some(other(&repo, machine, &folder)?))?;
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

/// What cargo has to know to list the crates for another machine. The lock file is a copy, without the PC's back end.
fn other(repo: &Path, machine: &str, folder: &Path) -> Result<notices::Machine, String> {
    let targets = repo.join("targets");
    let mut all: Vec<PathBuf> = std::fs::read_dir(&targets).into_iter().flatten().flatten().map(|e| e.path()).collect();
    all.retain(|p| p.extension().is_some_and(|e| e == "json"));
    all.sort();
    // They differ in the processor, not in the crates.
    let target = all.into_iter().next().ok_or(format!("{}: no target in it", targets.display()))?;
    let o = cargo().current_dir(folder).args(["locate-project", "--workspace", "--message-format", "plain"]).output().map_err(|e| e.to_string())?;
    if !o.status.success() {
        return Err(String::from_utf8_lossy(&o.stderr).trim().into());
    }
    let root = PathBuf::from(String::from_utf8_lossy(&o.stdout).trim());
    let place = std::env::var_os("CARGO_TARGET_DIR").map_or(root.with_file_name("target"), PathBuf::from);
    let lock = std::path::absolute(place.join(format!("retro-{machine}-notices/Cargo.lock"))).map_err(|e| e.to_string())?;
    if let Ok(text) = std::fs::read_to_string(root.with_file_name("Cargo.lock")) {
        let text = text.replace("\r\n", "\n");
        let keep = |part: &&str| !part.starts_with("name = \"retro-machine\"\n");
        let text = text.split("[[package]]\n").filter(keep).collect::<Vec<_>>().join("[[package]]\n");
        std::fs::create_dir_all(lock.with_file_name("")).and_then(|()| std::fs::write(&lock, text)).map_err(|e| format!("{}: {e}", lock.display()))?;
    }
    Ok(notices::Machine { package: repo.join(format!("crates/retro-{machine}")), target, lock })
}

fn pc(folder: &Path, out: &Path, command: &str, for_game: &[String]) -> Result<(), String> {
    let folders = names::folders(plain, folder)?;
    let in_folder = |words: &[&str]| {
        let mut c = cargo();
        // The same flags each time, or `run` and `build` would compile Bevy in turn.
        names::shorten(&mut c, &folders);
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
    for entry in std::fs::read_dir(out.join("bin")).map_err(|e| e.to_string())?.flatten().filter(|e| e.path().is_file()) {
        names::check(&entry.path(), &folders)?;
    }
    notices::write(cargo(), folder, &out.join("bin"), None)?;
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
