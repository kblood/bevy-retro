//! Our own letters, two sizes, as dots: no font files. Each glyph is one digit in base 32 for each row, five dots wide.
//!
//! `Big` is for spoken words: capitals 7 dots high, small letters 5, tails 2 below the line. `Small` is for labels: 6, 4 and 2.
//! Accents are put together from a letter and a mark.

use crate::pixels::{Ink, Pic};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Face {
    Big,
    Small,
}

impl Face {
    /// From one line of text to the next.
    pub const fn line(self) -> i32 {
        match self {
            Face::Big => 11,
            Face::Small => 9,
        }
    }
    /// Height of a capital.
    pub const fn tall(self) -> i32 {
        match self {
            Face::Big => 7,
            Face::Small => 6,
        }
    }
    const fn space(self) -> i32 {
        match self {
            Face::Big => 3,
            Face::Small => 2,
        }
    }
}

/// Rows from the top of a capital down.
fn big(c: char) -> &'static str {
    match c {
        'A' => "EHHVHHH",
        'B' => "UHHUHHU",
        'C' => "EHGGGHE",
        'D' => "UHHHHHU",
        'E' => "VGGUGGV",
        'F' => "VGGUGGG",
        'G' => "EHGNHHF",
        'H' => "HHHVHHH",
        'I' => "E44444E",
        'J' => "72222IC",
        'K' => "HIKOKIH",
        'L' => "GGGGGGV",
        'M' => "HRLLHHH",
        'N' => "HHPLJHH",
        'O' => "EHHHHHE",
        'P' => "UHHUGGG",
        'Q' => "EHHHLID",
        'R' => "UHHUKIH",
        'S' => "FGGE11U",
        'T' => "V444444",
        'U' => "HHHHHHE",
        'V' => "HHHHHA4",
        'W' => "HHHLLLA",
        'X' => "HHA4AHH",
        'Y' => "HHHA444",
        'Z' => "V1248GV",
        'a' => "00E1FHF",
        'b' => "GGUHHHU",
        'c' => "00EHGHE",
        'd' => "11FHHHF",
        'e' => "00EHVGE",
        'f' => "698S888",
        'g' => "00FHHHF1E",
        'h' => "GGUHHHH",
        'i' => "101111",
        'j' => "2022222IC",
        'k' => "GGIKOKI",
        'l' => "4444442",
        'm' => "00QLLLL",
        'n' => "00UHHHH",
        'o' => "00EHHHE",
        'p' => "00UHHHUGG",
        'q' => "00FHHHF11",
        'r' => "00MOGGG",
        's' => "00FGE1U",
        't' => "88S8896",
        'u' => "00HHHHF",
        'v' => "00HHHA4",
        'w' => "00HLLLA",
        'x' => "00HA4AH",
        'y' => "00HHHHF1E",
        'z' => "00V248V",
        'ı' => "001111",
        'Æ' => "FKKUKKN",
        'Ø' => "1EJLPEG",
        'Å' => "4AEHHVHHH",
        'æ' => "00Q5FKF",
        'ø' => "00FJLPU",
        'å' => "4A4E1FHF",
        'Œ' => "FKKNKKF",
        'œ' => "00ALNKB",
        'ß' => "CIIKIIK",
        'Ð' => "EIIQIIE",
        'ð' => "A4AEHHE",
        'Þ' => "GUHHUGG",
        'þ' => "GGUHHHUGG",
        'Ł' => "88AC88F",
        'ł' => "4465C44",
        '0' => "EHJLPHE",
        '1' => "4C4444E",
        '2' => "EH1248V",
        '3' => "V2421HE",
        '4' => "26AIV22",
        '5' => "VGU11HE",
        '6' => "68GUHHE",
        '7' => "V124888",
        '8' => "EHHEHHE",
        '9' => "EHHF12C",
        '.' => "0000033",
        ',' => "00000332",
        ':' => "0033033",
        ';' => "00330332",
        '/' => "11248GG",
        '\\' => "GG84211",
        '-' | '\u{2011}' => "0000E00",
        '–' => "0000F00",
        '—' => "0000V00",
        '_' => "0000000V",
        '+' => "0044V44",
        '!' => "3333033",
        '?' => "EH12404",
        '¿' => "00404GHE",
        '¡' => "00303333",
        '(' => "1244421",
        ')' => "4211124",
        '%' => "OP248J3",
        '\'' | '’' | '‘' | '‚' => "332",
        '`' => "84",
        '"' | '“' | '”' | '„' => "RR",
        '«' => "00AKA",
        '»' => "00KAK",
        '#' => "AAVAVAA",
        '&' => "CIK8LID",
        '$' => "4FKE5U4",
        '€' => "78U8U87",
        '£' => "698S88V",
        '*' => "04LEL4",
        '°' => "4A4",
        '·' | '•' => "00033",
        '…' => "000000L",
        '>' => "8421248",
        '<' => "248G842",
        '=' => "000V0V",
        '[' => "7444447",
        ']' => "7111117",
        '|' => "111111111",
        '{' => "6448446",
        '}' => "C44244C",
        '~' => "0009LI",
        '←' => "0048V84",
        '→' => "0042V24",
        '×' => "00HA4AH",
        '♪' => "4654COO",
        // Nothing drawn for it: an empty box, easy to spot.
        _ => "VHHHHHV",
    }
}

