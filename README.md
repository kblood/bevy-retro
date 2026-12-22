# bevy-retro

Small 3D games with [Bevy](https://bevy.org) 0.20 for MS-DOS, the Amiga and the PC, from one source.

![Skiff at 320x200](docs/pictures/skiff.png)

*Skiff, the example game: 320x200 in 256 colours, drawn without a 3D card.*

Bevy itself does the work it always does: entities, systems, schedules, states, time, transforms, assets, input. Its renderer cannot
come along, because it needs a modern graphics interface. This kit has its place: a plugin that draws ordinary Bevy scenes on the processor, or with
an old 3D card where there is one. The components keep Bevy's names, so a small game needs few changes or none.

- [docs/START.md](docs/START.md): from a new project to an `.EXE` on a DOS disk
- [docs/BEVY.md](docs/BEVY.md): what of Bevy works, what does not, and how to move a game over
- [docs/SPEED.md](docs/SPEED.md): how much an old machine can draw
- [PLATFORM.md](PLATFORM.md): what another machine would have to bring

## Try it

With [Rust](https://rustup.rs) 1.99 or newer:

```
git clone <this repository>
cd bevy-retro
cargo retro run pc games/skiff
```

For DOS or the Amiga fetch the repository `rust-dos` or `rust-amiga` too, and put it beside this one:

```
cargo retro build dos games/skiff        # games/skiff/retro/dos/SKIFF.EXE
cargo retro build amiga games/skiff
cargo retro test dos games/skiff         # and thirty pictures in an emulator, without window or sound
```

## Skiff

You fly a hover sled over a foggy plain. A minute is on the clock; each crystal adds some time, and less with every one. Crystals in
quick succession count more. Hunters come, one more every 16 seconds; when one touches you it costs eight seconds. Lure them into the
stones: that gives points and time.

Arrow keys or WASD steer, Space boosts, Enter starts, Esc ends. With the mouse: left button ahead, right button boosts. A joystick works too.

## What is in here

| | |
|---|---|
| `crates/bevy-retro` | takes the place of `bevy` in a game: Bevy's own crates, the plugin, and the names of materials, fog and texts |
| `crates/draw` | the renderer: whole numbers, one thread, 8-bit pixels, a palette made for the scene; and the traits for 3D cards |
| `crates/platform`, `crates/pc` | what a machine has to bring, and the PC's window |
| `crates/async-io` | a stand-in for a crate Bevy names but does not need here |
| `games/skiff` | the example game |
| `games/parenting` | an official example of Bevy, source unchanged |
| `tools/retro` | `cargo retro` |

## Licence

MIT or Apache-2.0, as you like. `games/parenting/src/main.rs` is `examples/3d/parenting.rs` of [Bevy](https://github.com/bevyengine/bevy)
0.20.1, by the Bevy contributors, under the same two licences. What a finished game contains and has to say: [docs/LICENCES.md](docs/LICENCES.md).
