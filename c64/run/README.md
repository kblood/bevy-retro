# Methods for the Commodore 64

Parts of a program for the 6502, one folder for each, for [llvm-mos](https://github.com/llvm-mos/llvm-mos-sdk) (its assembler and C). None of
them knows a game. The smallest whole program that uses them all is [example](../example); [the adventure kit](../../kits/adventure/c64) is
the largest.

| Folder | What it does | Needs |
|---|---|---|
| [start](start) | the first that the machine does on an EasyFlash cartridge: copies the program into memory | `begin`, the game's own |
| [copy](copy) | bytes out of any bank, as they are or through a table (to darken colours) | |
| [cells](cells) | cells of a picture that change, and as they were before | copy |
| [letters](letters) | letters of different widths into a row of cells | |
| [math](math) | 16 x 16 bits, 32 / 16 bits | |
| [sprites](sprites) | two figures of six sprites each, colours that change on the way down, and a panel below the picture | copy (`load.s`) |
| [input](input) | a mouse in port 1, a joystick in port 2, keys | sprites, or an interrupt of the game's own |
| [sound](sound) | orders for the SID straight from the cartridge, 50 times a second | an interrupt that calls it |
| [scroll](scroll) | rooms up to 60 cells wide that scroll dot by dot, with a far layer | copy, sprites, sound (`sound_hold`) |
| [flash](flash) | writes to the cartridge; `games.c` keeps sixteen saved games there | copy, `ticks` |

## How to put them together

- A `.s` file is included by one of the game's own (`.include "copy/copy.s"`, with `-I c64/run`), a `.c` file by one of C. The head of each
  says what has to be defined before it: where the screen lies, whether there is a pointer, a sound, a panel. What is left out this way takes no
  room. `scroll.s`, `sound.s`, `flash.s`, `math.s` and `boot.s` are translated by themselves.
- The assembler files choose their sections by name; the game's link script says where these lie. `.text` must be below `$8000`, in memory that is
  always there; `.first` below `$1000`; `.hidden` and `.behind` may lie behind the window of the cartridge. [example/player/link.ld](../example/player/link.ld)
  is one that works.
- `run.h` has the functions for C, `sprites/stage.h` and `input/pointer.h` what the interrupts share with the main program.
- `$01` is `$37` while the main program runs: the cartridge is seen from `$8000` to `$BFFF`. The interrupts close the window for themselves.
- The page zero is not cleared by `boot.s`; `begin` has to do it.
- What the PC has to do for them: [cart](../cart) for the banks and the file, [picture](../picture) for pictures and figures,
  [sound](../sound) for the orders, and `retro-c64-scroll` beside `scroll.s` for the rooms.

## Tests

    python c64/example/make.py <folder of llvm-mos> built --check
    python c64/example/test.py built all pal          also plain, example; ntsc

They play the example in VICE: what copies and reckons is compared byte for byte in the program itself, and every dot of the screen with what the
PC says, with both figures at many heights to each other and the room from each of its 161 places. No real machine has been part of this yet.
