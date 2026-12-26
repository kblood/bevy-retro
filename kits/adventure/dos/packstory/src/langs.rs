//! LANGS.BIN: the flags (drawn by the PC's own code, adv_view::flags) and the names of a story's languages, and the words of each
//! language after the first (its table, as `amiga_pack` packs them). The format is in dos/shared/langs.rs.

use crate::langs_format::{FLAG_H, FLAG_W, MAX_COLOURS, MAX_LANGS};

type Res<T> = Result<T, Box<dyn std::error::Error>>;

/// LANGS.BIN for the languages `codes` (the language of the files first), with the words `tables` of each (the first is empty:
/// its words are WORDS.BIN).
pub fn write(codes: &[String], tables: &[Vec<u8>]) -> Res<Vec<u8>> {
    if !(2..=MAX_LANGS).contains(&codes.len()) || tables.len() != codes.len() {
        return Err(format!("the DOS player takes 2 to {MAX_LANGS} languages, the story has {}", codes.len()).into());
    }
    // The flags, as colour numbers: each colour the flags use, once.
    let mut colours: Vec<[u8; 3]> = vec![];
    let mut langs = vec![];
    for code in codes {
        let lang = adv_pack::language::language(code, FLAG_W, FLAG_H)?;
        let mut dots = Vec::with_capacity(FLAG_W * FLAG_H);
        for rgb in &lang.dots {
            let nr = match colours.iter().position(|c| c == rgb) {
                Some(nr) => nr,
                None => {
                    colours.push(*rgb);
                    colours.len() - 1
                }
            };
            dots.push(nr as u8);
        }
        langs.push((lang.name, dots));
    }
    if colours.len() > MAX_COLOURS {
        return Err(format!("the flags use {} colours, the DOS player has {MAX_COLOURS}", colours.len()).into());
    }
    let mut out = vec![codes.len() as u8, colours.len() as u8];
    for c in &colours {
        out.extend(c);
    }
    for (code, (name, dots)) in codes.iter().zip(&langs) {
        if !name.is_ascii() || name.len() > 255 {
            return Err(format!("language {code}: the name `{name}` is not short ASCII").into());
        }
        out.push(name.len() as u8);
        out.extend(name.bytes());
        out.extend(dots);
    }
    for (nr, table) in tables.iter().enumerate() {
        if (nr == 0) != table.is_empty() {
            return Err("the first language has no table of its own: its words are WORDS.BIN".into());
        }
        out.extend((table.len() as u32).to_le_bytes());
        out.extend(table);
    }
    Ok(out)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::langs_format::{place, parse};

    fn codes(list: &[&str]) -> Vec<String> {
        list.iter().map(|c| c.to_string()).collect()
    }

    #[test]
    fn two_languages_round_trip() {
        let codes = codes(&["da", "en"]);
        let tables = vec![vec![], vec![1u8, 2, 3, 4, 5]];
        let file = write(&codes, &tables).unwrap();
        let langs = parse(&file).expect("the file reads back");
        assert_eq!(langs.count, 2);
        assert_eq!(langs.name(0), b"Dansk");
        assert_eq!(langs.name(1), b"English");
        assert!((2..=MAX_COLOURS).contains(&langs.colours), "the flags use colours: {}", langs.colours);
        assert!(langs.flag(0).iter().all(|&k| (k as usize) < langs.colours));
        assert_eq!(langs.words(0), None);
        assert_eq!(langs.words(1), Some(&[1u8, 2, 3, 4, 5][..]));
    }

    #[test]
    fn a_cut_or_padded_file_is_refused() {
        let file = write(&codes(&["da", "en"]), &[vec![], vec![9u8; 8]]).unwrap();
        assert!(parse(&file[..file.len() - 1]).is_none());
        let mut long = file.clone();
        long.push(0);
        assert!(parse(&long).is_none());
        let mut bad = file.clone();
        bad[0] = 1;
        assert!(parse(&bad).is_none(), "one language is no LANGS.BIN");
    }

    #[test]
    fn the_first_language_has_no_table_of_its_own() {
        assert!(write(&codes(&["da", "en"]), &[vec![1u8], vec![2u8]]).is_err());
        assert!(write(&codes(&["da", "en"]), &[vec![], vec![]]).is_err());
    }

    #[test]
    fn the_flags_stay_on_the_page() {
        for count in 2..=MAX_LANGS {
            for nr in 0..count {
                let (x, y) = place(nr, count);
                assert!(x >= 0 && x + FLAG_W as i32 <= crate::langs_format::WIDE, "flag {nr} of {count} at {x}");
                assert!(y >= 0);
                assert_eq!(crate::langs_format::hit(x + 1, y + 1, count), Some(nr));
            }
        }
    }
}
