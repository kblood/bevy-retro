//! A row of text that is put together without `core::fmt`, which would take more of the disk than the rest of the game.

#[derive(Clone, Copy)]
pub struct Line {
    text: [u8; 80],
    used: usize,
}

impl Line {
    pub const fn new() -> Line {
        Line { text: [0; 80], used: 0 }
    }
    pub fn clear(&mut self) -> &mut Line {
        self.used = 0;
        self
    }
    pub fn bytes(&self) -> &[u8] {
        &self.text[..self.used]
    }
    pub fn text(&mut self, t: &[u8]) -> &mut Line {
        for &b in t {
            if self.used < self.text.len() {
                self.text[self.used] = b;
                self.used += 1;
            }
        }
        self
    }
    pub fn number(&mut self, mut n: u32) -> &mut Line {
        let mut digits = [0; 10];
        let mut i = digits.len();
        loop {
            i -= 1;
            digits[i] = b'0' + (n % 10) as u8;
            n /= 10;
            if n == 0 {
                break;
            }
        }
        self.text(&digits[i..])
    }
}
