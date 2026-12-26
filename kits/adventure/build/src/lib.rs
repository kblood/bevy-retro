//! A story and its pictures, built for an old machine. The packers are programs of their own ([`Tools`]); this lays the story out for
//! them, runs them, and tells what came of it in words for the one who made the story. Nothing here opens a window: AdventureBevy's
//! editor uses it, and so does the command `adv-build`, so both make the same files.

#![forbid(unsafe_code)]

pub mod c64;
pub mod files;
mod run;

use files::{EXE, LIST, Res, at, clear, files_in, work_folder, write};
use run::{run_packer, run_program};
use std::path::{Path, PathBuf};

/// Why DOS can not be built for.
pub const DOS_NOT_READY: &str = "The programs for DOS did not come with this copy: the folders dos-tools and dos-player beside it are missing (CI builds them). See docs/DOS.md.";
pub const C64_NOT_READY: &str = "The program for the Commodore 64 did not come with this copy (the folder c64-tools beside it)";
pub const AMIGA_NOT_READY: &str = "The programs for the Amiga did not come with this copy (the folder amiga-tools beside it)";

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Machine {
    /// Disks for the A500 and the A1200, the same ones for both.
    Amiga,
    /// A hard disk that starts the game by itself, for both of them.
    AmigaHdf,
    /// A folder for a 486 with VGA.
    Dos,
    /// A cartridge for an EasyFlash.
    C64,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Weight {
    /// There is nothing to play.
    Fault,
    Warning,
}

#[derive(Clone, Debug, PartialEq)]
pub struct Said {
    pub weight: Weight,
    pub text: String,
}

pub fn fault(text: impl Into<String>) -> Said {
    Said { weight: Weight::Fault, text: text.into() }
}

pub fn warning(text: impl Into<String>) -> Said {
    Said { weight: Weight::Warning, text: text.into() }
}

/// What came of building: things to know, and where it lies.
#[derive(Clone, Debug, Default)]
pub struct Done {
    pub said: Vec<Said>,
    pub made: Option<PathBuf>,
    pub about: String,
    /// How much is used of what there is a most of, where the packer tells it.
    pub uses: Vec<Use>,
}

#[derive(Clone, Debug, PartialEq)]
pub struct Use {
    pub what: String,
    pub used: u64,
    pub most: u64,
    pub unit: String,
}

impl Done {
    /// Each line of what went wrong is a fault.
    pub fn failed(why: &str) -> Done {
        Done { said: faults(why), ..Done::default() }
    }
}

pub(crate) fn faults(text: &str) -> Vec<Said> {
    text.lines().filter(|l| !l.trim().is_empty()).map(fault).collect()
}

/// The packers and players, where they were found. `make.py tools` of `amiga` and `dos` make theirs; `c64-pack` is one program.
#[derive(Clone, Debug, Default)]
pub struct Tools {
    /// The folder with `amiga-pack`, `boot.o`, `launch.o`, and the programs for disks and (`hdf-`) for a hard disk.
    pub amiga: Option<PathBuf>,
    /// The program `c64-pack`.
    pub c64: Option<PathBuf>,
    /// The folder with `packstory` and `dos-pack`, and the one with the player and the DPMI host with its licence text.
    pub dos: Option<(PathBuf, PathBuf)>,
}

impl Tools {
    /// Looks for the folders `amiga-tools`, `c64-tools`, `dos-tools` and `dos-player`. `find` says where something with such a
    /// relative path is, if it is anywhere.
    pub fn find(find: &dyn Fn(&Path) -> Option<PathBuf>) -> Tools {
        let whole = |program: &str, others: &[&str]| {
            let folder = find(Path::new(program))?.parent()?.to_path_buf();
            others.iter().all(|f| folder.join(f).is_file()).then_some(folder)
        };
        let pack = format!("dos-pack{EXE}");
        let tools = whole(&format!("dos-tools/packstory{EXE}"), &[&pack]);
        let player = whole("dos-player/PLAY.COM", &["PLAYER.BIN", "CWSDPMI.EXE", "CWSDPMI.DOC"]);
        Tools {
            amiga: whole(&format!("amiga-tools/amiga-pack{EXE}"), &["a500.elf", "aga.elf", "boot.o", "hdf-a500.elf", "hdf-aga.elf", "launch.o"]),
            c64: find(Path::new(&format!("c64-tools/c64-pack{EXE}"))),
            dos: tools.zip(player),
        }
    }

    /// Those that lie in this folder.
    pub fn within(folder: &Path) -> Tools {
        Tools::find(&|name| Some(folder.join(name)).filter(|p| p.exists()))
    }

    pub fn has(&self, machine: Machine) -> bool {
        match machine {
            Machine::Amiga | Machine::AmigaHdf => self.amiga.is_some(),
            Machine::Dos => self.dos.is_some(),
            Machine::C64 => self.c64.is_some(),
        }
    }
}

/// A story as it is to be built, which need not be how it lies on the disk.
#[derive(Clone, Debug, Default)]
pub struct Game {
    /// Of the story's folder; what is built is named after it.
    pub name: String,
    /// The `.adv` files, and the translations as `lang/<code>.txt`.
    pub files: Vec<(String, Vec<u8>)>,
    pub assets: PathBuf,
    /// Instead of the files in `assets` with these names, or beside them. One without a byte is taken away.
    pub over: Vec<(String, Vec<u8>)>,
}

impl Game {
    /// A story as it lies on the disk.
    pub fn read(story: &Path, assets: &Path) -> Res<Game> {
        let story = std::path::absolute(story).map_err(|e| at(story, e))?;
        let mut files = Vec::new();
        for entry in std::fs::read_dir(&story).map_err(|e| at(&story, e))? {
            let path = entry.map_err(|e| at(&story, e))?.path();
            if path.extension().is_some_and(|e| e == "adv") {
                let name = path.file_name().unwrap_or_default().to_string_lossy().into_owned();
                files.push((name, std::fs::read(&path).map_err(|e| at(&path, e))?));
            }
        }
        if files.is_empty() {
            return Err(format!("{}: no .adv file in this folder", story.display()));
        }
        files.sort();
        files.extend(translations(&story));
        let name = story.file_name().map_or("story".into(), |n| n.to_string_lossy().into_owned());
        Ok(Game { name, files, assets: assets.into(), over: Vec::new() })
    }

    /// Where the result will lie.
    pub fn place(&self, machine: Machine, out: &Path) -> PathBuf {
        out.join(match machine {
            Machine::Amiga => format!("{}.adf", self.name),
            Machine::AmigaHdf => format!("{}.hdf", self.name),
            Machine::Dos => format!("{}-dos", self.name),
            Machine::C64 => format!("{}.crt", self.name),
        })
    }

    /// Builds it into the folder `out`. What is wrong is told in the answer.
    pub fn build(&self, machine: Machine, tools: &Tools, out: &Path) -> Done {
        let done = match machine {
            Machine::Amiga => tools.amiga.as_ref().ok_or(AMIGA_NOT_READY.into()).and_then(|t| self.amiga(t, out, false)),
            Machine::AmigaHdf => tools.amiga.as_ref().ok_or(AMIGA_NOT_READY.into()).and_then(|t| self.amiga(t, out, true)),
            Machine::Dos => tools.dos.as_ref().ok_or(DOS_NOT_READY.into()).and_then(|(t, p)| self.dos(t, p, out)),
            Machine::C64 => tools.c64.as_ref().ok_or(C64_NOT_READY.into()).and_then(|t| self.c64(t, out)),
        };
        done.unwrap_or_else(|e| Done::failed(&e))
    }

    /// Writes the story and its pictures into two folders. `want`: which pictures. What was written is added to `list`.
    pub fn stage(&self, story: &Path, assets: &Path, want: &dyn Fn(&str) -> bool, list: &mut Vec<PathBuf>) -> Res<()> {
        let mut put = |path: PathBuf, bytes: &[u8]| {
            write(&path, bytes)?;
            list.push(path);
            Ok::<(), String>(())
        };
        for (name, bytes) in &self.files {
            put(story.join(name), bytes)?;
        }
        for name in files_in(&self.assets)?.into_iter().filter(|n| want(n) && !self.over.iter().any(|o| o.0 == *n)) {
            let from = self.assets.join(&name);
            put(assets.join(&name), &std::fs::read(&from).map_err(|e| at(&from, e))?)?;
        }
        self.over.iter().filter(|o| !o.1.is_empty() && want(&o.0)).try_for_each(|(name, bytes)| put(assets.join(name), bytes))
    }

    /// Lays the game out in `story` and `assets` of a folder that goes away again, and makes something of it there.
    pub fn staged<T>(&self, name: &str, want: &dyn Fn(&str) -> bool, make: impl FnOnce(&Path) -> Res<T>) -> Res<T> {
        let work = work_folder(name);
        let _ = std::fs::remove_dir_all(&work);
        let folders = ["story", "assets"].map(|f| work.join(f));
        let made = folders.iter().try_for_each(|f| std::fs::create_dir_all(f).map_err(|e| at(f, e)));
        let made = made.and_then(|()| self.stage(&folders[0], &folders[1], want, &mut Vec::new())).and_then(|()| make(&work));
        let _ = std::fs::remove_dir_all(&work);
        made
    }

    /// The same with everything, and with the folder for what is built.
    fn packed(&self, name: &str, out: &Path, make: impl FnOnce(&Path) -> Res<Done>) -> Res<Done> {
        self.staged(name, &|_| true, |work| {
            std::fs::create_dir_all(out).map_err(|e| at(out, e))?;
            make(work)
        })
    }

    /// A cartridge. The packer has the player in it.
    fn c64(&self, packer: &Path, out: &Path) -> Res<Done> {
        self.packed("c64", out, |work| {
            let (made, place, report) = (work.join("game.crt"), self.place(Machine::C64, out), work.join("report.json"));
            let ran = run_packer(packer, &["build"], work, &[("--out", &made), ("--report", &report)]);
            let told: serde_json::Value = std::fs::read(&report).ok().and_then(|b| serde_json::from_slice(&b).ok()).unwrap_or_default();
            let word = |v: &serde_json::Value| v.as_str().unwrap_or_default().to_owned();
            let number = |v: &serde_json::Value| v.as_u64().unwrap_or_default();
            let uses = told["limits"].as_array().into_iter().flatten().map(|l| Use {
                what: word(&l["what"]),
                used: number(&l["used"]),
                most: number(&l["most"]),
                unit: word(&l["unit"]),
            });
            let mut done = Done { uses: uses.collect(), ..Done::default() };
            if let Err(e) = ran {
                // The report has it in parts, with the numbers; without one there is only what was printed.
                let told = c64::texts(&told["faults"]).join("\n");
                done.said = faults(if told.is_empty() { &e } else { &told });
            } else {
                std::fs::copy(&made, &place).map_err(|e| at(&place, e))?;
                done.made = Some(place);
                done.about = "Put it on an EasyFlash cartridge, or open it in an emulator.".into();
            }
            done.said.extend(c64::texts(&told["warnings"]).into_iter().map(warning));
            Ok(done)
        })
    }

    /// The story packed by packstory, the player, and the host with RUN.BAT that starts them.
    fn dos(&self, tools: &Path, player: &Path, out: &Path) -> Res<Done> {
        let place = self.place(Machine::Dos, out);
        clear(&place)?;
        self.packed("dos", out, |work| {
            std::fs::create_dir_all(&place).map_err(|e| at(&place, e))?;
            run_program(&tools.join(format!("packstory{EXE}")), [work.join("story"), work.join("assets"), place.clone()].map(Into::into))?;
            for name in ["PLAY.COM", "PLAYER.BIN"] {
                let from = player.join(name);
                std::fs::copy(&from, place.join(name)).map_err(|e| at(&from, e))?;
            }
            // The packer's own check files (the first save the host would compare with), not for the player.
            for name in ["GAME.BIN", "SAVE0.BIN"] {
                let _ = std::fs::remove_file(place.join(name));
            }
            let ship = ["ship".into(), place.clone().into(), player.join("CWSDPMI.EXE").into(), player.join("CWSDPMI.DOC").into()];
            run_program(&tools.join(format!("dos-pack{EXE}")), ship)?;
            let mut list = files_in(&place)?;
            list.retain(|n| n != LIST);
            write(&place.join(LIST), (list.join("\n") + "\n").as_bytes())?;
            let size: u64 = list.iter().filter_map(|n| Some(std::fs::metadata(place.join(n)).ok()?.len())).sum();
            let about = format!(
                "{} files, {:.1} MB. Copy the folder to a 486 or better with 4 MB and VGA, and run RUN.BAT in it.",
                list.len(),
                size as f64 / 1e6
            );
            Ok(Done { made: Some(place.clone()), about, ..Done::default() })
        })
    }

    fn amiga(&self, tools: &Path, out: &Path, hard: bool) -> Res<Done> {
        self.packed("amiga", out, |work| {
            let packer = tools.join(format!("amiga-pack{EXE}"));
            let run = |what: &str, more: &[(&str, &Path)]| run_packer(&packer, &[what], work, more);
            let way = if hard { "hdf-" } else { "" };
            let programs = ["a500", "aga"].map(|m| tools.join(format!("{way}{m}.elf")));
            let [first, to] = if hard { [("--launch", "launch.o"), ("--hdf", "disk.hdf")] } else { [("--boot", "boot.o"), ("--out", "disk.adf")] };
            run("disk", &[("--a500", &programs[0]), ("--aga", &programs[1]), (first.0, &tools.join(first.1)), (to.0, &work.join(to.1))])?;
            // One disk is named disk.adf by the packer, several are disk-1.adf, disk-2.adf ... (the work folder is new for each build).
            let mut made: Vec<PathBuf> = std::fs::read_dir(work)
                .map_err(|e| at(work, e))?
                .filter_map(|e| e.ok().map(|e| e.path()))
                .filter(|p| p.file_name().and_then(|n| n.to_str()).is_some_and(|n| n.starts_with("disk") && (n.ends_with(".adf") || n.ends_with(".hdf"))))
                .collect();
            made.sort();
            if made.is_empty() {
                return Err("the packer for the Amiga wrote no disk".into());
            }
            let mut said = Vec::new();
            let mut about = String::new();
            for (machine, name) in [("a500", "A500"), ("aga", "A1200")] {
                let text = run("numbers", &[("--machine", Path::new(machine))])?;
                let sum = text.lines().find(|l| l.starts_with("all parts")).unwrap_or_default();
                about += &format!(
                    "{name}: {}. ",
                    sum.trim_start_matches("all parts ").replace(", on the disk", " bytes in memory at most, on the disk")
                );
                if machine == "a500" {
                    said.extend(text.lines().filter_map(many_colours));
                }
            }
            let places: Vec<PathBuf> = if made.len() == 1 {
                vec![self.place(if hard { Machine::AmigaHdf } else { Machine::Amiga }, out)]
            } else {
                (1..=made.len()).map(|d| out.join(format!("{}-{d}.adf", self.name))).collect()
            };
            for (from, to) in made.iter().zip(&places) {
                std::fs::copy(from, to).map_err(|e| at(to, e))?;
            }
            about += &if hard {
                "A hard disk for both, for an emulator or a card; the game starts by itself, and nothing has to be put into the drive.".to_string()
            } else if places.len() == 1 {
                "One disk for both; put it into a real Amiga or an emulator.".to_string()
            } else {
                format!("{} disks for both: disk 1 boots, and the game asks for another when it needs it.", places.len())
            };
            Ok(Done { said, made: places.first().cloned(), about, uses: Vec::new() })
        })
    }
}

/// The translations of the story in this folder, as `lang/<code>.txt`.
pub fn translations(story: &Path) -> Vec<(String, Vec<u8>)> {
    let lang = story.join("lang");
    let names = files_in(&lang).unwrap_or_default().into_iter().filter(|n| n.ends_with(".txt"));
    names.filter_map(|name| Some((format!("lang/{name}"), std::fs::read(lang.join(&name)).ok()?))).collect()
}

/// `quay: 210 colours in the pictures, on the A500 0.00312 off`: what is said when a room loses much.
fn many_colours(line: &str) -> Option<Said> {
    let (room, rest) = line.split_once(": ")?;
    let off: f32 = rest.split_once("on the A500 ")?.1.strip_suffix(" off")?.trim().parse().ok()?;
    let colours = rest.split(' ').next()?;
    (off > 0.01).then(|| warning(format!("{room} has {colours} colours; the A500 shows 32 at once, so it will look coarse there")))
}
