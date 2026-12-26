> The plan as it was before the build, kept for its numbers and reasons. The scripts and pictures it names are not in the repository. What was

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.
> Later names: `amiga/contract` (`ami-contract`) is `crates/adv-parts`, `amiga/rules` (`ami-rules`) is `crates/adv-rules`, `story`, `orders`,
> `language` and `floor` of `amiga/pack` are in `crates/adv-pack`, and the rest of `ami-…` is called `amiga-…`.

> really built for the C64: [C64.md](C64.md) and [../C64.md](../C64.md). DOS is not begun. The owner chose the C64 before DOS.

# Two more machines: Commodore 64 and DOS

Plan only, 2026-12-23. Nothing is built yet. **Measured** numbers come from the newest Amiga disk and the PC's pictures, with the scripts
beside this file; **e** is an estimate.

**In short**
- **DOS is the easy one.** The Amiga's rules run on a PC processor already (their tests do it on every push). New: screen, sound, start.
- **The C64 can do it**, as a cartridge. The converted rooms look good; the people need some drawing by hand. Its rules must be written anew, in C.
- **The picture size is no problem on the C64.** A whole room takes 7.2 KB, and the cartridge has 1 MB. A REU is not needed for that; it helps scrolling.
- The editor needs no compiler for any machine: finished players from GitHub, plus packed data.

## What the story takes (measured)
| | |
|---|---|
| Rooms, objects and exits, people, items | 3, 32, 3, 8 |
| Talks, options, scripts, vars | 5, 33, 14, 18 |
| Packed rules of the story ("story") | 6,968 bytes |
| Words | 521 texts, 28,670 letters, the longest 121; packed so that each can be read alone: 14,917 bytes |
| Pictures of people that the story can show | Nell 77, Odile 9, Barnaby 7; at most 57 rows high |
| Everything for the A1200 (the richest set) | 475 KB on disk, 716 KB in memory, without the program |
| The Amiga's program (`a500`) | 131 KB, about a third of it rules |

# Commodore 64

## How it looks
Made by `c64look.py` from the real pictures, not touched by hand:

| Picture | |
|---|---|
| `c64-quay.png` | the quay with Nell and Barnaby (compare `pc-quay.png`) |
| `c64-shed.png` | the shed (compare `pc-shed.png`) |
| `c64-lamproom.png` | the lamp room with Nell and Odile |
| `c64-shed-hires.png` | the other mode: finer dots, but patches of wrong colour |

**My verdict:** the rooms are good enough to ship. Everything one can click is recognisable, and the night mood survives. The people can be told apart, but
faces are weak. Letters and panel in the pictures are only a sketch.

- **Mode:** multicolour bitmap: dots twice as wide as high, black and three more of the 16 fixed colours in each cell of 4 x 8 dots.
- **Size:** the room becomes 160 x 144 dots over the full width of the screen: 0.8 of the height. That leaves 56 rows, 7 lines of text, for the panel. Everything looks about a sixth
  flatter than on the PC. It also makes a person 42 rows high: exactly two sprites.
- **Colours:** the night is made lighter first, else nearly all of it turns black. Cells that would like more than three colours beside black: quay 9 %, lamp room 15 %, shed 24 %.
- **People** are sprites: two colours that all share, one more for each sprite, and one extra sprite over the middle for face, hair and cap.

## One room in bytes (measured)
| | PC, a byte a dot | C64: dots + colours | packed (LZ4) |
|---|---|---|---|
| Shed, lamp room (320 wide) | 57,600 | 5,760 + 1,440 = **7,200** | 6,204, 5,567 |
| Quay (480 wide, scrolls) | 86,400 | 8,640 + 2,160 = **10,800** | 5,424 |
| All rooms with all their changes (door open, lamp lit ...) | | 34,500 | about 24,000 |
| Nell, 77 pictures | | 352 sprites, 22,528 | |
| Barnaby and Odile, 14 of their 16 pictures | | 72 sprites, 4,608 | |

So a room is already an eighth of the PC's, and it need not get smaller.

## Cartridge (the owner's idea, and the right one)
**EasyFlash, a `.crt` of up to 1 MB.** The game sees 16 KB of it at a time.

| | Cartridge `.crt` | Disk `.d64` |
|---|---|---|
| Room | 1,024 KB | 165 KB a side |
| Our story | e 170 KB, and 128 KB kept for saved games: about 700 KB free, e some 25 to 30 more rooms like these | e 120 KB packed: fits on one side, with room for about 3 more rooms |
| Another room | e 0.1 s, no unpacking | e 15 s or more with the normal drive, e 2 s with a fast loader that we would have to write or license |
| Swapping disks | never | from the second side on |
| Testing on GitHub | the cartridge starts by itself and needs none of Commodore's ROMs | needs the ROMs of computer and drive, which we may not ship |
| **What stays the same** | 64 KB of memory, 16 colours, the cells, 8 sprites a line: pictures are not better from a cartridge | |

