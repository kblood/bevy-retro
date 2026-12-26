"""The pictures of the scroll prototype, made from those of the game: a square of 640 dots (story/xmas has 320), a far layer behind it,
two people as sprites, the panel. The same limits and the same way to choose colours as in ../pack/src/look.rs.

Sizes: a cell is 4 dots wide (8 on the screen) and 8 high; the room has 18 rows of 80 cells."""

import json
import os
import pathlib

import numpy as np
from PIL import Image, ImageFont, ImageDraw

HERE = pathlib.Path(__file__).resolve().parent
ASSETS = pathlib.Path(os.environ.get("ADVENTURE_HOME", HERE.parent.parent)) / "assets"
COLS, ROWS = 80, 18
WIDE, HIGH = COLS * 4, ROWS * 8
SEEN = 40  # cells of a row that the chip reads
LAST = 327  # the camera's last place, in dots of the screen (320 across)

COLOURS = np.array([[c >> 16, c >> 8 & 255, c & 255] for c in (
    0x000000, 0xFFFFFF, 0x68372B, 0x70A4B2, 0x6F3D86, 0x588D43, 0x352879, 0xB8C76F, 0x6F4F25, 0x433900, 0x9A6759, 0x444444, 0x6C6C6C, 0x9AD284,
    0x6C5EB5, 0x959595)], dtype=float)


def lab(rgb):
    c = np.asarray(rgb, dtype=float) / 255
    c = np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)
    m = np.array([[0.41222146, 0.53633255, 0.051445995], [0.2119035, 0.6806995, 0.10739696], [0.08830246, 0.28171885, 0.6299787]])
    n = np.array([[0.21045426, 0.7936178, -0.004072047], [1.9779985, -2.4285922, 0.4505937], [0.025904037, 0.78277177, -0.80867577]])
    return np.cbrt(c @ m.T) @ n.T


PALETTE = lab(COLOURS)
BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]], dtype=float)


def lift(l, low, high, more):
    t = np.clip((l[..., 0] - low) / max(high - low, 0.01), 0, 1)
    return np.stack([0.02 + 0.93 * t**0.85, l[..., 1] * 1.45 * more, l[..., 2] * 1.45 * more], -1)


def costs(l):
    d = (l[..., None, :] - PALETTE) ** 2
    return d[..., 0] + 2.6 * (d[..., 1] + d[..., 2])


def smaller(pic, x0, y0, wide, high, w, h):
    """The mean colour under each dot and how much of it is covered."""
    def share(at, step, n, size):
        a = np.zeros((n, size))
        for i in range(n):
            l, r = at + i * step, at + (i + 1) * step
            for s in range(max(int(np.floor(l)), 0), min(int(np.ceil(r)), size)):
                a[i, s] = max(min(r, s + 1) - max(l, s), 0)
        return a
    cover = pic[..., 3] / 255.0
    sy, sx = share(y0, high, h, pic.shape[0]), share(x0, wide, w, pic.shape[1])
    seen = sy @ cover @ sx.T
    rgb = np.stack([sy @ (pic[..., i] * cover) @ sx.T for i in range(3)], -1) / np.maximum(seen, 1e-9)[..., None]
    return rgb, seen / (wide * high)


def load(path):
    return np.array(Image.open(path).convert("RGBA"))


# ---------- the room ----------

