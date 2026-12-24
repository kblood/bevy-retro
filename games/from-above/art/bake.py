"""Rebuild the town's indexed art with Python 3 and Pillow."""

from pathlib import Path
from math import sin, tau
from PIL import Image, ImageDraw, ImageEnhance, ImageOps
from models import car, sheet, walker

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "source"
BAKED = HERE / "baked"
SCALES = (32, 26, 22)
CAR_SIDES = (36, 30, 26)
TRAFFIC_SIDES = (32, 26, 22)
PERSON_SIDES = (14, 12, 10)

# Index zero is transparent in sprites. Keep the model and UI colours fixed.
FIXED = [
    (252, 227, 181), (24, 33, 39), (252, 183, 87), (101, 209, 181),
    (164, 173, 164), (42, 43, 42), (216, 76, 57), (54, 80, 94),
    (124, 170, 179), (216, 146, 97), (61, 43, 35), (62, 65, 89),
]
PAINT = [
    ((30, 63, 66), (38, 101, 101), (61, 151, 141), (110, 211, 183)),
    ((77, 41, 46), (127, 48, 47), (192, 66, 49), (238, 127, 91)),
    ((83, 64, 34), (132, 98, 36), (195, 143, 57), (245, 194, 101)),
    ((47, 51, 77), (64, 69, 121), (92, 113, 174), (146, 168, 219)),
    ((59, 64, 45), (88, 98, 49), (116, 138, 67), (175, 193, 111)),
    ((65, 48, 71), (92, 61, 97), (145, 90, 139), (199, 144, 178)),
    ((75, 74, 72), (121, 119, 108), (179, 177, 154), (236, 234, 213)),
]


def source(name):
    with Image.open(SOURCE / (name + ".png")) as image:
        return image.convert("RGB")


def resized(image, size):
    return ImageOps.fit(image, size, Image.Resampling.LANCZOS)


