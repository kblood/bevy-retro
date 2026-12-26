# Plan: own graphics, scrolling and parallax on the Commodore 64

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.

Status 2026-12-25: **steps 1 and 2 are done**, in the packer and in the editor. All six rooms of both games are drawn for the C64
(Gemini, in the style the user picked). Step 4 has a prototype (`c64/scroll/`, another lane). Steps 3 and 5 are not begun. How the
C64 version works: [C64.md](../C64.md).

## Done

- `c64-pack --look` no longer panics on a cartridge with two languages.
- The automatic conversion chooses the main colours of the whole room, uses hardly any dot pattern, and lifts the light less.
- `assets/rooms/<room>/c64/*.png` is taken dot for dot; cells with too many colours are named and marked.
- `c64-pack paint` makes any painting fit, `check` says whether one does, `look` shows every room and state with where things can be
  clicked, `sheet` makes the comparison (PC, C64 as released, C64 new) and `build --report` says how full a cartridge is. All of them
  write a report for programs.
- The editor has a page for these pictures, and bars for how full the cartridge is ([EDITOR.md](https://github.com/kblood/AdventureBevy/blob/main/docs/EDITOR.md)). Its builds now carry
  the translations in `lang/` too, for every target.
- `first` is 254,512 bytes (17 of 56 banks), `xmas` 188,848 (13 banks); before the drawn rooms 303,760 and 213,472.

The sheets are made with a cartridge of commit 039751a:

    c64-pack sheet --story story/xmas --old old-xmas.crt --out test-results/c64-new-xmas.png

## What is left: art

State of commit 401afa0. Found on the sheets and with the frames of `look` (`<room>-things.png`). All pictures pass the cell check.

| Where | What |
|---|---|
| quay, `cat`, `fed_cat` | **can not be told from the crates**: orange on orange, asleep and eating. It is a thing the player must find |
| quay, `cat-eating.png` | still has white dots of the gulls that were there before the base was painted anew |
| quay, gannets | four small white strokes on a line since the last revision: seen, but hardly birds |
| quay, `mooring_post` | painted left of where it can be clicked (area x 319 to 332; the post is at 306 to 319): a click on the post says "dark water". Paint it some 12 PC dots (6 C64 dots) to the right |
| lamproom, `gallery-door-lit.png` | missing; the PC's picture is converted there and looks out of place |
| square, `base.png` | a grey wedge in the bottom left corner of the snow |
| square, lit tree | only a few lamps are lit; the glow on the snow is missing |
| quay, lit lighthouse | 12 dots change: easily missed |
| shed, `stove-off.png` | used by nothing: the story never puts the stove out |
| bakery, `cutters-empty` | reads well, but the PC shows nothing there: only the C64 has it |
| shed, `trapdoor`; bell, chair, lantern of the keeper | a few dots larger than, or beside, where they can be clicked; harmless |

**People** are still converted, and are now the weakest part beside the drawn rooms: Barnaby has lost his beard, Nell's face and
hat are blotches, Ida's face is as red as her scarf, Odile's hair is only seen from behind. They need drawn sheets
(`assets/actors/<name>/c64`): what they must be like is in [C64-FIGURE-SPEC.md](C64-FIGURE-SPEC.md), sheets to begin with in `art/c64/people`.

## What is left: program

- In a wide room that is converted (not drawn), a thing on a far layer that lags behind (`drift`) is clicked beside where it is seen
  in the second view. Both games have drawn wide rooms, where it is right; a new game could meet it.
- The editor shows and edits no translations; it only takes them along.

# The plan

It covers **both games**, `story/first` and `story/xmas`: every step is done and compared for both.

## Why it looks rough now

The rooms are converted by `c64-pack` from the PC pictures (320 x 180) to 160 x 144. Detail is lost, the light is raised so
that the night can be seen at all, and a dot pattern (Bayer dithering, `pack/src/look.rs`) mixes colours. On flat walls and
snow that reads as noise. People can already be drawn by hand (`assets/actors/<name>/c64`); rooms can not.

## Always compare with full colour

Every round of C64 art is judged beside the full-colour picture, so that it shows what is lost. For each room, state and
person the packer (or a script) writes one sheet with three columns at the same size: **the PC picture in full colour**, the
C64 picture as it is today, and the new one. Under it, a list of what can no longer be told apart (a thing that has vanished
into its background, a light that does not read as lit, a face). Things the player must click are checked one by one against
the hotspot list. No picture is accepted without its sheet, and the user picks from the sheets.

## The limits the art must keep

| | |
|---|---|
| Room picture | 160 x 144 dots, each dot twice as wide as high (multicolour bitmap) |
| Colours | the fixed 16 of the C64 (`look.rs`, `COLOURS`) |
| One cell (4 x 8 dots) | one ground colour, the same for the whole picture, and 3 free colours |
| Panel | below the room, not part of the art |
| A person | 3 sprites wide, 2 high; two people at once; with the pointer this uses all 8 sprites of a line |
| Changing things | at most 32 parts in a picture; large ones (240 cells or more) become whole pictures |

## Step 1: less noise, no new art

Try the converter with no or weak dithering on large flat areas and a milder lift of light and colour. Compare `--look`
pictures side by side. `--look` panics on the two-language Christmas cartridge (`preview.rs`, index out of bounds) and must be
fixed first.

## Step 2: rooms drawn for the C64

- A folder `assets/rooms/<room>/c64/` with one 160 x 144 PNG for the base and one for each layer and state, in the 16 colours.
  When it is there, `c64-pack` takes it in place of the converted picture, dot for dot, without dithering.
- `c64-pack` reports every cell that breaks the 3 + 1 rule and writes a picture with those cells marked.
- The same for the editor later: show the C64 picture and the marked cells.

### Who draws

An image model can not keep cell rules exactly. So the work is split:

1. The model (ChatGPT, and Antigravity as a second try) paints each room with a prompt made for this: side view, 10:9 picture
   of wide dots, flat colour areas, the 16 colours by their hex values, no gradients, no dithering, big readable shapes,
   shapes following a grid of 8 x 8 cells, floor band empty.
2. A script scales to 160 x 144 and picks per cell the best 3 colours, without dithering.
3. An art agent fixes what broke, dot by dot, looking at the result.
4. State pictures (lit tree, lit window, lit oven, swapped nest) are made as edits of the finished base, so that only the named
   area differs.

Try the **bakery first** (it looks worst), once with each model. The user picks. Then the other rooms, icons and people.

## Step 3: cheap extra colour

The ground colour can be changed by the raster interrupt between bands of the picture (sky dark blue, floor light blue). That
gives each band its own free fourth colour at almost no cost.

## Step 4: scrolling

**Done, with step 5**: the quay scrolls with its far layer in the real player. How: "Rooms that scroll" in [C64.md](../C64.md). So far only seen in VICE (earlier versions of the game were tried on a C64 Ultimate).

All rooms of the Christmas game are one screen wide, so it needs a wider room to have anything to scroll: the square at 480 PC
dots (240 C64 dots). `story/first` has one already (the quay), shown with a cut today.

Proposed way: keep the bitmap; the packer stores the wide picture by columns in cartridge ROM; the player builds the next
screen in a second buffer while the picture moves by the fine-scroll register, then swaps at each cell step.

To be measured in a prototype before anything else is built:

- **Time.** A screen is 5,760 bytes of dots and 2 x 720 of colour. Copying takes some 3 to 4 frames by CPU, so the scroll
  speed is bounded by it.
- **Colour RAM** can not be double buffered. It must be copied while racing the beam, or the art must keep that colour the same
  along a row in scrolling rooms.
- **Memory.** A second bitmap needs about 9 KB in a video bank of its own, with its sprites. Today's layout has no free bank
  ($4000 to $7FFF is inside the area for rules and data). This is the biggest risk.
- **REU**, if present, can do the copy by DMA. It must stay optional.

Pass: with two people on screen the square scrolls evenly on PAL and NTSC in VICE and on the real machine.
If it fails: the fallback is multicolour **character** mode for wide rooms. It scrolls cheaply but has 3 shared colours and 1
per cell from the first 8, so it looks poorer.

## Step 5: parallax

A far layer (stars, distant roofs) that moves at half speed behind the houses. The cartridge has 1 MB, so the packer can
compose the sky band for every camera position beforehand, far layer and foreground together. The player then only copies, as
it does when scrolling: no masking at run time. A band of 4 rows over 80 positions is about 100 KB. The composed cells must
still keep 3 + 1 colours; the packer checks it. Falling snow could use sprites in the sky, above the people.

Comes only after scrolling works.

## Order, lanes and what the user decides

| Step | Lanes | Depends on | User |
|---|---|---|---|
| 1 less noise, fix `--look` | 1 | | looks at the pictures |
| 2 packer takes C64 rooms, reports cells | 1 | 1 | |
| 2 bakery test, two models | 2 | packer rule fixed | picks a style |
| 2 all rooms, both games | 2 to 3 | the pick | |
| 3 band colours | 1 | 2 | |
| 4 scroll prototype | 1 | | tries it on the C64 |
| 4 scroll in the game and editor | 1 to 2 | prototype passes | |
| 5 parallax | 1 | 4 | |

Steps 1, 2 and 4 can run at the same time. Steps 1 to 3 are low risk. The scroll prototype is assembly and raster timing: it is
the one part where a stronger model than Haiku is advised.
