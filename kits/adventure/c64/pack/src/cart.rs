//! Where the player of a story lies in the cartridge. The cartridge itself is `retro-c64-cart` of bevy-retro.

use crate::Res;
use std::ops::{Deref, DerefMut};

pub use retro_c64_cart::{BANK, Place, WINDOW};

/// Banks 0 to 2: the program for the memory, 3: the screen's, 4 and 5: the story with parts of the rules, 6: the tables with what reads
/// them. Then come all others. The last ones are for saved games.
pub const HOME: usize = 6;
pub const SAVES: usize = 56;
/// What the player leaves free in the banks 4 to 6.
pub const HALF: usize = BANK / 2;
/// The top of the home bank's lower half, read by the player at $9FA0 (`HEADS` in player/player.h): the addresses of the tables, the
/// stamp and the title in its first 64 bytes; from byte 64 on, the number of languages, the address of each one's words and its code.
pub const HEADS: usize = 96;

pub struct Banks(retro_c64_cart::Banks);

impl Banks {
    /// `player`: see `make.py`: 8 KB for the top of bank 0, with the boot code, then the memory from $0800 on, then what runs in banks 3 to 6.
    /// `story`: at most 8 KB.
    pub fn new(player: &[u8], story: &[u8]) -> Res<Banks> {
        const MEMORY: usize = 0xa000;
        if player.len() != HALF + MEMORY + BANK + 3 * HALF || story.len() > HALF {
            return Err("player.bin does not belong to this packer".into());
        }
        let (boot, rest) = player.split_at(HALF);
        let (memory, rest) = rest.split_at(MEMORY);
        let (screen, rest) = rest.split_at(BANK);
        let behind = |low: &[u8], top: &[u8]| [low, &vec![0xff; HALF - low.len()], top].concat();
        // Bank 0 has only its lower half for the memory.
        let mut all = vec![behind(&memory[..HALF], boot)];
        all.extend(memory[HALF..].chunks(BANK).map(<[u8]>::to_vec));
        all.push(screen.to_vec());
        all.extend([story, story, &[]].iter().zip(rest.chunks(HALF)).map(|(low, top)| behind(low, top)));
        Ok(Banks(retro_c64_cart::Banks::new(all, HOME + 1..SAVES)))
    }
    /// As `retro_c64_cart::Banks::put`, with the packer's kind of fault.
    pub fn put(&mut self, bytes: &[u8]) -> Res<Place> {
        Ok(self.0.put(bytes)?)
    }
    /// As `retro_c64_cart::Banks::whole`.
    pub fn whole(&mut self, bytes: &[u8]) -> Res<Place> {
        Ok(self.0.whole(bytes)?)
    }
    /// At most 8 KB for the home bank.
    pub fn tables(&mut self, bytes: &[u8]) {
        self.0.over(HOME, bytes);
    }
}

impl Deref for Banks {
    type Target = retro_c64_cart::Banks;
    fn deref(&self) -> &Self::Target {
        &self.0
    }
}

impl DerefMut for Banks {
    fn deref_mut(&mut self) -> &mut Self::Target {
        &mut self.0
    }
}
