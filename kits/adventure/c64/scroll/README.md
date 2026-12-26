# A wide room that scrolls on the C64: a prototype

**It is in the game now**: the quay of `story/first` scrolls, see "Rooms that scroll" in [docs/C64.md](../../docs/C64.md). What follows is the prototype as it was, with what was measured then.

Steps 4 and 5 of [docs/work/C64-GRAPHICS.md](../../docs/work/C64-GRAPHICS.md). **It works, in multicolour bitmap, on PAL and NTSC**: the square of `story/xmas`, made two screens wide, moves dot by dot under the panel, with two people of six sprites and the pointer over it, and with a far layer of houses and stars at half speed. The character mode was therefore not needed, and was not built.

Two things stand between this and the game. The game itself uses all of the processor's time already, and a wide room takes much of the cartridge. See "Into the game".

Tested in VICE (`x64sc`) only. It has not run on a real C64, and keys, joystick and mouse are untested: the test sets the hero's way in memory.

## Try it

`scroll.crt` is an EasyFlash cartridge. It walks by itself until somebody moves the stick.

| | |
|---|---|
| A, D or joystick 2 | walk |
| fire + stick, or a mouse in port 1 | the pointer |
| Space | walks by itself, or not |
| P | with or without the far layer |
| F | steps of one dot or of two |
| 1 to 5 | speed: 0.5, 1, 60 a second (as in the game), 1.5, 2 dots a picture |

The panel shows the speed, pictures for one column of 8 dots, pictures in which the room had to wait, and the time left in per cent.

    python make.py FOLDER_OF_LLVM_MOS OUT --look     # scroll.crt, and pictures of the room
    python test.py OUT pal PICTURES                  # needs VICE and xvfb; also ntsc

`.github/workflows/c64-scroll.yml` does both. Its artifacts `c64-scroll-pal` and `c64-scroll-ntsc` hold pictures and films (`*.gif`).

## How

- **Two bitmaps.** A is where the game has its only one ($E000, colours $CC00). B is at $A000, colours $8C00, in the RAM behind the cartridge's window: what is written there goes into RAM while the cartridge is read. Even columns are shown from A, odd ones from B. While the chip moves one by its fine scroll register, the other is made ready for the next column.
- **Only what changes.** For each column and both ways, `make.py` puts programs into the cartridge that write only the cells that differ, whatever mixture of the neighbouring columns the bitmap holds. It runs each one and compares the result.
- **Colour RAM** exists once. What changes in it (at most about 330 of 720 cells) is written in the picture in which the bitmaps change places, after line 187, when the chip has read the room's last row.
- **Turns.** The hero walks 16 dots after a turn before the room follows. The other bitmap is made for the new way when 8 of them are left.
- **The far layer** is composed beforehand. The bitmap gets the bare room, then a program writes the far layer over it; when it moves within a column, another one changes only its bytes, below the beam. With it the room moves in steps of two dots: at half speed the layer would otherwise jump back by one dot now and then.

## Measured

Laps through the whole room, there and back. "Free" is what the main program gets, with sprites, interrupts and the chip's own share taken off. Standing still it is 74 % on PAL and 69 % on NTSC.

| Dots a picture | Pictures for a column of 8 dots | Free, PAL | Free, NTSC | Even steps |
|---|---|---|---|---|
| 0.5 | 16 | 56 to 62 % | 47 to 53 % | yes |
| 1 | 8 | 39 to 45 % | 30 to 36 % | yes |
| 60 a second, as the game | PAL 6 to 7, NTSC 8 | 33 to 38 % | 30 to 36 % | yes |
| 1.5 | 5 to 6 | 24 to 31 % | 13 to 18 % | yes |
| 2 | 4 | 9 to 17 % | 7 to 10 % | PAL yes; NTSC no, it waits in 56 to 84 of about 390 pictures |

The far layer costs 1 to 3 of these per cent.

| Work | Steps of the processor, without what the chip takes |
|---|---|
| dots of the next column | 33,400 on average, at most 35,400 |
| its screen colours | about 1,600 |
| colour RAM | about 1,200; 1,750 by the clock |
| far layer over the bare room | about 1,100 |
| far layer moved in the picture that is seen | 1,600 by the clock |

