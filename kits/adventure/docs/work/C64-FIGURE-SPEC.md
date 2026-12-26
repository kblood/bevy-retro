# C64 people: what a delivered sheet must be

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.

For whoever paints a person, model or human. A sheet is accepted only when `tools/c64figcheck.ps1` says `PASS`. The check runs the
code that makes the cartridge: `PASS` means that the C64 shows every dot as it is painted. Rooms have their own rules:
[C64-ART-SPEC.md](C64-ART-SPEC.md).

There are **two kinds of sheets**, and `sheet.json` says which one it is. Both can stand in the same room.

| | fine | wide dots |
|---|---|---|
| cell, `foot` | 48 x 42 single dots, [24, 42] | 24 x 42 double dots, [12, 42] |
| colours | the outline and small things in single dots, one colour in each line; two more in pairs of dots; they can change on the way down | black, light red and up to three more in each half |
| drawn as | text, `art/c64/people/fine/<name>.txt` | picture |
| used by | **the people of both games** | figures that a model or a person paints; stories without a fine sheet |

[The fine kind](#fine-sheets) is at the end of this page. All between here and there is about sheets in wide dots.

**Begin with the sheet in `art/c64/people/<name>/`.** It has the right size, places and `sheet.json`, and passes. It is the machine's
conversion, so its *drawing* is what has to be replaced.

| File there | |
|---|---|
| `sheet.png`, `sheet.json` | the sheet to paint over: **these two are what is delivered** |
| `pc.png` | the PC's full-colour picture of each cell, large, in the same places: what it should look like |
| `preview.png` | the starting sheet, large, as the C64 shows it |

## The file

- `sheet.png` is **192 dots wide: 8 cells of 24 x 42 dots** side by side, no gaps, no frame, no text. One pixel is one dot. The height
  is the number of rows x 42 (table below). Cell number *n* begins at x = (n mod 8) x 24, y = (n div 8) x 42.
- On the screen **every dot is twice as wide as it is high**: a cell shows as 48 x 42. A head that is to look round is half as many dots
  wide as it is high: about 6 wide and 11 high.
- Each clip has its own row and unused cells at the end of a row stay empty. Do not move cells: `sheet.json` names them by number.
- Nothing around the person: alpha 0. The person: alpha 255. Nothing between, no anti-aliasing, no shadow on the floor, no dithering.
- Leave `w` 24, `h` 42, `columns` 8, `foot` [12, 42] and `pace` in `sheet.json` as they are.

## Where the person stands

- **The foot point is the middle of the lower edge of the cell**: between columns 11 and 12, below line 41.
- The soles are on **line 41**, the last one, in every cell where a foot is on the floor. In a walk one foot is always on it.
- The body stays over columns 11 and 12 in all cells. Only arms, legs and a leaning head move; the sheet does not slide.
- Standing, the head begins at line 0 or 1 and stays there in standing, talking and walking (2 lines up or down at the most).
- **Side view looks to the right.** Looking left is the mirror picture, made by machine: no lettering, nothing that must be on one side.
- Nothing can reach out of the 24 x 42. An outstretched arm ends at column 23.

## The colours

Exactly these sixteen, no others:

| no | value | name | no | value | name |
|---|---|---|---|---|---|
| 0 | #000000 | black | 8 | #8E5029 | orange (looks like wood brown) |
| 1 | #FFFFFF | white | 9 | #553800 | brown (dark) |
| 2 | #813338 | red | 10 | #C46C71 | light red, **the skin** |
| 3 | #75CEC8 | cyan | 11 | #4A4A4A | dark grey |
| 4 | #8E3C97 | purple | 12 | #7B7B7B | grey |
| 5 | #56AC4D | green | 13 | #A9FF9F | light green |
| 6 | #2E2C9B | blue | 14 | #706DEB | light blue |
| 7 | #EDF171 | yellow | 15 | #B2B2B2 | light grey |

## The sprite rule: which colour may be where

A person is six sprites. Each cell has an **upper half (lines 0 to 20)** and a **lower half (lines 21 to 41)**, and each half follows this
rule by itself, with colours of its own:

```
column   0     5 6        11 12       17 18    23
         +------+-----------+-----------+-------+
         |  L   |  L or M   |  R or M   |   R   |     and everywhere: black (0), light red (10), nothing
         +------+-----------+-----------+-------+
```

- **Black and light red** may be anywhere. They are the same for all people and can not be exchanged for others.
- **L**: one more colour for columns 0 to 11. **R**: one more for columns 12 to 23. They may be the same colour.
- **M**: one more colour for columns 6 to 17 only, across the middle.
- So a half has at most five colours: black, light red, L, R and M; and in columns 0 to 5 and 18 to 23 at most three.
- The upper and the lower half may have different L, R and M. The change is exactly between lines 20 and 21.

Easiest way that always passes: decide L, M and R for each half, write them down, and use no other colour. Make **M the body** (it
lies in the middle) and **L = R whatever reaches outwards** (sleeves, legs).

If a cell breaks the rule, the C64 shows the wrong dots in the nearest colour it has there. The checker counts and marks them.

## The same in all cells

- **L, M and R of a half are the same in every cell of one view** (side, front, back), best in all cells of the person. A colour that is only in some cells of
  standing, walking and talking flickers; the checker says so (`look at`).
- Same head, same size, same outline, same costume, dot for dot: **copy the head and body from the standing cell** and change only what moves.
  Do not paint each cell anew.
- Between the two standing cells only a little changes (a breath: chest or shoulders one line down). Between the two talking ones: the
  mouth, and a hand that is raised.
- Walk to the side, 8 cells: 1 step wide, 2 weight on the front foot, 3 legs pass, 4 rear knee forward; 5 to 8 the same with the other
  leg. From the front and behind: left foot forward, middle, right foot forward (and middle again, for Nell's 4 cells).
- Clips that do not go round (`take`, `use`, `low`, `shrug`) begin with the standing cell. It is not painted again.

## Readable at this size

- A black outline one dot thick, or a clear contrast to the wall. In dark rooms a black outline can not be seen, so the shape must
  also hold without it: no large black areas at the edge.
- **The face is light red**, one closed area of at least 4 x 6 dots, with one black dot for an eye (two from the front, with at least one dot
  between them). A mouth is one black line of 1 or 2 dots, only in talking cells. No nose lines, no shadows, no speckles.
- Around the face hair, cap or beard in *another* colour than light red. Never red (2) directly beside the face: the two melt together.
- Areas, not details: nothing smaller than 2 dots wide or 2 lines high, but for eyes, mouth and outline.
- People stand before the painted rooms: try them over `assets/rooms/<room>/c64/base.png` of their game (one dot is one dot there, too).

## Who

The colours are a proposal that keeps the rule in all cells; another choice is fine if it passes and the person is still known.

| | must be recognised | upper half: L / M / R | lower half: L / M / R |
|---|---|---|---|
| **ida** (xmas, hero) | girl with a large red knitted hat with a pale band, red scarf, plait behind, green coat, red mittens, boots with pale rims | red / green / red. Hat and scarf red, coat green within columns 6 to 17, band of the hat light red, hair and plait black | brown / green / brown. Coat green, legs and boots brown, rims light red, mittens light red with a black edge |
| **aksel** (xmas) | stout old man, flat cap, red scarf, long brown coat, papers under the arm | orange / red / orange. Coat orange, scarf red, cap black with a light red or orange edge | orange / brown / orange. Coat orange, shoes brown |
| **lund** (xmas) | round baker, brown hair in a bun, red sleeve, large pale apron, long skirt; holds out a bun in `take` | red / brown / white. Hair and bun brown (columns 6 to 17), sleeve and back red, bib white; what she holds is light red with a black edge | brown / brown / white. Skirt brown, apron white from column 12 on |
| **barnaby** (first) | huge, bent forward, back like a hill, flat cap, **grey beard**, dark coat, scarf, heavy boots | dark grey / dark grey / light grey. Coat dark grey up to column 17, cap black, **beard light grey under a light red face**; the scarf is left out, or a light grey line; the raised sleeve beyond column 17 black | brown / dark grey / brown. Coat dark grey, trousers and boots brown |
| **nell** (first, hero) | green hat, auburn hair to the chin, **long yellow coat**, satchel on a strap, dark trousers, brown boots | yellow / green / yellow. Coat yellow, hat green, hair black, strap black | brown / yellow / brown. Coat yellow within columns 6 to 17, satchel, trousers and boots brown |
| **odile** (first) | tall, straight, old; **long light grey hair or plait down her back**, blue jacket, brown trousers, boots | light grey / blue / blue. Hair light grey up to column 11, jacket blue, face light red from column 12 on | brown / blue / brown. Hem of the jacket blue, trousers and boots brown |

Seen from the front or behind, the colours lie the same; from behind there is no face, so hat or hair fills it.

## The cells

Only what the story uses is in the sheets. A clip may have more cells of its own or fewer (repeat a number in `frames`); keep the *number of entries*
and `fps`, because the story waits as long as the PC's clip lasts. The numbers are those of the cells.

| | size of `sheet.png` | cells to paint | clips (cells) |
|---|---|---|---|
| barnaby | 192 x 126 | 6 | `stand_side` 0-1, `talk_side` 8-9, `take_side` 16-17 |
| aksel | 192 x 84 | 2 | `stand_side` 0, `talk_side` 8 |
| lund | 192 x 126 | 3 | `stand_side` 0, `talk_side` 8, `take_side` 16 |
| odile | 192 x 126 | 6 | `stand_side` 0-1, `talk_side` 8-9, `take_side` 16-17 |
| ida | 192 x 504 | 30 | `stand_side` 0-1, `talk_side` 8-9, `walk_side` 16-23, `take_side` 24-25, `stand_front` 32-33, `talk_front` 40-41, `walk_front` 48-50, `take_front` 56, `stand_back` 64-65, `talk_back` 72-73, `walk_back` 80-82, `take_back` 88 |
| nell | 192 x 882 | 46 | `stand_side` 0-1, `talk_side` 8-9, `walk_side` 16-23, `take_side` 24-25, `use_side` 32, `low_side` 40-41, `shrug_side` 48, `stand_front` 56-57, `talk_front` 64-65, `walk_front` 72-75, `take_front` 80-81, `use_front` 88, `low_front` 96-97, `shrug_front` 104, `stand_back` 112-113, `talk_back` 120-121, `walk_back` 128-131, `take_back` 136-137, `use_back` 144, `low_back` 152-153, `shrug_back` 160 |

Suggested order: **barnaby, aksel, lund and odile first** (17 cells together, seen from the side only). Ida and Nell only when these are right.
For each person: one standing cell first; have it approved; only then the other cells, as changes of that one.

## If the painter can not paint so small

A picture model may paint larger, if it keeps a raster: each dot a block of exactly 16 x 8 pixels (a cell is then 384 x 336), flat colour,
sharp edges. Then take the pixel in the middle of each block; do not scale with smoothing. The checker takes only the finished size. Blocks that do not
lie on the raster give a ragged figure: then paint the cell anew rather than repair it.

## Check before you deliver

```
pwsh tools/c64figcheck.ps1 art/c64/people/<name> [more folders] [-To <folder>]
cd c64; cargo run -p c64-pack -- figure check ../art/c64/people/<name>       the same without PowerShell
```

It prints `PASS` or `FAIL` and writes two pictures (without `-To`: into the temporary folder; the paths are printed):

- `<name>-check.png`: every cell as the C64 shows it, large, dots twice as wide. Dots that come out in another colour have a magenta
  frame. The marks below a cell are columns 6, 12 and 18, the one at its left line 21.
- `<name>-shown.png`: the same as a sheet. For a failed sheet it is a repaired one that keeps the sprite rule, with the nearest colours.

| `FAULT` (must be mended) | `look at` (allowed, usually a mistake) |
|---|---|
| wrong size, `foot`, or a cell that is not in the picture | nothing on line 41 |
| a clip that the story needs is missing, a cell is empty | a colour that is only in some cells of standing, walking, talking |
| a colour outside the table, half transparent dots | the head jumps by more than 2 lines |
| more colours than the sprite rule allows: cell, half, columns | cells or clips that nothing uses |

`PASS` does not say that it looks good. **Look at `<name>-check.png` beside `pc.png`** and go through the column "must be recognised".

## Into the game

Copy `sheet.png` and `sheet.json` to `assets/actors/<name>/c64/`; for Nell to `assets/actors/nell/painted/c64/`. `c64-pack` takes them
from then on, for the C64 alone. `c64-pack sheet --story story/<game> --out FILE.png` shows them.

## Fine sheets

Drawn as text, checked and made by `python art/c64/people/fine/fine.py NAME`; the head of that file explains the text. Format, packer and
player: [C64-FINE-FIGURES.md](C64-FINE-FIGURES.md). The same check, `tools/c64figcheck.ps1 art/c64/people/fine/<name>`, says whether the C64 shows
each dot. The rules it goes by:

- `w` 48, `h` 42, `columns` 8, `foot` [24, 42]; the sixteen colours above; clips and cell numbers as in the table above.
- `fine` in `sheet.json` has for each cell its zones, `[line, first, second, hires]`: three colours of the chip that hold from that line on.
- A dot in the **hires** colour of its line can stand alone. All others fill a pair, columns 2n and 2n+1, or the half of one whose other
  half is a hires dot. Black and light red can be in every line.
- Each of the three colours keeps within 24 dots over the whole height of the cell.
- From one zone to the next a colour changes at the middle (line 21) or where at least 3 lines have neither the old nor the new one. Not at
  the middle: at most 2 changes in a cell.

| `FAULT` | |
|---|---|
| no zones for a cell that is used | `fine.py` writes them |
| a dot in a colour that its line does not have, or half a pair | cell, line and column are named |
| a colour that is wider than 24 dots | cell and width |
| a change without 3 free lines, or a third one | cell and lines |

## What the hardware does not give

- 24 x 42 wide dots and no more: Odile, taller on the PC, is as tall as the others here. All standing people fill the height.
- The skin is light red for all, and black and light red can not be changed for one person. A white *and* a coloured garment beside hair of
  a third colour do not fit into one half: something must become black or light red.
- The outer columns have one colour of their own: an outstretched arm has the colour of the sleeve and the skin, and what is held in the hand
  gets no colour of its own.
- The person can be drawn one line higher or lower than the floor at some places, because the chip needs the time; two people together now and then up to 4.
- Two people at once at the most, and no more sprites: that is why there is only one more colour, over the middle.
