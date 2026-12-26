//! A palette of 256 colours for each room, by median cut: the colours of the room's dots are cut into boxes, each box with about half
//! the dots of the box it came from, and each box gives its mean colour. Index 0 is black, the colour of a transparent dot.

use adv_view::pixels::Pic;
use std::collections::HashMap;

type Colour = [u8; 3];

/// Entries after black that the room may use: 254. Index 255 is the key of a sprite's transparent dots, never a dot of a room.
const ENTRIES: usize = 254;

/// The index that means "no dot here" in a sprite cell (`cell_indices`).
pub const KEY_INDEX: u8 = 255;
/// The colour of that index in the palette. Nothing of the room is that colour: the room never gets index 255.
const KEY_COLOUR: [u8; 3] = [255, 0, 255];

/// Panel colours that get an exact entry each, at most. The panel is dot-based letters on a few colours; a median cut would average
/// those few dots into the room's colours.
const RESERVED: usize = 16;

/// The dots of a picture, row by row: the 8-bit colour of each, or None where it is transparent.
fn dots(pic: &Pic) -> Vec<Option<Colour>> {
    let mut out = Vec::with_capacity((pic.w * pic.h) as usize);
    for y in 0..pic.h {
        for x in 0..pic.w {
            let [r, g, b, a] = pic.at(x, y);
            out.push((a >= 128).then_some([r, g, b]));
        }
    }
    out
}

/// The dots in a box, counted.
fn weight(b: &[(Colour, u32)]) -> u64 {
    b.iter().map(|c| c.1 as u64).sum()
}

/// The palette of 256 entries for these dots: entry 0 black, then the `reserved` colours each in an entry of its own, then the
/// means of the median-cut boxes of the other dots, in 8 bits.
pub fn palette_of(dots: &[Option<Colour>], reserved: &[Colour]) -> Vec<Colour> {
    let reserved = &reserved[..reserved.len().min(ENTRIES)];
    let boxes_max = ENTRIES - reserved.len();
    let mut count: HashMap<Colour, u32> = HashMap::new();
    for c in dots.iter().flatten() {
        *count.entry(*c).or_default() += 1;
    }
    // Sorted, so that the same picture always gives the same palette whatever the order of the hash map.
    let mut colours: Vec<(Colour, u32)> = count.into_iter().collect();
    colours.sort();
    let mut boxes: Vec<Vec<(Colour, u32)>> = vec![];
    if !colours.is_empty() {
        boxes.push(colours);
    }
    while boxes.len() < boxes_max {
        // The heaviest box with more than one colour is cut next.
        let Some(at) = (0..boxes.len()).filter(|&i| boxes[i].len() > 1).max_by_key(|&i| (weight(&boxes[i]), i)) else { break };
        let mut b = boxes.swap_remove(at);
        let span = |k: usize| {
            let (lo, hi) = b.iter().fold((u8::MAX, u8::MIN), |(lo, hi), c| (lo.min(c.0[k]), hi.max(c.0[k])));
            hi - lo
        };
        let axis = (0..3).max_by_key(|&k| span(k)).unwrap_or(0);
        b.sort_by_key(|c| (c.0[axis], c.0));
        let (total, mut seen) = (weight(&b), 0u64);
        let mut cut = b.len() / 2;
        for (j, c) in b.iter().enumerate() {
            seen += c.1 as u64;
            if seen * 2 >= total {
                cut = j + 1;
                break;
            }
        }
        let cut = cut.clamp(1, b.len() - 1);
        let high = b.split_off(cut);
        boxes.push(b);
        boxes.push(high);
    }
    let mut palette = vec![[0u8; 3]; 256];
    palette[1..=reserved.len()].copy_from_slice(reserved);
    palette[KEY_INDEX as usize] = KEY_COLOUR;
    let first = 1 + reserved.len();
    for (n, b) in boxes.iter().enumerate() {
        let w = weight(b);
        let mut sum = [0u64; 3];
        for (c, k) in b {
            for j in 0..3 {
                sum[j] += c[j] as u64 * *k as u64;
            }
        }
        palette[first + n] = sum.map(|s| (s / w) as u8);
    }
    palette
}

/// The colours of the dots, most common first, at most `RESERVED` of them.
fn common(dots: &[Option<Colour>]) -> Vec<Colour> {
    let mut count: HashMap<Colour, u32> = HashMap::new();
    for c in dots.iter().flatten() {
        *count.entry(*c).or_default() += 1;
    }
    let mut colours: Vec<(Colour, u32)> = count.into_iter().collect();
    colours.sort_by_key(|(c, k)| (std::cmp::Reverse(*k), *c));
    colours.into_iter().take(RESERVED).map(|(c, _)| c).collect()
}

