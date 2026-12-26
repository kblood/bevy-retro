# Helping a Bevy project onto the Commodore 64

A C64 cannot run Bevy, and no kit turns any Bevy game into a C64 game. What is here are methods for the parts such a game needs, each
tried on its own, to be picked as the game wants them. The game keeps its rules where both can use them and writes its own picture.

| What a game needs | Method | State |
|---|---|---|
| Mouse, stick | [run/input](run/input): a 1351 in port 1, a joystick in port 2 | tried in VICE; on a machine not yet |
| Keys | the game's own scan, between `ri_poll` and `ri_select` | to be written here |
| Sound and tunes | [sound](sound): samples and tunes to orders for the SID, on the PC | works; the 6502 player is not here yet |
| Cartridge | [cart](cart): EasyFlash banks and the `.crt` file | works |
| 2D pictures | sixteen colours chosen per picture and per cell, on the PC | exists in AdventureBevy, to be moved |
| Animated sprites | figures of several sprites, two for one more colour, changed down the screen | exists in AdventureBevy, tied to its people; to be taken apart |
| Many small figures | drawn into the bitmap, with or without a REU | exists in a game, to be taken apart |
| Scrolling | two screens and a program made on the PC for each step | exists in AdventureBevy, to be taken apart |
| 3D by rays (walls) | a caster and painter written for the game | nothing here; it has been done on a plain C64 by others (Wolf64) |
| 3D by polygons | none | nothing here; wants a trial, probably a turbo machine |
| Rules shared with the PC | whole numbers only, and a hash after each step compared | a trial of Rust on the 6502 is still to be made |

"Exists in" means that there is working code elsewhere, not that it can be used from here.
