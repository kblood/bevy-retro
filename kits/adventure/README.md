# The adventure kit

Point-and-click adventures for old machines: a language for stories, the rules that run them, and for each machine a player and a
packer. It came out of [AdventureBevy](https://github.com/kblood/AdventureBevy), which uses it for everything that is not its game for
the PC and its editor. A game of another kind needs nothing from here, and nothing outside `kits/` may depend on it.

| Folder | What it is |
|---|---|
| `crates/adv-contract` | what a story is, what a player can do, what a picture needs to know |
| `crates/adv-core` | runs a story, without pictures |
| `crates/adv-script` | reads `.adv` files |
| `crates/adv-art` | rooms, people, letters and flags as dots, tunes and sound files; no Bevy |
| `crates/adv-pack` | on the PC: a story as numbers and words for the old machines, and its walkthrough as orders for the tests |
| `crates/adv-parts` | what the packers write and the games read |
| `crates/adv-rules` | the rules that run such a packed story, on the Amiga and DOS as they are; the C64 has them in C, tested against these |
| `amiga` | disks for the A500 and the A1200. The machine itself comes from `bare` of [rust-amiga](https://github.com/kblood/rust-amiga) |
| `dos` | a folder for a 486 with VGA. Mode X for the small programs and the DPMI host come from `bare` of [rust-dos](https://github.com/kblood/rust-dos) |
| `c64` | an EasyFlash cartridge |
| `build` | makes disks, a folder or a cartridge from a story: the command `adv-build`, and the library that AdventureBevy's editor uses |
| `test` | two small stories of the kit's own, with pictures that `test/draw.py` draws |
| `docs` | how to write a story, how each machine's part works, and the working notes (`docs/work`) |

`amiga`, `dos` and `c64` are workspaces of their own, and so are `dos/player` and `dos/packstory`.

## A story for an old machine

From the root of bevy-retro, with any folder that has `.adv` files (how to write them: [docs/SCRIPT.md](docs/SCRIPT.md)):

```
cargo retro build c64  --story kits/adventure/test/story/first     a cartridge; needs Rust alone
cargo retro build a500 --story kits/adventure/test/story/first     disks for the A500 and the A1200; needs Python, and GNU's as and ld (AMIGA_GCC)
cargo retro build dos  --story kits/adventure/test/story/first     a folder with RUN.BAT; needs Python, NASM and `rustup target add i686-unknown-linux-gnu`
```

`--assets` names the pictures and sounds (else the folder `assets` beside the story or above it), `--out` the folder to build in. What is known
to be missing on each machine is said when it is built.

| Machine | How it works, and what a story may use there |
|---|---|
| Amiga | [docs/AMIGA.md](docs/AMIGA.md) |
| DOS | [docs/DOS.md](docs/DOS.md) |
| Commodore 64 | [docs/C64.md](docs/C64.md) |

## Tests

```
cargo test --manifest-path kits/adventure/Cargo.toml
cargo test --manifest-path kits/adventure/amiga/Cargo.toml
cargo test --manifest-path kits/adventure/dos/Cargo.toml
cargo test --manifest-path kits/adventure/c64/Cargo.toml
```

They play the kit's own stories. With `ADVENTURE_HOME` set to the whole path of a folder with `story/` and `assets/`, such as a checkout of
AdventureBevy, they play those instead. `.github/workflows/adventure.yml` also plays the finished disks, folder and cartridge to their ends in
emulators; AdventureBevy's automatic tests do it with its large stories.

## Licences

MIT or Apache-2.0, as the rest. A DOS game gets the DPMI host CWSDPMI beside it, unmodified, with its own terms; it comes from `bare/cwsdpmi` of rust-dos.
