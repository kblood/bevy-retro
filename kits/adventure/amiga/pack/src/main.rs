//! Runs on the PC. Turns the story, its pictures and the program into one disk for both Amigas.
//!
//!     ami-pack disk --a500 game.elf --aga game.elf --boot boot.o --out gannet.adf
//!     ami-pack numbers --machine a500        what everything takes, for docs/AMIGA.md
//!     ami-pack look --out x                  the pictures as each machine shows them, as PNG
//!     ami-pack orders --more test/whole.txt --out x    the walkthrough for `test/look.cpp` (`--steps FILE`: another walkthrough)
//!     ami-pack disk ... --report disks.json --disks auto --place rooms.txt
//!     ami-pack disk ... --out gannet.adf --hdf game.hdf    the same disk as a hard disk image (one disk only; D6)
//!
//! `--story` and `--assets` name other folders than those of this repository. `--report` writes what lies on which disk
//! (see `report.rs`); with `--out` alone the one-disk ADF is written. A story that needs more than one disk is reported, but
//! its disks are not written yet.

use adv_contract::Story;
use ami_contract::{Machine, disk::SECTOR};
use ami_pack::{Made, Res, adf, elf, hdf, ofs, orders, pictures, preview, report, split};
use std::path::PathBuf;

struct Args {
    what: String,
    machine: Machine,
    story: PathBuf,
    assets: PathBuf,
    a500: Option<PathBuf>,
    aga: Option<PathBuf>,
    boot: Option<PathBuf>,
    out: Option<PathBuf>,
    more: Option<PathBuf>,
    report: Option<PathBuf>,
    place: Option<PathBuf>,
    /// The hard disk image of the one disk (see `hdf.rs`).
    hdf: Option<PathBuf>,
    /// `auto`, or the number of disks.
    disks: Option<String>,
    /// The walkthrough for `orders`: by default `walkthrough.txt` of the story, `walkthrough.en.txt` for the English one.
    steps: Option<PathBuf>,
}

fn args() -> Res<Args> {
    let home = std::env::var_os("ADVENTURE_HOME").map_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), PathBuf::from);
    let mut a = Args {
        what: String::new(),
        machine: Machine::A500,
        story: home.join("story/first"),
        assets: home.join("assets"),
        a500: None,
        aga: None,
        boot: None,
        out: None,
        more: None,
        report: None,
        place: None,
        hdf: None,
        disks: None,
        steps: None,
    };
    let mut it = std::env::args().skip(1);
    while let Some(k) = it.next() {
        if !k.starts_with("--") {
            a.what = k;
            continue;
        }
        let v = it.next().ok_or_else(|| format!("{k} needs a value"))?;
        match k.as_str() {
            "--machine" if v == "a500" => a.machine = Machine::A500,
            "--machine" if v == "aga" => a.machine = Machine::Aga,
            "--story" => a.story = v.into(),
            "--assets" => a.assets = v.into(),
            "--a500" => a.a500 = Some(v.into()),
            "--aga" => a.aga = Some(v.into()),
            "--boot" => a.boot = Some(v.into()),
            "--out" => a.out = Some(v.into()),
            "--more" => a.more = Some(v.into()),
            "--report" => a.report = Some(v.into()),
            "--place" => a.place = Some(v.into()),
            "--hdf" => a.hdf = Some(v.into()),
            "--disks" => a.disks = Some(v),
            "--steps" => a.steps = Some(v.into()),
            _ => return Err(format!("{k} {v}: what is that?").into()),
        }
    }
    Ok(a)
}

fn make(a: &Args) -> Res<(Story, Vec<Made>, Vec<pictures::Shown>)> {
    let story = ami_pack::read_story(&a.story)?;
    let (parts, shown) = ami_pack::make(&story, &a.assets)?;
    Ok((story, parts, shown))
}

