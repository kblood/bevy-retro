//! The board itself: rules and picture, in whole numbers. Nothing in here knows Bevy, so any other program could show it too.

pub const WIDTH: usize = 320;
pub const HEIGHT: usize = 200;
/// The paint pots lie in the lowest rows.
const POTS: i32 = 184;
const POT: i32 = 40;
/// Of one paint. The last pot's paint is the one that moves.
const SHADES: usize = 16;

pub struct Board {
    /// What has been drawn, without the pots and the pointer.
    paper: Vec<u8>,
    /// Where the pointer is, in dots of the picture.
    at: (i32, i32),
    drawing: bool,
    /// The button was down the last time, on the paper or on a pot.
    down: bool,
    pot: usize,
    /// Dots drawn, which decide the shade.
    drawn: usize,
}

impl Default for Board {
    fn default() -> Board {
        Board { paper: vec![0; WIDTH * HEIGHT], at: (WIDTH as i32 / 2, HEIGHT as i32 / 2), drawing: false, down: false, pot: 7, drawn: 0 }
    }
}

impl Board {
    pub fn clear(&mut self) {
        self.paper.fill(0);
    }
    pub fn choose(&mut self, pot: usize) {
        self.pot = pot.min(7);
    }

    /// The pointer goes to `to`, and draws on the way if `down`. A press on a pot takes its paint.
    pub fn point(&mut self, to: (i32, i32), down: bool) {
        let to = (to.0.clamp(0, WIDTH as i32 - 1), to.1.clamp(0, HEIGHT as i32 - 1));
        if down && !self.down {
            self.drawing = to.1 < POTS;
            if !self.drawing {
                self.choose((to.0 / POT) as usize);
            }
        }
        self.drawing &= down;
        if self.drawing {
            let from = if self.down { self.at } else { to };
            let (across, along) = (to.0 - from.0, to.1 - from.1);
            let steps = across.abs().max(along.abs()).max(1);
            for step in 1..=steps {
                self.drawn += 1;
                let shade = self.drawn / 4 % SHADES;
                self.blot(from.0 + across * step / steps, from.1 + along * step / steps, (16 + self.pot * SHADES + shade) as u8);
            }
        }
        (self.at, self.down) = (to, down);
    }

    fn blot(&mut self, x: i32, y: i32, colour: u8) {
        for (dy, half) in [(-2, 1), (-1, 2), (0, 2), (1, 2), (2, 1)] {
            for dx in -half..=half {
                if (0..WIDTH as i32).contains(&(x + dx)) && (0..POTS).contains(&(y + dy)) {
                    self.paper[((y + dy) * WIDTH as i32 + x + dx) as usize] = colour;
                }
            }
        }
    }

    /// The whole picture. The palette turns with time, and with it all that was drawn from the last pot, without a dot being touched.
    pub fn draw(&self, millis: u32, pixels: &mut [u8], palette: &mut [[u8; 3]; 256]) {
        pixels.copy_from_slice(&self.paper);
        for (y, row) in pixels.chunks_exact_mut(WIDTH).enumerate().skip(POTS as usize) {
            for (x, dot) in row.iter_mut().enumerate() {
                let (pot, left, top) = (x / POT as usize, x % POT as usize, y - POTS as usize);
                let edge = left == 0 || left == POT as usize - 1 || top == 0 || top == HEIGHT - POTS as usize - 1;
                *dot = if edge { 1 + (pot == self.pot) as u8 } else { (16 + pot * SHADES + left * SHADES / POT as usize) as u8 };
            }
        }
        for step in -4i32..=4 {
            for (x, y) in [(self.at.0 + step, self.at.1), (self.at.0, self.at.1 + step)] {
                if step != 0 && (0..WIDTH as i32).contains(&x) && (0..HEIGHT as i32).contains(&y) {
                    pixels[y as usize * WIDTH + x as usize] = 2;
                }
            }
        }
        *palette = [[0; 3]; 256];
        palette[..3].copy_from_slice(&[[12, 14, 30], [70, 74, 96], [255, 255, 255]]);
        const PAINTS: [[u32; 3]; 7] = [[230, 60, 50], [240, 150, 40], [240, 220, 70], [90, 200, 80], [70, 190, 220], [90, 110, 240], [220, 100, 220]];
        for (pot, paint) in PAINTS.iter().enumerate() {
            for shade in 0..SHADES {
                palette[16 + pot * SHADES + shade] = paint.map(|c| (c * (16 + (shade as u32).abs_diff(8) * 2) / 32) as u8);
            }
        }
        for shade in 0..SHADES {
            // A wheel of six colours, 96 steps round.
            let turn = (shade as u32 * 6 + millis / 20) % 96;
            let part = |from: u32| match (turn + 96 - from) % 96 {
                n @ 0..16 => n * 255 / 16,
                16..48 => 255,
                n @ 48..64 => (64 - n) * 255 / 16,
                _ => 0,
            };
            palette[16 + 7 * SHADES + shade] = [part(64), part(0), part(32)].map(|c| c as u8);
        }
    }
}

#[test]
fn a_pot_is_taken_and_a_line_is_whole() {
    let mut board = Board::default();
    board.point((85, 190), true);
    board.point((85, 100), true);
    assert_eq!((board.pot, board.drawn), (2, 0), "a press on a pot draws nothing until it is let go");
    board.point((10, 50), false);
    board.point((10, 50), true);
    board.point((200, 90), true);
    assert!((10..=200).all(|x| (0..HEIGHT).any(|y| board.paper[y * WIDTH + x] / 16 == 3)));
    board.point((900, -5), true);
    assert_eq!(board.at, (319, 0));
    board.clear();
    assert!(board.paper.iter().all(|&p| p == 0));
}
