"""Fit a picture to a machine with few colours to a cell. The method and its limits: docs/PICTURES.md.

    python picture_fit.py ORIGINAL DRAWING THINGS.json OUTDIR

ORIGINAL  the picture as it is, which says what colour each thing has
DRAWING   a flat redrawing of it in few colours, which says where the lines and areas are
THINGS    what to cut out: a box or some points for each thing
OUTDIR    gets the finished pictures, the palette and a sheet to look at

Needs numpy, pillow, torch and transformers 4.56 or newer. Segment Anything 2.1 (about 900 MB) is fetched the first time.
"""
import argparse
import json
from itertools import combinations
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

MODEL = "facebook/sam2.1-hiera-large"


def lab(c):
    """OKLab: distances in it are close to how different two colours look."""
    c = np.asarray(c, np.float64) / 255
    c = np.where(c <= .04045, c / 12.92, ((c + .055) / 1.055) ** 2.4)
    m1 = np.array([[.4122214708, .5363325363, .0514459929], [.2119034982, .6806995451, .1073969566],
                   [.0883024619, .2817188376, .6299787005]])
    m2 = np.array([[.2104542553, .7936177850, -.0040720468], [1.9779984951, -2.4285922050, .4505937099],
                   [.0259040371, .7827717662, -.8086757660]])
    return np.cbrt(c @ m1.T) @ m2.T


def reduce_drawing(path, size, count):
    """A redrawing of any size to `count` colours, numbered from dark to light, at the machine's resolution."""
    width, height = size
    src = np.asarray(Image.open(path).convert("RGB"), np.float64)
    px = src.reshape(-1, 3)
    centres = [px[0]]
    some = px[::97]
    for _ in range(count - 1):
        centres.append(some[np.min([((some - c) ** 2).sum(1) for c in centres], axis=0).argmax()])
    centres = np.array(centres)
    for _ in range(25):
        near = ((px[:, None] - centres) ** 2).sum(2).argmin(1)
        centres = np.array([np.median(px[near == i], axis=0) if (near == i).any() else centres[i] for i in range(count)])
    centres = np.round(centres[np.argsort(centres.sum(1))])
    big = ((src[:, :, None] - centres) ** 2).sum(3).argmin(2)
    # every dot takes the colour that most of the middle of its block has
    h, w = big.shape
    small = np.zeros((height, width), int)
    for y in range(height):
        y0, y1 = int((y + .15) * h / height), int((y + .85) * h / height) + 1
        for x in range(width):
            x0, x1 = int((x + .15) * w / width), int((x + .85) * w / width) + 1
            small[y, x] = np.bincount(big[y0:y1, x0:x1].ravel(), minlength=count).argmax()
    return small, centres.astype(np.uint8)


def cut_out(picture, things):
    """One mask for each thing that has a box or points: what Segment Anything takes it to be."""
    import torch
    from transformers import Sam2Model, Sam2Processor

    device = "cuda" if torch.cuda.is_available() else "cpu"
    model = Sam2Model.from_pretrained(MODEL).to(device).eval()
    processor = Sam2Processor.from_pretrained(MODEL)
    height, width = picture.shape[:2]
    big = Image.fromarray(picture).resize((width * 4, height * 4), Image.NEAREST)
    masks = {}
    for thing in things:
        if "box" in thing:
            prompt = {"input_boxes": [[[v * 4 for v in thing["box"]]]]}
        else:
            points = thing["points"]
            prompt = {"input_points": [[[[x * 4, y * 4] for x, y in points]]], "input_labels": [[[1] * len(points)]]}
        inputs = processor(images=big, return_tensors="pt", **prompt).to(device)
        with torch.no_grad():
            result = model(**inputs, multimask_output=True)
        found = processor.post_process_masks(result.pred_masks.cpu(), inputs["original_sizes"])[0][0]
        best = int(result.iou_scores[0, 0].argmax())
        mask = Image.fromarray((found[best].numpy() * 255).astype(np.uint8)).resize((width, height), Image.BILINEAR)
        masks[thing["name"]] = np.asarray(mask) > 127
        print(f"  {thing['name']:16} score {float(result.iou_scores[0, 0, best]):.2f}  {int(masks[thing['name']].sum())} dots")
    return masks


def rectangle(shape, box):
    x0, y0, x1, y1 = box
    mask = np.zeros(shape, bool)
    mask[y0:y1, x0:x1] = True
    return mask


