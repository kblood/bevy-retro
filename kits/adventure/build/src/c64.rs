//! What rooms look like on a Commodore 64, and pictures that are drawn for it. They are made by `c64-pack`, the program that makes the
//! cartridge, so they are what the cartridge shows. Those drawn by hand lie in `assets/rooms/<look>/c64`, see docs/C64.md.

use crate::{
    C64_NOT_READY, Game, Said, Tools, fault, faults,
    files::{Res, at, work_folder, write},
    run::run_program,
    warning,
};
use adv_art::pixels::Pic;
use serde_json::Value;
use std::path::Path;

/// A picture that a room can have for the C64.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Slot {
    /// The file without `.png`: `base`, `oven-lit`.
    pub name: String,
    pub of: Option<String>,
    pub state: Option<String>,
    /// The files that are taken for it.
    pub drawn: Vec<String>,
}
/// A room in one state, seen from one place.
#[derive(Clone)]
pub struct Shot {
    pub left: i64,
    pub other: Option<(String, String)>,
    pub pc: Pic,
    pub c64: Pic,
    pub marked: Pic,
    /// Places with too many colours: the dot at the left and at the top, on the C64, and the colours.
    pub broken: Vec<(u64, u64, String)>,
    /// What can hardly be made out.
    pub hard: Vec<String>,
}
/// A room as `c64-pack look` tells it.
#[derive(Clone, Default)]
pub struct Seen {
    pub room: String,
    pub look: String,
    /// Dots across that a picture has to have.
    pub wide: u64,
    pub by_hand: bool,
    pub light: f32,
    pub dots: f32,
    pub slots: Vec<Slot>,
    pub shots: Vec<Shot>,
    pub said: Vec<Said>,
}
/// The folder of the pictures of a room for the C64, among the assets.
pub fn folder(look: &str) -> String {
    format!("rooms/{look}/c64/")
}
pub(crate) fn texts(v: &Value) -> Vec<String> {
    v.as_array().into_iter().flatten().filter_map(|t| t.as_str().map(str::to_owned)).collect()
}
fn colours(names: &[String], v: &Value) -> String {
    let nrs = v.as_array().into_iter().flatten().filter_map(Value::as_u64);
    nrs.filter_map(|c| names.get(c as usize).cloned()).collect::<Vec<_>>().join(", ")
}

/// Asks the packer what a room looks like. What is wrong is told in the answer.
pub fn look(game: &Game, tools: &Tools, room: &str, look: &str) -> Seen {
    let mut out = Seen { room: room.into(), look: look.into(), ..Seen::default() };
    let own = [format!("rooms/{look}/"), format!("things/{look}/")];
    let made = tools.c64.as_ref().ok_or(C64_NOT_READY.to_owned()).and_then(|packer| {
        game.staged("c64-look", &|name| own.iter().any(|o| name.starts_with(o)), |work| {
            let to = work.join("look");
            let args = ["look".into(), "--room".into(), room.into(), "--to".into(), to.clone().into_os_string()];
            let (story, assets) = (work.join("story"), work.join("assets"));
            run_program(packer, args.into_iter().chain(["--story".into(), story.into(), "--assets".into(), assets.into()]))?;
            read(&to, &mut out)
        })
    });
    if let Err(e) = made {
        out.said.extend(faults(&e));
    }
    out
}

