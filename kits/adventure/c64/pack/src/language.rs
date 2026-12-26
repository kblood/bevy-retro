//! The other languages of a story on the cartridge. The words of the files are packed as they are, so the rules do not change. A
//! language is a second index of the same numbers: for each number that it translates, the address of its own text; the other
//! numbers keep the text of the files. Texts are found by their bytes, the way `adv-pack` packs them (crates/adv-pack/src/story.rs).
//! docs/C64.md, "Languages".

use crate::{Res, Told, cart::{Banks, Place}};
use adv_contract::Story;
use adv_view::letters::{self, Face};
use adv_parts::story::{NEW_ROW, NEXT_PART, Words};
use adv_pack::story::Packed;
use std::collections::HashMap;

/// How wide a spoken line may be, as the packer of the Amiga breaks it (`SPOKEN` in crates/adv-pack/src/story.rs).
const SPOKEN: i32 = 210;
/// The letters of the font beyond ASCII: 128 letters in all, 95 of them ASCII.
const MOST_BEYOND_ASCII: usize = 33;

/// A language besides that of the files: its text for each number of the words; `None` where the text of the files stays.
pub struct Plan {
    pub code: String,
    pub texts: Vec<Option<Vec<u8>>>,
}

/// Names and labels are packed as they are: `title`, `verb.<id>`, `verb.<id>.joiner`, `actor.<id>`, `item.<id>` and `object.<id>`. Any
/// other key is a line, which is broken into rows as `Packer::line` breaks it (`actor.aksel.look.1` is one).
fn plain(key: &str) -> bool {
    match key.split('.').collect::<Vec<_>>().as_slice() {
        ["title"] => true,
        ["verb" | "actor" | "item" | "object", _] => true,
        ["verb", _, "joiner"] => true,
        _ => false,
    }
}

/// The text as the words hold it, before its letters are looked up.
fn spelled(key: &str, text: &str) -> String {
    if plain(key) {
        return text.to_owned();
    }
    let rows = |p: &String| letters::balanced(Face::Big, p, SPOKEN).join("\n");
    letters::parts(text).iter().map(rows).collect::<Vec<_>>().join("\u{c}")
}

/// Letters as `Codes::code` gives them; a letter that is not there yet is put at the end of `codes`.
fn bytes(text: &str, codes: &mut Vec<char>) -> Res<Vec<u8>> {
    let mut out = Vec::with_capacity(text.len());
    for c in text.chars() {
        out.push(match c {
            ' '..='~' => c as u8,
            '\u{a0}' => b' ',
            '\n' => NEW_ROW,
            '\u{c}' => NEXT_PART,
            _ => {
                let at = codes.iter().position(|k| *k == c).unwrap_or_else(|| {
                    codes.push(c);
                    codes.len() - 1
                });
                if codes.len() > MOST_BEYOND_ASCII {
                    return Err(format!("more letters beyond ASCII than a C64 has room for: {}", codes.iter().collect::<String>()).into());
                }
                (127 + at) as u8
            }
        });
    }
    Ok(out)
}

/// The text the player shows for a number: a new line is a blank, as in `words::make`.
fn shown(text: &[u8]) -> Vec<u8> {
    text.iter().map(|c| if *c == NEW_ROW { b' ' } else { *c }).collect()
}

/// The texts of the words as they are packed, one for each number.
fn lying(packed: &Packed) -> Vec<Vec<u8>> {
    let count = u16::from_be_bytes([packed.words[0], packed.words[1]]);
    let words = Words(&packed.words);
    (0..count).map(|nr| words.text(nr).to_vec()).collect()
}

/// Finds what each translation translates. `codes` gets the letters that the translations need beyond those of the files.
pub fn plan(story: &Story, packed: &Packed, codes: &mut Vec<char>) -> Res<Vec<Plan>> {
    let lying = lying(packed);
    let texts = adv_script::texts(story);
    let mut plans = vec![];
    for code in story.languages().into_iter().skip(1) {
        let Some(table) = story.texts.get(&code) else { continue };
        // Per number: the text the player shows, and the key that gave it.
        let mut given: Vec<Option<(String, Vec<u8>)>> = vec![None; lying.len()];
        for text in &texts {
            let Some(translated) = table.get(&text.key) else { continue };
            let source = bytes(&spelled(&text.key, &text.source), &mut codes.clone())?;
            let nr = lying
                .iter()
                .position(|l| *l == source)
                .ok_or_else(|| format!("`{}` is not among the words of the story", text.key))?;
            let mine = shown(&bytes(&spelled(&text.key, translated), codes)?);
            match &given[nr] {
                Some((other, old)) if *old != mine => {
                    return Err(format!(
                        "`{other}` and `{}` have the same text in the files, `{}`, but are translated to `{}` and `{}`",
                        text.key,
                        text.source,
                        String::from_utf8_lossy(old),
                        String::from_utf8_lossy(&mine)
                    )
                    .into());
                }
                Some(_) => {}
                None => given[nr] = Some((text.key.clone(), mine)),
            }
        }
        let texts = lying
            .iter()
            .zip(given)
            .map(|(l, g)| g.map(|(_, mine)| mine).filter(|mine| *mine != shown(l)))
            .collect();
        plans.push(Plan { code, texts });
    }
    Ok(plans)
}

/// Puts the translated texts into the banks, and gives the index of each language, by its code. `source` is where the texts of the
/// files lie.
pub fn place(plans: &[Plan], source: &[Place], banks: &mut Banks, told: &mut Told) -> Res<Vec<(String, Vec<u8>)>> {
    let mut out = vec![];
    for plan in plans {
        let mut at = source.to_vec();
        let mut put: HashMap<Vec<u8>, Place> = HashMap::new();
        let mut size = 0;
        for (nr, text) in plan.texts.iter().enumerate() {
            let Some(text) = text else { continue };
            let place = match put.get(text) {
                Some(place) => *place,
                None => {
                    // As the texts of the files: each one ends with 0, where the player stops reading (`fetch` in low.c).
                    let mut block = text.clone();
                    block.push(0);
                    size += block.len();
                    let place = banks.put(&block)?;
                    put.insert(text.clone(), place);
                    place
                }
            };
            at[nr] = place;
        }
        told.sizes.push((format!("texts in {}", plan.code), size));
        out.push((plan.code.clone(), index(&at)?));
    }
    Ok(out)
}

/// The index of a language, as `words::make` writes it: the banks in use (up to four), then an address for each number.
fn index(at: &[Place]) -> Res<Vec<u8>> {
    let mut used: Vec<u8> = vec![];
    for p in at {
        if !used.contains(&p.bank) {
            used.push(p.bank);
        }
    }
    if used.len() > 4 {
        return Err("more than 64 KB of words in one language".into());
    }
    let mut out = used.clone();
    out.resize(4, 0);
    for p in at {
        let nr = used.iter().position(|b| *b == p.bank).unwrap_or(0) as u16;
        out.extend(((p.at & 0x3fff) | nr << 14).to_le_bytes());
    }
    Ok(out)
}
