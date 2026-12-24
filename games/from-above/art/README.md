# From Above art

Run `python -B games/from-above/art/bake.py` from the repository root with Python 3 and Pillow. The checked-in files were baked with Pillow 11.3.0. The game embeds the resulting bytes. It needs neither Python nor the source PNGs at runtime.

| Output | How it was made |
|---|---|
| Ground, asphalt, grass, roof and wall tiles | The five ImageGen [source images](source/README.md), cropped and resampled at the three tile sizes. The bake softens the red roof pattern, makes two other roof colours, and adds a vent tile. It shades the two wall orientations and adds windows and cornices. |
| Road lanes, crossings, parking and quay | The bake draws curbs, zebra stripes, give-way teeth and parking bay lines over the ground and asphalt sources. |
| Tree crowns and lamps | The bake draws small indexed overhead sprites with cast shadows. The renderer paints them over the cars and people. |
| Water | The bake calculates a repeating texture with two waves. |
| Title and both portraits | Three ImageGen [source images](source/README.md), resampled to 320×200 and 48×48. The game adds text using the kit's bitmap font. |
| Player car | An original chamfered polygon model in [models.py](models.py), lit and rendered at 64 headings. |
| Traffic car | A shorter, narrower version of the model, rendered at 32 headings. |
| Person | An original jointed polygon model in [models.py](models.py), rendered at 16 headings with one standing pose and four walking poses. The bake traces a silhouette around the rendered mesh. |
| The seven PNGs in the town's documentation | The Rust executable draws the title or the town through the same renderer as the interactive game and writes its indexed framebuffer. |

The bake trains 211 palette entries on the resampled pictures, keeps 12 fixed for UI and model details and four for foliage, and reserves seven four-colour ramps for paint and clothing. Sprite index zero is transparent. The sprite baker uses an orthographic camera, a depth test and one fixed light direction. It renders all three sprite scales offline.
