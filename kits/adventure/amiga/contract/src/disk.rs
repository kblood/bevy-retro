//! A disk has no file system: boot block, a list of parts and a program for each machine, parts, saved games. What both machines
//! need lies there once and stands in both lists; the boot block asks the chips which program it has to load.

use crate::{FORMAT, Machine, long, word};

pub const SECTOR: usize = 512;
/// 80 cylinders, 2 sides, 11 sectors.
pub const SECTORS: usize = 1760;
pub const TRACK: usize = 11 * SECTOR;
/// The lists lie behind the boot block, the programs behind the lists.
pub const LIST_AT: usize = 2;
pub const LIST_SECTORS: usize = 2;
pub const PROGRAM_AT: usize = list_at(Machine::Aga) + LIST_SECTORS;
/// The list of a machine.
pub const fn list_at(machine: Machine) -> usize {
    LIST_AT + machine as usize * LIST_SECTORS
}
/// The last cylinder: two tracks, each a whole saved game. The older one is written over.
pub const SAVES_AT: usize = SECTORS - 22;
/// Before a saved game in its track.
pub const SAVE_HEAD: usize = 32;
pub const MAGIC: u32 = u32::from_be_bytes(*b"GANT");
pub const HEAD: usize = 16;
pub const PART: usize = 16;
pub const PARTS: usize = (LIST_SECTORS * SECTOR - HEAD) / PART;

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
#[repr(u8)]
pub enum Kind {
    /// See [`crate::story`].
    Story = 1,
    /// All texts, see [`crate::story::Words`].
    Words = 2,
    /// See [`crate::letters`].
    Letters = 3,
    /// Colours and pictures of the panel, see [`crate::panel`].
    Panel = 4,
    /// The whole picture of a room, ready for the screen. `id` the room, `sub` the number in [`crate::room::Room::ground`].
    Ground = 5,
    /// Palettes and small pictures of a room. `id` the room.
    Room = 6,
    /// An actor in the colours of one room. `id` the actor, `sub` the room, or 255: fits in every room (the hero).
    Figure = 7,
    /// See [`crate::sound`]. `id` the sound.
    Sound = 8,
    /// See [`crate::sound`]. `id` the piece.
    Music = 9,
    /// What the A1200 has besides `Ground`, `Room` and `Figure`, with the same `id` and `sub`: planes 5 to 7 of the same pictures, and
    /// its palettes.
    FinerGround = 10,
    FinerRoom = 11,
    FinerFigure = 12,
}

/// One entry of the list.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Part {
    pub kind: u8,
    pub id: u8,
    pub sub: u8,
    pub disk: u8,
    pub sector: u16,
    /// LZ4 blocks, see [`crate::lz4`]; else as it is.
    pub packed: bool,
    /// Bytes on the disk, and bytes of the part.
    pub stored: u32,
    pub size: u32,
}

impl Part {
    pub const fn sectors(&self) -> usize {
        (self.stored as usize).div_ceil(SECTOR)
    }
    pub fn write(&self) -> [u8; PART] {
        let mut b = [0; PART];
        b[..4].copy_from_slice(&[self.kind, self.id, self.sub, self.disk]);
        b[4..6].copy_from_slice(&self.sector.to_be_bytes());
        b[6] = self.packed as u8;
        b[8..12].copy_from_slice(&self.stored.to_be_bytes());
        b[12..16].copy_from_slice(&self.size.to_be_bytes());
        b
    }
}

/// The first bytes of the list.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Head {
    pub machine: u8,
    /// This disk, from 0, and how many there are.
    pub disk: u8,
    pub disks: u8,
    /// Of the story: a saved game of another one is refused.
    pub stamp: u32,
}

impl Head {
    pub fn write(&self, parts: usize) -> [u8; HEAD] {
        let mut b = [0; HEAD];
        b[..4].copy_from_slice(&MAGIC.to_be_bytes());
        b[4..6].copy_from_slice(&FORMAT.to_be_bytes());
        b[6..10].copy_from_slice(&[self.machine, self.disk, self.disks, parts as u8]);
        b[12..16].copy_from_slice(&self.stamp.to_be_bytes());
        b
    }
}

