# C64 and C64 Ultimate: more colour than the usual bitmap modes

Notes from converting PC/Amiga screens to the C64, December 2026. Each method says how it is known:
**documented** (vendor's text), **others** (someone else reports running it), **simulated** (computed on
a PC by us), **tried** (run by us), **untried**. Nothing below has been run by us on a machine or in an
emulator except where it says tried.

## The short answer

| Method | Machine | Good for | State |
|---|---|---|---|
| Choose the two or four colours per cell on the PC | any C64 | everything | tried (VICE) |
| Own 16-colour palette, set by the program | Ultimate 64, C64 Ultimate | everything, moving or not | tried (C64 Ultimate 1.2.1, `$51`/`$52` from the program) |
| 16 colours on every pixel, turbo racing `$D021` | 64 MHz machines | still pictures | others; gain simulated |
| Sprites under or over the bitmap | any C64 | small areas | gain simulated: modest |
| FLI, NUFLI | any C64 | still pictures | read |
| Interlace of two pictures | any C64 | still pictures | simulated |

## Own palette

**When:** any picture whose source colours are not close to the C64's sixteen. It costs nothing while
the screen is shown and works with every video mode, sprites and scrolling.

**How (documented):** Command Interface, Control target `$04`. `$51` reads the palette (48 bytes, RGB
triples in colour order), `$52` sets all sixteen (48 bytes), `$53` sets one (index, R, G, B), `$54`
restores the firmware default. Runtime only: nothing is written to flash, a reboot or a menu change
replaces it. A palette can also come from a `.vpl` file (16 lines of hex RGB, VICE's format) through
the file browser, the "Palette Definition" setting or REST.

**Versions (documented):** C64 Ultimate firmware 1.2.0 and later; Ultimate 64 family firmware 3.15a
for the commands (`.vpl` files since 3.10). Older firmware answers `21,UNKNOWN COMMAND`. The Ultimate
II+ cartridge does not have it.

**Choosing colours:** alternate two steps a few times, from several starts: (1) convert the picture
with the current sixteen colours under the mode's real limits (per cell), (2) move each colour to the
mean, in Oklab, of the pixels that use it. Keep black and white fixed if a pointer or text needs them.

**Limits:** one palette for the whole screen, border and sprites included. Emulators cannot switch it
from the program, so keep a fallback set of pictures, or accept wrong colours there. Read the old
palette first and put it back on exit. Blank the screen while changing.

**Tried:** December 2026, C64 Ultimate 1.2.1: read at start (`$51`), one palette per screen (`$52`,
with the screen blanked for a frame), the machine's own put back before the game screen. A video stream
or screenshot carries colour numbers only, so check the colours on the display itself. If the machine is
reset meanwhile the palette stays; compare what you read with your own and send `$54` if it matches.

**Gain (simulated):** mean colour error against the source fell to between a third and two thirds in
two-colour and four-colour cells, and to under a tenth in one level with a narrow colour range.

## Sixteen colours on every pixel

**When:** title screens, menus, result screens on a C64 Ultimate or Ultimate 64 Elite-II.

**How (others):** at 64 MHz the CPU has 8 cycles per hires pixel. An unrolled loop writes each pixel's
colour to `$D021` as the beam draws it, over a text screen of blank characters. The VIC ignores the top
four bits of `$D021`, so one byte holds two pixels (`ldx` / `stx` / `lda table,x` / `sta`). Turbo is set
with `$D031` (needs "Turbo Control" set to U64 turbo registers); bit 7 switches badline timing off.

**Limits:** every eighth line still loses 40 cycles and needs its own loop (others). The CPU is busy for
the whole picture; game logic fits only in the borders. A 320×200 picture is 32,000 bytes in C64 RAM
(16,000 for 160 wide). Written for PAL's 63 cycles a line. Text and sprites draw on top; whether sprite
DMA shifts pixels on those lines is untried. 48 MHz machines give only 6 cycles per pixel. Not in VICE.

## Sprites under or over a bitmap

**When:** a few small areas that need one or three more colours, on a stock C64.

A hires sprite behind the bitmap shows through 0 pixels: one extra colour per 24×21 block. A
multicolour sprite gives three, at double width. Raster interrupts reuse the eight sprites down the
screen and may change colours between blocks.

**Limits:** eight per line, fewer with a pointer; areas wider than 192 pixels cannot be covered
unexpanded. **Gain (simulated, optimistic):** error down by a third on small icons, by about a tenth on a
colourful picture, because the sixteen fixed colours remain the limit.

## FLI, NUFLI, interlace, splits

- **FLI** forces the VIC to reread colours every line or two. It costs the whole picture time and the
  three leftmost columns (24 pixels). In our earlier simulation against well chosen multicolour it
  gained 0 to 4 %.
- **NUFLI** is FLI in hires with sprites underneath ([c64-wiki](https://www.c64-wiki.com/wiki/NUFLI));
  same costs.
- **Interlace** of two pictures gained 10 to 30 % (simulated) and flickers at 25 Hz.
- **Raster split** between hires and multicolour is cheap and safe between areas one above the other,
  and does not help when they sit side by side.

## Converting pictures to multicolour

Tried on 320x200 game art shown at 160x200 (Lemmings 2, main menu and map), looked at in
converter output and VICE. The method is plain arithmetic, with no AI in it.

### The method

1. **Weigh every source pixel.** `edge` is the largest Oklab distance to its four neighbours.
   Weight 1, 1.48 if `edge` > 0.12, 2.2 if `edge` > 0.22. A dark pixel (L < 0.35) with a
   neighbour more than 0.2 lighter is an outline: times 1.8.
2. **Price each of the 16 colours for each wide pixel** as the sum over *both* source pixels
   behind it: weight x distance, with distance = dL² + k (da² + db²). Averaging the two first
   turns thin strokes into a mixed colour that neither had.
3. **Per 4x8 cell, try every set of three colours** beside the shared ground colour (455
   sets). A colour that is best for no single pixel can be the best compromise for several.
4. **Choose the ground colour by the same sum** over all 1000 cells.
5. Each pixel takes the cheapest of its cell's four colours.

It is fast enough in Rust: a picture takes well under a second on a PC.

### What depends on the palette

| Palette | `k` | Target | Result |
|---|---|---|---|
| Own 16 colours (Ultimate) | 1 | the source colour | close to the original, sharp lettering |
| Fixed C64, the menu | 4 | the source colour | calm areas, clear lettering; lilac turns grey and red turns pink |
| Fixed C64, the map | - | a hand-written hue table, then steps 1 to 5 on top | greens stay green, but striped; without the table they turn brown |

There is no one setting for the fixed palette: it is a choice per picture, made by looking.

### What did not help

- **Hires.** With one source pixel per pixel, edge weighting made signs and small figures
  duller.
- **FLUX.3 on the whole screen**, also in several rounds with this projection in the middle
  of sampling: about the same picture as the projection alone.
- **FLUX.3 redrawing enlarged crops** of buttons and logo: easier to read with an own palette,
  but the letter shapes are no longer the original's, and results vary a lot between seeds.
  With the fixed palette it gained little (tried only on a picture already reduced to an own
  palette).

### Where it came from

Google Antigravity was asked to convert one screen and wrote its own script; scoring both
source pixels, weighing edges and choosing the ground colour by the same sum came from
reading it. A ComfyUI experiment on a second machine added the outline rule and the
exhaustive search.

### As a tool

The reference code is `crates/l2-app/examples/c64-front.rs` in
[lemmings2-bevy](https://github.com/kblood/lemmings2-bevy) (`weights`, `chunky`,
`Palette::triple`; on the `c64` branch, not pushed yet). Here,
[c64/picture](../c64/picture) (`retro-c64-picture`) already searches every set of three and
picks the ground colour by the same sum; what it lacks of this is the weighting of edges and
outlines and the choice of `k`. Adding those as options there is the natural next step
(untried).

## Sources

- <https://downloads.commodore-international.com/documentation/changelog-1.2.1.txt>
- <https://1541u-documentation.readthedocs.io/en/latest/uci/control_target.html>
- <https://1541u-documentation.readthedocs.io/en/latest/howto/palette.html>
- <https://1541u-documentation.readthedocs.io/en/latest/config/turbo_mode.html>
- <https://github.com/martinpiper/DebuggingDetails/blob/main/C64UltimateMegaMulticolour.a>
- <https://retrogamecoders.com/c64-ultimate-16-colours-every-pixel/>
- <https://www.obliterator918.com/mosaicus/>
- <https://www.c64-wiki.com/wiki/NUFLI>
