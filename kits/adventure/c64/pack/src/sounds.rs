//! Sounds and tunes of the story, as c64-sound makes them, into the cartridge, and the table by which `player/sound.c` finds them.

use crate::{Bytes, Res, Sound, Told, cart::{Banks, Place}};
use ami_pack::story::Names;
use c64_sound::{Converted, Kind, convert, original};
use std::path::Path;

/// What is heard when somebody takes a thing.
const GOT: &str = "pickup";
/// So long are the pieces that lie in one bank.
const PIECE: usize = 4096;

/// One voice: pieces, each with a jump to the next one behind it: 0, bank, address. Bank 0: the end.
fn voice(orders: &[Vec<u8>], round: bool, banks: &mut Banks) -> Res<Place> {
    let mut pieces: Vec<Vec<u8>> = vec![vec![]];
    for o in orders {
        if pieces[pieces.len() - 1].len() + o.len() > PIECE {
            pieces.push(vec![]);
        }
        let last = pieces.len() - 1;
        pieces[last].extend(o);
    }
    let mut placed = vec![];
    for mut p in pieces {
        let long = p.len() as u16;
        // Read are always six bytes.
        p.extend([0; 6]);
        placed.push((banks.put(&p)?, long));
    }
    for (i, (place, long)) in placed.iter().enumerate() {
        let next = placed.get(i + 1).or(round.then(|| &placed[0])).map_or(Place::default(), |p| p.0);
        let mut jump = Bytes::default();
        jump.b(0).at(next);
        banks.patch(Place { at: place.at + long, ..*place }, &jump.0);
    }
    Ok(placed[0].0)
}

/// got, how many sounds, six bytes for each, once more for `GOT`; nine for each tune.
pub fn make(names: &Names, assets: &Path, banks: &mut Banks, told: &mut Told) -> Res<Vec<u8>> {
    let sounds = names.sounds.iter().map(|n| (Kind::Sound, n.to_string())).chain([(Kind::Sound, GOT.to_string())]);
    let work: Vec<(Kind, String)> = sounds.chain(names.music.iter().map(|n| (Kind::Music, n.to_string()))).collect();
    let made: Vec<Result<Option<Converted>, String>> = std::thread::scope(|s| {
        let all: Vec<_> = work.iter().map(|(kind, name)| s.spawn(|| Ok(original(assets, *kind, name)?.map(|(s, file)| convert(*kind, name, s, !file))))).collect();
        all.into_iter().map(|w| w.join().expect("a sound")).collect()
    });
    let mut table = Bytes::default();
    let got = names.sounds.iter().position(|n| n.as_str() == GOT).map_or(255, |i| i as u8);
    table.b(got).b(names.sounds.len() as u8);
    let mut bytes = 0;
    for ((kind, name), made) in work.iter().zip(made) {
        let voices = if *kind == Kind::Music { 3 } else { 2 };
        // As on the PC, a file that can not be read or a name that nobody has made is silent.
        let made = made.unwrap_or_else(|e| {
            told.warnings.push(e);
            None
        });
        if made.is_none() {
            told.warnings.push(format!("{name}: no such sound, it stays silent"));
        }
        if let Some(c) = &made {
            bytes += c.bytes();
        }
        let seconds = made.as_ref().map_or(0.0, |c| c.original.len() as f32 / c64_sound::heard::RATE as f32);
        told.sounds.push(Sound { kind: *kind, name: name.clone(), seconds, way: made.as_ref().map(|c| c.way) });
        for v in 0..voices {
            table.at(match made.as_ref().and_then(|c| c.voices.get(v)).filter(|o| !o.is_empty()) {
                Some(orders) => voice(orders, *kind == Kind::Music, banks)?,
                None => Place::default(),
            });
        }
    }
    told.sizes.push(("sounds and tunes".into(), bytes));
    Ok(table.0)
}
