# How much an old machine can draw

Measured on 2026-12-22 and 23 with the example game [Skiff](../games/skiff), which plays by itself in these runs. All times are of the software
renderer, in milliseconds for one picture, on real MiSTer hardware. The first picture, which carries the loading, is not counted.

| | pictures a second | drawing | copying to the screen | all else: Bevy, rules |
|---|---|---|---|---|
| TetriumDX (fast 486-class core), 320x200, VGA | **13.5** | 64 | 2.4 | 7 |
| z486 (486 core), 320x200, VGA | **11.0** | 78 | 1.9 | 11 |
| BigMig (Amiga core), 320x200, graphics card | **19.6** | 43 | 0.7 | 7 |
| TetriumDX, 640x480 | 4.7 | 199 | 2.6 | 9 |
| z486, 640x480 | 4.0 | 227 | 8.9 | 13 |

320x200 is over 400 pictures (`--bench 400`) on the PC cores and 200 on BigMig, 640x480 over 100. From the start of the program to the first
picture: 0.65 s on TetriumDX and 0.81 s on z486. Both PC cores ran the same `.EXE`, built for a Pentium. An earlier, slower renderer had 10.2,
8.7 and about 15.3 pictures a second at 320x200. Not measured: a real 486, Pentium or Amiga, a 3D card. A figure from an emulator on a PC says
nothing about any of them.

## What that means for a game

- **Bevy is not what costs.** Its schedules, time, input, transforms and the rules of this game take about a tenth of the time.
- **Drawing is nearly nine tenths**, and about half of that goes with the size of the picture. From the two sizes it is about 0.6 ms for 1000 pixels,
  so 35 to 40 ms at 320x200, and the rest, about 30 to 40 ms, for finding and preparing what is seen. This is an estimate: the two runs do not show
  the same part of the game.
- This game has about 240 meshes in the world. Some 30 are in the picture; the others are left out early. 220 to 320 triangles are looked at, and 85 to 120
  polygons drawn. More meshes behind the player cost little; more triangles in view cost more.
- 320x200 is the size for these machines. 640x480 is for a 3D card or a faster processor.

## If it is too slow

In this order; each keeps more of the look than the next.

- **`Sprite3d`** instead of meshes with many faces: [SPRITES.md](SPRITES.md).
- **Coarse pixels**: `RetroPlugin { coarse: (2, 1), .. }` or `--coarse 2x1` draws half as many pixels, each two dots wide. `2x2` draws a quarter. Texts keep
  the screen's own dots.
- **A flat ground**: a few large faces of one colour, side by side. A texture costs about twice as much for each pixel, and many small tiles cost
  more than one large one.
- **Fog nearer by**: nothing behind its end is drawn.

`games/street --weak` does the last three together. What each of them brings, on four cores, one of them without an FPU, stands in
[SPRITES.md](SPRITES.md#time).

## Measure your own

    GAME.EXE --soft --bench 400 --log BENCH.LOG

ends by itself and says `fps`, `ms_draw` and `ms_show`. `ms_draw` is split into parts: `clear` (begin the picture, fill the sky), `find` (what is in
view), `textured` and `plain` (meshes with and without a texture), `sprites` and `texts`; with coarse pixels, what is missing is the time that makes them wide. A game plays by itself if it looks at `Trial`, as Skiff does; otherwise you see how fast
its first scene is. The `last_…` figures count the work in the last picture and are nearly the same on every machine.