def area_map(shape, things, masks, drawing, extra):
    """Which thing each dot belongs to: 0 for none, later things on top."""
    names = [t["name"] for t in things]
    region = np.zeros(shape, int)
    for thing in things:
        # "into" counts what is cut out here as part of another thing
        region[masks[thing["name"]]] = names.index(thing.get("into", thing["name"])) + 1
    # by hand, what the model missed: the dots of some drawing colours in a box go to a named thing
    for paint in extra.get("paint", []):
        mask = rectangle(shape, paint["box"]) & np.isin(drawing, paint["colours"])
        for name in paint.get("except", []):
            mask &= ~masks[name]
        if paint.get("only_free"):
            mask &= region == 0
        region[mask] = names.index(paint["into"]) + 1
    return region


def choose_colours(original, drawing, region, things, extra, count):
    """One colour for each (thing, drawing colour), from the original, then merged down to `count`."""
    shape = drawing.shape
    ink = np.zeros(shape, bool)
    # small print is too small for a redrawing: it is taken dot for dot from the original
    for copy in extra.get("copy", []):
        box = rectangle(shape, copy["box"])
        for name in copy.get("except", []):
            box &= region != [t["name"] for t in things].index(name) + 1
        ground = [t["name"] for t in things].index(copy["ground"]) + 1
        usual = np.median(original[box], axis=0)
        ink |= box & (np.sqrt(((lab(original) - lab(usual)) ** 2).sum(2)) > copy.get("differs", .08))
        region[box] = ground
        drawing[box] = np.bincount(drawing[region == ground]).argmax()

    line = np.array(extra.get("line", [0, 0, 0]), np.float64)
    want = [(line, 10 ** 6)]  # number 0: the colour of the outlines
    which = np.zeros(shape, int)
    for r in range(len(things) + 1):
        for c in range(int(drawing.max()) + 1):
            mask = (region == r) & (drawing == c)
            if not mask.any():
                continue
            # the darkest drawing colour is the outlines, unless the whole thing is dark
            if c == 0 and (r == 0 or not things[r - 1].get("recolour_dark")):
                continue
            thing = things[r - 1] if r else {}
            # where the redrawing has moved a thing, its colour is looked for where the original has it
            dx, dy = thing.get("shift", (0, 0))
            source = np.roll(original, (dy, dx), axis=(0, 1))
            # a small thing that must keep its colour can be given more say when colours are merged
            want.append((np.round(np.percentile(source[mask], 60, axis=0)), int(mask.sum()) * thing.get("weight", 1)))
            which[mask] = len(want) - 1
    if ink.any():
        want.append((np.round(np.percentile(original[ink], 60, axis=0)), int(ink.sum())))
        which[ink] = len(want) - 1

    colours = [w[0] for w in want]
    dots = [w[1] for w in want]
    to = list(range(len(want)))
    alive = list(range(len(want)))
    while len(alive) > count:
        def price(pair):
            a, b = pair
            weight = (dots[a] ** .5 * dots[b] ** .5) / (dots[a] ** .5 + dots[b] ** .5)
            return ((lab(colours[a]) - lab(colours[b])) ** 2).sum() * weight
        a, b = min(combinations(alive, 2), key=price)
        if a:
            colours[a] = np.round((colours[a] * dots[a] + colours[b] * dots[b]) / (dots[a] + dots[b]))
        dots[a] += dots[b]
        alive.remove(b)
        to = [a if t == b else t for t in to]
    palette = np.array([colours[a] for a in alive])
    index = np.array([alive.index(t) for t in to])
    return palette.astype(np.uint8), index[which]


def fit_cells(picture, palette, cell, per_cell):
    """`per_cell` colours to each cell. A lost outline costs most, so no colour spills past a line."""
    l = lab(palette)
    cost = .05 + 2 * np.sqrt(((l[:, None] - l[None]) ** 2).sum(2))  # another colour instead
    cost[:, 0] = .35  # turned into the line colour: a thicker line
    cost[0, :] = 1.0  # a line lost
    np.fill_diagonal(cost, 0)
    cw, ch = cell
    out = picture.copy()
    over = 0
    for y in range(0, picture.shape[0], ch):
        for x in range(0, picture.shape[1], cw):
            c = picture[y:y + ch, x:x + cw]
            used = np.unique(c)
            if len(used) <= per_cell:
                continue
            over += 1
            candidates = sorted(set(used) | {0})
            chosen = np.array(min(combinations(candidates, per_cell), key=lambda p: cost[c.ravel()][:, p].min(1).sum()))
            out[y:y + ch, x:x + cw] = chosen[cost[c][:, :, chosen].argmin(2)]
    return out, over


