//! Words and letters.

use crate::{Bytes, Res, Told, cart::{Banks, Place}, look};
use adv_contract::Story;
use adv_view::{
    letters::{self, Face},
    pixels::{Pic, ink},
};
use ami_contract::story::{NEW_ROW, Words, part_ticks};
use ami_pack::story::Packed;

/// Letters are kept as they are in the story: ASCII from the blank on, then those it has beyond that.
const FIRST: u8 = 32;
/// Dots in a row of the panel, and rows for spoken words.
const ROW: i32 = 312;
const SPOKEN: usize = 2;

pub struct Made {
    /// Bank of the words, then the address of each text, one more for the end of the last.
    pub index: Vec<u8>,
    /// How many letters, the width of each with the gap behind it, then 8 rows of each.
    pub letters: Vec<u8>,
    /// By which a saved game knows its story.
    pub stamp: [u8; 4],
    pub title: Vec<u8>,
    /// Where each text lies in the banks, by its number.
    pub places: Vec<Place>,
}

/// `codes`: the letters beyond ASCII, which are those of the story and of the translations (see `language.rs`).
pub fn make(story: &Story, packed: &Packed, codes: &[char], banks: &mut Banks, told: &mut Told) -> Res<Made> {
    let all: Vec<char> = (FIRST..127).map(char::from).chain(codes.iter().copied()).collect();
    let mut widths = vec![];
    let mut rows = vec![];
    for c in &all {
        let text = c.to_string();
        let mut pic = Pic::new(8, 12);
        letters::write(&mut pic, Face::Small, 0, 3, &text, ink(0xffffff));
        // Marks above a capital reach out of the row and are moved into it.
        let top = if (1..3).any(|y| (0..8).any(|x| pic.at(x, y)[3] > 0)) { 1 } else { 3 };
        widths.push(if *c == ' ' { 3 } else { letters::width(Face::Small, &text) as u8 + 1 });
        rows.extend((top..top + 8).map(|y| (0..8).fold(0u8, |b, x| b << 1 | (pic.at(x, y)[3] > 0) as u8)));
    }
    let words = Words(&packed.words);
    let count = u16::from_be_bytes([packed.words[0], packed.words[1]]);
    let (mut index, mut bytes, mut ticks) = (Bytes::default(), vec![], vec![]);
    let mut texts: Vec<Vec<u8>> = vec![];
    for nr in 0..count {
        // Rows are broken anew, for a screen with room for more letters in each; for the time that a part is shown a break counts as before.
        let text: Vec<u8> = words.text(nr).iter().map(|c| if *c == NEW_ROW { b' ' } else { *c }).collect();
        if text.len() > 250 {
            return Err(format!("a text of {} letters is too long", text.len()).into());
        }
        for part in 0.. {
            let Some(p) = words.part(nr, part) else { break };
            ticks.push(part_ticks(p));
            let clean: Vec<u8> = p.iter().map(|c| if *c == NEW_ROW { b' ' } else { *c }).collect();
            if broken(&clean, &widths) > SPOKEN {
                let text: String = clean.iter().map(|c| all[(c - FIRST) as usize]).collect();
                told.warnings.push(format!("too long for {SPOKEN} rows: {text}"));
            }
        }
        texts.push(text);
    }
    // The texts lie one behind the other in as many banks as they need; none is cut in two.
    let mut start = 0;
    let mut places = vec![];
    while start < texts.len() {
        let mut end = start;
        let mut size = 0;
        while end < texts.len() && size + texts[end].len() < crate::cart::BANK {
            size += texts[end].len() + 1;
            end += 1;
        }
        let mut block = vec![];
        let mut at = vec![];
        for t in &texts[start..end] {
            at.push(block.len());
            block.extend(t);
            block.push(0);
        }
        let place = banks.put(&block)?;
        bytes.push(block.len());
        places.extend(at.into_iter().map(|a| (place.bank, place.at + a as u16)));
        start = end;
    }
    // The upper two bits of an address in the window say nothing: they tell which of up to four banks it is.
    let mut used: Vec<u8> = places.iter().map(|p| p.0).collect();
    used.dedup();
    if used.len() > 4 {
        return Err("more than 64 KB of words".into());
    }
    used.resize(4, 0);
    index.all(&used);
    let mut seen = vec![];
    for (bank, at) in &places {
        if !seen.contains(bank) {
            seen.push(*bank);
        }
        let nr = (seen.len() - 1) as u16;
        index.w((at & 0x3fff) | nr << 14);
    }
    told.sizes.push((format!("{} texts", texts.len()), bytes.iter().sum()));
    // Speakers' colours.
    let mut made = Bytes::default();
    made.b(all.len() as u8).all(&widths).all(&rows);
    for a in &packed.names.actors {
        made.b(look::ink(story.actors[a].color));
    }
    let mut stamp = 0x811c_9dc5u32;
    packed.story.iter().chain(&packed.words).for_each(|b| stamp = (stamp ^ *b as u32).wrapping_mul(0x0100_0193));
    let mut title: Vec<u8> = story.title.chars().filter_map(|c| all.iter().position(|k| *k == c)).map(|n| n as u8 + FIRST).take(48).collect();
    title.push(0);
    let places = places.iter().map(|&(bank, at)| Place { bank, at }).collect();
    Ok(Made { index: index.0, letters: made.0, stamp: stamp.to_le_bytes(), title, places })
}

/// Into how many rows the player breaks it: see `write_text` in ui.c.
fn broken(text: &[u8], widths: &[u8]) -> usize {
    let (mut rows, mut pen) = (1, 0);
    for word in text.split(|c| *c == b' ').filter(|w| !w.is_empty()) {
        let wide: i32 = word.iter().map(|c| widths[(c - FIRST) as usize] as i32).sum();
        if pen > 0 && pen + wide > ROW {
            rows += 1;
            pen = 0;
        }
        pen += wide + 3;
    }
    rows
}
