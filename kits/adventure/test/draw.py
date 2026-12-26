#!/usr/bin/env python3
"""Draws the pictures of the small test stories into assets/, all of them from boxes and lines. The results are in the repository, so this
is only for changes. Needs Pillow.

    python test/draw.py"""
import json
from pathlib import Path

from PIL import Image, ImageDraw

HOME = Path(__file__).resolve().parent / "assets"


def new(w, h, colour=(0, 0, 0, 0)):
    pic = Image.new("RGBA", (w, h), colour)
    return pic, ImageDraw.Draw(pic)


def save(pic, name):
    (HOME / name).parent.mkdir(parents=True, exist_ok=True)
    pic.save(HOME / name, optimize=True)


def box(d, x, y, w, h, c, edge=None):
    d.rectangle((x, y, x + w - 1, y + h - 1), fill=c, outline=edge)


def bands(d, w, top, bottom, a, b, step):
    """From colour a to colour b in `step` rows of the same colour."""
    for y in range(top, bottom, step):
        t = (y - top) / max(1, bottom - top)
        box(d, 0, y, w, min(step, bottom - y), tuple(round(p + (q - p) * t) for p, q in zip(a, b)))


def layer(file, at=(0, 0), of=None, state=None, baseline=None, drift=1.0):
    return dict(file=file, at=list(at), baseline=baseline, drift=drift, of=of, state=state, frames=1, fps=0.0)


def room(name, layers):
    (HOME / f"rooms/{name}/room.json").write_text(json.dumps({"layers": layers}, indent=1) + "\n", newline="\n")


def boards(d, x, y, w, h, c, dark, wide):
    box(d, x, y, w, h, c)
    for i in range(x, x + w, wide):
        d.line((i, y, i, y + h - 1), fill=dark)


def yard():
    pic, d = new(480, 180)
    bands(d, 480, 0, 110, (70, 110, 180), (220, 200, 170), 6)
    d.polygon([(0, 110), (120, 70), (260, 108), (400, 60), (480, 100), (480, 180), (0, 180)], fill=(70, 110, 80))
    save(pic, "rooms/yard/far.png")
    for state, arms in ("still", [(0, 30), (30, 0)]), ("turning", [(21, 21), (21, -21)]):
        pic, d = new(61, 61)
        for x, y in arms:
            d.line((30 - x, 30 - y, 30 + x, 30 + y), fill=(240, 236, 220), width=5)
        box(d, 28, 28, 5, 5, (120, 60, 40))
        save(pic, f"rooms/yard/sails-{state}.png")
    pic, d = new(480, 180)
    box(d, 0, 144, 480, 36, (150, 126, 90))
    for i in range(0, 480, 23):
        box(d, i, 150 + i * 7 % 26, 9, 2, (120, 98, 68))
    boards(d, 60, 40, 96, 106, (150, 70, 50), (110, 46, 34), 12)
    d.polygon([(52, 40), (108, 8), (164, 40)], fill=(80, 60, 70))
    box(d, 90, 76, 36, 70, (40, 26, 30), (220, 190, 120))
    box(d, 308, 40, 4, 106, (90, 70, 50))
    d.ellipse((300, 60, 319, 82), fill=(230, 190, 70))
    save(pic, "rooms/yard/yard.png")
    for state in "closed", "open":
        pic, d = new(40, 30)
        boards(d, 0, 6, 40, 24, (180, 140, 80), (120, 86, 44), 8)
        box(d, 0, 0 if state == "open" else 6, 40, 4, (210, 170, 100))
        save(pic, f"rooms/yard/crate-{state}.png")
    pic, d = new(14, 24)
    boards(d, 0, 0, 14, 24, (110, 84, 60), (70, 50, 36), 5)
    save(pic, "rooms/yard/post.png")
    room("yard", [
        layer("far.png", drift=0.4),
        layer("sails-still.png", (290, 20), "sails", "still", drift=0.4),
        layer("sails-turning.png", (290, 20), "sails", "turning", drift=0.4),
        layer("yard.png"),
        layer("crate-closed.png", (200, 112), "crate", "closed"),
        layer("crate-open.png", (200, 112), "crate", "open"),
        layer("post.png", (430, 152), baseline=175.0),
    ])


# The sixteen colours of the Commodore 64, as docs/C64.md has them.
BLACK, WHITE, RED, CYAN, PURPLE, GREEN, BLUE, YELLOW, ORANGE, BROWN, PINK, DARK, GREY, LIME, SKY, LIGHT = (
    tuple(bytes.fromhex(c)) for c in
    "000000 FFFFFF 813338 75CEC8 8E3C97 56AC4D 2E2C9B EDF171 8E5029 553800 C46C71 4A4A4A 7B7B7B A9FF9F 706DEB B2B2B2".split())