fn read(to: &Path, out: &mut Seen) -> Res<()> {
    let file = to.join("report.json");
    let told: Value = serde_json::from_slice(&std::fs::read(&file).map_err(|e| at(&file, e))?).map_err(|e| at(&file, e))?;
    out.said.extend(texts(&told["faults"]).into_iter().map(fault));
    out.said.extend(texts(&told["warnings"]).into_iter().map(warning));
    let names = texts(&told["names"]);
    let Some(room) = told["rooms"].get(0) else { return Ok(()) };
    let word = |v: &Value| v.as_str().map(str::to_owned);
    out.wide = room["wide"].as_u64().unwrap_or(160);
    out.by_hand = room["hand"] == true;
    let number = |v: &Value| v.as_f64().unwrap_or_default() as f32;
    (out.light, out.dots) = (number(&room["settings"]["light"]), number(&room["settings"]["dots"]));
    out.slots = room["files"]
        .as_array()
        .into_iter()
        .flatten()
        .map(|f| Slot {
            name: word(&f["name"]).unwrap_or_default(),
            of: word(&f["of"]),
            state: word(&f["state"]),
            drawn: texts(&f["drawn"]),
        })
        .collect();
    for shot in room["shots"].as_array().into_iter().flatten() {
        let name = shot["name"].as_str().unwrap_or_default();
        let pic = |what: &str| Pic::load(&to.join(format!("{name}-{what}.png")));
        let broken = shot["broken"].as_array().into_iter().flatten();
        let cell = |b: &Value, what: &str, size: u64| b[what].as_u64().unwrap_or_default() * size;
        let clear = shot["clear"].as_object().into_iter().flatten();
        out.shots.push(Shot {
            left: shot["left"].as_i64().unwrap_or_default(),
            other: word(&shot["other"][0]).zip(word(&shot["other"][1])),
            pc: pic("pc")?,
            c64: pic("c64")?,
            marked: pic("marked")?,
            broken: broken.map(|b| (cell(b, "column", 4), cell(b, "row", 8), colours(&names, &b["colours"]))).collect(),
            hard: clear.filter(|c| c.1.as_f64() < told["hard"].as_f64()).map(|c| c.0.clone()).collect(),
        });
    }
    Ok(())
}

/// What is needed to make a picture fit.
pub struct Order {
    pub look: String,
    pub slot: Slot,
    pub pic: Pic,
    /// The base that is there, for a state.
    pub base: Option<Vec<u8>>,
    pub only: Option<[f32; 4]>,
    pub wide: u64,
    pub light: f32,
    pub dots: f32,
}

/// Makes a picture fit. Nothing if there is nothing to take; `said` tells why, and what was changed.
pub fn make(order: &Order, tools: &Tools, said: &mut Vec<Said>) -> Res<Option<Vec<u8>>> {
    let packer = tools.c64.as_ref().ok_or(C64_NOT_READY)?;
    let work = work_folder("c64-paint");
    let _ = std::fs::remove_dir_all(&work);
    let made = make_in(packer, &work, order, said);
    let _ = std::fs::remove_dir_all(&work);
    made
}

fn make_in(packer: &Path, work: &Path, order: &Order, said: &mut Vec<Said>) -> Res<Option<Vec<u8>>> {
    let (from, to, report, base) = (work.join("from.png"), work.join("to.png"), work.join("report.json"), work.join("base.png"));
    write(&from, &order.pic.encode()?)?;
    let mut args = vec!["paint".into(), from.into_os_string(), "--out".into(), to.clone().into_os_string()];
    args.extend(["--report".into(), report.clone().into_os_string(), "--wide".into(), order.wide.to_string().into()]);
    args.extend(["--light".into(), order.light.to_string().into(), "--dots".into(), order.dots.to_string().into()]);
    if let Some(bytes) = &order.base {
        write(&base, bytes)?;
        args.extend(["--base".into(), base.into_os_string()]);
        if let Some([x, y, w, h]) = order.only {
            args.extend(["--only".into(), format!("{x},{y},{w},{h}").into()]);
        }
    }
    run_program(packer, args)?;
    let told: Value = serde_json::from_slice(&std::fs::read(&report).map_err(|e| at(&report, e))?).map_err(|e| at(&report, e))?;
    said.extend(texts(&told["warnings"]).into_iter().map(warning));
    let count = |what: &str| told[what].as_u64().unwrap_or_default();
    if order.base.is_some() {
        let thing = order.slot.of.as_deref().unwrap_or("the thing");
        if count("outside") > 0 {
            let text = format!(
                "Away from {thing} it differs from the picture of the whole room in {} places more. They were left out; take the mark from \"only around the thing\" to have them too.",
                count("outside")
            );
            said.push(warning(text));
        }
        if count("other_than_base") == 0 {
            said.push(fault(format!("Around {thing} it is the same as the picture of the whole room, so it was not taken")));
            return Ok(None);
        }
    }
    let squeezed = told["squeezed"].as_array().cloned().unwrap_or_default();
    if !squeezed.is_empty() {
        let text = format!(
            "{} places of 4 x 8 dots had more than four colours. They were made to fit: {:.1} % of all dots have another colour now.",
            squeezed.len(),
            told["changed"].as_f64().unwrap_or_default()
        );
        said.push(warning(text));
    }
    Ok(Some(std::fs::read(&to).map_err(|e| at(&to, e))?))
}
