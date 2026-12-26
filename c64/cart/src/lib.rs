//! The cartridge: EasyFlash, 64 banks of 16 KB, as a `.crt` file. A bank lies at $8000, its second half at $A000; the machine starts with
//! bank 0 and its second half at $E000, so that the processor finds its first jump there.
//!
//! What lies in the first banks is the player's business: it is given to [`Banks::new`] as it is. The rest is filled by [`Banks::put`].

use std::{fmt, ops::Range};

pub const BANK: usize = 0x4000;
pub const WINDOW: u16 = 0x8000;
/// What an EasyFlash has.
pub const COUNT: usize = 64;

/// Where something lies: the address is the one at which the C64 sees it.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Place {
    pub bank: u8,
    pub at: u16,
}

/// No bank has room for it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Full;

impl fmt::Display for Full {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str("the cartridge is full: there are more pictures, words and sounds than it holds")
    }
}

impl std::error::Error for Full {}

pub struct Banks {
    all: Vec<Vec<u8>>,
    free: Range<usize>,
}

impl Banks {
    /// `first`: the banks from 0 on as they are, each at most [`BANK`] long. `free`: the banks that may be filled; those after
    /// them are left to the player, for saved games and the like.
    pub fn new(mut first: Vec<Vec<u8>>, free: Range<usize>) -> Banks {
        assert!(first.len() <= free.end && free.end <= COUNT && first.iter().all(|b| b.len() <= BANK), "no such cartridge");
        first.resize(free.end, vec![]);
        Banks { all: first, free }
    }
    /// Writes over the beginning of a bank.
    pub fn over(&mut self, bank: usize, bytes: &[u8]) {
        self.all[bank][..bytes.len()].copy_from_slice(bytes);
    }
    /// Puts it into the first bank that has room for all of it.
    pub fn put(&mut self, bytes: &[u8]) -> Result<Place, Full> {
        let nr = self.free.clone().find(|b| self.all[*b].len() + bytes.len() <= BANK).ok_or(Full)?;
        let at = WINDOW + self.all[nr].len() as u16;
        self.all[nr].extend(bytes);
        Ok(Place { bank: nr as u8, at })
    }
    /// Puts it at the beginning of a bank that nothing lies in; what comes later may lie behind it.
    pub fn whole(&mut self, bytes: &[u8]) -> Result<Place, Full> {
        let nr = self.free.clone().find(|b| self.all[*b].is_empty()).filter(|_| bytes.len() <= BANK).ok_or(Full)?;
        self.all[nr].extend(bytes);
        Ok(Place { bank: nr as u8, at: WINDOW })
    }
    /// Puts something else where something was put.
    pub fn patch(&mut self, to: Place, bytes: &[u8]) {
        let at = (to.at - WINDOW) as usize;
        self.all[to.bank as usize][at..at + bytes.len()].copy_from_slice(bytes);
    }
    /// How many are left that nothing lies in.
    pub fn empty(&self) -> usize {
        self.all.iter().filter(|b| b.is_empty()).count()
    }
    pub fn used(&self) -> usize {
        self.all.iter().filter(|b| !b.is_empty()).count()
    }

    pub fn crt(&self, title: &str) -> Vec<u8> {
        let mut out = b"C64 CARTRIDGE   ".to_vec();
        out.extend(0x40u32.to_be_bytes());
        // Version 1.0, hardware 32; at the start EXROM is off and GAME on.
        out.extend([1, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0]);
        let name: Vec<u8> = title.chars().map(|c| if c.is_ascii() { c.to_ascii_uppercase() as u8 } else { b'?' }).take(31).collect();
        out.extend(&name);
        out.resize(0x40, 0);
        let empty = |part: &[u8]| part.iter().all(|b| *b == 0xff);
        for (nr, bank) in self.all.iter().enumerate() {
            let mut bank = bank.clone();
            bank.resize(BANK, 0xff);
            for (half, part) in bank.chunks(BANK / 2).enumerate().filter(|p| !empty(p.1)) {
                out.extend(b"CHIP");
                out.extend((0x10 + part.len() as u32).to_be_bytes());
                // Kind 2: flash.
                for word in [2, nr as u16, WINDOW + half as u16 * 0x2000, part.len() as u16] {
                    out.extend(word.to_be_bytes());
                }
                out.extend(part);
            }
        }
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn put_takes_the_first_bank_with_room() {
        let mut banks = Banks::new(vec![vec![1; 10]], 1..3);
        assert_eq!(banks.put(&[2; BANK - 1]), Ok(Place { bank: 1, at: WINDOW }));
        assert_eq!(banks.put(&[3; 2]), Ok(Place { bank: 2, at: WINDOW }));
        assert_eq!(banks.put(&[4]), Ok(Place { bank: 1, at: WINDOW + BANK as u16 - 1 }));
        assert_eq!(banks.whole(&[5]), Err(Full));
        assert_eq!((banks.used(), banks.empty()), (3, 0));
    }

    #[test]
    fn the_file_holds_only_the_halves_that_are_used() {
        let mut banks = Banks::new(vec![vec![0; 4]], 1..2);
        banks.over(0, &[9, 9]);
        let crt = banks.crt("a title");
        assert_eq!(&crt[..16], b"C64 CARTRIDGE   ");
        assert_eq!(&crt[0x20..0x27], b"A TITLE");
        // One half of one bank: a header of 16 bytes and 8 KB.
        assert_eq!(crt.len(), 0x40 + 0x10 + 0x2000);
        assert_eq!(&crt[0x50..0x55], &[9, 9, 0, 0, 0xff]);
    }
}
