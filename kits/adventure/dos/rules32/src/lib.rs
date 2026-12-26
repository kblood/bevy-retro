//! The Amiga's rules (`crates/adv-rules`) built for the DOS player: 32-bit x86, `no_std`, no C runtime.
//! The player keeps one `Game` in its own memory, of `rules_game_size()` bytes, and calls these functions. The game is started
//! with the packed story and its words, as bytes; nothing is copied, so the bytes must stay where they are.
#![no_std]

use adv_parts::story::{Story, Words};
use adv_rules::Game;

/// For the player: `rules_panic` is 0x50 once a panic has happened, and `rules_line` is the line it was on. Both start
/// nonzero so that they are in the flat image. `rules_esp` is the stack pointer at the entry of the last far stub.
#[unsafe(no_mangle)]
pub static mut rules_panic: u32 = 0x11;
#[unsafe(no_mangle)]
pub static mut rules_line: u32 = 0x11;
#[unsafe(no_mangle)]
pub static mut rules_esp: u32 = 0x11;

unsafe extern "C" {
    /// Returns to the player from the last far stub, as if the call had returned (see the stubs below).
    fn rules_unwind() -> !;
}

/// A panic does not hang: it records where it was and returns to the player, which records it too.
#[panic_handler]
fn on_panic(info: &core::panic::PanicInfo) -> ! {
    unsafe {
        core::ptr::write_volatile(&raw mut rules_line, info.location().map_or(0, |l| l.line()));
        core::ptr::write_volatile(&raw mut rules_panic, 0x50);
        rules_unwind()
    }
}

// The C routines the rules call (no C runtime is linked). Volatile accesses keep the compiler from turning these loops back
// into a call to themselves.

/// # Safety
/// `d` and `s` must be valid for `n` bytes and must not overlap.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn memcpy(d: *mut u8, s: *const u8, n: usize) -> *mut u8 {
    let mut i = 0;
    while i < n {
        unsafe { core::ptr::write_volatile(d.add(i), core::ptr::read_volatile(s.add(i))) };
        i += 1;
    }
    d
}

/// # Safety
/// `d` and `s` must be valid for `n` bytes; they may overlap.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn memmove(d: *mut u8, s: *const u8, n: usize) -> *mut u8 {
    if (d as usize) <= (s as usize) || (d as usize) >= (s as usize) + n {
        let mut i = 0;
        while i < n {
            unsafe { core::ptr::write_volatile(d.add(i), core::ptr::read_volatile(s.add(i))) };
            i += 1;
        }
    } else {
        let mut i = n;
        while i > 0 {
            i -= 1;
            unsafe { core::ptr::write_volatile(d.add(i), core::ptr::read_volatile(s.add(i))) };
        }
    }
    d
}

/// # Safety
/// `d` must be valid for `n` bytes.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn memset(d: *mut u8, c: i32, n: usize) -> *mut u8 {
    let mut i = 0;
    while i < n {
        unsafe { core::ptr::write_volatile(d.add(i), c as u8) };
        i += 1;
    }
    d
}

/// The size of the rules' state in bytes.
#[unsafe(no_mangle)]
pub extern "C" fn rules_game_size() -> usize {
    core::mem::size_of::<Game<'static>>()
}

/// Writes an empty game at `g`, which must have `rules_game_size()` bytes.
///
/// # Safety
/// `g` must point to writable memory of that size and alignment.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rules_init(g: *mut Game<'static>) {
    unsafe { core::ptr::write(g, Game::empty()) };
}

/// Starts a new game from the packed story and its words, with the same chance seed as on the PC.
///
/// # Safety
/// `g` must be initialised by `rules_init`. `story` and `words` must point to bytes that stay valid for the whole game.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rules_begin(
    g: *mut Game<'static>,
    story: *const u8,
    story_len: usize,
    words: *const u8,
    words_len: usize,
    seed: u64,
) {
    let story = Story(unsafe { core::slice::from_raw_parts(story, story_len) });
    let words = Words(unsafe { core::slice::from_raw_parts(words, words_len) });
    unsafe { (*g).begin(story, words, seed) };
}

/// 1 while something is going on (a cutscene, a walk), else 0.
///
/// # Safety
/// `g` must be a game made by `rules_init` and started by `rules_begin`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rules_busy(g: *const Game<'static>) -> u8 {
    unsafe { (*g).busy() as u8 }
}

/// Takes the oldest event (it is then gone): 1 if there was one, else 0.
///
/// # Safety
/// As for `rules_busy`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rules_take_event(g: *mut Game<'static>) -> u8 {
    unsafe { (*g).event().is_some() as u8 }
}

/// Writes the game as it is into `out` (at most `cap` bytes): the number of bytes written, 0 if it did not fit.
///
/// # Safety
/// As for `rules_busy`; `out` must be valid for `cap` bytes.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rules_save(g: *mut Game<'static>, out: *mut u8, cap: usize) -> usize {
    let to = unsafe { core::slice::from_raw_parts_mut(out, cap) };
    unsafe { (*g).save(to) }
}

// Far entry points for the 32-bit player. The player reaches these with a far call, which pushes CS
// as well as EIP, but the functions above are plain C-ABI near functions. Each stub re-pushes its
// arguments into a near frame, calls the function, drops the copies and returns with retf, so the
// player's arguments and far return frame stay where the player put them. Arguments are copied in
// reverse order, so the function sees the first argument at the lowest address, as C expects.
// Keep the argument counts in step with the functions: init/busy/take_event 1, save 3, begin 7
// (the u64 seed counts as two dwords). The stubs are listed with -u in .github/workflows/dos.yml.
core::arch::global_asm!(
    ".globl rules_far_init",
    "rules_far_init:",
    "mov dword ptr [rules_esp], esp",
    "push dword ptr [esp + 8]",
    "call rules_init",
    "add esp, 4",
    "retf",
    ".globl rules_far_busy",
    "rules_far_busy:",
    "mov dword ptr [rules_esp], esp",
    "push dword ptr [esp + 8]",
    "call rules_busy",
    "add esp, 4",
    "retf",
    ".globl rules_far_take_event",
    "rules_far_take_event:",
    "mov dword ptr [rules_esp], esp",
    "push dword ptr [esp + 8]",
    "call rules_take_event",
    "add esp, 4",
    "retf",
    ".globl rules_far_save",
    "rules_far_save:",
    "mov dword ptr [rules_esp], esp",
    "push dword ptr [esp + 16]",
    "push dword ptr [esp + 16]",
    "push dword ptr [esp + 16]",
    "call rules_save",
    "add esp, 12",
    "retf",
    ".globl rules_far_begin",
    "rules_far_begin:",
    "mov dword ptr [rules_esp], esp",
    "push dword ptr [esp + 32]",
    "push dword ptr [esp + 32]",
    "push dword ptr [esp + 32]",
    "push dword ptr [esp + 32]",
    "push dword ptr [esp + 32]",
    "push dword ptr [esp + 32]",
    "push dword ptr [esp + 32]",
    "call rules_begin",
    "add esp, 28",
    "retf",
    ".globl rules_unwind",
    "rules_unwind:",
    "mov esp, dword ptr [rules_esp]",
    "retf",
);