def wide_square():
    """640 x 180 dots of the PC. The sky is left out: there lies the far layer."""
    room = ASSETS / "rooms" / "square"
    base = Image.open(room / "square.png").convert("RGBA")
    a = np.array(base)
    sky = (a[..., :3] == a[0, 0, :3]).all(-1)
    sky[136:] = False
    a[sky] = 0
    base = Image.fromarray(a)
    part = {n: Image.open(room / f"{n}.png").convert("RGBA") for n in ("tree-lit", "tree-bare", "window-lit", "snow-lantern-lit")}
    at = {(l["file"][:-4]): tuple(l["at"]) for l in json.loads((room / "room.json").read_text())["layers"]}
    out = Image.new("RGBA", (640, 180))
    first = base.copy()
    for n in ("tree-lit", "window-lit", "snow-lantern-lit"):
        first.alpha_composite(part[n], at[n])
    out.paste(first, (0, 0))
    # The other half: the same things in other places.
    ground = base.crop((90, 0, 210, 180))
    for x in range(320, 640, 120):
        out.paste(ground, (x, 0))
    house = first.crop((0, 0, 88, 136)).transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    lamp, tower = base.crop((212, 0, 238, 136)), base.crop((250, 0, 310, 136))
    for piece, x in ((house, 352), (lamp, 452), (house.transpose(Image.Transpose.FLIP_LEFT_RIGHT), 548)):
        out.alpha_composite(piece, (x, 0))
    out.alpha_composite(part["tree-bare"], (476, at["tree-bare"][1]))
    return np.array(out)


def far_layer(wide=256):
    """Stars and distant roofs in the chip's colours, 0: nothing. It moves at half the pace of the room."""
    f = np.zeros((HIGH, wide), np.uint8)
    rng = np.random.default_rng(24)
    for i in range(46):
        x, y = int(rng.integers(0, wide)), int(rng.integers(2, 62))
        f[y, x] = (1, 15, 15, 14)[i % 4]
    ground = 110
    x, i = -4, 0
    while x < wide:
        w = int(rng.integers(12, 22))
        top = int(rng.integers(76, 92))
        for d in range(w):
            roof = top + abs(2 * d - w + 1) * 5 // 8
            if 0 <= x + d < wide:
                f[roof:ground, x + d] = 6
                f[roof : roof + 2, x + d] = 14
        for k in range(3, w - 3, 5):
            if rng.random() < 0.6 and 0 <= x + k < wide - 1:
                f[95:99, x + k : x + k + 2] = 7
        if i % 5 == 3:  # a church
            for d in range(5):
                if 0 <= x + d < wide:
                    f[66 + abs(d - 2) * 7 : ground, x + d] = 6
        x += w + int(rng.integers(0, 5))
        i += 1
    return f