def yard_c64():
    """The same for the Commodore 64, where only a room that is drawn for it scrolls: dots twice as wide, 144 high, four colours a cell."""
    def far(state):
        pic, d = new(240, 144, SKY)
        for x in range(0, 240, 4):
            top = 88 - (x * 7 // 40 % 24 if x // 60 % 2 else 24 - x * 7 // 40 % 24) // 8 * 8
            box(d, x, top, 4, 144 - top, GREEN)
        if state == "turning":
            for i in range(-12, 13, 4):
                box(d, 158 + i, 40 + i * 2, 4, 8, WHITE)
        else:
            box(d, 144, 40, 32, 4, WHITE)
            box(d, 158, 16, 4, 48, WHITE)
        return pic

    def near(pic, crate):
        d = ImageDraw.Draw(pic)
        box(d, 0, 112, 240, 32, BROWN)
        for i in range(0, 240, 12):
            box(d, i, 120 + i % 16, 4, 2, ORANGE)
        box(d, 32, 32, 48, 84, RED)
        for x in range(35, 80, 8):
            box(d, x, 32, 1, 84, BROWN)
        box(d, 44, 64, 20, 52, BLACK)
        box(d, 100, 96 if crate == "closed" else 88, 20, 24 if crate == "closed" else 32, ORANGE)
        box(d, 100, 96, 20, 4, YELLOW)
        box(d, 216, 120, 8, 20, DARK)
        return pic

    base = near(far("still"), "closed")
    save(base, "rooms/yard/c64/base.png")
    save(far("still"), "rooms/yard/c64/far.png")
    for name, other in ("sails-turning", near(far("turning"), "closed")), ("crate-open", near(far("still"), "open")):
        # Only what is different, and holes where the base is seen.
        a, b = base.tobytes(), other.tobytes()
        dots = b"".join(b[i:i + 4] if a[i:i + 4] != b[i:i + 4] else bytes(4) for i in range(0, len(a), 4))
        pic = Image.frombytes("RGBA", base.size, dots)
        save(pic, f"rooms/yard/c64/{name}.png")


def mill():
    pic, d = new(320, 180)
    boards(d, 0, 0, 320, 146, (120, 92, 70), (92, 68, 52), 20)
    bands(d, 320, 146, 180, (170, 140, 100), (110, 86, 60), 5)
    box(d, 0, 70, 26, 80, (190, 210, 230), (70, 50, 40))
    for x in 281, 301:
        box(d, x, 20, 4, 128, (200, 170, 110))
    for y in range(28, 146, 14):
        box(d, 281, y, 24, 3, (200, 170, 110))
    d.polygon([(120, 154), (170, 154), (174, 168), (116, 168)], fill=(24, 18, 24), outline=(70, 50, 40))
    save(pic, "rooms/mill/mill.png")
    for state, tilt in ("still", 0), ("turning", 6):
        pic, d = new(70, 46)
        box(d, 4, 26, 62, 20, (130, 130, 136), (80, 80, 90))
        d.ellipse((2, 4 + tilt // 2, 67, 30 - tilt // 2), fill=(180, 180, 188), outline=(80, 80, 90))
        box(d, 32 + tilt, 0, 5, 16, (90, 60, 40))
        save(pic, f"rooms/mill/stones-{state}.png")
    pic, d = new(12, 34)
    boards(d, 0, 0, 12, 34, (90, 66, 48), (60, 42, 30), 4)
    save(pic, "rooms/mill/post.png")
    room("mill", [layer("mill.png"), layer("stones-still.png", (184, 96), "stones", "still"),
                  layer("stones-turning.png", (184, 96), "stones", "turning"), layer("post.png", (64, 144), baseline=176.0)])


def loft():
    pic, d = new(320, 180)
    bands(d, 320, 0, 148, (40, 40, 70), (90, 70, 90), 8)
    d.polygon([(0, 0), (90, 0), (0, 100)], fill=(60, 44, 40))
    d.polygon([(320, 0), (230, 0), (320, 100)], fill=(60, 44, 40))
    boards(d, 0, 148, 320, 32, (140, 104, 70), (100, 72, 48), 16)
    box(d, 30, 100, 4, 50, (200, 170, 110))
    box(d, 56, 100, 4, 50, (200, 170, 110))
    box(d, 100, 134, 60, 4, (170, 120, 70))
    save(pic, "rooms/loft/loft.png")
    for state, bar in ("shut", 20), ("free", 4):
        pic, d = new(30, 50)
        box(d, 0, 10, 30, 40, (150, 90, 50), (80, 44, 26))
        box(d, 12, bar, 6, 20, (210, 210, 220))
        save(pic, f"rooms/loft/lock-{state}.png")
    pic, d = new(16, 14)
    box(d, 0, 0, 16, 14, (90, 170, 150), (30, 70, 70))
    save(pic, "rooms/loft/tin.png")
    room("loft", [layer("loft.png"), layer("lock-shut.png", (214, 60), "lock", "shut"), layer("lock-free.png", (214, 60), "lock", "free"),
                  layer("tin.png", (120, 120), "tin")])


def kitchen():
    pic, d = new(320, 180)
    box(d, 0, 0, 320, 150, (190, 170, 130))
    for y in range(0, 150, 15):
        d.line((0, y, 319, y), fill=(170, 148, 110))
    box(d, 0, 148, 320, 32, (110, 70, 60))
    box(d, 196, 108, 60, 5, (100, 66, 40))
    box(d, 212, 88, 18, 20, (70, 110, 170), (30, 50, 90))
    save(pic, "rooms/kitchen/kitchen.png")
    for state, fire in ("cold", (40, 36, 44)), ("lit", (250, 170, 50)):
        pic, d = new(84, 80)
        box(d, 0, 10, 84, 70, (90, 90, 100), (50, 50, 60))
        box(d, 20, 34, 44, 26, fire, (30, 30, 36))
        box(d, 60, 0, 12, 12, (70, 70, 80))
        save(pic, f"rooms/kitchen/stove-{state}.png")
    room("kitchen", [layer("kitchen.png"), layer("stove-cold.png", (56, 68), "stove", "cold"), layer("stove-lit.png", (56, 68), "stove", "lit")])


CLIPS = [("stand", 2, 2, True), ("walk", 4, 8, True), ("talk", 2, 5, True), ("take", 3, 6, False)]


def person(name, coat, trousers, hair, hat):
    """32 x 56 a frame, eight in a row; from the side, from the front and from behind."""
    columns, skin = 8, (236, 190, 150)
    frames, clips = [], {}
    for side in "side", "front", "back":
        for clip, count, fps, loop in CLIPS:
            clips[f"{clip}_{side}"] = dict(frames=list(range(len(frames), len(frames) + count)), fps=fps, loop=loop)
            frames += [(side, clip, i) for i in range(count)]
    pic, _ = new(32 * columns, 56 * -(-len(frames) // columns))
    for nr, (side, clip, i) in enumerate(frames):
        cell, d = new(32, 56)
        step = [0, 4, 0, -4][i] if clip == "walk" else 0
        for x, s in (12, step), (17, -step):
            box(d, x + (s if side == "side" else 0), 38, 4, 15 - (abs(s) // 2 if side != "side" and s > 0 else 0), trousers)
        box(d, 10, 20, 13, 19, coat)
        box(d, 10, 36, 13, 2, trousers)
        box(d, 11, 7, 11, 13, hair if side == "back" else skin)
        box(d, 10, 4, 13, 5, hat or hair)
        if side == "front":
            box(d, 13, 12, 2, 2, (30, 30, 40))
            box(d, 18, 12, 2, 2, (30, 30, 40))
        if side == "side":
            box(d, 11, 9, 4, 8, hair)
            box(d, 18, 12, 2, 2, (30, 30, 40))
        if side != "back" and clip == "talk" and i:
            box(d, 16, 16, 4, 2, (120, 40, 40))
        if clip == "take" and i:
            box(d, 20, 24 - 3 * i, 9, 4, skin)
        else:
            box(d, 14 if side == "side" else 8, 22, 4, 13 - (clip == "stand" and i), skin if side == "side" else coat)
        pic.paste(cell, (nr % columns * 32, nr // columns * 56))
    save(pic, f"actors/{name}/sheet.png")
    sheet = dict(w=32, h=56, columns=columns, foot=[16, 53], clips=clips, pace=48)
    (HOME / f"actors/{name}/sheet.json").write_text(json.dumps(sheet, indent=1) + "\n", newline="\n")


def icons():
    for name, c, shape in ("crank", (190, 190, 200), "crank"), ("grease", (90, 170, 150), "tin"), ("match", (230, 200, 140), "match"):
        pic, d = new(20, 20)
        if shape == "crank":
            box(d, 3, 3, 4, 14, c)
            box(d, 3, 13, 14, 4, c)
        elif shape == "tin":
            box(d, 3, 5, 14, 11, c, (30, 70, 70))
        else:
            d.line((4, 16, 14, 6), fill=c, width=2)
            box(d, 13, 3, 4, 4, (210, 60, 40))
        save(pic, f"icons/{name}.png")


yard()
yard_c64()
mill()
loft()
kitchen()
person("ada", (60, 90, 170), (60, 50, 70), (90, 50, 30), None)
person("bo", (236, 232, 220), (180, 176, 166), (150, 140, 130), (240, 240, 240))
icons()
