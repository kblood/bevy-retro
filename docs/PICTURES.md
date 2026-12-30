# A picture with few colours to a cell

How to bring a picture with thousands of colours to a screen that allows two of them in each 8x8 cell, such as the Commodore 64's hires bitmap (its multicolor mode allows four, at half the width),
without colour running past the outlines. The tool is [`tools/picture-fit`](../tools/picture-fit/picture_fit.py).

The machines Bevy Retro draws on do not ask for this: they colour every dot by itself. It is for a picture made beforehand. For a painterly
picture with no clear outlines, trying every pair of colours in every cell is the simpler way. For the Commodore 64's multicolor mode and its
fixed colours there is [`c64/picture`](../c64/picture), which works on a painting as it is.

![The town: original, cut up, two colours to a cell, and with sprites](pictures/picture-fit-town.png)

*The title picture of From Above. Top: the original, and the redrawing with what was cut out. Bottom: the result with two colours to a cell, and
what sprites on top could add (an estimate, not built).*

## Why converting dot by dot fails

Give every dot its nearest colour, then cut each cell down to two, and the third colour in a cell has to become one of the other two. Where that
cell holds an outline, the wrong colour runs past it: a sleeve takes the colour of the wall behind it. Noise in the original also turns into
noise on the screen.

## The method

1. **Redraw it flat.** An image model redraws the picture with four flat colours, clear outlines and no dithering. The drawing is only used for
   its shapes; its colours are thrown away.
2. **Cut out the things.** [Segment Anything](https://github.com/facebookresearch/sam2) 2.1 takes a box or a few points for each thing (a roof,
   the sea, a car) and returns which dots belong to it. It runs on your own machine.
3. **Give each thing its colours from the original.** For every pair of (thing, drawing colour) the tool takes the colour the original has in
   those dots. The list is then merged down to sixteen, the most alike first. Outlines keep one dark colour of their own.
4. **Fit the cells so that no line is lost.** In a cell with more than two colours the tool chooses the pair that costs least. Losing an outline
   costs the most, making a line thicker costs little, and swapping one area's colour for another's lies between.
5. **Sprites, if the machine has them.** What is still wrong can be covered by one-colour sprites. The tool only counts how far 24x21 sprites,
   eight to a line, would get.

For the town: 427 of the 1000 cells wanted more than two colours. With two, 4122 of 64000 dots are not as coloured; 68 sprites would bring that to
1470. The sprites would have to be moved down the screen while it is drawn, which the tool does not do.

## Run it

You need Python with `numpy`, `pillow`, `torch` and `transformers` 4.56 or newer. A graphics card makes it quick; without one it runs on the
processor. The model (about 900 MB) is fetched the first time.

```
cd tools/picture-fit
python picture_fit.py ../../games/from-above/art/source/title.png town-drawing.png town-things.json out
```

`out/` gets `sheet.png` (the four pictures above), `cells.png`, `sprites.png`, `cut.png`, `drawing.png`, `palette.json` and `numbers.json`.
`--size`, `--cell`, `--per-cell` and `--colours` set another machine's limits; only 320x200, 8x8, two and sixteen have been tried.

## The redrawing

[`town-drawing.png`](../tools/picture-fit/town-drawing.png) was made by giving ChatGPT's image generation the original with these words:

> Redraw this picture as crisp 320x200-style pixel art: large hard-edged pixels, no anti-aliasing, no gradients, no blur, no dithering, same
> composition, same position and size of every element, aspect ratio 16:10, exactly 4 flat colours chosen to read best for this picture. Shapes
> and outlines must be very clear, because colour is added to separate areas later. Keep flat background areas completely flat.

Expect it to keep only part of that. Here it came back at 5:4 with more than four colours and some things moved by a few dots. The tool reduces
it to the screen's size and to four colours, which deals with the first two. Send only pictures you have the right to send, and remember that a
redrawing of someone else's picture is still their picture.

## The list of things

[`town-things.json`](../tools/picture-fit/town-things.json) is the example. Coordinates are in the machine's dots, `[x, y]`, and boxes are
`[left, top, right, bottom]`. Later things lie on top of earlier ones. What no thing covers is coloured too, as the rest.

