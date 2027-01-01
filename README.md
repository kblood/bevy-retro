# bevy-retro

Small 3D games with [Bevy](https://bevy.org) 0.20 for MS-DOS, the Amiga and the PC, from one source.

![Skiff at 320x200](docs/pictures/skiff.png)

*Skiff, the example game: 320x200 in 256 colours, drawn without a 3D card.*

Bevy itself does the work it always does: entities, systems, schedules, states, time, transforms, assets, input. Its renderer cannot
come along, because it needs a modern graphics interface. This kit has its place: a plugin that draws ordinary Bevy scenes on the processor, or with
an old 3D card where there is one. The components keep Bevy's names, so a small game needs few changes or none.

**This is young and unofficial.** It is a hobby project, not part of the Bevy project and not endorsed by it. Parts of the code and the texts
were written with the help of AI. What has been tried and what has not stands [below](#what-is-proved).

- [docs/START.md](docs/START.md): from a new project to an `.EXE` on a DOS disk
- [docs/BEVY.md](docs/BEVY.md): what of Bevy works, what does not, and how to move a game over
- [docs/BEVY.md](docs/BEVY.md#a-game-that-draws-its-picture-itself), `Canvas`: for a 2D game that draws its picture itself, dot by dot, such as
  [games/doodle](games/doodle)
- [docs/SPEED.md](docs/SPEED.md): how much an old machine can draw
- [docs/SPRITES.md](docs/SPRITES.md): pictures made beforehand instead of meshes, for cars, people and trees
- [docs/FROM-ABOVE.md](docs/FROM-ABOVE.md): a town seen from above, all in whole numbers
- [docs/PICTURES.md](docs/PICTURES.md): a picture for a screen with two colours to a cell, cut out and coloured thing by thing
- [PLATFORM.md](PLATFORM.md): what another machine would have to bring
- [amiga](amiga): pictures for the Amiga's palettes; games that take an Amiga without its operating system, from the A500 on, start
  with [`bare`](https://github.com/kblood/rust-amiga/tree/main/bare) of rust-amiga
- [c64](c64): methods for getting a project onto the Commodore 64, which cannot run Bevy
- [kits/adventure](kits/adventure): point-and-click adventures for the Amiga, DOS and the C64; optional, nothing else needs it

## Try it

With [Rust](https://rustup.rs) 1.99 or newer:

```
git clone https://github.com/kblood/bevy-retro
cd bevy-retro
cargo retro run pc games/skiff
```

For DOS or the Amiga fetch [rust-dos](https://github.com/kblood/rust-dos) or [rust-amiga](https://github.com/kblood/rust-amiga) too, and put
it beside this one:

```
git clone https://github.com/kblood/rust-dos ../rust-dos
git clone https://github.com/kblood/rust-amiga ../rust-amiga
cargo retro build dos games/skiff        # games/skiff/retro/dos/SKIFF.EXE
cargo retro build amiga games/skiff
cargo retro test dos games/skiff         # and thirty pictures in an emulator, without window or sound
```

## Skiff

You fly a hover sled over a foggy plain. A minute is on the clock; each crystal adds some time, and less with every one. Crystals in
quick succession count more. Hunters come, one more every 16 seconds; when one touches you it costs eight seconds. Lure them into the
stones: that gives points and time.

Arrow keys or WASD steer, Space boosts, Enter starts, Esc ends. With the mouse: left button ahead, right button boosts. A joystick works too.

## What is proved

| | |
|---|---|
| The same picture everywhere | Skiff's 40th picture at 320x200 has the same checksum, `ca6cd820`, on Windows, on DOS and on the Amiga. Others can differ in single pixels: the renderer is exact, but the game around it calculates with each machine's own FPU |
| DOS | plays on FreeDOS in an emulator with keyboard and mouse; runs by itself on 486 cores of the MiSTer: 13.5 pictures a second on TetriumDX, 11 on z486. The street with its cars as pictures: 4.8 on ao486, which has no FPU, and 10.3 there with the coarsest look. The town from above: 62 on ao486, without copying to the screen |
| Amiga | runs on BigMig, an Amiga core of the MiSTer: 19.6 pictures a second; the controls were tried with simulated keys |
| A stranger's way | [docs/START.md](docs/START.md), followed word for word from a fresh clone on Windows, gives a DOS program and a disk that starts |

Not proved, so expect surprises:

- **Sound**: the notes are sent to the sound hardware on DOS and the Amiga, and a PC (Linux and Windows) makes them itself, but
  nobody has listened to them yet.
- **Real old machines**: no real 486, Pentium or Amiga has run it, only cores of an FPGA and emulators.
- **Joysticks** on DOS and the Amiga.
- **Linux and macOS** as the PC: only Windows has been tried.
- **Drawing with a Glide 2.x card**: this part is new and little tried.

This repository holds source only: no finished `.EXE` and no disk images.

## What is in here

| | |
|---|---|
| `crates/bevy-retro` | takes the place of `bevy` in a game: Bevy's own crates, the plugin, and the names of materials, fog and texts |
| `crates/draw` | the renderer: whole numbers, one thread, 8-bit pixels, a palette made for the scene; and the traits for 3D cards |
| `crates/platform`, `crates/pc` | what a machine has to bring, and the PC's window |
| `crates/async-io` | a stand-in for a crate Bevy names but does not need here |
| `games/skiff` | the example game |
| `games/street` | a street with cars, people and trees, as pictures or in full 3D |
| `games/from-above` | a town seen from above, without Bevy |
| `games/parenting` | an official example of Bevy, source unchanged |
| `tools/retro` | `cargo retro` |

## Licence

[MIT](LICENSE). `games/parenting/src/main.rs` is `examples/3d/parenting.rs` of [Bevy](https://github.com/bevyengine/bevy)
0.20.1, by the Bevy contributors, who offer it under MIT or Apache-2.0; it is used here under MIT.

A finished game contains the work of many others. `retro build` puts what their licences ask for beside the program, in `LICENCES.TXT`, and for
DOS a note about the DOS extender CWSDPMI in `CWSDPMI.TXT`: pass both on with the game. **A disk that starts by itself also holds FreeDOS
and a mouse driver, both under the GPL: whoever passes such a disk on has to offer their source too.** More in [docs/LICENCES.md](docs/LICENCES.md).