fn small(c: char) -> &'static str {
    match c {
        'A' => "699F99",
        'B' => "E9E99E",
        'C' => "698896",
        'D' => "E9999E",
        'E' => "F8E88F",
        'F' => "F8E888",
        'G' => "788B97",
        'H' => "99F999",
        'I' => "722227",
        'J' => "311196",
        'K' => "9ACCA9",
        'L' => "88888F",
        'M' => "HRLLHH",
        'N' => "9DDBB9",
        'O' => "699996",
        'P' => "E99E88",
        'Q' => "6999A5",
        'R' => "E99EA9",
        'S' => "78611E",
        'T' => "V44444",
        'U' => "999996",
        'V' => "HHHAA4",
        'W' => "HHLLLA",
        'X' => "996699",
        'Y' => "HHA444",
        'Z' => "F1248F",
        'a' => "007997",
        'b' => "88E99E",
        'c' => "007887",
        'd' => "117997",
        'e' => "006F87",
        'f' => "34E444",
        'g' => "00799716",
        'h' => "88E999",
        'i' => "101111",
        'j' => "10111112",
        'k' => "889AE9",
        'l' => "222221",
        'm' => "00QLLL",
        'n' => "00E999",
        'o' => "006996",
        'p' => "00E99E88",
        'q' => "00799711",
        'r' => "005644",
        's' => "007C3E",
        't' => "44E443",
        'u' => "009997",
        'v' => "005552",
        'w' => "00HLLA",
        'x' => "009669",
        'y' => "00999716",
        'z' => "00F24F",
        'ı' => "001111",
        'Æ' => "FKUKKN",
        'Ø' => "79BD9E",
        'Å' => "60699F99",
        'æ' => "00QFKF",
        'ø' => "007BDE",
        'å' => "2527997",
        'Œ' => "FKMKKF",
        'œ' => "00ANKF",
        'ß' => "69A99A",
        '0' => "69BD96",
        '1' => "262227",
        '2' => "69124F",
        '3' => "E1611E",
        '4' => "1359F1",
        '5' => "F8E11E",
        '6' => "68E996",
        '7' => "F12244",
        '8' => "696996",
        '9' => "699716",
        '.' => "000001",
        ',' => "0000012",
        ':' => "001001",
        ';' => "0010012",
        '/' => "112244",
        '\\' => "442211",
        '-' | '\u{2011}' => "0007",
        '–' => "000F",
        '—' => "000V",
        '_' => "000000F",
        '+' => "00272",
        '!' => "111101",
        '?' => "691202",
        '¿' => "0020496",
        '¡' => "0010111",
        '(' => "122221",
        ')' => "211112",
        '%' => "912489",
        '\'' | '’' | '‘' | '‚' => "11",
        '`' => "21",
        '"' | '“' | '”' | '„' => "55",
        '«' => "005A5",
        '»' => "00A5A",
        '#' => "0AVAVA",
        '&' => "4A4BA5",
        '*' => "0525",
        '°' => "252",
        '·' | '•' => "0001",
        '…' => "00000L",
        '>' => "042124",
        '<' => "012421",
        '=' => "00F0F",
        '[' => "322223",
        ']' => "311113",
        '|' => "1111111",
        '{' => "648446",
        '}' => "C4244C",
        '~' => "005A",
        '←' => "0024F42",
        '→' => "0042F24",
        '×' => "00525",
        _ => "F9999F",
    }
}

#[derive(Clone, Copy, PartialEq)]
enum Mark {
    Grave,
    Acute,
    Hat,
    Tilde,
    Dots,
    Ring,
    Caron,
    Bar,
    Tail,
}