fn numbers(a: &Args) -> Res<()> {
    let (_, parts, shown) = make(a)?;
    let (mut size, mut stored) = (0, 0);
    println!("{:?}", a.machine);
    for p in &ami_pack::of(&parts, a.machine) {
        let packed = adf::pack(&p.bytes).1.len();
        println!("{:8} {:24} {:7} {:7}", format!("{:?}", p.kind), p.name, p.bytes.len(), packed);
        size += p.bytes.len();
        stored += packed.next_multiple_of(SECTOR);
    }
    println!("all parts {size}, on the disk {stored}");
    for s in &shown {
        println!("{}: {} colours in the pictures, on the A500 {:.5} off", s.name, s.before, s.cost);
        for o in s.finer.iter().filter(|_| a.machine == Machine::Aga) {
            println!("  {:24} {:7} dots, {:5.2} % not as on the PC, by {:4.1} of 255, {} at most", o.name, o.dots, o.share, o.by, o.most);
        }
    }
    Ok(())
}

/// The disk, or the report of where things lie on the disks. Both machines share the disks.
fn disk(a: &Args) -> Res<()> {
    let (Some(a500), Some(aga)) = (&a.a500, &a.aga) else { return Err("--a500 and --aga are needed".into()) };
    if a.out.is_none() && a.report.is_none() {
        return Err("--out FILE or --report FILE is needed".into());
    }
    let disks = match a.disks.as_deref() {
        None | Some("auto") => None,
        Some(n) => Some(n.parse::<usize>().ok().filter(|n| *n >= 1).ok_or_else(|| format!("--disks {n}: `auto` or a number from 1"))?),
    };
    let (story, packed) = ami_pack::packed(&a.story, &a.assets)?;
    let (parts, _) = ami_pack::make(&story, &a.assets)?;
    let side = |machine, program: &PathBuf| -> Res<adf::Side> {
        let program = elf::program(&std::fs::read(program)?)?;
        Ok(adf::Side { machine, program, parts: ami_pack::of(&parts, machine) })
    };
    let sides = [side(Machine::A500, a500)?, side(Machine::Aga, aga)?];

    let code_lens = sides.iter().map(|s| s.program.bytes().map(|c| c.len())).collect::<Res<Vec<_>>>()?;
    // With `--hdf` the parts have the hard disk image's disk to themselves: the program is on the floppy only (D6).
    let no_program = [0usize; 2];
    let space = report::space(if a.hdf.is_some() { &no_program[..] } else { &code_lens[..] });
    // The walkthrough is what the story is played by; a story without one (the editor's staged copy) has no walk, so nothing is
    // copied and no change is counted.
    let walk = match std::fs::read_to_string(a.story.join("walkthrough.txt")) {
        Ok(steps) => orders::visits(&story, &packed.names, &steps)?,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => vec![],
        Err(e) => return Err(e.into()),
    };
    let (place, mut faults) = match &a.place {
        Some(file) => report::place(&std::fs::read_to_string(file)?, &packed.names.rooms, disks),
        None => Default::default(),
    };
    let all: Vec<Made> = sides.iter().flat_map(|s| s.parts.iter().cloned()).collect();
    let plan = report::plan(&all, &walk, space, disks, &place);
    faults.extend(plan.faults.iter().cloned());

    let count = plan.disks();
    let lens: Vec<usize> = sides.iter().map(|s| s.parts.len()).collect();
    let lies = report::lies(&all, &lens, &plan);
    if lies.iter().flatten().any(|d| d.is_empty()) {
        faults.push(split::Fault { code: "part-nowhere", text: "a part lies on no disk: the plan does not name its room".into() });
    }
    for (side, lie) in sides.iter().zip(&lies) {
        let entries: usize = lie.iter().map(|d| d.len()).sum();
        if entries > ami_contract::disk::PARTS {
            faults.push(split::Fault {
                code: "too-many-parts",
                text: format!("{:?} has {entries} entries on the disks, a list holds {}", side.machine, ami_contract::disk::PARTS),
            });
        }
    }
    let names: Vec<PathBuf> = (0..count).map(|d| disk_name(a.out.as_deref(), d, count)).collect();
    let files: Vec<String> = match &a.out {
        Some(_) => names.iter().map(|n| n.file_name().unwrap_or_default().to_string_lossy().into_owned()).collect(),
        None => vec![],
    };
    if let Some(path) = &a.report {
        let text = report::json(&all, &plan, space, &packed.names.rooms, &["a500", "aga"], &files, &faults);
        std::fs::write(path, text)?;
    }
    if !faults.is_empty() {
        let text: Vec<String> = faults.iter().map(|f| f.text.clone()).collect();
        return Err(text.join("\n").into());
    }
    let Some(out) = &a.out else { return Ok(()) };
    let boot = a.boot.as_ref().ok_or("--boot is needed to write the disk")?;
    let boot = elf::section(&std::fs::read(boot)?, ".text")?.1;
    if let Some(path) = &a.hdf {
        // D6: the floppy has the program and nothing else; the hard disk image holds the story on its one disk, which has no
        // program. The image is one file of an OFS partition, so a story on more disks has none.
        if count != 1 {
            return Err("--hdf needs a story that fits on one disk".into());
        }
        let bare: Vec<adf::Side> = sides
            .iter()
            .map(|s| adf::Side { machine: s.machine, program: elf::Program { image: vec![], bss: 0, addresses: vec![] }, parts: s.parts.clone() })
            .collect();
        let story = adf::disks(&boot, &bare, &lies, 1)?.remove(0);
        let floppy_sides: Vec<adf::Side> = sides.into_iter().map(|s| adf::Side { parts: vec![], ..s }).collect();
        let floppy = adf::disks(&boot, &floppy_sides, &vec![vec![]; 2], 1)?.remove(0);
        std::fs::write(&names[0], floppy)?;
        std::fs::write(path, hdf::image(&ofs::volume("GANNET", "gannet.adf", &story)?)?)?;
        return Ok(());
    }
    let disks = adf::disks(&boot, &sides, &lies, count)?;
    for (path, bytes) in names.iter().zip(&disks) {
        std::fs::write(path, bytes)?;
    }
    if count > 1 {
        println!("{count} disks written next to {}", out.display());
    }
    Ok(())
}