- **MiSTer:** its C64 core loads EasyFlash cartridges and has a 1351 mouse (read in its source). It can save them since the release of 2025-08-28; an older core must be updated.
- **Saved games** go into the cartridge's own flash memory, two blocks of 64 KB by turns, so a power cut costs only the last save. Ours has at most 322 bytes. On the MiSTer the player must also
  choose "Save cartridge" in its menu, on an Ultimate cartridge "Save Cartridge"; the game says so after saving.
- A disk version can come later from the same packed data.

## REU: optional
The game must be complete without it. Reckoned from the processor's cycles (PAL, 50 pictures a second), not measured:

| | Processor | REU |
|---|---|---|
| A whole room, 7,200 bytes | 3.5 pictures of time (0.07 s) | 0.4 |
| One picture of a person, 6 sprites | 18 % of a picture | 2 % |
| Scrolling while Nell walks (a step of 8 dots every 7 pictures) | **half of all time** | 5 % |

So rooms change at once either way; **smooth scrolling is what a REU buys**. Without one the quay is shown as two overlapping views that switch as Nell walks. Large REUs are not needed: 512 KB is plenty.

**The clash is real.** EasyFlash has 256 bytes of memory at $DF00, and the REU has its registers at the same place. What I found:
- Real EasyFlash and real REU need an expander, and both answer when that place is read.
- MiSTer: with a cartridge, reads there always get the cartridge, but **writes also reach the REU**.
- Ultimate: switches the REU off for a normal EasyFlash; a cartridge file marked "REU-aware" (subtype 1) that leaves $DF00-$DF1F alone may use both.

**Therefore:** mark the file as subtype 1, never use the cartridge's 256 bytes, and only ever *write* to the REU. To find it: send a pattern there and fetch it back. This should work on all three, but it is read from sources
and documentation, **not tried**. If it fails somewhere, the game plays on as without a REU.

## Memory (64 KB)
| | |
|---|---|
| $0000-$07FF | system, stack, small copy routines |
| $0800-$6FFF | program that stays, 26 KB |
| $7000-$7FFF | state of the game, rows of the panel, buffer for saving |
| $8000-$BFFF | window to the cartridge: story, words, pictures, rarely used program. The memory behind it is free for a second picture (scrolling with a REU) |
| $C000-$CFFF | 48 sprites, two sets by turns; colours of the screen |
| $D000-$DFFF | chips |
| $E000-$FF3F | the picture, room and panel |

## Story language on the C64
All statements and conditions fit; the packed story is the same bytes as on the Amiga. What the editor must check or tell:

| | Limit |
|---|---|
| Room | flat; 320 wide, or up to 640 in steps of 8 |
| People | 48 dots wide and 52 high on the PC (taller ones, like Odile with 57, are pressed to that); three seen at once, and with three the extra sprite for faces is gone |
| `scale` | no free sizes: one size for each room (more sizes later, 45 KB each for a hero) |
| Speech | stands in the panel, 40 letters wide, 3 rows. Broken anew by the packer: 2 of our 521 texts need a second part |
| Options | 38 letters a row; 9 of our 33 take two or three rows |
| Colour of speech | the nearest of the 16 |
| Layers that drift | stand still |
| Items | names in place of icons at first |
| Rooms, objects, vars ... | the limits of `ami_rules::fits` (64 objects in the whole story is little for a longer game: raise it for all) |

The editor should show the converted room and people beside the original. That says more than any number.

- **Input:** 1351 mouse in port 1, joystick in port 2 (fire: click; held: look), keys as on the Amiga.
- **Sound:** the SID's three voices play the same notes (`amiga/sound/make/src/notes.rs`): melody, chord, sea. The 12 sounds must be made anew for the chip; one takes a voice while it lasts.

## Program and tools
- **C with llvm-mos** (Apache 2.0 with the LLVM exception, so nothing sticks to our program; finished Linux and Windows downloads, newest 2026-10-26). A little assembler for interrupts and copying.
- **Not Rust:** the Rust for this processor was last changed in March 2025. And the Amiga's rules are about 40 KB of 68000 code; the same code would be several times that here. **Not Oscar64:** GPL 3, and I found no exception for the programs it makes.
- **Biggest risk: speed of the rules.** On the A500 a tick takes 0.8 ms on average and 1.9 while walking. A C64 may well need ten times as long, and a tick lasts 20 ms. So the
  C version uses small numbers and does nothing for scripts that only wait. **This is proven first**, in the simulator that comes with llvm-mos and counts cycles.
- We write our own flash routine; the licence of the usual one (EAPI) was not clear to me. The Ultimate only saves programs that use that one, so there this must be settled first.

# DOS
| | |
|---|---|
| Machine | 386DX at 25 MHz, 4 MB, VGA (e; measured on the MiSTer, whose 486 core can be slowed to 15 MHz) |
| Picture | **320 x 240, 256 colours**: room 180 rows, panel 60. The same VGA card as 320 x 200, but there only 20 rows would be left for the panel, and the dots would not be square |
| Pictures | those of the A1200 with a byte a dot. VGA has 64 steps for each colour in place of 256: hardly seen |
| Mouse | the usual DOS driver (interrupt 33h), keys as well |
| Sound | Sound Blaster, 8 bit, sounds and tunes of the A1200 mixed by the program. AdLib later if wanted, the PC speaker only for a few beeps |
| Files | `GANNET.EXE`, `GANNET.DAT` (list of parts as on the Amiga), the DPMI host, a saved game. e 650 KB: one 1.44 MB floppy |

