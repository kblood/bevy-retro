//! The command line of the DOS packer. Exit codes: 0 written, 1 could not pack (the message says why), 2 wrong use.
//!
//!     dos-pack room <story folder> <assets folder> <out.bin> [--preview <out.png>]
//!     dos-pack rooms <story folder> <assets folder> <walkthrough.txt> <out folder> [--sheet <out.png>]
//!     dos-pack walk <story folder> <assets folder> <out folder> [<room> <x> <y>]
//!     dos-pack ship <game folder> <CWSDPMI.EXE> <cwsdpmi.doc>
//!
//! `room` writes the room to `<out.bin>` (ROOM.BIN) and the panel to PANEL.BIN in the same folder. `rooms` writes R###.BIN and
//! P###.BIN (the panel of the same state) into the out folder, and ROOMS.TXT. `walk` writes the hero's cells, the room's floor and
//! the layers in front of the hero: for the story's start room, or for the named room with the hero standing at x, y in it.

use dos_pack::{Res, draw_start, pack, preview, read_story, sheet, survey, walk, write_parts, write_states};
use std::{path::Path, process::ExitCode};

fn usage() -> ExitCode {
    eprintln!("usage: dos-pack room <story folder> <assets folder> <out.bin> [--preview <out.png>]");
    eprintln!("       dos-pack rooms <story folder> <assets folder> <walkthrough.txt> <out folder> [--sheet <out.png>]");
    eprintln!("       dos-pack walk <story folder> <assets folder> <out folder> [<room> <x> <y>]");
    eprintln!("       dos-pack frames <story folder> <assets folder> <walkthrough.txt> <out folder>");
    eprintln!("       dos-pack survey <story folder> <walkthrough.txt> [--budget <states>]");
    eprintln!("       dos-pack ship <game folder> <CWSDPMI.EXE> <cwsdpmi.doc>");
    ExitCode::from(2)
}

/// The arguments with the option `flag` taken out of them, and the value the option has, if it is there. `None` when the option
/// has no value.
fn option<'a>(rest: &'a [String], flag: &str) -> Option<(Vec<&'a str>, Option<&'a str>)> {
    let mut others: Vec<&str> = rest.iter().map(String::as_str).collect();
    match others.iter().position(|a| *a == flag) {
        None => Some((others, None)),
        Some(at) => {
            let value = *others.get(at + 1)?;
            others.drain(at..=at + 1);
            Some((others, Some(value)))
        }
    }
}

fn pack_room(story_dir: &str, assets_dir: &str, out: &str, png: Option<&str>) -> Res<String> {
    let story = read_story(Path::new(story_dir))?;
    let shot = draw_start(story, Path::new(assets_dir))?;
    let (bin, panel) = pack(&shot.picture, &shot.panel);
    std::fs::write(out, &bin)?;
    let panel_path = Path::new(out).with_file_name("PANEL.BIN");
    std::fs::write(&panel_path, &panel)?;
    if let Some(path) = png {
        preview(&bin, &panel, Path::new(path))?;
    }
    Ok(format!("room {}: {} bytes written to {out}, {} bytes to {}", shot.room, bin.len(), panel.len(), panel_path.display()))
}

fn pack_rooms(story_dir: &str, assets_dir: &str, walkthrough: &str, out: &str, png: Option<&str>) -> Res<String> {
    let story = read_story(Path::new(story_dir))?;
    let text = std::fs::read_to_string(walkthrough)?;
    let states = walk::states(story, Path::new(assets_dir), &text)?;
    write_states(&states, Path::new(out))?;
    if let Some(path) = png {
        sheet(&states, Path::new(path))?;
    }
    Ok(format!("{} room states written to {out}", states.len()))
}

/// The screen after each step of the walkthrough (F000.BIN, ...), for the DOS player to show in turn.
fn pack_frames(story_dir: &str, assets_dir: &str, walkthrough: &str, out: &str) -> Res<String> {
    let story = read_story(Path::new(story_dir))?;
    let text = std::fs::read_to_string(walkthrough)?;
    let (_, frames) = walk::walk(story, Path::new(assets_dir), &text)?;
    dos_pack::write_frames(&frames, Path::new(out))?;
    Ok(format!("{} frames of {} bytes written to {out}", frames.len(), dos_pack::FRAME_BYTES))
}

fn pack_walk(story_dir: &str, assets_dir: &str, out: &str, place: Option<(&str, &str, &str)>) -> Res<String> {
    let story = read_story(Path::new(story_dir))?;
    let place = match place {
        None => None,
        Some((room, x, y)) => {
            let spot = adv_contract::Spot { x: x.parse()?, y: y.parse()? };
            Some((room, spot))
        }
    };
    let parts = walk::parts(story, Path::new(assets_dir), place)?;
    write_parts(&parts, Path::new(out))?;
    Ok(format!("the hero in its walk area {:?}, cells, floor and layers written to {out}", parts.area))
}

/// Surveys the states of the story (see `survey`), and fails when a line of the walkthrough is not one of them.
fn survey_story(story_dir: &str, walkthrough: &str, budget: Option<&str>) -> Res<String> {
    let budget: usize = match budget {
        Some(n) => n.parse()?,
        None => 5000,
    };
    let story = read_story(Path::new(story_dir))?;
    let text = std::fs::read_to_string(walkthrough)?;
    let found = survey::survey(story, &text, budget)?;
    let summary = format!(
        "{} states, {} inputs done, {} ended, deepest {}, {} faults, budget {budget}{}; walkthrough: {} steps, {} on the graph",
        found.states,
        found.edges,
        found.ended,
        found.deepest,
        found.faults,
        if found.stopped { " (stopped at the budget)" } else { "" },
        found.steps,
        found.on_graph
    );
    if found.missing.is_empty() { Ok(summary) } else { Err(format!("{summary}\nnot on the graph: lines {:?}", found.missing).into()) }
}

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let Some((command, rest)) = args.split_first() else { return usage() };
    let result = match command.as_str() {
        "room" => option(rest, "--preview").and_then(|(a, png)| match a.as_slice() {
            [story, assets, out] => Some(pack_room(story, assets, out, png)),
            _ => None,
        }),
        "rooms" => option(rest, "--sheet").and_then(|(a, png)| match a.as_slice() {
            [story, assets, walkthrough, out] => Some(pack_rooms(story, assets, walkthrough, out, png)),
            _ => None,
        }),
        "frames" => match rest {
            [story, assets, walkthrough, out] => Some(pack_frames(story, assets, walkthrough, out)),
            _ => None,
        },
        "survey" => option(rest, "--budget").and_then(|(a, budget)| match a.as_slice() {
            [story, walkthrough] => Some(survey_story(story, walkthrough, budget)),
            _ => None,
        }),
        "ship" => match rest {
            [folder, host, licence] => {
                Some(dos_pack::dpmi::ship(Path::new(folder), Path::new(host), Path::new(licence), dos_pack::dpmi::HOST_NAME, "PLAY.COM"))
            }
            _ => None,
        },
        "walk" => match rest {
            [story, assets, out] => Some(pack_walk(story, assets, out, None)),
            [story, assets, out, room, x, y] => Some(pack_walk(story, assets, out, Some((room.as_str(), x.as_str(), y.as_str())))),
            _ => None,
        },
        _ => None,
    };
    match result {
        None => usage(),
        Some(Ok(message)) => {
            println!("{message}");
            ExitCode::SUCCESS
        }
        Some(Err(e)) => {
            eprintln!("dos-pack: {e}");
            ExitCode::from(1)
        }
    }
}