| Entry | Meaning |
|---|---|
| `"box"` or `"points"` | what to show Segment Anything |
| `"shift": [dx, dy]` | the drawing has this thing that many dots right and down of where the original has it |
| `"weight": 12` | a small thing that must keep its colour gets more say when colours are merged |
| `"recolour_dark": true` | the darkest drawing colour is a colour of this thing here, not an outline (a forest, a ceiling) |
| `"into": "name"` | what is cut out counts as part of another thing |
| `"line": [r, g, b]` | (for the whole picture) the colour of the outlines; black if left out |
| `"paint"` | dots of some drawing colours in a box go to a named thing, for what the model missed |
| `"copy"` | a box taken dot for dot from the original, for print too small to survive a redrawing |

## What goes wrong

- **A thing gets its neighbour's colour.** The redrawing moved it. Here the car came out brown, because its colour was fetched from the paving. Give
  it a `shift`. Laying `out/drawing.png` half transparent over the original shows where.
- **A small thing loses its colour.** Sixteen colours go to the large areas first. Give it a `weight`.
- **Points catch far too much.** Three points on the paving returned most of the picture. The dot counts the tool prints show it; use a box, or
  leave the thing out, since what is not listed is coloured anyway.
- **Small print turns to mush.** Use `copy`.

## Colours the machine has

The tool picks any sixteen colours. That suits a machine whose palette can be set: an Amiga, a VGA card, or a Commodore 64 Ultimate, whose firmware
1.2.0 and newer lets a program set the palette. An ordinary Commodore 64 has sixteen fixed colours, and the tool does not snap to them.
[BevyWolf's C64 build](https://github.com/kblood/BevyWolf/blob/main/docs/C64-TITLE.md) does that when it takes such a picture in: each colour goes
to one of the chip's, chosen so that areas which meet stay apart where that costs little, and the cells keep their two colours.

With the palette set, BevyWolf's build makes its sixteen colours in two ways:

- **A still picture** (its title, `own.rs`): the colours and the cells are found by turns. Every cell takes the two of the sixteen that show
  it best, then every colour moves to the average of the dots shown with it. A dot in a flat area counts many times over, so that the ink of
  lettering does not spill into the ground around it, and a wrong hue costs more than a wrong lightness.
- **Pictures already turned into colour numbers** (walls, things, the status bar, `gamepal.rs`): nothing is converted again. Each colour
  number only gets the average of the original's colours in the dots shown with it. It costs 48 bytes.

Both give one set of sixteen for the whole screen: in BevyWolf setting them takes too long to give two parts of the screen a set each.
The second has not been run on a real C64 Ultimate yet.

## A small picture with four colours to a cell

For a small picture that changes while the program runs, such as a face in a status bar, sprites can be laid on top without moving any of them down
the screen. BevyWolf's C64 version does this with a face of 24x32 dots and four hires sprites (two above, two below, not stretched): each 8x8 cell
keeps two colours in the bitmap and gets the two of the sprites above it.

- **Choose the sprites' colours first**, one pair for the whole picture or for each row of sprites: the colours many cells need, such as black
  outlines and a second skin shade. Then give each cell the two bitmap colours that fit what is left.
- **Choose a colour by what the dot is, not by distance.** The nearest of sixteen made skin grey and hair pink. Sorting the dots into kinds first
  (eye, hair, blood, skin by how light it is, sharpened a little) and giving each kind its own colours kept the face a face.
- **Weight the few dots that matter.** An iris or a drop of blood is lost in an average; it has to cost many times more than a skin dot.
- **Check it on the machine or in an emulator.** A picture blown up on the PC looks better than the same dots on the screen.

It costs sprites, which the game may want elsewhere, and a copy of the sprite data at every change.

## Licences

SAM 2.1 is published under Apache-2.0; check its [model card](https://huggingface.co/facebook/sam2.1-hiera-large) for the current terms. SAM 3.1,
which can find things from a word such as "car", has its own licence and needs an approved account; it has not been tried here.
