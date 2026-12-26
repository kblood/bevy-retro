//! `adv-build`: a story for an old machine, by the same library as the editor. In bevy-retro: `cargo retro build c64 --story FOLDER`.

use adv_build::{Done, Game, Machine, Tools, Weight, files::Res};
use std::{
    path::{Path, PathBuf},
    process::{Command, ExitCode},
};

const USAGE: &str = "usage: adv-build build a500|a500-hdf|dos|c64 --story FOLDER [--assets FOLDER] [--out FOLDER] [--tools FOLDER]
  a500      disks (ADF) for the A500 with 1 MB and the A1200, the same ones for both
  a500-hdf  the image of a hard disk (HDF) for both, which starts the game by itself
  dos       a folder for a 486 with VGA; RUN.BAT in it starts the game
  c64       a cartridge (CRT) for an EasyFlash
  --story   the folder with the .adv files
  --assets  its pictures and sounds: if not given, the folder `assets` beside the story or up to three folders above it
  --out     where to build: if not given, the folder `build` beside the assets
  --tools   where amiga-tools, c64-tools, dos-tools and dos-player are. If not given, they are made from the kit: for the C64 with
            Rust alone; for the A500 with Python and GNU's assembler and linker (AMIGA_GCC); for DOS with Python and NASM.";

fn main() -> ExitCode {
    let words: Vec<String> = std::env::args().skip(1).collect();
    match go(&words) {
        Ok(true) => ExitCode::SUCCESS,
        Ok(false) => ExitCode::FAILURE,
        Err(e) => {
            eprintln!("{e}");
            ExitCode::FAILURE
        }
    }
}

fn go(words: &[String]) -> Res<bool> {
    let machine = match words {
        [build, machine, ..] if build == "build" => match machine.as_str() {
            "a500" | "amiga" => Machine::Amiga,
            "a500-hdf" | "amiga-hdf" => Machine::AmigaHdf,
            "dos" => Machine::Dos,
            "c64" => Machine::C64,
            _ => return Err(USAGE.into()),
        },
        _ => return Err(USAGE.into()),
    };
    let [mut story, mut assets, mut out, mut tools] = [const { None::<PathBuf> }; 4];
    for pair in words[2..].chunks(2) {
        let to = match pair[0].as_str() {
            "--story" => &mut story,
            "--assets" => &mut assets,
            "--out" => &mut out,
            "--tools" => &mut tools,
            other => return Err(format!("{other}?\n{USAGE}")),
        };
        let folder = pair.get(1).ok_or(format!("{} needs a folder", pair[0]))?;
        *to = Some(std::path::absolute(folder).map_err(|e| format!("{folder}: {e}"))?);
    }
    let story = story.ok_or(USAGE)?;
    let beside = || story.ancestors().take(4).map(|p| p.join("assets")).find(|p| p.is_dir());
    let assets = assets.or_else(beside).ok_or("there is no folder `assets` beside the story or above it: say where with --assets")?;
    let out = out.unwrap_or_else(|| assets.with_file_name("build"));
    let game = Game::read(&story, &assets)?;
    let tools = match tools {
        Some(folder) => Tools::within(&folder),
        None => make_tools(machine)?,
    };
    let done = game.build(machine, &tools, &out);
    tell(&done);
    Ok(done.made.is_some())
}

fn tell(done: &Done) {
    for s in &done.said {
        eprintln!("{}{}", if s.weight == Weight::Fault { "" } else { "warning: " }, s.text);
    }
    for u in &done.uses {
        println!("{}: {} of {} {}", u.what, u.used, u.most, u.unit);
    }
    if let Some(place) = &done.made {
        println!("{}\n{}", place.display(), done.about);
    }
}

/// The packers and players for a machine, made from the sources beside this program's. What is made already is not made again.
fn make_tools(machine: Machine) -> Res<Tools> {
    let kit = Path::new(env!("CARGO_MANIFEST_DIR")).parent().ok_or("no kit")?;
    let all = std::env::var_os("CARGO_TARGET_DIR").map(std::path::absolute).transpose().map_err(|e| e.to_string())?;
    let to = all.clone().unwrap_or_else(|| kit.join("target")).join("tools");
    let python = |script: &str, args: &[&str], out: &Path| {
        let mut c = Command::new(if cfg!(windows) { "python" } else { "python3" });
        c.arg(kit.join(script)).args(args).arg(out);
        done(&mut c)
    };
    match machine {
        Machine::Amiga | Machine::AmigaHdf => python("amiga/make.py", &["tools", "--out"], &to.join("amiga-tools"))?,
        Machine::Dos => python("dos/make.py", &["--tools"], &to)?,
        Machine::C64 => {
            let c64 = kit.join("c64");
            done(Command::new("cargo").args(["build", "--quiet", "--release", "--locked", "-p", "c64-pack"]).current_dir(&c64))?;
            let name = format!("c64-pack{}", std::env::consts::EXE_SUFFIX);
            let (made, place) = (all.unwrap_or_else(|| c64.join("target")).join("release").join(&name), to.join("c64-tools").join(&name));
            std::fs::create_dir_all(to.join("c64-tools")).map_err(|e| e.to_string())?;
            std::fs::copy(&made, &place).map_err(|e| format!("{}: {e}", made.display()))?;
        }
    }
    Ok(Tools::within(&to))
}

fn done(c: &mut Command) -> Res<()> {
    // Those of the cargo that may have started us are not for this one.
    ["CARGO", "RUSTC", "RUSTUP_TOOLCHAIN", "CARGO_MANIFEST_DIR"].iter().for_each(|name| _ = c.env_remove(name));
    match c.stdout(std::io::stderr()).status() {
        Ok(s) if s.success() => Ok(()),
        Ok(s) => Err(format!("{:?}: {s}", c.get_program())),
        Err(e) => Err(format!("{:?}: {e}", c.get_program())),
    }
}