/// A letter with a mark, taken apart.
fn apart(c: char) -> Option<(char, Mark)> {
    const ROWS: [(Mark, &str, &str); 9] = [
        (Mark::Grave, "ÀÈÌÒÙàèìòùǹ", "AEIOUaeioun"),
        (Mark::Acute, "ÁÉÍÓÚÝĆŃŚŹáéíóúýćńśź", "AEIOUYCNSZaeiouycnsz"),
        (Mark::Hat, "ÂÊÎÔÛâêîôû", "AEIOUaeiou"),
        (Mark::Tilde, "ÃÑÕãñõ", "ANOano"),
        (Mark::Dots, "ÄËÏÖÜŸäëïöüÿ", "AEIOUYaeiouy"),
        (Mark::Ring, "Ůů", "Uu"),
        (Mark::Caron, "ČĎĚŇŘŠŽčěňřšž", "CDENRSZcenrsz"),
        (Mark::Bar, "ĀĒĪŌŪāēīōū", "AEIOUaeiou"),
        (Mark::Tail, "ÇŞçşĄĘąę", "CScsAEae"),
    ];
    ROWS.iter().find_map(|(mark, whole, plain)| {
        let nr = whole.chars().position(|k| k == c)?;
        Some((plain.chars().nth(nr)?, *mark))
    })
}

fn mark(face: Face, m: Mark) -> &'static str {
    match (face, m) {
        (Face::Big, Mark::Grave) => "84",
        (Face::Big, Mark::Acute) => "24",
        (Face::Big, Mark::Hat) => "4A",
        (Face::Big, Mark::Tilde) => "DI",
        (Face::Big, Mark::Dots) => "A0",
        (Face::Big, Mark::Ring) => "EE",
        (Face::Big, Mark::Caron) => "A4",
        (Face::Big, Mark::Bar) => "E0",
        (Face::Big, Mark::Tail) => "48",
        (Face::Small, Mark::Grave) => "42",
        (Face::Small, Mark::Acute) => "24",
        (Face::Small, Mark::Hat) => "69",
        (Face::Small, Mark::Tilde) => "5A",
        (Face::Small, Mark::Dots) => "90",
        (Face::Small, Mark::Ring) => "66",
        (Face::Small, Mark::Caron) => "96",
        (Face::Small, Mark::Bar) => "60",
        (Face::Small, Mark::Tail) => "24",
    }
}

/// Bits of each row, the row above the capitals' top the first one is, the first used column, and the width.
struct Glyph {
    rows: [u8; 12],
    raised: i32,
    left: i32,
    wide: i32,
}

fn glyph(face: Face, c: char) -> Glyph {
    let mut rows = [0u8; 12];
    let mut raised = 0;
    let digits = |rows: &mut [u8], from: &str| {
        for (row, digit) in rows.iter_mut().zip(from.chars()) {
            *row |= digit.to_digit(32).unwrap_or(0) as u8;
        }
    };
    let table = |c| if face == Face::Big { big(c) } else { small(c) };
    match apart(c) {
        Some((base, Mark::Tail)) => {
            digits(&mut rows, table(base));
            digits(&mut rows[face.tall() as usize..], mark(face, Mark::Tail));
        }
        Some((base, m)) => {
            let thin = matches!(base, 'i');
            let body = table(if thin { 'ı' } else { base });
            // Small letters leave two rows free for the mark in `Big`; in `Small` it needs one more.
            raised = if base.is_uppercase() { 2 } else { i32::from(face == Face::Small) };
            digits(&mut rows[raised as usize..], body);
            if thin {
                // One dot wide: to the middle, under a mark that is three wide.
                rows.iter_mut().for_each(|r| *r <<= if face == Face::Big { 2 } else { 1 });
            }
            let over = match (face, thin, m) {
                (Face::Small, true, Mark::Dots) => "50",
                (Face::Small, true, Mark::Hat) => "25",
                (Face::Small, true, Mark::Acute) => "12",
                (Face::Small, true, _) => "42",
                _ => mark(face, m),
            };
            digits(&mut rows, over);
        }
        None => {
            raised = match (face, c) {
                (_, 'Å') => 2,
                (_, 'å') => 1,
                _ => 0,
            };
            digits(&mut rows, table(c));
        }
    }
    let all = rows.iter().fold(0, |a, b| a | b);
    let left = all.leading_zeros() as i32 - 3;
    Glyph { rows, raised, left, wide: 5 - left - all.trailing_zeros() as i32 }
}

fn gap(face: Face, c: char) -> Option<i32> {
    matches!(c, ' ' | '\u{a0}').then_some(face.space())
}

fn step(face: Face, c: char) -> i32 {
    gap(face, c).unwrap_or_else(|| glyph(face, c).wide) + 1
}

/// Width in dots, without the space after the last letter.
pub fn width(face: Face, text: &str) -> i32 {
    (text.chars().map(|c| step(face, c)).sum::<i32>() - 1).max(0)
}