- **Program:** Rust without its standard library, for a 386. Unlike the 68000, LLVM knows this processor well. A small start program in assembler switches to 32 bits with **CWSDPMI** (may be passed on unchanged, also without
  source, if we say where its source is). Second choice: DOS/32A (free with a named credit). If the start proves hard, C from DJGPP goes round the same Rust rules.
- **Reuse:**

| Of the Amiga | DOS | C64 |
|---|---|---|
| Packed story and words, floors | as they are | as they are; words broken anew |
| `rules`, `contract` | as they are | by hand to C, about 2,500 lines of Rust to follow |
| `game` (clicks, menu, saving, loading) | most, once the Amiga's calls are taken out | the logic only |
| `screen` | anew, much simpler | anew |
| `sound`, `sound/make` | samples and tunes; a mixer is new | notes only |
| Saved game | same bytes | same bytes, if the C rules keep all numbers |

# Shared by all
**One packer.** `amiga/pack` is split: a front (read the story, number the names, floors, words, check) and a back for each machine (colours, pictures, sounds, disk or cartridge). Each back has a table of limits, and the
editor shows these for the machines that are ticked. A story too big for one machine is a warning while editing and a fault only when building for that one.

**Building in the editor, without a compiler:**

| | Player, made on GitHub and put into the editor | Result |
|---|---|---|
| Windows | `AdventureBevy.exe` | a folder with story and assets |
| Amiga | the two programs and the boot block (kept as made, as today) | `.adf` |
| DOS | `GANNET.EXE` | a folder, and a floppy image |
| C64 | the player's banks | `.crt` |

**One test.** `adv-core` plays `walkthrough.txt` and writes down after each step: room, states, items, vars, options, lines spoken. Every machine plays the same steps and must write the same.

| | On GitHub | On the MiSTer |
|---|---|---|
| C64 | rules in the 6502 simulator; the cartridge in VICE without a window, with pictures | C64 core: mouse, saving, with and without REU |
| DOS | rules as today; the game in DOSBox with FreeDOS, writes the list and its own pictures | 486 core at 15 and 90 MHz, Sound Blaster |

Emulators are only used on GitHub, never on the owner's PC and never shipped. That VICE runs the cartridge without Commodore's ROM files is to be proven in the first step.

# Order and size
The yardstick: the Amiga, both machines, took one evening and night (about 7 hours with up to five agents at once). All e.

| | Agents at once | Hours by the clock |
|---|---|---|
| 1. Split the packer, the common test, "Build" in the editor for Windows and Amiga | 1 | 1 to 2 |
| 2. DOS: first a picture and a sound on the MiSTer, then the game | 2 | 2 to 4 |
| 3. C64, proof: rules in C with the whole walkthrough and cycles; one room, Nell, mouse, one save on the MiSTer. **Stop here if it is too slow** | 2 | 2 to 3 |
| 4. C64, the game: panel, talks, all rooms, SID, saving | 3 | 4 to 6 |
| 5. REU | 1 | 1 |
| 6. C64 disk, if anybody wants it | 1 | 2 |

Step 3 can run beside step 2.

# Three decisions for the owner
1. **May people be touched up by hand for the C64?** Until now nothing is painted twice. *Recommended: yes, only for people:* a folder `c64` beside an actor's pictures is used if it is there, else the automatic ones. Rooms stay automatic.
2. **DOS before the C64?** *Recommended: yes*, with the C64's proof beside it. DOS is little work and forces the split that the C64 needs too.
3. **May the quay switch between two views on a C64 without a REU, and scroll only with one?** *Recommended: yes.* Scrolling without it would take half of the machine's time.

# Files here, and sources
`measure.py` (story, `numbers.txt`), `c64look.py` and `c64sizes.py` (pictures, `c64numbers.txt`), `measure_parts.py` (letters). All only read the repository.

Read for this plan: [C64 core of the MiSTer](https://github.com/MiSTer-devel/C64_MiSTer) ([saving EasyFlash](https://github.com/MiSTer-devel/C64_MiSTer/issues/137)), [486 core](https://github.com/MiSTer-devel/ao486_MiSTer),
[cartridges on the Ultimate](https://1541u-documentation.readthedocs.io/en/latest/howto/cartridges.html), [EasyFlash and REU](https://groups.google.com/g/easyflash-users/c/8b0NtZ3EGTQ), [llvm-mos SDK](https://github.com/llvm-mos/llvm-mos-sdk),
[Rust for it](https://github.com/mrk-its/rust-mos), [Oscar64](https://github.com/drmortalwombat/oscar64), [CWSDPMI](https://github.com/jayschwa/cwsdpmi), [DOS/32A licence](https://scancode-licensedb.aboutcode.org/dos32a-extender.LICENSE).
