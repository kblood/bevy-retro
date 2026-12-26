# The Amiga: what the PC does for it

A workspace of its own: it needs no Bevy and no machine. Bevy itself runs on fast Amigas under AmigaOS, see [START.md](../docs/START.md); this
is for games that are packed for an A500 or an A1200, as [c64](../c64) is for the Commodore 64.

| crate | |
|---|---|
| `picture` (`retro-amiga-picture`) | from pictures with any number of colours to the 32 of an A500 and the 256 of an A1200. The search sees all pictures that are shown together, weighs what matters more, and always gives the same result for the same pictures. The first five planes are the same for both machines, so a disk needs them once |

A game uses it by git with a fixed commit, as the [adventure kit](../kits/adventure) does by its path.

The Amiga's own side is in the repository [rust-amiga](https://github.com/kblood/rust-amiga), folder `bare`: boot block, disk, memory, copper,
blitter, pointer, sound, packer for ADF and HDF, a test in an emulator, and a small game to copy.