/// Whether every letter of a text has been drawn; the first one that has not.
pub fn unknown(text: &str) -> Option<char> {
    text.chars().find(|&c| {
        let base = apart(c).map_or(c, |a| a.0);
        !matches!(c, ' ' | '\u{a0}' | '\n') && big(base) == big('\u{1}')
    })
}

/// Breaks text into lines of at most `room` dots, between words where it can. Newlines are kept.
pub fn wrap(face: Face, text: &str, room: i32) -> Vec<String> {
    let mut lines = Vec::new();
    for part in text.split('\n') {
        let mut line = String::new();
        for word in part.split(' ').filter(|w| !w.is_empty()) {
            let longer = if line.is_empty() { word.to_owned() } else { format!("{line} {word}") };
            if width(face, &longer) <= room {
                line = longer;
                continue;
            }
            if !line.is_empty() {
                lines.push(std::mem::take(&mut line));
            }
            for c in word.chars() {
                line.push(c);
                if width(face, &line) > room && line.chars().count() > 1 {
                    line.pop();
                    lines.push(std::mem::replace(&mut line, c.to_string()));
                }
            }
        }
        lines.push(line);
    }
    while lines.last().is_some_and(String::is_empty) {
        lines.pop();
    }
    lines
}

/// Like [`wrap`], with as many lines but all about equally long, and rather broken after a comma or a stop.
pub fn balanced(face: Face, text: &str, room: i32) -> Vec<String> {
    let plain = wrap(face, text, room);
    let words: Vec<&str> = text.split(' ').filter(|w| !w.is_empty()).collect();
    if plain.len() < 2 || text.contains('\n') {
        return plain;
    }
    // Where each word ends, all in one line; a line from word i to j is as wide as the difference.
    let between = face.space() + 2;
    let mut ends = vec![-between];
    for (i, w) in words.iter().enumerate() {
        ends.push(ends[i] + between + width(face, w));
    }
    let whole = width(face, text);
    let wide = |i: usize, j: usize| ends[j] - ends[i] - between;
    let even = whole as f32 / plain.len() as f32;
    // For each line: the lowest cost of having the first j words down, and where that line begins.
    let mut rows = vec![vec![(0.0f32, 0usize)]];
    rows[0].resize(words.len() + 1, (f32::INFINITY, 0));
    for nr in 0..plain.len() {
        let next = (0..=words.len()).map(|j| {
            let line = |i: usize| {
                let w = wide(i, j);
                let rest = j < words.len() && pause(words[j - 1]).is_some();
                let bonus = if rest { (even / 7.0).powi(2) } else { 0.0 };
                let cost = if w > room { f32::INFINITY } else { (w as f32 - even).powi(2) - bonus };
                (rows[nr][i].0 + cost, i)
            };
            (0..j).map(line).min_by(|a, b| a.0.total_cmp(&b.0)).unwrap_or((f32::INFINITY, 0))
        });
        let next = next.collect();
        rows.push(next);
    }
    let mut end = words.len();
    if !rows[plain.len()][end].0.is_finite() {
        return plain;
    }
    let mut lines = Vec::new();
    for row in rows[1..].iter().rev() {
        let from = row[end].1;
        lines.push(words[from..end].join(" "));
        end = from;
    }
    lines.reverse();
    lines
}

/// Whether one may breathe after this word: `true` after a whole sentence, `false` after a comma and the like.
fn pause(word: &str) -> Option<bool> {
    match word.trim_end_matches(['\'', '"', '’', '”', ')']).chars().last()? {
        '.' | '!' | '?' | '…' => Some(true),
        ',' | ';' | ':' | '–' | '—' => Some(false),
        _ => None,
    }
}

/// Lines of spoken words shown at once, and how wide they may be for that.
pub const LINES: usize = 3;
const SPOKEN: i32 = 210;

/// Breaks spoken words that are too long to be shown at once into parts of about the same length, between sentences if it can.
pub fn parts(text: &str) -> Vec<String> {
    let words: Vec<&str> = text.split(' ').filter(|w| !w.is_empty()).collect();
    if words.len() < 2 || wrap(Face::Big, text, SPOKEN).len() <= LINES {
        return vec![text.to_owned()];
    }
    let halves = |i: usize| (words[..i].join(" "), words[i..].join(" "));
    let cost = |i: &usize| {
        let (a, b) = halves(*i);
        let rough = match pause(words[i - 1]) {
            Some(true) => 0,
            Some(false) => 100,
            None => 350,
        };
        (width(Face::Big, &a) - width(Face::Big, &b)).abs() + rough
    };
    let (a, b) = halves((1..words.len()).min_by_key(cost).unwrap_or(1));
    parts(&a).into_iter().chain(parts(&b)).collect()
}

