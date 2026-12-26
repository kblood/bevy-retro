//! People drawn in single dots (docs/work/C64-FINE-FIGURES.md): what `retro-c64-picture` makes of them, with their zones from `sheet.json`.

use crate::{Res, look::{STYLE, Sprites}};
use retro_c64_picture::{figures::Zones, fine};

pub use retro_c64_picture::fine::{CHANGES, Change, SLACK, Zone};

/// The zones of each cell, from `fine` in its `sheet.json`, as they stand there. Nothing there: the sheet is of another kind.
pub fn read(json: &[u8]) -> Res<Zones> {
    let all: serde_json::Value = serde_json::from_slice(json.strip_prefix(b"\xef\xbb\xbf").unwrap_or(json))?;
    let Some(fine) = all.get("fine") else { return Ok(Zones::new()) };
    Ok(serde_json::from_value(fine.clone()).map_err(|e| format!("fine: {e}"))?)
}
/// The same, if they make sense.
pub fn zones(json: &[u8]) -> Res<Zones> {
    let all = read(json)?;
    fine::sound(&all, &STYLE)?;
    Ok(all)
}
/// The sprites that show these 48 x 42 dots exactly, or all that is in the way of it.
pub fn sprites(dots: &[Option<u8>], zones: &[Zone]) -> Result<Sprites, Vec<String>> {
    fine::sprites(dots, zones, &STYLE)
}
