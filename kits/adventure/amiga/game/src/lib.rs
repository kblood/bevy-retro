//! The program on the disk: main loop, rooms, clicks, saved games. See docs/AMIGA.md.
#![no_std]

mod check;
mod line;
mod pages;
mod play;
mod rows;
mod store;
mod told;

use ami_contract::{disk::Kind, letters::Letters, panel::Pictures};
use amiga_bare::{
    Machine, os,
    parts::{Parts, Trouble},
};
use ami_screen::{MACHINE, Screen};
use line::Line;
use store::Store;

#[unsafe(no_mangle)]
unsafe extern "C" fn amiga_main(request: *mut os::Request) -> ! {
    told::paint();
    told::begin();
    let mut machine = unsafe { amiga_bare::start(request) };
    #[cfg(feature = "hdf")]
    diagnose(&mut machine);
    let memory = [machine.chip.size() as u32, machine.other.size() as u32];
    let (mut store, mut screen) = begin(&mut machine).expect("something is missing on the disk");
    amiga_bare_sound::start();
    let Err(trouble) = play::run(&mut machine, &mut store, &mut screen);
    amiga_bare_sound::stop();
    let mut line = Line::new();
    line.text(match trouble {
        Trouble::NoMemory => b"Not enough memory.",
        Trouble::Unknown => b"Something is missing on this disk.",
        Trouble::Disk(_) => b"This is not the right disk.",
        Trouble::Broken => b"The disk can not be read.",
    });
    screen.stop(line.text(b" Chip ").number(memory[0]).text(b", other ").number(memory[1]).bytes())
}

/// Diagnostic (hdf build only, to be removed): what the hard disk image gave, read back by `probe` from the words `told::SEEN..`.
/// SEEN+0 open (1 yes); SEEN+1 read of sector 0 ok (1) or 0 for not ok; SEEN+2 first word of sector 0; SEEN+3 read of sector 2 ok;
/// SEEN+4, SEEN+5 first two words of sector 2. Nothing is read from the floppy here.
#[cfg(feature = "hdf")]
fn diagnose(machine: &mut Machine) {
    let open = machine.disk.use_hdf();
    told::set(told::SEEN, open as u16);
    if !open {
        return;
    }
    let mut sector = [0u8; 512];
    let zero = machine.disk.read(0, &mut sector).is_ok();
    told::set(told::SEEN + 1, zero as u16);
    told::set(told::SEEN + 2, u16::from_be_bytes([sector[0], sector[1]]));
    let two = machine.disk.read(2, &mut sector).is_ok();
    told::set(told::SEEN + 3, two as u16);
    told::set(told::SEEN + 4, u16::from_be_bytes([sector[0], sector[1]]));
    told::set(told::SEEN + 5, u16::from_be_bytes([sector[2], sector[3]]));
}

/// What the panel needs, so that from here on everything can be said in words.
fn begin(machine: &mut Machine) -> Result<(Store, Screen), Trouble> {
    let mut store = Store::new(Parts::new(machine, MACHINE)?);
    let letters = Letters(store.need(machine, Kind::Letters, 0, 0)?);
    let pictures = Pictures::new(store.need(machine, Kind::Panel, 0, 0)?, MACHINE);
    let screen = Screen::new(&mut machine.chip, letters, pictures).ok_or(Trouble::NoMemory)?;
    Ok((store, screen))
}

/// Red and dark by turns, and the line of the source in the binary digits of the colour changes: nothing else is sure to work.
#[panic_handler]
fn panic(info: &core::panic::PanicInfo) -> ! {
    let line = info.location().map_or(0, |l| l.line());
    loop {
        for bit in (0..12).rev() {
            let colour = if line >> bit & 1 != 0 { 0xf00 } else { 0x00f };
            for _ in 0..60000 {
                amiga_bare::chips::set(amiga_bare::chips::COLOR00, colour);
            }
        }
    }
}
