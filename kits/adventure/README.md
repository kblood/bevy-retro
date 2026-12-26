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
| `amiga` | disks for the A500 and the A1200. `amiga/{contract,rules}` are what all three machines share |
| `dos` | a folder for a 486 with VGA |
| `c64` | an EasyFlash cartridge |

`amiga`, `dos` and `c64` are workspaces of their own, and so are `dos/player` and `dos/packstory`.

## Stories

There is no story in here yet. The tests, and the programs when they are given no `--story` and `--assets`, take `story/` and `assets/` from the
folder that `ADVENTURE_HOME` names (a whole path), such as a checkout of AdventureBevy:

```
export ADVENTURE_HOME=/path/to/AdventureBevy
cargo test --manifest-path kits/adventure/Cargo.toml
cargo test --manifest-path kits/adventure/amiga/Cargo.toml
cargo test --manifest-path kits/adventure/dos/Cargo.toml
cargo test --manifest-path kits/adventure/c64/Cargo.toml
```

How each machine's part works and is built stands in AdventureBevy's `docs/AMIGA.md`, `docs/DOS.md` and `docs/C64.md`. Where the sources
name a file in `docs/`, it is there. AdventureBevy's automatic tests also play the finished disks, folders and cartridges in emulators.

## Licences

MIT or Apache-2.0, as the rest. `dos/vendor/cwsdpmi` is the DPMI host CWSDPMI, unmodified, with its own terms beside it.