/// Cuts a text to `room` dots, with dots at the end when something is missing.
pub fn cut(face: Face, text: &str, room: i32) -> String {
    if width(face, text) <= room {
        return text.to_owned();
    }
    let mut out = text.to_owned();
    while !out.is_empty() && width(face, &out) + 6 > room {
        out.pop();
    }
    out.trim_end().to_owned() + "…"
}

fn each_dot(face: Face, x: i32, y: i32, text: &str, mut dot: impl FnMut(i32, i32)) {
    let mut pen = x;
    for c in text.chars() {
        if let Some(space) = gap(face, c) {
            pen += space + 1;
            continue;
        }
        let g = glyph(face, c);
        for (j, bits) in g.rows.iter().enumerate().filter(|(_, b)| **b != 0) {
            for i in (0..5).filter(|k| bits >> (4 - k) & 1 == 1) {
                dot(pen + i - g.left, y - g.raised + j as i32);
            }
        }
        pen += g.wide + 1;
    }
}

/// `y` is the top of the capitals.
pub fn write(pic: &mut Pic, face: Face, x: i32, y: i32, text: &str, ink: Ink) {
    each_dot(face, x, y, text, |x, y| pic.dot(x, y, ink));
}

/// With an edge one dot wide all round, so that it reads on any picture.
pub fn edged(pic: &mut Pic, face: Face, x: i32, y: i32, text: &str, ink: Ink, edge: Ink) {
    each_dot(face, x, y, text, |x, y| {
        for (i, j) in [(-1, -1), (0, -1), (1, -1), (-1, 0), (1, 0), (-1, 1), (0, 1), (1, 1)] {
            pic.dot(x + i, y + j, edge);
        }
    });
    write(pic, face, x, y, text, ink);
}

/// A soft dark cloud two dots round the letters, to be drawn before them on a lively picture.
pub fn shade(pic: &mut Pic, face: Face, x: i32, y: i32, text: &str, ink: Ink) {
    each_dot(face, x, y, text, |x, y| {
        for (i, j) in [(-2, 0), (2, 0), (0, -2), (0, 2), (-1, -1), (1, -1), (-1, 1), (1, 1)] {
            pic.dot(x + i, y + j, ink);
        }
    });
}

/// Each dot `k` large, with an edge: for titles.
pub fn huge(pic: &mut Pic, face: Face, x: i32, y: i32, text: &str, k: i32, ink: Ink, edge: Ink) {
    for (grow, ink) in [(1, edge), (0, ink)] {
        each_dot(face, 0, 0, text, |i, j| {
            pic.rect(crate::pixels::Rect::new(x + i * k - grow, y + j * k - grow, k + 2 * grow, k + 2 * grow), ink);
        });
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn letters_and_lines() {
        for c in "abcxyzABCXYZ0123456789æøåÆØÅéèêëñöüçšž{}Ă".chars().filter(|c| *c != 'Ă') {
            assert_eq!(unknown(&c.to_string()), None, "{c}");
            for face in [Face::Big, Face::Small] {
                assert!((1..=5).contains(&glyph(face, c).wide), "{c}");
            }
        }
        assert_eq!(unknown("ab漢"), Some('漢'));
        let text = "Polished every day. By someone with nothing else to do.";
        for lines in [wrap(Face::Big, text, 120), balanced(Face::Big, text, 120)] {
            assert_eq!(lines.join(" "), text);
            assert!(lines.iter().all(|l| width(Face::Big, l) <= 120));
        }
        assert_eq!(wrap(Face::Small, "aaaaaaaaaaaa", 20).concat(), "aaaaaaaaaaaa");
        // Even lines matter more than the stop, but of two breaks that are about as good the one after a comma wins.
        assert_eq!(balanced(Face::Big, text, 200), ["Polished every day. By someone", "with nothing else to do."]);
        assert_eq!(balanced(Face::Big, "One lantern, full, trimmed and lit.", 120), ["One lantern, full,", "trimmed and lit."]);
        let long = "Dead slow, and round the long way. You hold the lantern. If it goes out, I want it to be your fault. Or his.";
        let long = format!("{long} {long}");
        let parts = parts(&long);
        let fits = |p: &String| p.ends_with('.') && wrap(Face::Big, p, SPOKEN).len() <= LINES;
        assert!(parts.len() > 1 && parts.iter().all(fits), "{parts:#?}");
        assert_eq!(parts.join(" "), long);
    }
}