def add_sprites(wanted, cells, sprite, per_line):
    """An estimate of what one-colour sprites over the cells would put right: where they go, the most dots first."""
    sw, sh = sprite
    height, width = wanted.shape
    left = cells != wanted
    lines = np.zeros(height + sh, int)
    count = 0
    while left.any():
        best = (0,)
        for colour in np.unique(wanted[left]):
            m = np.zeros((height + sh, width + sw), int)
            m[:height, :width] = left & (wanted == colour)
            s = np.zeros((height + sh + 1, width + sw + 1), int)
            s[1:, 1:] = m.cumsum(0).cumsum(1)
            got = s[sh:, sw:] - s[:-sh, sw:] - s[sh:, :-sw] + s[:-sh, :-sw]
            got[np.array([lines[y:y + sh].max() >= per_line for y in range(got.shape[0])])] = 0
            y, x = np.unravel_index(got.argmax(), got.shape)
            if got[y, x] > best[0]:
                best = (got[y, x], y, x, colour)
        if not best[0]:
            break
        _, y, x, colour = best
        lines[y:y + sh] += 1
        count += 1
        left[y:y + sh, x:x + sw] &= wanted[y:y + sh, x:x + sw] != colour
    return np.where(left, cells, wanted), count, int(left.sum())


def sheet(panels, size, path):
    width, height = size[0] * 2, size[1] * 2
    out = Image.new("RGB", (2 * width + 8, 2 * (height + 28)), (48, 48, 48))
    draw = ImageDraw.Draw(out)
    font = ImageFont.load_default(18)
    for i, (title, picture) in enumerate(panels):
        x, y = (i % 2) * (width + 8), (i // 2) * (height + 28)
        draw.text((x + 8, y + 4), title, fill=(255, 255, 255), font=font)
        out.paste(Image.fromarray(picture).resize((width, height), Image.NEAREST), (x, y + 28))
    out.save(path)


def overlay(picture, region):
    shades = [(90, 90, 90), (0, 90, 255), (0, 200, 255), (150, 150, 0), (0, 200, 120), (0, 255, 0), (255, 140, 0),
              (255, 0, 200), (255, 0, 0), (255, 255, 0), (160, 0, 255)]
    out = picture.astype(np.float64)
    for i in range(1, region.max() + 1):
        out[region == i] = out[region == i] * .45 + np.array(shades[(i - 1) % len(shades)]) * .55
    edge = np.zeros(region.shape, bool)
    edge[:-1] |= region[:-1] != region[1:]
    edge[:, :-1] |= region[:, :-1] != region[:, 1:]
    out[edge] = 255
    return out.astype(np.uint8)


def pair(text):
    a, b = text.lower().split("x")
    return int(a), int(b)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("original")
    p.add_argument("drawing")
    p.add_argument("things")
    p.add_argument("out")
    p.add_argument("--size", type=pair, default=(320, 200))
    p.add_argument("--cell", type=pair, default=(8, 8))
    p.add_argument("--per-cell", type=int, default=2)
    p.add_argument("--colours", type=int, default=16, help="in the whole picture")
    p.add_argument("--drawing-colours", type=int, default=4)
    p.add_argument("--sprite", type=pair, default=(24, 21))
    p.add_argument("--sprites-per-line", type=int, default=8)
    a = p.parse_args()

    extra = json.loads(Path(a.things).read_text(encoding="utf-8"))
    things = extra["things"]
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    original = np.array(Image.open(a.original).convert("RGB").resize(a.size, Image.LANCZOS), np.float64)
    drawing, drawn = reduce_drawing(a.drawing, a.size, a.drawing_colours)
    flat = drawn[drawing]

    masks = cut_out(flat, things)
    region = area_map(drawing.shape, things, masks, drawing, extra)
    palette, wanted = choose_colours(original, drawing, region, things, extra, a.colours)
    cells, over = fit_cells(wanted, palette, a.cell, a.per_cell)
    spr, count, left = add_sprites(wanted, cells, a.sprite, a.sprites_per_line)

    Image.fromarray(flat).save(out / "drawing.png")
    Image.fromarray(palette[cells]).save(out / "cells.png")
    Image.fromarray(palette[spr]).save(out / "sprites.png")
    Image.fromarray(overlay(flat, region)).save(out / "cut.png")
    (out / "palette.json").write_text(json.dumps([bytes(c).hex() for c in palette]), encoding="utf-8")
    sheet([("Original", original.astype(np.uint8)), ("The redrawing, cut up", overlay(flat, region)),
           (f"{len(palette)} colours, {a.per_cell} to a cell", palette[cells]), (f"Plus {count} sprites (estimate)", palette[spr])],
          a.size, out / "sheet.png")
    numbers = {"colours": len(palette), "cells_over": over, "dots_off": int((cells != wanted).sum()),
               "sprites": count, "dots_off_with_sprites": left}
    (out / "numbers.json").write_text(json.dumps(numbers), encoding="utf-8")
    print(numbers)


if __name__ == "__main__":
    main()
