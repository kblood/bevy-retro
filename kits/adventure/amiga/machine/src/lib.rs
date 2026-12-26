//! The Amiga itself: Kickstart from 1.3 on, memory, disk, mouse, keys and the custom chips. Needs no Workbench; dos.library only
//! for the hard disk image of the `hdf` build. Only calls of version 33 and 34; the program never gives the machine back.
#![no_std]

pub mod chips;
pub mod disk;
#[cfg(feature = "hdf")]
pub mod hdf;
pub mod input;
pub mod memory;
pub mod os;
pub mod parts;
pub mod saves;
pub mod time;

/// What the parts of the game get at the start.
pub struct Machine {
    /// Memory that the custom chips see: pictures, sprites, copper lists, samples, disk.
    pub chip: memory::Pool,
    /// The rest. On an A1200 without more memory it is a part of the same.
    pub other: memory::Pool,
    pub disk: disk::Disk,
}

/// Takes the machine over. `request`: what the boot block got from the system, for the disk device.
///
/// # Safety
/// Once, at the very start.
pub unsafe fn start(request: *mut os::Request) -> Machine {
    unsafe {
        os::open_graphics();
        #[cfg(feature = "hdf")]
        os::open_dos();
        let (chip, other) = memory::take_all();
        time::start();
        input::start();
        Machine { disk: disk::Disk::new(request), chip, other }
    }
}