class Room:
    """Dots as numbers of colours (255: the far layer is seen) and the three colours of each cell."""

    def __init__(self, far):
        rgb, cover = smaller(wide_square(), 0, 0, 2, 180 / HIGH, WIDE, HIGH)
        self.far = far
        l = lab(rgb)
        solid = cover > 0.5
        light = np.sort(l[..., 0][solid])
        # The night sky counts as the darkest there is.
        low, high = lab([28, 21, 56])[0], light[int((len(light) - 1) * 0.997)]
        l = lift(l, low, high, 1.0)
        l[..., 0] += ((np.tile(BAYER, (HIGH // 4, WIDE // 4)) + 0.5) / 16 - 0.5) * 0.11
        c = costs(l)
        self.dots = np.full((HIGH, WIDE), 255, np.uint8)
        self.set = np.zeros((ROWS, COLS, 4), np.uint8)
        self.clash = []
        for r in range(ROWS):
            behind = [x for x in (6, 1, 15, 14, 7) if (far[r * 8 : r * 8 + 8] == x).any()] if r < 14 else []
            if 6 in behind:
                behind = [6, 14, 7]
            for col in range(COLS):
                at = np.s_[r * 8 : r * 8 + 8, col * 4 : col * 4 + 4]
                here, mine = solid[at], c[at]
                # Where both are seen, the room gives one colour away to the far layer.
                room = 3 if here.all() or not behind else 2
                chosen = [0]
                if here.any():
                    k = mine[here]
                    for _ in range(room):
                        have = k[:, chosen].min(1)
                        sums = np.minimum(have[:, None], k).sum(0)
                        best = int(sums.argmin())
                        if best not in chosen:
                            chosen.append(best)
                    # One more look at each choice, now that the others are known.
                    for i in list(range(1, len(chosen))) * 2:
                        rest = [x for j, x in enumerate(chosen) if j != i]
                        best = int(np.minimum(k[:, rest].min(1)[:, None], k).sum(0).argmin())
                        if best not in rest:
                            chosen[i] = best
                    pick = np.array(chosen)[k[:, chosen].argmin(1)]
                    chosen = [0] + sorted(set(pick.tolist()) - {0})
                    d = self.dots[at]
                    d[here] = pick
                if not here.all():
                    chosen += [x for x in behind if x not in chosen][: 4 - len(chosen)]
                    if here.any() and any(x not in chosen for x in behind):
                        self.clash.append((r, col))
                self.set[r, col, : len(chosen)] = chosen

    def seen(self, n):
        """All colours of the room with the far layer moved by n dots to the right; what a cell has no colour for stays black."""
        far = np.zeros((HIGH, WIDE), np.uint8)
        u = np.arange(WIDE) - n
        ok = (u >= 0) & (u < self.far.shape[1])
        far[:, ok] = self.far[:, u[ok]]
        has = np.repeat(np.repeat(self.set, 8, 0), 4, 1)
        far[~(has == far[..., None]).any(-1)] = 0
        return np.where(self.dots == 255, far, self.dots)

    def bytes(self, n):
        """18 x 80 x 8 bytes of dots."""
        has = np.repeat(np.repeat(self.set, 8, 0), 4, 1)
        bits = (has == self.seen(n)[..., None]).argmax(-1).astype(np.uint8)
        b = bits.reshape(HIGH, COLS, 4)
        b = b[..., 0] << 6 | b[..., 1] << 4 | b[..., 2] << 2 | b[..., 3]
        return b.reshape(ROWS, 8, COLS).transpose(0, 2, 1)

    def colours(self):
        """For the screen's memory, and for the colour RAM."""
        return self.set[..., 1] << 4 | self.set[..., 2], self.set[..., 3]


# ---------- people, as in look.rs ----------

SHARED = (0, 10)
FRAME = 384


def person(pic, foot, can):
    ys, xs = np.nonzero(pic[..., 3])
    x, y, sw, sh = xs.min(), ys.min(), xs.max() - xs.min() + 1, ys.max() - ys.min() + 1
    w, h = 24, 42
    high = min(max(int(sh * 0.8 + 0.5), 1), h)
    left = round((x + sw / 2 - foot[0]) / 2) * 2 + foot[0] - w
    step = sh / high
    rgb, cover = smaller(pic, left, y + sh - step * h, 2, step, w, h)
    seen = cover > 0.43
    c = costs(lift(lab(rgb), 0.16, 0.8, 1.15))
    out = np.zeros(FRAME, np.uint8)
    colours = [i for i in range(16) if can >> i & 1]
    for band in range(2):
        at, here = c[band * 21 : band * 21 + 21], seen[band * 21 : band * 21 + 21]
        best = None
        for over in colours:
            total, own = 0, []
            for side in range(2):
                part = np.s_[:, side * 12 : side * 12 + 12]
                k, s = at[part], here[part]
                mid = np.zeros((21, 12), bool)
                mid[:, 6 - side * 6 : 12 - side * 6] = True
                sums = []
                for o in colours:
                    under = np.minimum(np.minimum(k[..., 0], k[..., 10]), k[..., o])
                    sums.append((np.where(mid, np.minimum(under, k[..., over]), under)[s].sum(), o))
                s = min(sums)
                total += s[0]
                own.append(s[1])
            if best is None or total < best[0]:
                best = (total, over, *own)
        _, over, l, r = best
        for y_ in range(21):
            for x_ in range(w):
                if not here[y_, x_]:
                    continue
                k = at[y_, x_]
                three = (SHARED[0], l if x_ < 12 else r, SHARED[1])
                nr = int(np.argmin(k[list(three)]))
                def put(sprite, sx, bits):
                    out[band * 192 + sprite * 64 + y_ * 3 + sx // 4] |= bits << (6 - 2 * (sx % 4))
                put(1 + x_ // 12, x_ % 12, nr + 1)
                if 6 <= x_ < 18 and k[over] < k[three[nr]]:
                    put(0, x_ - 6, 2)
        for i, col in enumerate((over, l, r)):
            out[band * 192 + i * 64 + 63] = col
    return out, (int(left - foot[0]), round((y + sh - foot[1]) * 0.8 - h))


def usual(pictures):
    out = 0
    for col in range(16):
        n = sum(any(s[63] == col and (s[:63] & 0xAA & ~(s[:63] << 1)).any() for s in p.reshape(-1, 64)) for p in pictures)
        if n * 12 >= len(pictures):
            out |= 1 << col
    return out


def people(name, clips):
    """Pictures of these clips, looking to the right and to the left: (dots, (dx, dy)) in the order asked for."""
    dir_ = ASSETS / "actors" / name
    sheet, pic = json.loads((dir_ / "sheet.json").read_text()), load(dir_ / "sheet.png")
    w, h, foot = sheet["w"], sheet["h"], sheet["foot"]
    cut = lambda n: pic[n // sheet["columns"] * h :][:h, n % sheet["columns"] * w :][:, :w]
    can = usual([person(cut(n), foot, 0xFFFF)[0] for c in clips for n in sheet["clips"][c]["frames"]])
    out = {}
    for c in clips:
        for way in (0, 1):
            out[c, way] = [person(cut(n)[:, ::-1] if way else cut(n), (w - foot[0], foot[1]) if way else foot, can) for n in sheet["clips"][c]["frames"]]
    return out


# ---------- panel ----------

def panel(texts=()):
    """7 rows of 40 cells of 8 x 8 points: dots, and both colours of each. From a picture of the game in VICE; `texts`: column, row, words."""
    p = np.array(Image.open(HERE / "panel.png"))
    font = ImageFont.load_default_imagefont()
    for x, y, text in texts:
        im = Image.new("1", (len(text) * 6 + 2, 11))
        ImageDraw.Draw(im).text((0, -1), text, fill=1, font=font)
        a = np.array(im)[:8]
        p[y * 8 : y * 8 + 8, x * 8 : x * 8 + a.shape[1]] = np.where(a, 14, 0)
    dots, screen = np.zeros((7, 40, 8), np.uint8), np.zeros((7, 40), np.uint8)
    for r in range(7):
        for c in range(40):
            cell = p[r * 8 : r * 8 + 8, c * 8 : c * 8 + 8]
            ink = [x for x in np.unique(cell) if x]
            assert len(ink) <= 1, (r, c, ink)
            dots[r, c] = np.packbits(cell != 0, axis=1)[:, 0]
            screen[r, c] = (ink[0] if ink else 14) << 4
    return dots, screen


def digits():
    font = ImageFont.load_default_imagefont()
    out = []
    for ch in "0123456789. -":
        im = Image.new("1", (8, 11))
        ImageDraw.Draw(im).text((1, -1), ch, fill=1, font=font)
        out.append(np.packbits(np.array(im)[:8], axis=1)[:, 0])
    return np.array(out)


def show(numbers, path, zoom=(4, 2)):
    rgb = COLOURS[numbers].astype(np.uint8)
    im = Image.fromarray(rgb)
    im.resize((im.width * zoom[0], im.height * zoom[1]), Image.Resampling.NEAREST).save(path)


if __name__ == "__main__":
    import sys
    out = pathlib.Path(sys.argv[1])
    out.mkdir(exist_ok=True, parents=True)
    room = Room(far_layer())
    print("cells in which the far layer lacks a colour:", len(room.clash))
    show(room.seen(0), out / "room-0.png")
    show(room.seen(81), out / "room-81.png")
    ida = people("ida", ["walk_side", "stand_side"])
    aksel = people("aksel", ["stand_side", "talk_side"])
    print({k: [p[1] for p in v] for k, v in {**ida, **aksel}.items()})
    print("letters:", panel()[0].shape, digits().shape)
