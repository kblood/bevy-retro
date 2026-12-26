//! Pictures and figures for the Commodore 64, made on a PC. Nothing here knows of a game: sizes, the two colours that sprites share and
//! what a cell may not change are said by whoever calls.
//!
//! A picture: [`paint::paint`] makes one of any painting, in one go. Who has several that belong together (a room with a lamp on and off)
//! takes the steps by themselves: [`cells::View`], one [`choose::Scheme`] for all, [`cells::Priced`] for the ground colour and the cells.
//!
//! A figure: [`figures::Figure`] is a sheet of its pictures, made smaller by machine or drawn dot for dot, and gives [`sprites::Sprites`].

#![forbid(unsafe_code)]

pub mod cells;
pub mod choose;
pub mod colours;
pub mod figures;
pub mod fine;
pub mod paint;
pub mod sprites;
