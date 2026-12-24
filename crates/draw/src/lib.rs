//! Draws lit, textured meshes on old machines.
//!
//! [`gl::Gl`] is what the caller sees. [`turn::Turn`] implements it for everything that can only fill polygons on the screen,
//! which is the trait [`turn::Fill`]; [`soft::Soft`] is such a thing, made of whole numbers, with 256 colours.
//!
//! No std, no threads, no clock, no byte order. Floats are only taken in, by their bits, so every machine draws the same.
#![cfg_attr(not(test), no_std)]
extern crate alloc;

pub mod above;
pub mod font;
pub mod gl;
pub mod light;
pub mod num;
pub mod obj;
pub mod palette;
pub mod panel;
pub mod soft;
pub mod sprite;
pub mod tape;
pub mod turn;
