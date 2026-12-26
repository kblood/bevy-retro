//! What lies on the disk, see `amiga_bare_format::disk` for how.

pub use amiga_bare_format::disk::{
    HEAD, Head, LIST_AT, LIST_SECTORS, List, MAGIC, PART, PARTS, PROGRAM_AT, Part, SAVE_HEAD, SAVES_AT, SECTOR, SECTORS, TRACK, list_at, sum,
};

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

impl amiga_bare_format::disk::Kind for Kind {
    const FORMAT: u16 = crate::FORMAT;
    const STAMP: Kind = Kind::Story;
    fn number(self) -> u8 {
        self as u8
    }
}