/// The file of disk `d` (from 0): the --out file when there is one disk; else the name with the number before the extension.
fn disk_name(out: Option<&std::path::Path>, d: usize, count: usize) -> PathBuf {
    let out = out.map(|p| p.to_path_buf()).unwrap_or_else(|| PathBuf::from("disk.adf"));
    if count == 1 {
        return out;
    }
    let stem = out.file_stem().unwrap_or_default().to_string_lossy().into_owned();
    let ext = out.extension().map(|e| format!(".{}", e.to_string_lossy())).unwrap_or_default();
    out.with_file_name(format!("{stem}-{}{ext}", d + 1))
}

fn main() -> Res<()> {
    let a = args()?;
    match a.what.as_str() {
        "numbers" => numbers(&a),
        "look" => {
            let out = a.out.as_ref().ok_or("--out FOLDER is missing")?;
            std::fs::create_dir_all(out)?;
            let (story, parts, _) = make(&a)?;
            for machine in [Machine::A500, Machine::Aga] {
                for (name, pic) in preview::all(&story, &ami_pack::of(&parts, machine), machine)? {
                    pic.save(&out.join(format!("{name}-{machine:?}.png").to_lowercase()))?;
                }
            }
            Ok(())
        }
        "orders" => {
            let (Some(more), Some(out)) = (&a.more, &a.out) else { return Err("--more and --out are needed".into()) };
            let (story, packed) = ami_pack::packed(&a.story, &a.assets)?;
            let steps = std::fs::read_to_string(a.steps.clone().unwrap_or_else(|| a.story.join("walkthrough.txt")))?;
            std::fs::write(out, orders::orders(&story, &packed.names, &steps, &std::fs::read_to_string(more)?)?)?;
            Ok(())
        }
        "disk" => disk(&a),
        w => Err(format!("`{w}`? disk, numbers, look or orders").into()),
    }
}
