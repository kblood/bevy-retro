# C64 room art: what a delivered picture must be

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.

For whoever paints a room, model or person. A picture is accepted only when `tools/c64check.ps1` passes it.

## The file

- **One pixel per dot, 144 high, and as wide as the room is in dots**: half the PC width, so 160 for one screen and 240 for the
  quay. Not a larger painting.
- A room goes into `assets/rooms/<room>/c64/`: `base.png` (the whole picture, no holes) and one PNG per state that looks
  different from the base, named like the PC layer (`oven-lit.png`, `tree-star.png`) or `<object>-<state>.png`.
- **State pictures have the same size and are transparent everywhere except what changes.** The packer lays them over the base,
  several at once: an opaque one would wipe out the others (the packer takes a state without any hole as "what differs from the base", but do not rely on it).
- On the screen **every dot is twice as wide as it is high**: the picture shows as 320 x 144. A circle is painted half as wide.
- No half transparency, no anti-aliasing, no gradients, no dithering, no soft edges.

## The colours

Only these sixteen (`COLOURS` in `c64/pack/src/look.rs`, the first list; **not** `PEPTO` or `VICE`):

| no | value | name | use |
|---|---|---|---|
| 0 | #000000 | black | outlines, dark |
| 1 | #FFFFFF | white | snow, flour, highlights |
| 2 | #813338 | red | bricks, fire |
| 3 | #75CEC8 | cyan | ice, glass, sparingly |
| 4 | #8E3C97 | purple | sparingly |
| 5 | #56AC4D | green | plants |
| 6 | #2E2C9B | blue | night |
| 7 | #EDF171 | yellow | **bright lemon: light and fire only, never walls or wood** |
| 8 | #8E5029 | orange | wood |
| 9 | #553800 | brown | dark wood, beams |
| 10 | #C46C71 | light red | warm details, sparingly |
| 11 | #4A4A4A | dark grey | stone, shadow |
| 12 | #7B7B7B | grey | floor, stone |
| 13 | #A9FF9F | light green | sparingly |
| 14 | #706DEB | light blue | sky, snow in shadow |
| 15 | #B2B2B2 | light grey | plaster, snow |

## The block rule

The picture is 40 x 18 blocks of 4 x 8 dots. One **ground colour** is chosen for the whole picture. Each block may hold the
ground colour and **at most 3 others**. All states of a room use the same ground colour.

In practice: let big flat areas be one colour, let edges between materials follow the grid (x in steps of 4, y in steps of 8),
and never let four different things meet in one block.

## Readable at this size

- A thing the player clicks is at least 8 dots wide and 16 high, with an outline or a clear contrast against what is behind it.
- Small shapes (cookie cutters, tools) are few, large and simple.
- People stand in front, on the floor, dressed in brown, red, white and grey: keep the wall behind the floor calm, and the floor
  one plain colour.
- No people and no text in the room.

## Places

Take them from the room's `.adv` file in `story/<game>/`: `area x,y,width,height` and `walk` are in PC pixels; in dots, halve x
and width and take four fifths of y and height. The PC layers of the room and where they lie are in `assets/rooms/<room>/room.json`.
Every object with an `area` must be recognisable at its place, and every state that looks different on the PC must look
different here.

The far layers of a wide room lag behind on the PC as the view moves. On the C64 they do so if there is a `far.png` beside `base.png`;
without it the picture is one piece, and such a thing is painted where the `area` in the `.adv` file says.

`far.png` (the quay has one: sea, sky, clouds, lighthouse, birds):

- the same size as the base, no holes, no more than four colours in a block. It is seen with the view at the left end of the room where it is
  painted, and moves half as fast as the room: at the right end of the quay it lies 40 dots further right than painted. So its last 40 dots are never seen.
- `base.png` stays the whole picture. What hangs together with the ground at the bottom and differs from `far.png` is taken as near; islands in the
  sky (a moon, a cloud) are left out of the base, as the far layer has its own.
- **Where near and far meet in a block, both together have three colours besides the ground.** They move against each other, so the block is tried in all
  places. Make the outlines of near things one colour, and the far layer behind them one or two.
- a state of a thing on the far layer (`lighthouse-lit.png`) is painted for `far.png`'s place.

## Check before you deliver

```
pwsh tools/c64check.ps1 assets/rooms/<room>/c64/*.png
c64-pack check assets/rooms/<room>/c64/*.png                      the same check by the program that makes the cartridge
c64-pack look --story story/<game> --room <room> --to <folder>    the room as the cartridge shows it, in each state
```

`look` writes `<room>-things.png` too: the frames of everything that can be clicked, over the picture. **Each thing must lie in its
frame**; what lies outside can not be clicked. It also says how many dots each state changes (a state that changes only some ten
dots is easily missed), which files are used by nothing, and which states have no picture of their own yet.

It reports size, colours that are not allowed and blocks that break the rule, and writes a `…-check.png` in the temporary folder (the path is printed):
the picture as it shows (dots twice as wide), with broken blocks framed in magenta. **Look at that picture.** Deliver only when
it says `PASS` and every thing in the table above can still be told apart.
