# How much an old machine can draw

Measured on 2026-12-22 with the example game [Skiff](../games/skiff), which plays by itself in these runs. All times are of the software
renderer, in milliseconds for one picture, on real MiSTer hardware. The first picture, which carries the loading, is not counted.

| | pictures a second | drawing | copying to the screen | all else: Bevy, rules |
|---|---|---|---|---|
| TetriumDX (fast 486-class core), 320x200, VGA | **10.2** | 88 | 2.4 | 8 |
| z486 (486 core), 320x200, VGA | **8.7** | 102 | 1.9 | 11 |
| TetriumDX, 640x480 | 3.4 | 285 | 2.5 | 10 |
| z486, 640x480 | 3.1 | 297 | 8.9 | 14 |

320x200 is over 400 pictures (`--bench 400`), 640x480 over 100. From the start of the program to the first picture: 0.65 s and 0.81 s.
Both cores ran the same `.EXE`, built for a Pentium. Not measured: a real 486 or Pentium, the Amiga, a 3D card. A figure from an emulator on
a PC says nothing about any of them.

## What that means for a game

- **Bevy is not what costs.** Its schedules, time, input, transforms and the rules of this game take about a tenth of a picture.
- **Drawing is nine tenths**, and most of that goes with the size of the picture. From the two sizes it is about 1 ms for 1000 pixels, so 55 to
  60 ms at 320x200, and the rest, about 30 to 45 ms, for finding and preparing what is seen. This is an estimate: the two runs do not show
  the same part of the game.
- A picture of this game has about 240 meshes in the world, 200 of them outside the view, 220 to 320 triangles looked at, and 85 to 120
  polygons drawn. More meshes behind the player cost little; more triangles in view cost more.
- 320x200 is the size for these machines. 640x480 is for a 3D card or a faster processor.

## Measure your own

    GAME.EXE --soft --bench 400 --log BENCH.LOG

ends by itself and says `fps`, `ms_draw` and `ms_show`. A game plays by itself if it looks at `Trial`, as Skiff does; otherwise you see how fast
its first scene is. The `last_…` figures count the work in the last picture and are the same on every machine if the game is.
