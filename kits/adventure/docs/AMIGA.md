# The story on two Amigas

> Folders are those of `kits/adventure` in bevy-retro. `story/first`, `story/xmas`, `assets/` and `art/` are those of
> [AdventureBevy](https://github.com/kblood/AdventureBevy), whose tests play them; `ADVENTURE_HOME` names a checkout of it. The kit's own small
> stories are in `test/`.

"The Lamp at Gannet Point" from one source for two machines. The PC engine (`crates/adv-core`) is the truth: the same clicks and the
same chance must give the same game. The story files and the pictures of the PC are the only source; a tool packs them.

| | `a500` | `aga` |
|---|---|---|
| Processor | 68000, 7 MHz | 68EC020, 14 MHz |
| Chips | OCS, PAL | AGA, PAL |
| Memory | 512 KB chip + 512 KB other | 2 MB chip |
| Kickstart | from 1.3 | from 3.0 |
| Room | 5 planes, 32 colours of 4096 | 8 planes, 256 colours of 16 million |
| Panel | 5 planes | 5 planes |
| Disk | the same for both: the Christmas game is one, the first game two (since its program has the languages) | the same |

What works: the whole story from the title to the end, played by mouse on both emulated machines on GitHub for every push (see "Tests"), with saving, switching
off and going on. On a MiSTer (the machine rebuilt in a chip) the same disk starts with Kickstart 1.3 as an A500 and with 3.0 and 3.1 as an A1200. As an A1200 with 3.1 the whole story was played there to the end, and games saved on one machine went on on the other, both ways.
**Not seen yet:** a real Amiga, and the whole story as an A500 with a real Kickstart. **Known:** with Kickstart 1.3 a short press of F10 (the page with numbers) was missed four times; it came on another try, once when held longer. Why is not known. Other keys were not missed.

## How it is built
```
Rust -> LLVM bitcode -> llvm-link, opt -> ir2c -> C -> GCC 15.1 -> amiga/made/<machine>.s    make.py code
made/*.s + start.s   -> as, ld -> amiga-pack (story, pictures, program) -> gannet.adf           make.py disk
```
What every game without an operating system needs is in the folder `bare` of [rust-amiga](https://github.com/kblood/rust-amiga), at the commit that
`amiga/Cargo.toml` names: the machine, the screen, the sound player, disks and formats, the boot block, `build.py` and the test program. Files named `bare/...`
below lie there; cargo fetches them, and `make.py bare` prints where. The colours are chosen by `amiga/picture` in the root of this repository. Here is only what
an adventure needs.

LLVM makes wrong code for the 68000 family, so its last step is not used but `ir2c`, a tool of rust-amiga. Its result, the assembler in
`amiga/made/`, is kept here, so that whoever makes disks needs only `as` and `ld`, and GitHub starts from there. The head of `bare/build.py`
says which programs it needs. **`made/` is never merged by hand:** after a merge run `make.py code a500 aga` and commit. The first
line has a stamp of the sources and of the flags for GCC; `make.py check` compares it, and GitHub refuses a stale one. Changes in `pack` and `test`
need no new `made/`; another commit of rust-amiga does. One source, one feature: `amiga-game` with `aga` is the
A1200, without it the A500 (`amiga_bare_screen::MACHINE`). Everybody who builds needs a `CARGO_TARGET_DIR` of his own.

Rules for code that runs there: `no_std`, no floating point, no allocation behind the start, no `core::fmt` (it is larger than the
game), packed data only through `word()` and `long()`.

### What goes wrong on a 68000, and what settles it
| Trouble | Settled by |
|---|---|
| No 32 bit multiply and divide | `__mulsi3`, `__udivsi3`, `__umodsi3`, `__divsi3`, `__modsi3`, `__clzsi2` in `bare/start/start.s`; a divisor of 16 bits is quick (two `divu`), a larger one slow. 64 bit ones come from Rust's own library and are slow: only for the dice |
| A word or long at an odd address stops the machine | `memcpy`, `memmove`, `memset`, `memcmp` in `start.s` look at the address; formats are read byte by byte |
| GCC 15.1 makes a call of `memcpy` out of the loop of a `memcpy`, and wrong code out of some `-(a1)` (found in the other project, there is a test for it there) | flags in `make.py`: `-fno-tree-loop-distribute-patterns -fno-auto-inc-dec -fno-caller-saves` |
| GCC 15.1 loads a number of 8 bytes from the stack *behind* the place that reads half of it (four `i16` in a struct are such a number to LLVM); it painted bars across the panel | flag `-fno-forward-propagate`; `right()` in `make.py` reads what GCC did and stops if it happens again. `-fno-split-wide-types` is not enough. Code made without the flag may have the fault: make it anew |
| No compare-and-swap | target `bare/amiga.json` has no `atomic-cas`; atomics are used with load and store only, `Disable()` where two could write |
| Copies in ROM and boot block in chip memory are slow | the boot block puts the program at $C00000 if there is memory, else the fastest there is |
| Instruction cache of a 68020 | `CacheClearU` after loading, on Kickstart from 2.0 |

At its start the proof does 196 rows of sums, which the compiler had worked out on the PC, and 770 moves and 770 fills of memory. The
panel shows how many went wrong; both numbers must be 0.

### Traps of the machine
- trackdisk.device of Kickstart 1.3 reads only into chip memory and decodes with the blitter. Whoever holds the blitter
  (`blit::own`) while a read waits stands still for ever. The screen part holds it only while it draws.
- Orders for the disk go out with `SendIO` and `WaitIO`, never with `DoIO`: then AROS does some of them in our task, and that waits for ever when the
  drive's own task is just looking for a new disk. A disk that was put in is noticed after about 2.5 seconds.
- The AROS of July to November 2026 can lose a task for ever when an interrupt wakes one while another is put to sleep (mended there on 2026-11-12, `d0b5fa16ab`).
  If it is the task of the drive, the game stands still in the middle of saving. Kickstart has nothing of it; see "Tests".
- Ask whether a disk is protected before writing (`Saves` does): AROS forgets to look, and reads its own copy back as if all were well.
- Only calls of version 33 and 34, no dos.library: a disk has no file system.
- On an OCS machine a sprite is not shown in lines without bitplanes. While a room is loaded its planes stay on, all colours black
  but 17 to 19: then the pointer is seen.
- A fetch that begins too early takes sprites their time. Behind a room that scrolls on the A1200 only sprite 0 is left.
- The A1200 fetches 8 bytes at a time: planes begin at multiples of 8, rows are multiples of 8, the last fetch begins at $B8.

## Screen
320 x 256, PAL, from line 44 on. The copper changes colours, planes and addresses in the four lines between room and panel.

| Lines | What |
|---|---|
| 0..180 | the room, up to 480 wide, scrolls dot by dot |
| 180..184 | black |
| 184..256 | the panel, 320 x 72, with 32 colours of its own |

Places in the panel (`crates/adv-parts/src/panel.rs`; y from its top; `place()` finds what lies under a dot):

| Place | x, y, w, h |
|---|---|
| Sentence, in the middle, big letters | 0, 0, 320, 12 |
| Verb `n` of 4 | 2, 12 + 15n, 52, 14 |
| Cell `n` of 16 | 57 + 30(n mod 8), 12 + 30(n div 8), 29, 29; the icon is 20 x 20 in its middle |
| Menu | 299, 12, 20, 29 |
| Back, forth (more than 16 things or 6 rows) | 299, 42, 20, 14 and 299, 57, 20, 14 |
| Row `n` of 6: lines to say, or the menu | 4, 3 + 11n, 292, 11. A line that is too wide takes two rows; while they are there, verbs and satchel are not |

Spoken words stand above the head of who speaks, in the room, as on the PC.

### How a picture is made
`Stage::draw` waits until the last picture is shown, draws on the other page and hands it over; the vertical blank turns the page. For each page
there is a list of what lies on it. What is not there any more or has changed is taken away with the clean ground, and only that and what it touches is drawn
again. Who stands still costs nothing.

- **Order:** what lies on the ground, then people, each with a shadow, and pictures with a baseline from the back to the front, words, names.
- **Ready pictures.** The blitter needs figures in chip memory, with a mask, turned to the left, smaller. They are made once and lie in a
  ring (28 KB `a500`, 56 `aga`, up to 32 of them) until their place is needed. A walk needs 4 to 8 of them again and again.
- **Sizes** go in sixteenths from 8 to 16, dots and rows are left out. Nobody gets larger than 1: the pictures are made for that size.
- **Words** stand above the head and inside the view, two voices never on top of each other. Names are cut at the rim.
- **The panel** draws only what looks different, for at most 200 lines of the beam in one call; the rest comes with the next picture. A new page of rows is there after about
  6 pictures. While there is only something to watch (`Board::Quiet`) it gets dark, by its palette.
- **A page has one word more in a row** than the ground, so nothing at the right rim runs into the next row.
- **Traps:** a figure one word wide loses dots when it is made smaller by columns (the blitter reads the next row before it has written this one), so
  it gets two. Nothing drifts in the back: a second playfield would leave the room 8 colours, and to draw a layer anew is the whole page.

### Colours
The room and its people share one palette that is made for the room. The same number means the same everywhere:

| Number | |
|---|---|
| 0 | black, and a hole in small pictures |
| 17, 18, 19 | pointer: edge, fill, mark. Pictures use them too: a night, a cream, a gold |
| 20, 21 | words of the two who spoke last; `amiga-screen` sets them |
| 22 to 31 | the hero, the same in every room: one figure on the disk and in memory for all rooms |
| the rest: 16 | the room and who else is in it |

**The A1200 has the same first five planes.** Behind each of the 32 lie eight finer colours: its number is that of the `a500` + 32 x (0 to 7), and planes 5 to 7 only say which of the
eight it is. So the five planes lie on the disk once for both, and the three finer ones, with the 256 colours of each palette, are parts that only the `aga` has in its list.

Each ground of a room has a palette of its own (the lamp room: dark and lit). The numbers of people and small things are the same in all of them, so these
need no second picture; only the colours change with the light.

How the 32 are chosen (`amiga/picture/src/palette.rs` in the root of the repository): like somebody who paints for the machine, not by the smallest error. Distances are those of the eye (OKLab), a
wrong hue counts three times a wrong light; light and strong colours (coat, flame, lens) count more than walls, heads three times the rest of a figure, each person as
much as the whole room; neighbours that were different should stay so. Then the best sixteen are searched for with single exchanges and dice that always fall the
same way: 25 seconds for all rooms, the same pictures always give the same colours. Nothing is dithered but the shadows.

The finer ones come after that and change nothing of it (`finer.rs` beside it): behind each number are the colours that the PC has there. If there are more than eight, the two groups that harm least share one. The finer
colours of the hero are the same in all rooms too; others may use them, but not change them. How far the `aga` is from the PC, all pictures of the story:

| | Dots with another colour | By how much, of 255 |
|---|---|---|
| All four grounds; Nell, Barnaby, Odile; small things of the shed | none | |
| Small things of the lamp room | 4.5 % of 12,664 | 18, one 58 |
| Small things of the quay | 12.5 % of 3,166 | 4, one 15 |

On the screens of `look` that is at most 114 dots of 81,920. `amiga-pack numbers --machine aga` prints it anew, and `pack/tests/pictures.rs` compares the grounds with the PC.

**For the screen:** as 17 to 19 are in pictures too, they must get dark with the rest while a room fades, or the moon goes out last. They have to be lit again
when the room is gone and only the pointer is seen.

The panel has 1 night, 2 line, 3 dim, 4 pale, 5 warm; 17 to 19 again the pointer; the rest is for icons. The lit lamp room is a second ground (it is
painted anew, not only recoloured); a fade writes the palette with less light.

## Pointer, mouse, keys
The pointer is sprite 0. The vertical blank reads the mouse and moves it, however long a picture takes. Presses wait in a ring, up to 15,
each with the place of the pointer at that moment; keys come from a handler of input.device. What a press means is the same as on the PC: `left`, `right` and
`key` in AdventureBevy's `crates/adv-view/src/play.rs`. In short:

| | |
|---|---|
| Left button in the panel | that verb, thing, line to say or button; a thing is held, and the next click puts it together with another one; twice on the same: it is used by itself |
| Left button in the room | while somebody speaks: next line and nothing else. On a thing: the chosen verb, or the likely one. On the floor: go there |
| Right button | puts away what is held or chosen; else looks at the thing (verb 0 must be `look`; the packer checks that); else next line |
| Space $40, `.` $39 | next line |
| Esc $45 | skips a scene, else the menu |
| 1 to 9 $01..$09 | line to say; when there is none, 1 to 4 a verb |
| F5 $54, F9 $58 | save, load |
| M $37, H $25, Help $5F | sound on and off, names of things, help |

## Memory
KB of 1024 bytes. Measured on the emulated machine with a program of 32 KB: the game gets 484 KB chip and 467 KB other (`a500`)
and 666 + 654 KB (`aga`, under AROS, which keeps more for itself than Kickstart 3). The game itself has 128 and 134 KB.
`e` is an estimate. **Free in the game** at the quay with every part in memory: `a500` 97 KB chip and 110 other, `aga` under AROS 7 and 100. With Kickstart 1.3 on a MiSTer the
`a500` has 67 to 90 and 94 (the system does not always leave the same), the `aga` with 3.1 has 227 and 465. A sound for which there is no chip memory goes into the other, if the chips can read that too, as under AROS on an A1200. What finds no place is read when it is needed (`game/src/store.rs`).

| Chip memory | `a500` | `aga` |
|---|---|---|
| Panel, copper lists, pointer | 15 | 20 |
| Clean ground and two pages, the quay (320 wide: 105, 169) | 158 | 270 |
| Figures and words ready for the blitter (`amiga-screen`) | 28 | 56 |
| All twelve sounds of the story | 84 | 114 |
| All three tunes | 71 | 106 |
| Sum | 356 of 484 | 566 of 666 |

| Other memory | `a500` | `aga` |
|---|---|---|
| Story and words | 36 | 36 |
| Letters, panel | 6 | 6 |
| Nell, Barnaby, Odile | 75, 9, 8 | 119, 15, 12 |
| Small pictures of all rooms | 20 | 35 |
| State of the game, e | 8 | 8 |
| More program than now, e | 40 | 40 |
| All four grounds, unpacked | 158 | 259 |
| Sum | 360 of 467 | 530 of 654 |

So **the whole story fits into memory at once, on both machines**, and a part has to be read only once. What is not needed at the start can be loaded
while nothing happens; then a new room is a matter of copying 36 to 54 KB. A pool gives memory in a row and takes it back to a mark (`bare/machine/src/memory.rs`).
With less memory than this the game says so in the panel.

What saved most: the packer takes only the clips and views that the story can show (`pictures::acts`; Barnaby and Odile only stand and talk to one side), and equal frames once.
If the story gets a new `play`, `face` or `walk`, the pictures for it come by themselves. A clip that is asked for and is not there looks like `stand`.

Pictures, bytes in memory (packed on the disk):

| | both | besides on the `aga` |
|---|---|---|
| Ground quay | 54,000 (22,480) | 32,400 (18,206) |
| Ground shed | 36,000 (25,766) | 21,600 (11,980) |
| Ground lamp room lit, dark | 36,000 (26,402), 36,000 (22,049) | 21,600 (10,665), 21,600 (8,822) |
| Room quay, shed, lamp room | 3,886 (2,679), 6,932 (5,059), 9,564 (7,170) | 3,238 (2,043), 5,056 (2,442), 7,628 (4,802) |
| Nell | 76,312 (51,673) | 45,240 (21,624) |
| Barnaby | 9,410 (6,775) | 5,580 (4,375) |
| Odile | 7,926 (2,997) | 4,668 (1,741) |
| Letters, panel | 2,474 (1,466), 3,404 (2,000) | the `aga` has a panel of its own: 3,468 (1,932) |
| Story, words | 6,968 (5,734), 29,718 (20,144) | |

`cargo run -p amiga-pack -- numbers --machine a500` prints them anew, `-- look --out FOLDER` writes whole screens as each machine
shows them, read back from the parts: every room with its people, words and the panel, once for each of its grounds.

## Time
Measured in the emulator (68000 at 7 MHz with the program in the slow memory at $C00000; the A1200's memory is not timed exactly there). A
line of the beam is 64 microseconds, a tick has 313.

| A walk across the quay, with the panel | `a500` | `aga` |
|---|---|---|
| Nell alone, 420 dots, most of it scrolling | 40 pictures a second | 48 |
| Nell and Barnaby, who meet | 30 | 47 |
| Work for a picture: alone, two | 323, 418 lines | 180, 232 |
| The longest one: alone (the first two pages), two | 1931, 1025 | 1534, 590 |

50 is the most there can be. Where the lines go, `a500` alone / two (one run with clocks inside; that code is not kept):

| | Lines |
|---|---|
| Find out what has changed | 75 / 76 |
| Take away | 64 / 81 |
| Draw, with the making of ready pictures (18 / 46) | 162 / 245 |
| Panel, when nothing changes in it | about 37 / 44 |

A figure made ready takes 200 to 400 lines on the `a500`, but only the first time. For the rules, the music and the pointer that leaves plenty: with 160 lines for the rules and 80 for the vertical
blank two people still walk at about 20 pictures a second. Do not work out the same thing in every picture: `text::fit` of one long line, asked for each time, cost 168 lines.

| Disk, with all waiting | `a500` | `aga` |
|---|---|---|
| From the program's start to the first page | 12.7 s | 14.1 s |
| Shed | 3.4 s | about 3.8 s |
| Lamp room with Odile | 6.3 s | about 7 s |
| Lamp room, quay, shed, when they are in memory, without the fade | 1.5, 1.0, 0.7 s | 0.9, 0.7, 0.4 s |
| Save, read again and compared | 2.8 s | 2.4 s |
| Load | 2.1 s | 1.9 s |

While the drive reads a track, the one before it is unpacked (`Parts`), so a room takes as long as the disk alone: 14 to 19 KB a second. The two
"about" are reckoned from that: the `aga` reads 5 KB more for the shed and 12 more for the lamp room than when it had pictures of its own.

Time in the game is the clock, not pictures: `Game::tick` is called for every tick that went by, at most ten times for one picture.

Rooms on the `a500`, once each, reckoned from these speeds: the shed 2.2 seconds of disk and 0.6 of unpacking, the lamp room with Odile 2.3 and 0.7 (its other light 1.8 and 0.5
more, which can wait). The start at the quay with Nell, Barnaby, story and words: 110 KB, 8 seconds of disk and 2.5 of unpacking, before it the program; a tune
1.5 seconds, all sounds 5, both can come later.
A room that has its people in memory needs only its ground: 1.4 to 1.9 seconds on the `a500`. A sound is loaded with the first room that needs it.

## Disk
880 KB, 1760 sectors of 512 bytes, no file system. All numbers are big-endian, here and in all parts.

| Sector | |
|---|---|
| 0, 1 | boot block, `bare/start/boot.s`. At byte 992 four longs for the `a500`, at 1008 for the `aga`: where the program begins, its bytes on the disk (whole sectors), of its image, to clear behind it |
| 2, 3 | list of parts for the `a500` |
| 4, 5 | the same for the `aga` (`list_at`) |
| 6 on | the two programs, each from the beginning of a sector: the image, then a word for each address in it that must be corrected: how far it is from the last one; 0 ends them |
| behind it | parts, each from the beginning of a sector |
| 1738 to 1759 | the last cylinder: two tracks for saved games |

List: head of 16 bytes, then 16 bytes for each part, at most 63.

| Head | | Part | |
|---|---|---|---|
| 0..4 | `GANT` | 0 | kind |
| 4..6 | format, 3 (`FORMAT`: one more whenever a byte changes) | 1, 2 | `id`, `sub` |
| 6 | machine, 0 `a500`, 1 `aga` | 3 | disk, from 0 |
| 7, 8 | this disk, number of disks | 4..6 | sector |
| 9 | number of parts | 6, 7 | 1: packed, 0 |
| 10..12 | 0 | 8..12 | bytes on the disk |
| 12..16 | stamp: sum of the story part | 12..16 | bytes in memory |

| Kind | `id`, `sub` | |
|---|---|---|
| 1 story | 0, 0 | |
| 2 words | 0, 0 | |
| 3 letters | 0, 0 | |
| 4 panel | 0, 0 | |
| 5 ground | room, number of the ground | |
| 6 room | room, 0 | |
| 7 figure | actor, room; or 255: fits in every room (the hero) | |
| 8 sound | number of the sound, 0; id 255: `pickup` once more, for every thing that was got (may point to the same sectors) | only those that the story names. Equal parts lie on the disk once: the same sector |
| 9 music | number of the piece, 0 | |
| 10, 11, 12 finer ground, room, figure | as 5, 6, 7 | only for the `aga` |

Rooms, actors, items, talks, scripts and vars have the number of their place in the alphabet, as in the maps of `adv-contract`
(quay 1, Nell 1). Verbs are in the order of the story. Sounds and music too are in the order of the alphabet.

Packing is LZ4 without a frame: a token (high half: letters, low half: length less 4; 15 goes on in further bytes until one is not 255),
the letters, two bytes how far back, low byte first; the last piece has only letters.

In this order: what is needed from the beginning, the sounds, each room with its people, the tunes. First all that the `a500` needs, then what the `aga` has for itself.

## One disk for both machines
`gannet.adf` starts on both. It has two programs from one source and a list of parts for each; what is the same for both lies there once and stands in both lists (story, words, letters, sounds, tunes).

- **Which machine it is** the boot block asks Agnus: bit 9 of `VPOSR` ($DFF004) is only in the numbers of Alice ($22, $23, with NTSC $32, $33). An A500+ or A600 is an `a500`. If
  AGA is switched off in the menu of Kickstart 3, it is an `aga` all the same: the program sets the chips itself.
- **Pictures:** planes 0 to 4 are for both, see "Colours". The `aga` has three more in parts of their own, 87 KB; a second set of pictures took 238.
- **Sounds and tunes:** each machine has its own, the `aga` better ones (`heard` in `pack/src/lib.rs`), 163 KB. Bell, lamp and trapdoor are the same.
- **Room:** the first game does not fit any more: 791 KB and 190 KB on `gannet-1.adf` and `gannet-2.adf`; the game asks for the other disk. The Christmas game is one disk. To get the first game back on one disk, the `aga` would have to give up some of its sounds (the three tunes are 84 KB); those of the `a500` are good for both.
- **Saved games:** one for both, for the rules and the story are the same.
- **Languages:** every language of the story has its words in a part of its own (`Words`, id = its number from 1; the source language is id 0). The panel has one flag per language at the start (Denmark, United Kingdom; `adv_view::flags`), and the game asks which to play before it begins. `story/xmas` has both languages on one floppy: 621 KB of 869 on disk 1 (`make.py disk --story story/xmas`, `gannet.adf` 901,120 bytes). The words of the Danish source are 7,044 bytes, the English 7,070. A story with one language has no flags and no question.

How the `aga` puts the two parts together:
- **Figures and small pictures** stay two. The blitter takes planes 0 to 4 from the one and 5 to 7 from the other (`Stamp`), so this costs neither time nor memory. The mask comes from the first five: what is there never
  has number 0 of the 32.
- **Grounds** are unpacked into a page on which nothing lies yet, one part behind the other, and from there laid row by row into the clean ground (`room::join`), whose rows are longer. That takes no memory either.

## Parts, to the byte
The code in `crates/adv-parts/src` and, for disks, letters, sounds and LZ4, in `bare/format/src` reads all of these and is the truth where the two differ.

**Letters** (`letters.rs`). 0 first code, 32; 1 number of letters n; 2..4 0. Then for the big and again for the small ones: n widths, n x 12
rows of a byte, left dot highest; row 2 is the top of a capital. One dot between letters. Codes 32 to 126 are ASCII; others of
the story follow from 127 on.

**Panel** (`panel.rs`). 0 number of icons (items, then one flag per language); 1 number of pointers; 2 number of languages (0 for one language); 3 0; 32 colours; pointers of 68 bytes: the dot that points x, y, 0, 0, 16 rows of two words for
sprite 0; icons of 400 bytes in the order of the items, then the flags: 20 rows of 5 planes of 2 words. A colour is a word 0x0RGB (`a500`) or a long 0x00RRGGBB (`aga`).
After the icons, the names of the languages: a length byte and the ASCII name, for each language in its order (`Dansk`, `English`).

**Ground.** 180 rows, in each the planes 0 to 4 one after another, in the finer part 5 to 7. A plane of a row has width / 8 bytes in both. That is the screen of the `a500`; on that of the `aga` a row is rounded up
to 8 bytes. 480 wide: 60 and 64.

**Room** (`room.rs`).

| | |
|---|---|
| 0..2 | width in dots |
| 2, 3, 4, 5 | number of grounds, palettes, layers; 0 |
| 6..8, 8..10, 10..12 | where the palettes and the layers begin; 0 |
| 12..16 | where the dots begin |
| 16 on | grounds, 4 bytes: object, state, palette, 0. The first one whose object is in its state is shown; the last has 255 and always is |
| palettes | 32 colours each |
| layers | 16 bytes: 0 object or 255; 1 state or 255; 2 frames; 3 ticks for each; 4..6 x; 6..8 y; 8..10 baseline, 0: lies on the ground, else it hides who stands further back; 10 words; 11 rows; 12..16 where in the dots |
| dots | small pictures: rows, in each the planes 0 to 4 one after another, `words` words a plane. No mask: where all five are 0 is a hole |

The finer room: as many palettes of 256 colours, then planes 5 to 7 of the same small pictures in the same order. So a picture begins there at 3/5 of its place in the dots here.

**Figure** (`figure.rs`).

| | |
|---|---|
| 0, 1; 2..4 | number of clips, 0; number of frames |
| 4, 5 | width and height of the standing figure |
| 6..8, 8..10, 10..12, 12..16 | where the order and the frames begin; 0; where the dots begin |
| 16 on | clips, 8 bytes: 0 name (stand walk talk take low use shrug, then the story's own); 1 view (front, back, side); 2 pictures; 3 1: again and again; 4..6 first in the order; 6..8 pictures a tick in 1/65536, for `walk`: pictures a dot of the way |
| order | a byte for each picture of each clip: number of the frame |
| frames | 8 bytes: 0..4 where in the dots; 4, 5 left and top seen from the foot, signed; 6 words; 7 rows |

The finer figure has nothing but planes 5 to 7 of the same frames, in the same order.

No shadow is in the frames; the screen draws it. Who looks left is the side view in a mirror. All frames are at size 1; the screen makes them smaller after `ActorNow::size`.

**Sound** (`sound.rs`). 0..2 period; 2..4 length in words; 4 volume to 64; 5 how many times it is played again; 6..8 0; signed samples, the first word is silence.
Samples a second are 3,546,895 by the period.

**Music** (`sound.rs`). 0..2 ticks of a round; 2 waves; 3 voices, at most 4; 4..6 where the waves begin; 6..14 where the notes of each voice begin; 14..16 0.
A wave: where its samples begin, its length in words (a word each). A note, 8 bytes: 0..2 ticks since the last one; 2..4 period, 0 ends the voice; 4 wave;
5 volume; 6 ticks to rise, or 255: the voice does not begin anew, only period, volume and wave change; 7 ticks for each step down, 0 holds.

**Words** (`story.rs`). 0..2 number n; 2..4 0; n + 1 places (a word, from the beginning of the letters); the letters. Spoken lines are already broken for the
screen: 10 begins a row, 12 the next part; so are the lines to choose from in a talk, for they are spoken too, and there the panel takes both for a space. A part is shown for max(60, (123 + 11 x letters) / 4) ticks, as on the PC.

**Story** (`story.rs`). One part below 64 KB; a place is a word from its beginning, a text is a number in the words, 0xffff none; a number of 255 none.

| Head, 40 bytes | |
|---|---|
| 0 to 11 | hero; numbers of verbs, vars, actors, items, rooms, objects, talks, scripts, memories of `turns` and `any`, options, clips |
| 12..14, 14..16 | places of the first block, text of the title |
| 16..32 | where the tables begin: verbs, vars, actors, items, rooms, objects, talks, scripts |
| 32..40 | 0 |

| Table | Bytes of a row | |
|---|---|---|
| Verb | 6 | 0..2 text; 2..4 text before the second thing; 4..6 last answers: memory, count, places of blocks |
| Var | 4 | value at the start |
| Actor | 16 | 0..2 text; 2..4 dots a second in 1/256; 4..8 colour; 8 verb; 9, 10 width and height for clicks; 12..14 answers; 14..16 lengths of its clips, a word of ticks each |
| Item | 4 | 0..2 text; 2..4 answers |
| Room | 14 | 0..2 text; 2..4 width; 4..6, 6..8 blocks on entering and leaving; 8..10 floor; 10..12 sizes: a byte with their number, then words y and size in 1/256; 12, 13 first object and number of them |
| Object | 26 | 0..2 text; 2..10 x y w h; 10..14 where to stand; 14 facing; 15 state; 16 flags: 1 hidden, 2 exit; 17 verb; 18..20 answers; 20 room, 21 facing, 22..26 spot of an exit |
| Talk | 6 | 0..2 first block; 2 first option; 3 number of options; 4..6 where they are |
| Option | 8 | 0..2 text; 2..4 condition, 0 always; 4..6 block; 6 flags: 1 once, 2 silent |
| Script | 2 | block |
| Answer | 6 | 0 verb, 255 ends the list; 2..4 second thing; 4..6 block |

A thing is a word: the number of an object, 0x100 + item, 0x200 + actor. A block is a row of statements that ends with 0; a block inside of another lies
elsewhere. b a byte, w a word, B place of a block, e an expression:

| | | | |
|---|---|---|---|
| 1 say b who w text | 9 if B then B else e | 17 show b object | 25 end of talk |
| 2 walk b who b flags w x w y | 10 while B e | 18 hide b object | 26 sound b |
| 3 walk near b who b flags w thing | 11 turns b memory b count B... | 19 wait w ticks | 27 music b, 255 silence |
| 4 face b who b facing | 12 any, as turns | 20 cutscene B | 28 look w x w y, x -32768: the hero |
| 5 play b who b clip b flags | 13 put b who b room b facing w x w y | 21 start b script | 29 fade b 1 to black w ticks |
| 6 get b item | 14 remove b who | 22 stop b script | 30 return |
| 7 lose b item | 15 hero b who | 23 call b script | 31 end |
| 8 set b var e | 16 state b object b state | 24 talk b | |

Flags: 1 wait for it, 2 hold the last picture. An expression is read with a stack and ends with 0: 1 small number b; 2 number, 4 bytes; 3 var b; 4 has b item;
5 state of b object; 6 b actor in b room; 7 visited b room; 8 not; 9 and; 10 or; 11 same; 12 differs; 13 less; 14 more; 15 plus; 16 minus.
Yes is 1. States and texts of vars are numbers in one list of names in the order of the alphabet.

A floor: 0 outlines to walk in, 1 holes, 2 corners c, 3 rims; the outlines: a byte points, a 0, the points; the corners (two words); c x c bytes: the corner to go to next, 255 none,
and a 0 if c x c is odd; c x c words: length of that way; the rims (four words). Spots are in 1/16 dots. The packer works out the ways with
`adv-core`'s own floor, so the Amiga only looks them up.

**Saved game** (`disk.rs`: `seal`, `open`). A track of 5632 bytes: 0..4 `SAVE`; 4..6 format; 6..8 length; 8..12 stamp of the story; 12..16 its number; 16..20 sum (FNV-1a);
20..32 0; 32 on up to 4096 bytes from `Game::save`. There is one game, in two tracks by turns: the older one is written over, so a disk that is taken out too early costs only the
last save. After saving it is read again. A protected disk (`Fault::Protected`) is said in the panel, and the game goes on.

## Sounds and music
The PC makes its sounds and tunes from sums (`crates/adv-art/src/tone.rs`). `amiga/sound/make` starts from the same sums and the same notes, so a change there
reaches the Amiga by itself.

| Channel | Music | Sounds |
|---|---|---|
| 0, left | the melody: one turn of a string of 32 samples, in five waves that get duller as it dies away; never begun anew, so nothing clicks | |
| 1 and 2, right | the chords by turns, so that one fades while the next one comes. A whole chord is one wave of about a second, with the slow beating of the PC | a second sound at once takes 2 |
| 3, left | the sea: a second of noise that swells twice in a round | the first sound |

A voice whose channel was taken goes on unheard and is back after the sound. A third sound takes the place of the one that is nearer to its end. A piece comes and goes in 1.3 seconds, the
old one before the new one (the PC lets them overlap). A channel must be off for a while before it can begin anew: one tick switches it off, the next one on, so
nobody waits for the beam, and a sound begins 20 to 40 ms after it was asked for.

A sound has as few samples a second as leave 3 % (`a500`, at most 8,000) or 1 % (`aga`, 12,500) of its strength away.

| Bytes | `a500` | `aga` |
|---|---|---|
| bell, cat, click, door | 11,986, 4,974, 1,134, 3,410 | 11,986, 7,752, 1,246, 3,410 |
| fire, lamp, oars, pickup | 9,498, 9,574, 9,216, 3,172 | 14,806, 9,574, 14,370, 3,550 |
| pour, splash, trapdoor | 6,532, 8,948, 3,084 | 11,506, 13,950, 3,084 |
| wind, winch | 11,162, 6,436 | 17,548, 7,198 |
| harbour, home, lamp | 23,174, 24,620, 24,872 | 34,598, 37,750, 36,402 |

The story does not use `door`, so it need not be on the disk. They hardly get smaller when packed. With all sounds in memory and one tune at a time: `quiet()` says when the old
tune has faded out and its place may be used again.

Time in the vertical blank, measured on the emulated machines: with a tune 7 lines a tick on average and 18 at most (`a500`).

How it is compared: `cargo test -p amiga-sound-make` runs the same player on the PC with a sound chip made of sums, the filters of the machine behind it. The sounds are the PC's to
0.97 and more (1: the same wave), and within 1.2 dB as loud. The tunes are within 0.5 dB as loud and have the colour of the PC's within 3 dB in each third of an octave.
The WAV files, with those of the PC beside them, lie in `tmp/heard` of the target folder; nothing is played. In an emulator the music and four sounds came out of the sockets as these sums say
(branch `lane/amiga-sound-proof`, with an order for the test program that keeps the sound; not merged).
What is different: a note of the melody ends when the next one begins, the bass does not swell, and the sea does not get brighter as it swells.

## The parts and who talks to whom
```
amiga-pack (PC) --files--> amiga-game --Input--> adv-rules --Scene, Event--> amiga-game --Now, Board--> amiga-screen
                                                                          \--Sound, Music--> amiga-bare-sound
adv-parts: formats and types for all        amiga-bare: memory, disk, mouse, keys, vertical blank
```
| Folder | Owner | Its face |
|---|---|---|
| `crates/adv-parts` | all; changes are told to all, `FORMAT` goes up | types and readers of all parts |
| `crates/adv-pack` | packer | the story as numbers and words, orders for the tests; for all machines |
| `amiga/pack` | packer | `amiga-pack disk, numbers, look, orders` |
| `crates/adv-rules` | rules | `Game::empty, begin, load, save, tick, input, event, scene, hit, hit_hero, likely, joining, busy, skippable, fault`; `fits` for the packer; runs on the PC too |
| `amiga/screen` | screen | `Screen::new, board, write, clear, dark, stop`; `Stage::new, renew, draw`; `Camera::at, follow` |
| `amiga/sound/make` | sound | for the packer: `sound(name, machine)`, `music(name, machine)`: the whole part, or None if there is none of this name |
| `amiga/game` | joiner | main loop, loading, clicks, menu, saved games |
| `amiga/test`, `make.py`, `made` | joiner | programs, disks, tries |
| `bare/screen` of rust-amiga | | `copper::List`, `blit`, `pointer::light, show`, `text::fit` |
| `bare/sound` | | `start, play, music, allow, quiet, stop`; runs in hook 1 of the vertical blank |
| `bare/machine` | | `Machine { chip, other, disk }`, `Parts::new, find, load, load_into, look`, `Saves::new, load, save`, `input::mouse, press`, `time::ticks, lines, wait_tick, hook` |

Nobody but the game knows all: rules do not draw, the screen does not load. One round:
```rust
while let Some(press) = input::press() { /* place(), Game::hit, Game::likely -> game.input(..) */ }
for _ in 0..passed.min(10) { game.tick(); }
game.scene(&mut scene);
while let Some(event) = game.event() { /* Entered(room): fade, stop sounds, load, Stage::new; Sound, Music: play */ }
screen.board(&board, place(x, y - PANEL_TOP, rows));
stage.draw(&mut screen, &Now { scene: &scene, room, figures, story, words, camera, names });
```
Everything that is played or shown must stay where it is until it is not used any more: `amiga_bare_sound::stop()` and `Screen::dark()` come
before `Pool::back`.

`game/src/play.rs` does all this:
- **Another room:** fade to 0 (`scene.fade`), `dark()`, `back()` to the marks of the pools, load the room, `Stage::new`, the ground with `load_into` straight into
  `stage.grounds.clean`, people, motor off. Another ground in the same room (the lamp): `load_into`, then `Stage::renew`.
- **Order in chip memory:** first what stays (panel, `Saves`, sounds), then the mark, then the room. The ring of `Stage` takes less when less is left.
- **`Trouble::Disk(n)`:** the disk is not in the drive. Say so, wait for `Parts::look(n)`, ask again.
- **A state changes:** nothing to do, `draw` sees it. `figures` are in the order of `scene.actors`.
- **Rows:** break long lines with `text::fit` once, when the board opens; the second half begins with a space.

### Rules that must come out the same
In whole numbers, but the same game. The test belongs to the rules (`cargo test -p adv-rules`): play `story/first/walkthrough.txt` in `adv-core` (tick 0.02 seconds) and
in `adv-rules`, and after each step, when both are at rest, compare room, states, items, vars, lines to say, and the row of events
and spoken lines since the last step. Places may differ by one dot, times by two ticks for each line or walk.
What `adv-core` has fixed: at most 20,000 statements a tick, 900 seconds for a script; one stands 36 dots beside an actor; speed 60 dots a second at size 1;
clips last 0.75 (take, low), 0.5 (use), 0.65 (shrug), else 0.8 seconds if the figure does not say (the packer writes the real lengths);
the smallest object under a click wins, an actor if the feet are not above the object's lower rim; the hero is never in the way;
chance is splitmix64 with the seed. Pictures do not drift here (`hit_moved` with 0).

Play the walkthrough with `cargo test -p adv-rules whole`. `GAMES=8 INPUTS=60 cargo test -p adv-rules wild` plays longer: 752 games of players who click without
sense, from every step of the walkthrough, with lines cut off, skipped cutscenes and saved games. `check/odd.adv` has what our story does not use. Where two places are as near as
each other, one may end some dots elsewhere, and scripts that run beside the player may speak some ticks sooner or later; nothing else differs.

### The rules
- **The game is a `static`** (`Game::empty()`), and `begin` or `load` fills it where it lies. It has 2.5 KB and the stack 8: one that is handed over by value
  breaks the program without a word. It needs no other memory.
- Verb 0 is `look` and verb 1 is `use`. The right button and an exit's answer count on it.
- The packer asks `adv_rules::fits(story)`; `Err` says what is too much: 8 actors, 64 vars, 128 `turns`, `any` and `fallback`, 32 items, 64 objects, 32 rooms, 16 options in a talk, 256 options,
  4 scripts begun with `start`, 24 blocks within blocks with everything that is called, 64 corners of a floor. A script that calls itself is refused. At most 4
  people are shown in one room.
- `load` gives `Entered` and `Music` as its first events. `false`: damaged; then nothing runs until `begin`. A saved game has 322 bytes at most in our story, and never more than
  `SAVED` = 4096. Both machines and the PC write the same bytes.
- Skipping a cutscene jumps from event to event, not tick by tick.
- `fault` is for tests: something in the story could not be done.

Measured on the emulated 68000 with the whole walkthrough, 29,628 ticks (the end is the same as on the PC, byte for byte in the saved games at every step). Lines of the beam, the vertical blank included:

| | `a500` | `aga` |
|---|---|---|
| A tick, on average | 13 | 6.5 |
| A tick while somebody walks | 30 | |
| The longest tick: ways are looked for | 267 | 77 |
| Ticks over 80 lines | 88 of 29,628 | none |
| `scene`, on average and at most | 29, 137 | at most 48 |
| `input`, `hit`, `save`, at most | 257, 129, 177 | 71, 62, 99 |

`time::lines` can go back by a picture when the beam has begun a new one and the interrupt has not run yet: take differences with care.

## The hard disk build (HDF)
For a story that does not fit the floppies. `python make.py disk --out dist/hdf --hdf dist/hdf/game.hdf` makes two files:

- **The floppy** (`gannet.adf`) boots and carries the program only, for both machines: 281 KB of 869. It has no parts.
- **The hard disk image** (`game.hdf`) has one partition, `DH0`, an OFS volume (`DOS\0`), with the story disk inside as the file
  `gannet.adf`. The layout is the same as a floppy's, without the program, so the story has more room (594 KB of 869 used in the test).
  The image is one head and 32 sectors a cylinder, rounded to whole cylinders.

The program reads that file with dos.library (Open, Seek, Read, Write), so the sectors come where a floppy would have them, and
saves are written into the file. Only the `hdf` build has this code (`bare/machine/src/hdf.rs`, Cargo feature `hdf`); the plain
`gannet.adf` has none. If `DH0:gannet.adf` is not there, the game reads the floppy as before.

Limits, honest: the image holds one story disk. A story that needs more disks is refused by the packer; several files and a choice
of file by disk number in the game are not built. The Amiga's own file system must mount `DH0` when it starts.

**It does not work yet, on any machine:** the boot block starts the program before the system has a dos.library to read the hard disk with. It needs another way to
start, or to read the drive itself; see [work/AMIGA-HDF.md](work/AMIGA-HDF.md). Its two tries are run and reported, but do not make the test red (`KNOWN` in `look.py`).

CI tests (`amiga/test/look.py`): `hdf-aga` starts the floppy with the image on an A1200 with its IDE controller, plays the save and
the load of `proof.txt`, and keeps the image; `hdf-over` starts from that image and loads a game saved elsewhere. Both are tests
of the emulator's own disk and hard disk; they do not show a real drive.

**Checklist for real hardware (not tested by CI):**
1. A real A1200 (or a MiSTer Minimig, when it is ready to be used): the floppy boots and the title comes up with no disk but `gannet.adf`.
2. `game.hdf` is on the hard drive as a partition `DH0` (its geometry and the partition's DOS type as the packer wrote them;
   check in HDToolBox or with `DIR DH0:`). The file `gannet.adf` is in it.
3. Walk into a room (the story reads from `DH0`, not from the floppy), save, reset, load, and check the room and the saved items.
4. Without the hard drive (or with a `game.hdf` that is not mounted as `DH0`): not checked yet. The floppy has no parts, so the game
   finds nothing there; write down what it shows, and whether it hangs.
5. Note the time a room takes to load from the hard disk against the floppy, and the machine (memory, chip, hard drive).

## Tests
`.github/workflows/amiga.yml`, for every push that touches the Amiga, the story or the pictures:
- `rules`: tests of `crates`, `pack`, `sound/make` on the PC, and `make.py check`. `pack/tests/languages.rs` plays both walkthroughs of `story/xmas` on the PC, each with its own orders (`test/whole-xmas.txt` with `lang 0`, `test/whole-xmas-en.txt` with `lang 1`).
- `disks`: makes the disk (artifact `amiga-disks`) and starts the same file on both machines (artifact `amiga-pictures`). The emulator is the core of vAmiga (MPL-2.0) without a
  window and without sound, driven by `amiga/test/look.cpp` on top of `bare/test/look.h`; the ROM is AROS (its own free licence). Both are fetched there and never shipped. The same orders
  give the same pictures. An order file (`test/*.txt`) moves the mouse, presses buttons and keys, takes the disk out, protects it and keeps pictures;
  `test/look.py` has the list of tries. `whole.txt` is the whole story, `proof.txt` pages, saving and the disk, `over.txt` a game that the other machine has saved: three to six minutes of the Amiga in about one.

The first game is on two disks: `look.cpp` changes them when the game asks, as somebody at the machine would (order `disks`). `split-*` puts in the wrong disk first, `two-*` has the second
disk in a second drive, `xmas-*` plays the Christmas game to its end in Danish and in English.

The AROS there is of 2026-08-20 and can lose a task (see "Traps of the machine"). `look.py` closes that gap, one byte, in a copy for the test, and stops if the ROM is another one: then a newer
AROS has come and `mended` can go. The order `tasks` tells what every task waits for, if something stands still again.

Honest limits: this AROS does not start on 1 MB, so the `a500` gets 2 MB more there. Our boot block puts the game into the slow memory at $C00000 and our pool takes only that, as on the real one. An older AROS starts on 1 MB but
takes half of it; there the test is that the game says so. A real Kickstart 1.3, its trackdisk.device and a real drive are not in the
test. The emulator does not count the A1200's memory exactly.

Looked at and not taken: the console programs of vAmiga alone (no order to move the mouse, one picture a run), libretro-uae (needs a front end of its own), FS-UAE and Amiberry (want a screen).

## Next
1. Packer: done. For the joiner: `adv_rules::fits` in `amiga_pack::make`, so that a story that is too much for the rules is refused when it is packed.
2. Rules, with the test above. 3. Screen: `Stage`, `Board`, quicker figures. 4. Sound: done, but for the game's calls. 5. Game: main loop, loading with what stays in memory, menu, saved games.
6. On a real Kickstart 1.3 and 3: start, speed, keys, saving.