/// The list as read from the disk.
#[derive(Clone, Copy)]
pub struct List<'a>(&'a [u8]);

impl<'a> List<'a> {
    /// None: not a disk of ours, or of another format.
    pub fn read(b: &'a [u8]) -> Option<List<'a>> {
        (b.len() >= HEAD && long(b, 0) == MAGIC && word(b, 4) == FORMAT && b.len() >= HEAD + b[9] as usize * PART).then_some(List(b))
    }
    /// The head alone, from the first sector. None: as in `read`.
    pub fn head_of(b: &[u8]) -> Option<Head> {
        (b.len() >= HEAD && long(b, 0) == MAGIC && word(b, 4) == FORMAT).then(|| Head {
            machine: b[6],
            disk: b[7],
            disks: b[8],
            stamp: long(b, 12),
        })
    }
    pub fn head(&self) -> Head {
        let b = self.0;
        Head { machine: b[6], disk: b[7], disks: b[8], stamp: long(b, 12) }
    }
    pub fn len(&self) -> usize {
        self.0[9] as usize
    }
    pub fn is_empty(&self) -> bool {
        self.len() == 0
    }
    pub fn part(&self, nr: usize) -> Part {
        let b = &self.0[HEAD + nr * PART..][..PART];
        Part { kind: b[0], id: b[1], sub: b[2], disk: b[3], sector: word(b, 4), packed: b[6] != 0, stored: long(b, 8), size: long(b, 12) }
    }
    /// The number of a part.
    pub fn find(&self, kind: Kind, id: u8, sub: u8) -> Option<usize> {
        self.0[HEAD..].chunks_exact(PART).take(self.len()).position(|b| b[1] == id && b[0] == kind as u8 && b[2] == sub)
    }
}

/// Tells whether bytes are what they were (FNV-1a, a public formula). Also the stamp of the story.
pub fn sum(bytes: &[u8]) -> u32 {
    bytes.iter().fold(0x811c_9dc5, |h, b| (h ^ *b as u32).wrapping_mul(0x0100_0193))
}

/// Puts the head before a saved game that lies at [`SAVE_HEAD`] in a track of its own and is `long` bytes long:
/// 0..4 "SAVE", 4..6 format, 6..8 length, 8..12 stamp of the story, 12..16 its number, 16..20 sum, 20..32 0.
/// `number` is one more than that of the newer of the two tracks, and the older one is written over.
pub fn seal(track: &mut [u8], stamp: u32, number: u32, long: usize) {
    let check = sum(&track[SAVE_HEAD..SAVE_HEAD + long]);
    track[..SAVE_HEAD].fill(0);
    track[..4].copy_from_slice(b"SAVE");
    track[4..6].copy_from_slice(&FORMAT.to_be_bytes());
    track[6..8].copy_from_slice(&(long as u16).to_be_bytes());
    for (at, n) in [(8, stamp), (12, number), (16, check)] {
        track[at..at + 4].copy_from_slice(&n.to_be_bytes());
    }
}

/// Number and bytes of the saved game in a track. None: nothing there, damaged, or of another story.
pub fn open(track: &[u8], stamp: u32) -> Option<(u32, &[u8])> {
    if &track[..4] != b"SAVE" || word(track, 4) != FORMAT || long(track, 8) != stamp {
        return None;
    }
    let game = track.get(SAVE_HEAD..SAVE_HEAD + word(track, 6) as usize)?;
    (sum(game) == long(track, 16)).then_some((long(track, 12), game))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_saved_game_comes_back_or_not_at_all() {
        let mut track = vec![7; TRACK];
        seal(&mut track, 5, 9, 100);
        assert_eq!(open(&track, 5), Some((9, &[7; 100][..])));
        assert_eq!(open(&track, 6), None, "of another story");
        track[SAVE_HEAD + 50] = 0;
        assert_eq!(open(&track, 5), None, "damaged");
    }
}
