# What of Bevy works

Bevy 0.20.1. **Suitable are games that use Bevy's core and draw with this kit's plugin**: small 3D worlds of plain meshes, colours and simple
textures. Not suitable are games built on Bevy's renderer itself: own shaders, `bevy_render`, wgpu, or the full `bevy_ui` and `bevy_pbr`.

## Unchanged, Bevy's own code

`bevy_ecs`, `bevy_app`, `bevy_state`, `bevy_time`, `bevy_transform`, `bevy_math`, `bevy_reflect`, `bevy_input` with keyboard, mouse and gamepad,
`bevy_asset`, `bevy_mesh` with all its shapes, `bevy_image`, `bevy_color`; and the types of `bevy_camera`,
`bevy_light` and `bevy_window`.

## Replaced, by the same names

| Name | What it does here |
|---|---|
| `DefaultPlugins` | Bevy's, with the kit's `RetroPlugin` instead of everything that needs a GPU |
| `Mesh3d`, `MeshMaterial3d`, `Camera3d`, `Projection` | drawn as you expect; one camera, the active one with the highest `order` |
| `StandardMaterial` | `base_color`, `base_color_texture`, `emissive`, `unlit`, `fog_enabled`, `double_sided`, `cull_mode`, `alpha_mode`. Every other field is there and does nothing |
| Vertex colours | the mean of a face's corners |
| `DirectionalLight`, `PointLight`, `AmbientLight`, `GlobalAmbientLight`, `Exposure` | each face gets one brightness; a light's colour counts only for how bright it is; no shadows |
| `DistanceFog` | even growth from start to end; the other kinds are turned into that. Nothing beyond the end is drawn |
| `ClearColor` | yes |
| `Node`, `Text`, `TextFont`, `TextColor`, `BackgroundColor` | boxes and texts in rows, columns, or at fixed places; one font. No buttons, borders, pictures or scrolling |
| `Window` | its size and title. A size above 640x480 becomes 320x200 and texts shrink with it; `--size` or `RetroPlugin::size` set another |

Only here: `SkyAbove` beside a camera (the sky changes from the fog's colour to this one), `Sound` with `Beep` and `Wave` (four voices of simple tones; silent on the
PC for now), and `Trial`, which tells the game that it is being tested and should play by itself.

## Missing

| | Instead |
|---|---|
| Own shaders, `Material` of your own, wgpu, render graph, post-processing, bloom, shadows, environment maps | colours, textures, fog |
| 2D: `Sprite`, `Text2d`, `Mesh2d`, `Camera2d` | small meshes with `unlit`, or texts and boxes |
| `SpotLight` | `PointLight` |
| glTF, animated skeletons, morphing | meshes made in code; move parts by their `Transform` |
| Gizmos, picking | |
| `bevy_audio`: samples and music | `Sound` |
| Threads: `std::thread`, waiting for tasks that wait for each other | systems run one after the other |
| Hot reloading, networking | |

Two features of `bevy-retro` are off, so that nobody waits for what they do not use:

    bevy = { package = "bevy-retro", path = "...", features = ["scene", "png"] }

`scene` is `bevy_scene` with `bsn!`; `png` reads PNG textures. Images made in code need neither.

## Moving a game over

1. In `Cargo.toml`, the line for Bevy and three lines for the back end: see [START.md](START.md).
2. Build for the PC first: `cargo retro run pc`. What the compiler does not know is in the list above.
3. `cargo retro test dos`.

**An official Bevy example, moved over.** `examples/3d/parenting.rs`, two cubes, one the other's child, one lamp, a camera: **0 of its 57 lines
changed**. It builds for the PC and for DOS from the same file as with Bevy itself. That is one small example that uses nothing from the second
table; expect more work with a game that has its own shaders, glTF models or a rich user interface.

![Bevy's example parenting at 320x200](pictures/parenting.png)

## Old machines are different

- **Everything in the picture costs.** Keep meshes simple: `Cylinder::new(1.0, 3.0).mesh().resolution(6)`. See [SPEED.md](SPEED.md).
- Other crates work if they are Rust alone and need no threads or network. One that compiles C code stops the DOS build with
  `no-c-compiler-for-dos`; many have a feature that does without.
- `f32`, not `f64`: some targets have no FPU at all, and each operation is then a function call.
- Use `Time`: a picture may take 20 ms or 200. Long steps need care where things collide.
- The renderer draws exactly alike everywhere, but Bevy and your rules calculate with the machine's FPU, which rounds the last digit in its own way. So
  positions drift apart by hair's breadths, and a checksum of `--check` can differ between two machines without a fault. Never build on it.
- 16 or 32 MB of memory is a lot there. Reuse meshes and materials instead of adding new ones in every picture.
- File names on DOS have eight letters and three. The build tool packs the folder `assets` into one file, in which any name works;
  what the game writes itself needs a short name.
