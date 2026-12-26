//! Pictures of a room drawn for the C64: `assets/rooms/<look>/c64/`, see docs/C64.md.

use crate::{
    Res,
    choose::Settings,
    look::{HIGH, Inks},
};
use adv_view::pixels::Pic;
use std::{collections::BTreeMap, path::Path};

/// Colours of the sixteen; `None`: what lies under it is seen.
#[derive(Clone, Debug)]
pub struct Grid {
    pub wide: usize,
    pub dots: Vec<Option<u8>>,
}

#[derive(Default)]
pub struct Hand {
    pub base: Option<Grid>,
    /// What lies far behind a wide room, and lags behind when it scrolls; what is before it comes from the base.
    pub far: Option<Grid>,
    /// By the name of the file without its ending, `_` as `-`.
    pub states: BTreeMap<String, Grid>,
    pub settings: Settings,
    pub warnings: Vec<String>,
}

pub fn plain(name: &str) -> String {
    name.to_lowercase().replace(['_', ' '], "-")
}

/// Reads one picture dot for dot, and says what colours it has.
pub fn grid(pic: &Pic) -> (Grid, Inks) {
    let inks = Inks::of(pic);
    let mut seen: std::collections::HashMap<[u8; 3], u8> = Default::default();
    let dots = pic.dots.iter().map(|d| (d[3] > 127).then(|| *seen.entry([d[0], d[1], d[2]]).or_insert_with_key(|rgb| inks.nr(*rgb).0)));
    (Grid { wide: pic.w as usize, dots: dots.collect() }, inks)
}

/// `wide`: width of the room in dots of the C64.
pub fn read(assets: &Path, look: &str, wide: usize) -> Res<Hand> {
    let dir = assets.join("rooms").join(look).join("c64");
    let mut out = Hand::default();
    if !dir.is_dir() {
        return Ok(out);
    }
    if let Ok(text) = std::fs::read(dir.join("settings.json")) {
        let read = serde_json::from_slice::<Settings>(&text).map_err(|e| e.to_string()).and_then(Settings::checked);
        out.settings = read.map_err(|e| format!("rooms/{look}/c64/settings.json: {e}"))?;
    }
    let mut files: Vec<_> =
        std::fs::read_dir(&dir)?.filter_map(|f| Some(f.ok()?.path())).filter(|p| p.extension().is_some_and(|e| e == "png")).collect();
    files.sort();
    for file in files {
        let name = file.file_stem().unwrap_or_default().to_string_lossy().into_owned();
        let shown = format!("rooms/{look}/c64/{name}.png");
        let pic = Pic::load(&file)?;
        if (pic.w as usize, pic.h as usize) != (wide, HIGH) {
            return Err(format!(
                "{shown} has {} x {} dots, it must have {wide} x {HIGH} (bring it in once more on the C64 page of the editor, or with `c64-pack paint`)",
                pic.w, pic.h
            )
            .into());
        }
        let (grid, inks) = grid(&pic);
        if let Some(told) = inks.told() {
            out.warnings.push(format!("{shown}: {told}"));
        }
        if name == "base" {
            if grid.dots.iter().any(Option::is_none) {
                return Err(format!("{shown} has holes: the base must cover the whole picture").into());
            }
            out.base = Some(grid);
        } else if name == "far" {
            out.far = Some(grid);
        } else {
            out.states.insert(plain(&name), grid);
        }
    }
    // A state that covers everything means what it changes: else it would hide the states of other things.
    if let Some(base) = &out.base {
        for state in out.states.values_mut().filter(|s| s.dots.iter().all(Option::is_some)) {
            state.dots.iter_mut().zip(&base.dots).filter(|(d, b)| d == b).for_each(|(d, _)| *d = None);
        }
    }
    if out.base.is_none() && !out.states.is_empty() {
        out.warnings.push(format!("rooms/{look}/c64 has no base.png, so its other pictures are not used"));
        out.states.clear();
    }
    if out.base.is_none() {
        out.far = None;
    }
    Ok(out)
}
