# From Above art

Run `python -B games/from-above/art/bake.py` from the repository root with Python 3 and Pillow. The checked-in files were baked with Pillow 11.3.0. The game embeds the resulting bytes. It needs neither Python nor the source PNGs at runtime.

| Output | How it was made |
|---|---|
| Ground, asphalt, grass, roof and wall tiles | The five ImageGen [source images](source/README.md), cropped and resampled at the three tile sizes. The bake shades the two wall orientations, adds windows and cornices, and makes cream and teal roof variants. |
| Road lanes, crossings and quay | The bake draws curbs and markings over the ground and asphalt sources. |
| Garden and water | The bake draws tree crowns and shadows over the grass source. It calculates the repeating water texture with two waves. |
| Title and both portraits | Three ImageGen [source images](source/README.md), resampled to 320×200 and 48×48. The game adds text using the kit's bitmap font. |
| Player car | An original chamfered polygon model in [models.py](models.py), lit and rendered at 64 headings. |
| Traffic car | A shorter, narrower version of the model, rendered at 32 headings. |
| Person | An original jointed polygon model in [models.py](models.py), rendered at 16 headings with one standing pose and four walking poses. |
| The six PNGs in the town's documentation | The Rust executable draws the title or the town through the same renderer as the interactive game and writes its indexed framebuffer. |

The bake trains 211 palette entries on the resampled pictures, keeps 12 fixed for UI and model details, and reserves seven four-colour ramps for paint and clothing. Sprite index zero is transparent. The sprite baker uses an orthographic camera, a depth test and one fixed light direction. It renders all three sprite scales offline.
