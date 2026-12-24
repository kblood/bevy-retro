# From Above

A 320×200, 256-colour town trial. The camera follows a car or a person with north at the top. The town has two east–west streets, three north–south streets, a park and a quay. Seven cars circulate on three routes and three sit in marked bays. Nine people walk on pavements and across the north street.

## Drive and walk

```text
cargo run --release -j 4 -p from-above
```

Press Enter to start. Use arrows or WASD to steer and drive, or to walk. Space brakes. Stop and press E to get out, then press E near the car to get back in. P changes the paint and Esc quits. Houses, the shore, cars and people are solid.

Cars yield to pedestrians at the zebras. Pedestrians wait at the curb while a car clears the stripes. At the junctions, the give-way markings face the side streets. Traffic on those streets waits for approaching traffic on the east–west roads.

## Compare the pictures

```text
cargo run --release -j 4 -p from-above -- --shots docs/pictures
```

![Street with walls](pictures/above-street.png) ![The same street with flat roofs](pictures/above-flat.png)

| Picture | What to look at |
|---|---|
| [Street](pictures/above-street.png) and [flat](pictures/above-flat.png) | The same view with and without the wall projection. |
| [Wide](pictures/above-wide.png) | The same view at the fastest camera scale. |
| [Walk](pictures/above-walk.png) and [quay](pictures/above-quay.png) | The player on foot in the park, then in the car by the water. |
| [Crossing](pictures/above-crossing.png) | A traffic car waits for a pedestrian on the zebra. |
| [Title](pictures/above-title.png) | The original town illustration and the two fictional portraits. |

## Renderer and art

`retro_draw::above` takes a camera, a ground-tile function, building footprints and sprites. Ground and roofs are copied by rows at 32, 26 or 22 pixels per tile. The game switches scales at speed with hysteresis. Roofs shift away from the screen centre, and each building draws at most two exposed walls. The renderer clips work to the screen, draws overlapping objects from far to near, and paints tree crowns and lamps over the actors. The renderer and simulation use integer arithmetic.

The player car has 64 baked directions, traffic cars have 32, and people have 16 with four walking poses and a standing pose. All use one palette. Each car selects its own four-shade paint ramp by remapping the sprite's paint indices. The trial uses the kit's machine backend directly. The [art notes](../games/from-above/art/README.md) cover each image and how to rebuild it.

## Measure and run on old machines

```text
cargo run --release -j 4 -p from-above -- --bench 1200
cargo run --release -j 4 -p from-above -- --frames 30 --check
```

The benchmark runs the same driving and walking input on a loop, alternating two starting streets. It prints the render and total time per picture, pictures per second, a checksum and tracked memory. Tracked memory covers the framebuffer, renderer ordering buffer, game state and embedded art. Both commands run headless. Benchmark time excludes video presentation and the machine backend, so it is a relative figure.

On a Ryzen 7 5700G under Windows, the median of five 12,000-picture release runs was 65,482 pictures/s, about 0.015 ms per picture total and 0.012 ms drawing. The program tracked 470,356 bytes, including the 64,000-byte framebuffer. The 1,200-picture run ended with checksum `e819f33a`.

Build from a checkout named `bevy-retro` beside `rust-dos` and `rust-amiga`, as in [START.md](START.md). The DOS 486SX command also suits a 486DX for this integer renderer.

```text
cargo retro build dos games/from-above --cpu i486sx
cargo retro build amiga games/from-above --cpu 68020
```

On DOS, from the output directory, run `ABOVE.EXE --bench 1200` for the renderer figure. Run `ABOVE.EXE` for keyboard play. On Amiga, run the emitted program with `--bench 1200` from the Shell. AGA can show the full indexed palette. The kit's Amiga backend maps colours to the display depth on older chipsets.

The goal is at least 10 pictures per second on a 486-class machine. On a MiSTer ao486 this version reaches 62 pictures/s over `--bench 1200`: 16.1 ms for each, 14.6 of them drawing. The first version had 67. Copying the picture to the screen is not in these figures; [Street](SPRITES.md#time) needs 2.3 ms for it there, which would leave about 54. An Amiga run is pending.
