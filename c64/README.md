# Helping a Bevy project onto the Commodore 64

A C64 cannot run Bevy, and no kit turns any Bevy game into a C64 game. What is here are methods for the parts such a game needs, each
tried on its own, to be picked as the game wants them. The game keeps its rules where both can use them and writes its own picture.

| What a game needs | Method | State |
|---|---|---|
| Something to begin from | [example](example): a small cartridge that uses all of these | played in VICE |
| Mouse, stick, keys | [run/input](run/input): a 1351 in port 1, a joystick in port 2; `pointer.s` for llvm-mos, `input.s` for ca65 | tried in VICE; on a machine not yet |
| Sound and tunes | [sound](sound): samples and tunes to orders for the SID, on the PC; [run/sound](run/sound) plays them | works |
| Cartridge | [cart](cart): EasyFlash banks and the `.crt` file; [run/start](run/start), [run/copy](run/copy) | works |
| Saved games | [run/flash](run/flash): in the cartridge itself | works in VICE |
| 2D pictures | [picture](picture): sixteen colours chosen per picture and per cell, on the PC; [run/cells](run/cells) for what changes | works |
| Animated sprites | [picture](picture) and [run/sprites](run/sprites): two figures of several sprites, one more colour, changed down the screen | works |
| Drawing them | [tools/figures](tools): from text to sheets | works |
| Many small figures | drawn into the bitmap, with or without a REU | exists in a game, to be taken apart |
| Scrolling | [run/scroll](run/scroll): two screens and a program made on the PC for each step | works |
| 3D by rays (walls) | a caster and painter written for the game | nothing here; it has been done on a plain C64 by others (Wolf64) |
| 3D by polygons | none | nothing here; wants a trial, probably a turbo machine |
| Rules shared with the PC | whole numbers only, and a hash after each step compared | done in a game with Rust on the 6502, not here yet |

Where a game with much data keeps it (REU, SD/USB, cartridge, disk): [docs/C64-STORAGE.md](../docs/C64-STORAGE.md).

More colour than the bitmap modes give (own palette, turbo, sprites): [docs/C64-GRAPHICS.md](../docs/C64-GRAPHICS.md).

"Works" means that a program in this repository uses it and CI tests it in an emulator. [run](run) says how the parts are put together, and
[test](test) has what tests need: VICE without a window, and llvm-mos.
