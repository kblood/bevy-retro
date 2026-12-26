//! Everything one sees: the room with its figures, the words above their heads, the panel and the pointer.
//!
//! The room has two pictures that take turns and a clean one behind them. Only what changed is taken from the clean one and
//! drawn again. The two copper lists hold all colours, so that a fade or another light is only a change of numbers.
#![no_std]

pub mod blit;
pub mod board;
pub mod copper;
pub mod pointer;
pub mod ready;
pub mod stage;
pub mod text;

use ami_contract::{
    Machine, PANEL_HIGH, WIDE,
    letters::{ABOVE, Face, Letters, ROWS},
    panel::{PALE, Pictures},
};
use ami_machine::{chips, chips::address, memory::Pool, os, time};
use blit::Bitmap;
use copper::{Colours, Part};
use core::sync::atomic::{AtomicU32, Ordering::Relaxed};

pub const MACHINE: Machine = if cfg!(feature = "aga") { Machine::Aga } else { Machine::A500 };
/// How many second halves a small picture has: the finer planes of the A1200 lie in a part of their own.
pub const MORE: usize = (MACHINE.finer() > 0) as usize;

pub struct Screen {
    lists: [copper::List; 2],
    /// Which of the two is not shown.
    back: usize,
    pub panel: Bitmap,
    pub letters: Letters<'static>,
    pub pictures: Pictures<'static>,
    /// Chip memory for a row of text or an icon, and an empty row behind it.
    small: *mut u8,
    seen: board::Seen,
}

/// The three pictures of the room that is shown.
#[derive(Clone, Copy)]
pub struct Grounds {
    pub clean: Bitmap,
    pub pages: [Bitmap; 2],
}

impl Grounds {
    pub const fn bytes(width: usize) -> usize {
        MACHINE.ground(width) + 2 * Bitmap::page_bytes(width)
    }
    pub fn new(chip: &mut Pool, width: usize) -> Option<Grounds> {
        let clean = Bitmap::new(chip, width, ami_contract::ROOM_HIGH, MACHINE.planes())?;
        Some(Grounds { clean, pages: [Bitmap::page(chip, width)?, Bitmap::page(chip, width)?] })
    }
}

/// The copper list for the next vertical blank; 0: it is shown already.
static NEXT: AtomicU32 = AtomicU32::new(0);

fn vertical_blank() {
    pointer::vertical_blank();
    let list = NEXT.load(Relaxed);
    if list != 0 {
        chips::set_long(chips::COP1LC, list);
        chips::set(chips::COPJMP1, 0); // the copper has begun with the old one
        NEXT.store(0, Relaxed);
    }
}

/// Bytes of a row of text, and of the small memory: an icon with its mask is the largest thing in it.
const ROW: usize = WIDE / 8 + 4;
const SMALL: usize = ROW * ROWS;

impl Screen {
    /// Black, with an empty panel and the pointer. From now on the screen is ours.
    pub fn new(chip: &mut Pool, letters: Letters<'static>, pictures: Pictures<'static>) -> Option<Screen> {
        let panel = Bitmap::new(chip, WIDE, PANEL_HIGH, MACHINE.panel_planes())?;
        let small = chip.take(SMALL + 8 + WIDE / 8 + 8)?;
        small.fill(0);
        let small = small.as_mut_ptr();
        let sprites = pointer::start(chip, pictures)?;
        let lists = [copper::List::new(chip, &panel, sprites)?, copper::List::new(chip, &panel, sprites)?];
        let mut screen = Screen { lists, back: 1, panel, letters, pictures, small, seen: board::Seen::NOTHING };
        // SAFETY: nobody else draws; the system's view is left for good.
        unsafe {
            os::LoadView(core::ptr::null());
            os::WaitTOF();
            os::WaitTOF();
        }
        chips::set(chips::DMACON, 0x8240); // the blitter
        screen.clear();
        for list in &mut screen.lists {
            list.colours(Part::Panel, Colours::new(pictures.palette(), 0, [0; 2]).with_pointer());
        }
        screen.dark();
        chips::set_long(chips::COP1LC, screen.lists[0].address());
        chips::set(chips::BEAMCON0, 0x0020); // fifty pictures a second, whatever the machine was built for
        chips::set(chips::DMACON, 0x83e0); // copper, bitplanes, blitter, sprites
        time::hook(0, vertical_blank);
        Some(screen)
    }

    /// The page to draw on now. If the last picture was not shown yet, waits until it is.
    pub fn page(&self) -> usize {
        while NEXT.load(Relaxed) != 0 {}
        self.back
    }

    /// Colours of the room for the next picture.
    pub fn colours(&mut self, colours: Colours) {
        self.lists[self.back].colours(Part::Room, colours);
    }

    /// Shows the page that was drawn on, from dot `camera` of the room on, from the next vertical blank on.
    pub fn show(&mut self, grounds: &Grounds, camera: usize) {
        let light = if self.seen.quiet { QUIET } else { 0 };
        let list = &mut self.lists[self.back];
        list.room(&grounds.pages[self.back], camera);
        list.colours(Part::Panel, Colours::new(self.pictures.palette(), light, [0; 2]).with_pointer());
        NEXT.store(list.address(), Relaxed);
        self.back ^= 1;
    }

    /// No room any more, at once: its memory can be given back. The pointer and the panel stay.
    pub fn dark(&mut self) {
        self.page();
        for list in &mut self.lists {
            // SAFETY: the empty row lies behind the small memory, at a multiple of 8.
            list.dark(address(unsafe { self.small.add(SMALL.next_multiple_of(8)) }));
            // The colours of the pointer are the same in the panel.
            list.colours(Part::Room, Colours::new(self.pictures.palette(), 64, [0; 2]).with_pointer());
        }
    }

    /// Says that nothing can go on: the panel becomes a page with these words.
    pub fn stop(&mut self, words: &[u8]) -> ! {
        self.clear();
        self.write(4, 4, words, PALE);
        loop {
            time::wait_tick();
        }
    }

    /// An empty panel.
    pub fn clear(&mut self) {
        blit::own();
        self.panel.fill(0, 0, WIDE, PANEL_HIGH, 0);
        blit::give();
        self.seen = board::Seen::NOTHING;
    }

    /// A row of `Big` letters on the panel, on black.
    pub fn write(&mut self, x: usize, y: usize, words: &[u8], colour: u8) {
        blit::own();
        let wide = self.letters.width(Face::Big, words).clamp(1, WIDE - x);
        self.panel.fill(x, y - ABOVE, wide, ROWS, 0);
        self.text(Face::Big, x, y, words, colour);
        blit::give();
    }

    /// `y`: the top of the capitals. What would go beyond the right rim is left out.
    fn text(&mut self, face: Face, x: usize, y: usize, words: &[u8], colour: u8) {
        blit::wait();
        // SAFETY: the small memory has a row more than these, and the blitter does not read it any more.
        let end = unsafe {
            self.small.write_bytes(0, SMALL);
            text::draw(self.small, ROW, &self.letters, face, x % 16, WIDE - x / 16 * 16, words)
        };
        blit::strip(&self.panel, address(self.small), ROW, end.div_ceil(16), ROWS, (x / 16 * 16) as i16, (y - ABOVE) as i16, colour);
    }
}

/// How dark the panel is while there is only something to watch.
const QUIET: u8 = 40;