/// The entry of the palette nearest to a colour.
fn nearest(palette: &[Colour], c: Colour) -> u8 {
    let distance = |p: &Colour| (0..3).map(|j| (p[j] as i32 - c[j] as i32).pow(2)).sum::<i32>();
    palette[..KEY_INDEX as usize].iter().enumerate().min_by_key(|(i, p)| (distance(*p), *i)).map_or(0, |(i, _)| i as u8)
}

/// The entry of the palette nearest to a colour, never the key.
pub fn index_of(palette: &[Colour], c: Colour) -> u8 {
    nearest(palette, c)
}

/// `ROOM.BIN` and `PANEL.BIN` of a room and its panel. The palette is made of the dots of both, so the panel's colours are in it.
/// `ROOM.BIN`: the palette as 6-bit values of the VGA DAC, then one index a dot of the room, row by row. `PANEL.BIN`: one index a
/// dot of the panel, row by row. Transparent dots are index 0, which is black.
pub fn pack(room: &Pic, panel: &Pic) -> (Vec<u8>, Vec<u8>) {
    let palette = palette_for(room, panel);
    let mut bin = dac_bytes(&palette);
    bin.extend(indices(&palette, room));
    (bin, indices(&palette, panel))
}

/// The palette of a room and its panel: the dots of both, and each colour of the panel in an entry of its own.
pub fn palette_for(room: &Pic, panel: &Pic) -> Vec<Colour> {
    let (room_dots, panel_dots) = (dots(room), dots(panel));
    let all: Vec<Option<Colour>> = room_dots.iter().chain(panel_dots.iter()).copied().collect();
    palette_of(&all, &common(&panel_dots))
}

/// The 768 bytes of a palette for the VGA DAC: 6-bit values.
pub fn dac_bytes(palette: &[Colour]) -> Vec<u8> {
    palette.iter().flat_map(|c| c.map(|v| ((v as u32 * 63 + 127) / 255) as u8)).collect()
}

/// One index a dot of the picture, row by row, each the nearest entry of the palette. Transparent dots are 0.
pub fn indices(palette: &[Colour], pic: &Pic) -> Vec<u8> {
    let mut known: HashMap<Colour, u8> = HashMap::new();
    dots(pic)
        .iter()
        .map(|dot| match dot {
            None => 0,
            Some(c) => *known.entry(*c).or_insert_with(|| nearest(palette, *c)),
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn few_colours_are_kept_as_they_are() {
        let dots = [Some([10, 20, 30]), Some([200, 0, 0]), None, Some([10, 20, 30])];
        let palette = palette_of(&dots, &[]);
        assert_eq!(palette[0], [0, 0, 0]);
        assert!(palette.contains(&[10, 20, 30]));
        assert!(palette.contains(&[200, 0, 0]));
    }

    #[test]
    fn a_reserved_colour_gets_an_entry_of_its_own() {
        let dots: Vec<Option<Colour>> = (0..=255u8).map(|v| Some([v, v, v])).collect();
        let palette = palette_of(&dots, &[[200, 30, 10], [20, 20, 90]]);
        assert_eq!(palette[1], [200, 30, 10]);
        assert_eq!(palette[2], [20, 20, 90]);
        assert_eq!(nearest(&palette, [200, 30, 10]), 1);
    }

    #[test]
    fn the_key_is_never_a_room_colour() {
        let dots: Vec<Option<Colour>> = (0..=255u8).map(|v| Some([v, 0, 255 - v])).collect();
        let palette = palette_of(&dots, &[]);
        assert_eq!(palette[KEY_INDEX as usize], KEY_COLOUR);
        assert_ne!(index_of(&palette, KEY_COLOUR), KEY_INDEX);
    }

    #[test]
    fn a_grey_ramp_is_kept_within_a_few_steps() {
        let dots: Vec<Option<Colour>> = (0..=255u8).map(|v| Some([v, v, v])).collect();
        let palette = palette_of(&dots, &[]);
        for v in 0..=255i32 {
            let best = palette.iter().map(|p| (p[0] as i32 - v).abs()).min().unwrap();
            assert!(best <= 3, "grey {v} is {best} steps from the palette");
        }
    }

    #[test]
    fn the_same_dots_give_the_same_palette() {
        let dots: Vec<Option<Colour>> = (0..5000u32).map(|i| Some([(i * 7 % 256) as u8, (i * 13 % 256) as u8, (i % 256) as u8])).collect();
        assert_eq!(palette_of(&dots, &[]), palette_of(&dots, &[]));
    }
}