- The other bitmap is ready 3 to 5 pictures after it was begun (more at the slowest speed, where there is no hurry).
- 40 turns at random moments, at least 6 pictures apart, for each speed, with and without the far layer: the room never had to wait, except on NTSC at 2 dots a picture (29 of the 40 turns, at most 11 pictures).
  Tried further, once and not in this test: 6,020 such turns at 1.5 dots without a wait. Two turns 1 to 5 pictures apart can cost one picture at 1.5 dots on NTSC (4 in 2,537 turns), and at 2 dots on PAL a turn does now and then (6 in 1,060).
- 240 pictures in a row, with turns, at two speeds, with and without the far layer, on both systems: all 1,920 are right in every dot, except that the panel's four numbers are not compared.

A first version copied whole screens. It needed about 91,000 steps for a column, which left 3 to 5 % on NTSC at the game's pace, and 9,200 for the colour RAM.

### The second bitmap

This looked like the biggest risk, and is none: the player's code behind the cartridge ends at $8913, and B needs $8C00 to $8FFF and $A000 to $BFFF. Sprites must be in both of the chip's banks, so a new picture of a person is written twice.

### Room in the cartridge

For the 41 columns of this room (640 dots of the PC):

| | Bytes |
|---|---|
| dots, in pieces of 7 columns, each in a bank with its programs | 41,000 |
| programs for the dots | 46,600 |
| programs for the screen's colours | 49,300 |
| programs for colour RAM | 37,800 |
| **without a far layer** | **about 175,000** |
| far layer: over the bare room | 65,300 |
| far layer: moved | 64,700 |
| **with it** | **about 305,000** |

That is some 4 KB for each column, 7.5 KB with the far layer. A room of 480 dots, as the quay, has 21 columns: by this count about 90 KB, or 155 KB. A room that stands still has 7 KB before packing. The game has 49 banks (784 KB) for everything of this kind.

`scroll.crt` holds the room twice, with and without the layer, and has 476,128 bytes.

### The real game's time

`real.py` counts how long the game waits for the next picture, in a copy of the cartridge of the c64 workflow, in the square:

| | Pictures a second | Steps for one picture | Waits |
|---|---|---|---|
| standing, PAL / NTSC | 26 / 26 | 37,000 / 39,000 | never, or nearly |
| walking, PAL / NTSC | 14 / 14 | 71,000 / 74,000 | never |

So the game has nothing to spare. Scrolling at its pace takes another 33 to 41 % of the whole time; by that count its 14 pictures a second would become 8 or 9 while the room moves. This is a calculation, not a measurement.

## Into the game

1. **Hero and room move in the interrupt**, as `step` does here, 50 or 60 times a second. The rules say where to go and how fast, and may be slow. If the hero is moved by the rules at 8 to 14 pictures a second, while the room moves evenly, it will jerk.
2. **Make the game's own picture cheaper first.** 71,000 steps while walking against 37,000 while standing: finding out what the difference is spent on is worth more than anything that can still be saved here.
3. **Things that change.** The programs write the room as it is at the beginning. The lit tree, an open door and so on must be written over each new column, dots and both colours, as the far layer is. Not tried here. Large ones are expensive; for a lit tree a second set of the whole room may be simpler.
4. **Fades** dim the colours of screen and colour RAM. The programs know only the full ones, so the room must stand still while the light changes.
5. **Clicks, ways and places** already count in dots of the room, as the quay is wider than the screen; the view must become any number instead of left or right.
6. **38 columns.** The room loses 7 dots at the left and 9 at the right, also when it stands still, unless the player switches back to 40 there.
7. **Sounds** are not in the prototype. Their time is in the measurement of the game.

### Packer and editor

- `c64-pack` writes for a wide room what `make.py` writes, and reports its bytes. The programs are found by comparing neighbouring columns, so calm surfaces cost less than noise, in time and in bytes.
- The far layer is a picture of its own; in the base picture its place is a hole. A cell that shows both has three colours together besides the ground, and its colours can not change when the layer moves. Here 193 of 1440 cells lack one of the layer's colours, and show black there. The packer should list them.
- The editor needs: the room's width, a far picture and where it ends (here 14 of 18 rows), the view at any place, and what the room takes of the cartridge.
- One wide room with a far layer, or two or three without, fit beside the Christmas game without trouble. Not every room.

## Left out

- **REU**: its registers are at $DF00, where an EasyFlash has its RAM, so both can hardly be used together. From what is known of both, not tried.
- **Moving the picture by delaying the chip's reading (VSP)** would save most of the work, but is known to crash some real machines.
- **Constants instead of copies for the dots** would take about 11,500 steps for a column instead of 33,400, and about 640 KB for this room.