def road(asphalt, paving, axis, half):
    """Provide one tile for each side of a two-tile-wide road."""
    image = asphalt.copy()
    side = image.width
    curb = max(2, side // 9)
    if half == 0:
        image.paste(paving.crop((0, 0, curb, side)), (0, 0))
        ImageDraw.Draw(image).line((curb, 0, curb, side), (103, 99, 82))
        dash = side - 1
        ImageDraw.Draw(image).line((dash, side//4, dash, 3*side//4), (158, 143, 106))
    else:
        image.paste(paving.crop((side-curb, 0, side, side)), (side-curb, 0))
        ImageDraw.Draw(image).line((side-curb-1, 0, side-curb-1, side), (103, 99, 82))
    return image if axis == "v" else image.transpose(Image.Transpose.TRANSPOSE)


def cross(asphalt, quadrant):
    image = asphalt.copy()
    side = image.width
    pen = ImageDraw.Draw(image)
    for k in range(side//5, side-2, max(4, side//5)):
        pen.line((k, 2, k, 4), (168, 156, 125))
        pen.line((2, k, 4, k), (168, 156, 125))
    if quadrant & 1:
        image = image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    if quadrant & 2:
        image = image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
    return image


def garden(grass):
    image = grass.copy()
    s = image.width
    pen = ImageDraw.Draw(image)
    for x, y, radius, colour in [
        (.61, .65, .24, (49, 66, 49)), (.49, .48, .25, (60, 83, 53)),
        (.39, .44, .15, (83, 109, 66)), (.57, .41, .15, (99, 125, 70)),
        (.43, .30, .13, (112, 137, 77)), (.39, .27, .07, (144, 151, 88)),
    ]:
        pen.ellipse(tuple(round(t*s) for t in (x-radius, y-radius, x+radius, y+radius)), fill=colour)
    return image


def water(side):
    image = Image.new("RGB", (side, side))
    for y in range(side):
        for x in range(side):
            wave = sin(tau*y/side*4 + sin(tau*x/side)*1.5)
            ripple = sin(tau*(3*x+y)/side)
            light = int(wave * 5 + ripple * 4)
            image.putpixel((x, y), (33+light, 86+light, 93+light))
    return image


def quay(paving):
    image = paving.copy()
    side = image.width
    pen = ImageDraw.Draw(image)
    pen.rectangle((side-5, 0, side-1, side-1), fill=(123, 108, 89))
    pen.line((side-5, 0, side-5, side), (232, 199, 147))
    for y in range(3, side, 7):
        pen.line((side-4, y, side-1, y), (80, 76, 64))
    return image


def tiles(side):
    paving = resized(source("ground"), (side, side))
    asphalt = resized(source("asphalt"), (side, side))
    grass = resized(source("grass"), (side, side))
    roof = resized(source("roof"), (side, side))
    wall = resized(source("wall"), (side, side))
    # Bright cornices and recessed windows repeat at facade scale.
    pen = ImageDraw.Draw(wall)
    pen.line((0, 0, side-1, 0), (219, 177, 126))
    for x in (side//5, 3*side//5):
        pen.rectangle((x, side//4, x+side//5, 2*side//3), fill=(69, 76, 70))
        pen.line((x+1, 2*side//3, x+side//5+1, 2*side//3), (207, 165, 112))
    wall_x = ImageEnhance.Brightness(wall).enhance(.66)
    wall_y = ImageEnhance.Brightness(wall).enhance(.85)
    cream = ImageEnhance.Color(roof).enhance(.27)
    cream = ImageEnhance.Brightness(cream).enhance(1.40)
    teal = ImageOps.colorize(ImageOps.grayscale(roof), (28, 54, 57), (131, 167, 146))
    return {
        "PAVING": paving, "ASPHALT": asphalt, "GRASS": grass, "GARDEN": garden(grass),
        "WATER": water(side), "QUAY": quay(paving), "ROOF": roof, "ROOF_CREAM": cream,
        "ROOF_TEAL": teal, "WALL_X": wall_x, "WALL_Y": wall_y,
        "ROAD_W": road(asphalt, paving, "v", 0), "ROAD_E": road(asphalt, paving, "v", 1),
        "ROAD_N": road(asphalt, paving, "h", 0), "ROAD_S": road(asphalt, paving, "h", 1),
        **{f"CROSS_{i}": cross(asphalt, i) for i in range(4)},
    }


def make_palette(images):
    samples = [rgb for image in images for rgb in image.getdata()]
    # Median cut is frequency-weighted. Include all tiles at all scales and the display art.
    strip = Image.new("RGB", (256, (len(samples) + 255) // 256))
    strip.putdata(samples)
    auto = strip.quantize(colors=223-len(FIXED), method=Image.Quantize.MEDIANCUT)
    colours = bytes(channel for colour in FIXED for channel in colour) + bytes(auto.getpalette())
    assert len(colours) == 223*3
    mapper = Image.new("P", (1, 1))
    mapper.putpalette(list(colours + colours[-3:]*33))
    ramps = bytes(channel for ramp in PAINT for colour in ramp for channel in colour)
    return mapper, b"\0\0\0" + colours + ramps + b"\0"*12


def indexed(image, mapper, dither=False):
    mode = Image.Dither.FLOYDSTEINBERG if dither else Image.Dither.NONE
    indices = image.quantize(palette=mapper, dither=mode).tobytes()
    return bytes(min(index, 222) + 1 for index in indices)


def main():
    BAKED.mkdir(exist_ok=True)
    tile_sets = [tiles(side) for side in SCALES]
    screens = [resized(source("title"), (320, 200))]
    screens.extend(resized(source("portrait_" + role), (48, 48)) for role in ("driver", "walker"))
    mapper, palette = make_palette([*screens, *(tile for group in tile_sets for tile in group.values())])
    (BAKED / "palette.bin").write_bytes(palette)
    (BAKED / "screens.bin").write_bytes(b"".join(indexed(image, mapper, True) for image in screens))
    for side, group in zip(SCALES, tile_sets):
        (BAKED / f"tiles{side}.bin").write_bytes(b"".join(indexed(image, mapper) for image in group.values()))
    (BAKED / "car.bin").write_bytes(sheet([car()], 64, CAR_SIDES, SCALES))
    (BAKED / "traffic.bin").write_bytes(sheet([car(compact=True)], 32, TRAFFIC_SIDES, SCALES))
    (BAKED / "walker.bin").write_bytes(sheet([walker(pose) for pose in range(5)], 16, PERSON_SIDES, SCALES))
    index = "\n".join(f"pub const {key}: Tile = tile({n});" for n, key in enumerate(tile_sets[0]))
    (HERE.parent / "src" / "tile_index.rs").write_text("// Generated by art/bake.py.\n" + index + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
