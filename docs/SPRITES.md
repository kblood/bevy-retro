# Pictures instead of meshes

Without a 3D card every polygon costs time, and most of them are in small things: a car has 126 faces, a house a handful. So a thing can be drawn
as a picture that was made beforehand: `Sprite3d`. The ground, roads and houses stay 3D, and the pictures go in between: they are hidden
by what is nearer and hide what is farther, row by row, like everything else.

![A car turns: 16, 32 and 64 directions, and full 3D](pictures/turning.png)

*The same car, turning by six degrees from picture to picture. From the top: 16, 32 and 64 directions, full 3D.*

## How it is used

1. **Bake** the model, once, on the PC:

   ```
   retro bake car.obj --out car.sheet --turns 32 --view 2.6,12,7 --view 1.16,0,5 --show look.bmp
   ```

   Each `--view` is a camera: metres above the ground, degrees it looks down, and metres to the nearest picture. Here one behind the player's car
   and one at the driver's eye. More models are the steps of a movement: `retro bake walk1.obj walk2.obj walk3.obj walk4.obj ...`. `retro bake`
   alone lists all options.

2. **Draw** it:

   ```rust
   let sheet = sheets.add(Sheet::new(include_bytes!("../sheets/car.sheet")).unwrap());
   commands.spawn((
       Sprite3d { sheet, paint: Color::srgb(0.9, 0.2, 0.1), ..default() },
       Mesh3d(mesh), MeshMaterial3d(material), // if you like: what a 3D card draws instead
       Transform::from_xyz(3.0, 0.0, -20.0),
   ));
   ```

   It turns and moves with its `Transform`. `step` picks the picture of a movement. The resource `Sprites(false)` draws the meshes instead, to
   compare. A 3D card always draws the meshes, so a thing without one is not seen there.

`bevy::sprite::model` makes the mesh from the same `.obj`.

## The model

An `.obj` with its `.mtl`, as most modelling programs write them. Metres, y up, the front looks to -z, the origin on the ground. Only the plain
colour of each material (`Kd`) counts. A material whose name begins with `paint` gets the colour of the thing, so one sheet serves for cars
of all colours. If the left and the right side are the same, half of the pictures are left out and turned over when they are needed. A person's
steps count as the same if the second half of them is the first with left and right changed.

## What the camera may do

It turns to the left and right as it likes, but its height above the ground and its tilt should stay those of a `--view`. Each view has pictures from
several distances, each a third smaller than the one before, because from nearby one looks down on a car and from far away along the street.

## What it does not do

- **The light is baked**: from above and from behind the viewer. A car that turns away from the sun does not get darker, and lamps do not light it.
  Fog works.
- A thing stands upright. It cannot lean or roll.
- Between two directions it jumps. With 16 one sees that, with 32 hardly.
- Something with one direction (`--turns 1`), such as a tree, shows the same side from everywhere.
- What stands in the middle of a picture is right; at the edges a mesh would be stretched a little more.
- `fixed` things, such as the cockpit, are one picture as large as the screen it was baked for (`--size`), straight ahead.

## The example

[`games/street`](../games/street) is a ring road with your car, seven others, sixteen people, trees and lamp posts.

| | |
|---|---|
| arrow keys | drive |
| Q, E, mouse | turn the camera |
| V | behind the car, or as the driver |
| M | pictures, or full 3D |
| 1, 2, 3 | 16, 32, 64 directions for the cars |
| Esc | ends it |

These words can follow its name: `--first` begins as the driver, `--solid` in full 3D, `--dirs 16` with another number of directions. `--weak` is
the same street for a machine without FPU: pixels two dots wide, road and pavement in one colour, fog from 15 to 45 m instead of 30 to 80 m. `--plain` leaves out the windows: houses of
one colour. How many directions the cars have without `--dirs` is `DIRS` in [`main.rs`](../games/street/src/main.rs).

![The street with --weak, from behind the car and as the driver](pictures/street-weak.png)

Its models are made by [`models/make.py`](../games/street/models/make.py), written for it; nothing in them comes from elsewhere.

## What it costs

| the car, two views | on disk | in memory |
|---|---|---|
| 16 directions | 223 KB | 245 KB |
| 32 directions | 427 KB | 468 KB |
| 64 directions | 834 KB | 915 KB |

A person with 8 directions and 4 steps takes 148 KB on disk, a tree 47 KB, a lamp post 9 KB, the cockpit 26 KB. `Sheet::thinned` leaves out directions
when the game starts, for a machine with less memory.

### Time

Pictures a second, measured on 2026-12-24 on real MiSTer hardware at 320x200, with the software renderer and each core at its normal speed. One
run of 200 pictures for each figure; the first picture, which carries the loading, is not counted. The three cores on the right were timed with a clock that also counted the closing of the screen,
so their figures are up to 2 % too low.

| the same `STREET.EXE`, built for a 486 without FPU | ao486 (no FPU) | z486 | TetriumDX | z486fast23 |
|---|---|---|---|---|
| full 3D, behind the car | 2.9 | 5.2 | 6.4 | 6.9 |
| **pictures**, behind the car | **4.8** | **9.1** | **10.4** | **11.5** |
| pictures, as the driver | 5.1 | 9.8 | 11.3 | 12.5 |
| pictures, `--coarse 2x1` | 6.0 | 11.2 | 13.0 | 14.2 |
| pictures, `--weak` | 6.7 | 12.5 | 14.7 | 16.1 |
| pictures, `--weak --coarse 2x2` | 9.2 | 16.2 | 19.4 | 21.2 |
| pictures, `--weak --plain` | 7.8 | | | |
| pictures, `--weak --plain --coarse 2x2` | **10.3** | | | |

So pictures make this street 1.6 to 1.8 times as fast. 16, 32 and 64 directions are equally fast (measured on ao486, with an earlier renderer);
they differ in size and in how smoothly a car turns. We suggest 32.

Built for a 486 **with** FPU, the street gains 5 to 13 % on the cores that have one: 9.6 behind the car on z486 and 11.2 on TetriumDX. The gain is in Bevy
and the game, hardly in the drawing.

Where the milliseconds of one picture go, on ao486, behind the car:

| | full 3D | pictures | `--weak` | `--weak --coarse 2x2` | the same with `--plain` |
|---|---|---|---|---|---|
| begin the picture, fill the sky | 6 | 6 | 7 | 5 | 5 |
| find what is in view | 20 | 15 | 14 | 14 | 13 |
| ground and houses with a texture | 136 | 134 | 47 | 28 | 0 |
| meshes of one colour | 154 | 0 | 26 | 17 | 33 |
| pictures | 0 | 30 | 24 | 15 | 16 |
| make the coarse pixels wide | 0 | 0 | 7 | 5 | 5 |
| texts, copying to the screen | 3 | 3 | 3 | 3 | 3 |
| Bevy and the game | 22 | 22 | 22 | 22 | 22 |
| **together** | **342** | **210** | **149** | **109** | **97** |

Each number is rounded by itself.

**10 pictures a second:** TetriumDX and z486fast23 reach them at full quality, z486 just misses them from behind the car and reaches them with any of the cheaper
looks. **A plain ao486 reaches them only with everything as cheap as it goes**: pixels of 2x2 dots, a flat road, houses without windows and near fog.
Then it has 10.3, on average over this one drive, so a fuller street can fall below. With windows it is 9.2.
