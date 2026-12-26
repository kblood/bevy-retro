//! The pointer is sprite 0 and moves in the vertical blank, however long a picture takes.

use crate::copper::{LEFT, TOP};
use ami_contract::{
    panel::{POINTER_BYTES, POINTER_ROWS, Pictures},
    word,
};
use ami_machine::{chips::address, input, memory::Pool};
use core::sync::atomic::{AtomicBool, AtomicPtr, AtomicU8, Ordering::Relaxed};

static SPRITE: AtomicPtr<u16> = AtomicPtr::new(core::ptr::null_mut());
/// The dot of the picture that points.
static HOT: [AtomicU8; 2] = [const { AtomicU8::new(0) }; 2];

static SHOWN: AtomicBool = AtomicBool::new(true);

/// Whether it is seen: not while there is only something to watch.
pub fn show(shown: bool) {
    SHOWN.store(shown, Relaxed);
}

/// Addresses of the pointer and of an empty sprite.
pub(crate) fn start(chip: &mut Pool, pictures: Pictures) -> Option<[u32; 2]> {
    let bytes = chip.take(POINTER_BYTES + 4 + 8)?;
    bytes.fill(0);
    let at = bytes.as_mut_ptr();
    SPRITE.store(at.cast(), Relaxed);
    change(pictures, 0);
    Some([address(at), address(at) + POINTER_BYTES as u32 + 4])
}

/// Another picture, by its number in the panel's part.
pub fn change(pictures: Pictures, nr: usize) {
    light(pictures, nr, false);
}

/// The same, and with `lit` it glows: there is something under it.
pub fn light(pictures: Pictures, nr: usize, lit: bool) {
    let from = pictures.pointer(nr);
    HOT[0].store(from[0], Relaxed);
    HOT[1].store(from[1], Relaxed);
    let to = SPRITE.load(Relaxed);
    for (i, w) in from[4..].chunks_exact(4).enumerate() {
        let (low, high) = (word(w, 0), word(w, 2));
        // SAFETY: the rows of the sprite, behind its two words of control. The colour of the fill has only the high bit.
        unsafe {
            to.add(2 + i * 2).write_volatile(if lit { low | high } else { low });
            to.add(3 + i * 2).write_volatile(high);
        }
    }
}

pub(crate) fn vertical_blank() {
    let (x, y) = input::mouse();
    let x = (LEFT as i16 + x - HOT[0].load(Relaxed) as i16) as u16;
    let y = (TOP as i16 + y - HOT[1].load(Relaxed) as i16) as u16;
    let end = y + POINTER_ROWS as u16;
    // Two zeros: no sprite.
    let control = if SHOWN.load(Relaxed) { [y << 8 | x >> 1, end << 8 | (y >> 8) << 2 | (end >> 8) << 1 | x & 1] } else { [0; 2] };
    let to = SPRITE.load(Relaxed);
    // SAFETY: the two words of control; the chip reads them only after the vertical blank.
    unsafe {
        to.write_volatile(control[0]);
        to.add(1).write_volatile(control[1]);
    }
}
