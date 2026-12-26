# C64 people in the fine format

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.

The people of both games are drawn in it: `art/c64/people/fine/`. Packer: `c64/pack/src/fine.rs`, `look.rs`, `people.rs`. Player: `lines.c`,
`irq.s`, `place()` in `ui.c`. The rules are those of `sprites()` in [fine.py](https://github.com/kblood/AdventureBevy/blob/main/art/c64/people/fine/fine.py), which the pictures are drawn
with. `c64/pack/tests/figures.rs` shows all 93 cells dot for dot, both ways round; `c64/test/fine.py` does it on the screen, in VICE.

## The picture

A person stays 3 sprites wide in the count of the chip and 2 high: 6 sprites, 384 bytes. What changes is what they are:

| sprite of the person | chip, nearer / other person | kind | place |
|---|---|---|---|
| 0 | 1 / 4 | **hires**, one colour, 24 single dots | in front of the other two |
| 1 | 2 / 5 | multicolour "first" | normally exactly under it |
| 2 | 3 / 6 | multicolour "second" | normally exactly under it |

Order in the 384 bytes, as today: upper 0, 1, 2, then lower 0, 1, 2; 21 x 3 bytes of dots each and byte 63. Shared colours as today:
black `$d025`, light red `$d026`. In a multicolour sprite the bits are 01 black, 10 its own colour, 11 light red.

A dot of the first's or the second's colour is only in that sprite. Black and light red are in the first wherever it reaches, else in the
second. Where the hires sprite covers a pair, the pair below still has its colour (or is empty).

## What the packer reads

`art/c64/people/fine/<name>/sheet.png` and `sheet.json`, written by `python art/c64/people/fine/fine.py`. To install one, copy both to the
actor's folder `c64` under `assets/actors/` (Nell: `nell/painted/c64`).

- `w` 48, `h` 42, `columns` 8, `foot` [24, 42]: **single (hires) dots**. The clips are those of today's sheets, with the same cell numbers.
- `fine` says that it is this format: for each cell its zones `[line, first, second, hires]`, chip's colour numbers, valid from that line
  to the next zone. A dot with the hires colour of its line is in the hires sprite; any other must fill a pair (columns 2n and 2n+1),
  except where a hires dot covers its other half. In a line the hires colour is never the same as another colour that it may have there.
- The mirrored picture (facing left): mirror the 48 dots and calculate everything again. Pairs stay pairs.

For each picture the packer finds:

1. **Places.** For each of the three sprites one place for both halves, an even number of dots from the left edge of the cell, so that it
   covers its colour in all 42 lines, and so that first and second together cover all black and light red. 12 (the middle) if possible,
   else as near to it as can be. No place: an error with cell, sprite and width.
2. **Corner.** The smallest of the three places. `dx` in the order entry is corner - 24, `dy` is -42. The three distances from the corner
   (0 to 30, even) go, halved, into the **high four bits of byte 63** of the upper sprites 0, 1, 2. The low four bits are the colour, as
   today; the player already masks them with 15.
3. **Colours.** Byte 63 of each half has the first colour which is *seen* in that half. Where none is seen: any.
4. **Changes** inside a half: at most 2 for a picture, each of one colour of one sprite. For a change, `may` is the line after the last
   line in which the old colour is seen, `must` the first line in which the new one is. At least 3 lines lie between (`must - may >= 3`),
   else an error. A change over the middle (line 21) is not one: the lower half has its own byte 63.
5. **The waist.** The player writes the colours of the lower half while its first line (21) is drawn, so a sprite may show its old colour until
   line 20 and its new one from line 22. Only the first can have it sooner: when its old colour ends before line 20 and the new one is seen in
   line 21 (Odile's hair), bit 7 of byte 63 of its lower half tells the player to write it at the end of line 20. Anything else is an error.

The order entry of a picture is 6 bytes: bank, address (2), dx, dy and the number of a **set** of changes. The sets stand once in the
cartridge, 6 bytes each: twice `may` (255: none), `must` and `sprite << 4 | colour`, the one with the smaller `must` first; set 0 has none.
`fine::agree()` lets as many pictures of a person as can share a set, by the lines that are allowed in all of them. So all of Ida's walk has
one set, and the player need not work out new lines at each step.

**Sheets in wide dots** (cells of 24 x 42, [C64-FIGURE-SPEC.md](C64-FIGURE-SPEC.md)) and people who are converted by machine come out of the same six
sprites without loss: the hires sprite has each dot twice and lies in the middle (distances 12, 0, 24), without changes. So a story without drawn
people goes on as it was, and both kinds can stand in one room.

What there is now, looking right (`dx` and distances in dots; everyone not named has -12 and 0, 0, 0):

| | changes in a picture | cells with other places: `dx` [hires, first, second] |
|---|---|---|
| Ida | 2: second white → green, may 6 to 12, must 16 to 18; second green → orange, may 30 or 31, must 36 or 37 | 24: -12 [0, 4, 0] |
| Nell | 2: first green → yellow, may 3 to 8, must 10 to 12 (cells 40, 96, 152: may 16 or 17, must 20); first yellow → dark grey, 28 to 31. In the low cells 40, 41, 96, 97, 152, 153 the second change is first yellow → orange (the boots), may 26 to 34, must 35 to 37, and the dark grey is the second sprite in the lower half | 9, 24, 121, 136: -12 [0, 0, 4]; 16: -12 [2, 0, 0]; 20, 40: -12 [0, 0, 2]; 48: -14 [2, 0, 4]; 65: -16 [2, 4, 0]; 80: -16 [4, 4, 0]; 104, 160: -14 [2, 4, 0] |
| Barnaby | 2: second dark grey → light grey, 3 to 6 (cell 1: 4 to 7); second light grey → orange, 24 to 36 | all: -14 [0, 0, 4] |
| Aksel | none | 8: -12 [0, 0, 4] |
| Mrs Lund | none | 8: -12 [0, 4, 0]; 16: -12 [2, 4, 0] |
| Odile | none | 9, 17: -12 [0, 0, 4]; 16: -12 [2, 0, 6] |

## What the player does

- `$d01c` is `0x6c`: sprites 1 and 4 hires. In front is the lower number, so nothing else is needed. The pointer (0 and 7) stays as it was.
- **Places:** the distances come from byte 63 of the upper sprites, in a room that scrolls through `nx.apart` to the interrupt. No x is
  written in the middle of a picture.
- **Lines of the screen:** line L of a cell is line `nx.y + 1 + L`. A change may be stored from the beginning of `nx.y + 1 + may` to the end of
  `nx.y + must`.
- `lines.c` makes the list of what happens on the way down: up to four changes, one or two middles, panel, end; eight entries of
  `line`, `what`, `reg`, `col`. It counts with what the chip leaves: 44 steps in a line with eight sprites, next to none in one in which it
  reads letters (`line & 7 == 3`). A change is there at the end of its line and the next one can come one good line later; a middle must be
  exact and its colours are there on the third good line. It is worked out again only when a height or the changes are others than before.
- **When it does not fit** it moves one or both by a line or more, the hero first, to the nearest heights that do. A lower half that would begin
  in a line with `& 7` of 3 (the chip has it for itself) or 2 (the colours would come a line late, an old fault) also moves by one line.
  Worked out for all pairs of pictures and all heights: of two people 45 to 49 % stay, 44 to 46 % move by one line, 4 to 5 % by two, 3 % by three and
  about 0.5 to 0.8 % by four, at the most five or six (under 0.3 %, only with Nell); somebody alone moves by one line in 26 %. Nobody loses a change.
- `irq.s`: an entry with 128 added follows so soon that the interrupt does not leave in between.

## Measured in VICE

`c64/test/fine.py` in the job `people`: pairs of the cast in all pictures by chance, up to 25 lines apart, at the edges, with the pointer over
them, in four steps of the light, and in the quay while the interrupt moves them. 5355 pictures, PAL and NTSC, every dot as the packer says.

| | steps in the interrupt, first line of the room to the panel (a line has 63, NTSC 65) |
|---|---|
| two people, no changes (the figures before) | 520 to 1010, 8 to 16 lines |
| two changes on the screen (Ida and anybody, Nell and Odile) | 1390 to 1950, 22 to 30 lines |
| four changes (Nell and Barnaby, the worst) | 1430 to 2370, 22 to 37 lines |

- So a loose change costs about 400 steps and not 300: most of it is waiting for the line with nothing else to do.
- A colour is written 21 to 36 steps after the beginning of its line, so there are at least 27 left in it.
- New lines are worked out by the main program, not in the interrupt: mostly 2700 to 6000 steps with the interrupts that come in between,
  the worst seen 15704. It happens when a height, a set or the light changes.
- Pictures a second while something happens: the first game 26.2 (PAL) and 27.1 (NTSC), before 29.7 and 29.5; the Christmas game 28 to 28.6,
  before 30.6 to 31.6. The scrolling itself is one step in each picture of the screen as before.
- **Light grey dots.** The later kind of the VIC (8565, in the C64C) shows one light grey dot where it is drawing with a colour in the moment
  that is written. At the waist the beam is over the people, so now and then a single one can be seen there; the test counts them and does not
  call them wrong. The old figures changed their colours there too, so they must have had them as well (not measured).

## Drawing

`art/c64/people/fine/<name>.txt`; the head of `fine.py` explains the text. `fine.py` stops at everything the format can not show, with cell, line
and column. `fine.py --view NAME FILE.png [cells]` shows cells beside the PC's, `fine.py --out FOLDER` makes sheets and a GIF of every clip on the
room (old figure, new one at their real place, PC).
