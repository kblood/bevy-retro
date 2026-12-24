use crate::{art, game::Game};
use retro_draw::{
    above::{HEIGHT, WIDTH},
    font,
};

const CREAM: u8 = 1;
const INK: u8 = 2;
const AMBER: u8 = 3;
const MINT: u8 = 4;
const GREY: u8 = 5;

pub fn title(pixels: &mut [u8]) {
    pixels.copy_from_slice(art::TITLE);
    rect(pixels, 10, 11, 144, 32, INK);
    text(pixels, 17, 18, "FROM ABOVE", CREAM, 2);
    rect(pixels, 10, 144, 300, 48, INK);
    picture(pixels, 10, 144, art::DRIVER);
    picture(pixels, 262, 144, art::WALKER_PORTRAIT);
    text(pixels, 66, 150, "ENTER  START", AMBER, 1);
    text(pixels, 66, 161, "ARROWS / WASD   DRIVE OR WALK", CREAM, 1);
    text(pixels, 66, 172, "SPACE  BRAKE    E  DOOR", CREAM, 1);
    text(pixels, 66, 183, "P  PAINT        ESC  QUIT", GREY, 1);
}

pub fn hud(pixels: &mut [u8], game: &Game) {
    rect(pixels, 0, HEIGHT - 13, WIDTH, 13, INK);
    let (mode, action) = if game.driving() {
        ("DRIVING", "SPACE BRAKE    E EXIT")
    } else if game.near_door() {
        ("ON FOOT", "E ENTER")
    } else {
        ("ON FOOT", "ARROWS / WASD")
    };
    text(pixels, 7, 190, mode, AMBER, 1);
    text(pixels, 208, 190, action, CREAM, 1);
    for i in 0..8 {
        let lit = (i as i32) * 4 < game.speed().abs();
        rect(pixels, 59 + 5 * i, 192, 3, 4, if lit { MINT } else { 6 });
    }

    // North and an unobtrusive centre marker below the followed actor.
    rect(pixels, 300, 5, 14, 16, INK);
    text(pixels, 304, 9, "N", CREAM, 1);
    let y = if game.driving() { 117 } else { 108 };
    rect(pixels, 158, y, 5, 1, INK);
    rect(pixels, 159, y, 3, 1, MINT);
}

fn picture(pixels: &mut [u8], x: usize, y: usize, from: &[u8]) {
    for (row, line) in from.chunks_exact(48).enumerate() {
        let dest = (y + row) * WIDTH + x;
        pixels[dest..dest + 48].copy_from_slice(line);
    }
}

fn rect(pixels: &mut [u8], x: usize, y: usize, width: usize, height: usize, ink: u8) {
    for row in y..y + height {
        let start = row * WIDTH + x;
        pixels[start..start + width].fill(ink);
    }
}

fn text(pixels: &mut [u8], mut x: usize, y: usize, text: &str, ink: u8, scale: usize) {
    for c in text.chars() {
        let (rows, left, width) = font::shape(c);
        for (row, mask) in rows.into_iter().enumerate() {
            for col in 0..width {
                if mask & (16 >> (col + left)) != 0 {
                    rect(pixels, x + usize::from(col) * scale, y + row * scale, scale, scale, ink);
                }
            }
        }
        x += (usize::from(width) + 1) * scale;
    }
}
