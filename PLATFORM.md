# What a machine has to bring

A game uses Bevy and the crate `bevy-retro`, and nothing of any machine. A back end is one crate that fills the trait
[`Machine`](crates/platform/src/lib.rs).

| Target | Where its crate is |
|---|---|
| `pc` | here, `crates/pc` |
| `dos` | `rust-dos/crates/retro-dos` |
| `amiga` | `rust-amiga/crates/retro-amiga` |

Every one of these packages is called **`retro-machine`**, version 0.1.x. `bevy-retro` depends on that name, and a `[patch.crates-io]`
says where it is: the game's `Cargo.toml` names the one of the PC, and the build tool of another machine puts its own in its place with
`--config 'patch.crates-io.retro-machine.path="..."'`. So nobody needs the repositories of machines they do not build for. For
the same reason `crates/pc` is no member of this workspace: two members of one name and version cannot stand in one lock file.

A back end depends on `retro-platform` (and with it `retro-draw`) and exports one function, which does nothing to the machine yet:

    pub fn machine() -> Box<dyn retro_platform::Machine>

## The trait

| Call | Must do | May leave out |
|---|---|---|
| `open(&Wanted) -> Result<Opened, String>` | set up a screen as near to the wanted size as there is and say what it became; at least 320x200 or 320x240 in 256 colours | `card`: a [`Gl`](crates/draw/src/gl.rs) if there is a 3D card and one is wanted |
| `events(&mut Vec<Event>)` | keys pressed and let go, by their place on a PC keyboard; once a picture, never waiting | mouse, joystick, `Quit` |
| `show(&Picture)` | bring 8-bit pixels to the screen, with their palette when `new_palette` says so | waiting for the beam |
| `pointer()`, `show_pointer(bool)` | | only for a machine whose system has a pointer of its own over the picture, such as a window: where it is, in dots of the screen, and whether it is seen |
| `tone(voice, Option<Tone>)` | | all of it: a silent machine is fine. Four voices, 0 to 3; a tone lasts until the next call for its voice |
| `assets() -> PathBuf` | the folder in which `std::fs` finds the game's files; default `assets` | |
| `close()` | give screen, keyboard and sound back; also called when the game ends early | |

Everything else comes from Rust's `std` of the target: `Instant`, files, memory, `println!`.

Rules on both sides:

- **One thread.** Nothing may start another; what waits must return. Bevy runs without `multi_threaded`.
- **Any byte order.** 16-bit pixels are `u16` values in the machine's own order. Files are read byte by byte.
- **No sound and no picture before `open`.**
- **Order at the end:** `bevy-retro` first drops `Opened::card`, then calls `close`. After a panic it calls nothing (programs are
  built with `panic = "abort"`): each back end sets a clean-up of its own in `open` that brings the text screen back.
- **Whole numbers in the renderer.** `retro-draw` is `no_std` with `alloc` and uses floats only to take in matrices and corners
  (`f32`, never `f64`). Its software pictures are therefore the same on every machine, which `retro-draw`'s checksums prove. (On
  Amigas with Emu68 this needs `--f32=stored` at the link, or matrices are rounded differently.)
- **16 bits of depth are enough.** The kit never puts the near plane closer than 0.2 m, and with fog the far one no farther than the
  fog's end.

## Two ways to draw

1. **Software.** `retro-draw` paints 8-bit pixels; the back end only shows them. This is all a back end needs to begin with. A
   screen of 16 or 32 bits looks each pixel up in a table made from the palette.
2. **A 3D card**, behind the trait [`Gl`](crates/draw/src/gl.rs). It has six calls: `texture`, `mesh`, `begin`, `draw`, `flat`, `end`.
   - A library that turns corners itself (MiniGL) implements `Gl` directly and gets whole meshes with a matrix. The light on each
     face comes from `retro_draw::light::faces`, so that it is the same everywhere; with a number in `still` the result can be kept.
   - A card that only fills polygons on the screen (Glide 2.x) implements the smaller trait `Fill` and gets the rest from
     `Turn<F>`, which turns, lights, cuts and leaves out what is hidden. The software renderer is itself such a `Fill`.

## Building

`retro build dos|amiga|pc [folder of the game]`, the same for all, from `tools/retro`. For `dos` and `amiga` it runs the package
`tools/retro` of that machine's repository:

    cargo run --release --manifest-path <repository>/tools/retro/Cargo.toml -- <folder of the game> <folder for the result> [options]

It never writes to the game's `Cargo.lock`, because another build may be using it: it takes a copy without the package `retro-machine` and
names it to cargo with `--config resolver.lockfile-path="<folder>/Cargo.lock"`. With `-Zbuild-std`, cargo 1.99 takes that file for the
standard library as well, which then gets the newest version of each crate it needs, and they may not compile: pin those versions.

It has to leave the finished program there with whatever it needs beside it (assets, a DPMI host), print one line for each file, and
end with 0 only if all is there. No folder of the builder may be in the program, because Rust puts the names of source files into it and
they often hold a person's name: see `tools/retro/src/names.rs` for how the PC does it. Before all that, `retro` has put `LICENCES.TXT` into the folder for the result: the notices of all crates in the
program, for which it reads the repository's `crates/retro-<machine>` and the first `targets/*.json`. It stays there, and goes onto a disk image
too. `--cpu NAME` picks a processor; each repository says which names it knows.

`retro test dos|amiga|pc` works likewise with `--test` added: run the program without window or sound with the arguments
`--frames 30 --check`, and pass on its exit code. Every game built with the kit knows these arguments: it draws that many
pictures in fixed steps of time, prints `last_picture=<checksum>` and ends.
