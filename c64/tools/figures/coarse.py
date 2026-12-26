"""Figures for the C64 written as text, 24 x 42 dots twice as wide as high: six multicolour and hires sprites that retro-c64-picture finds by
itself (`sprites::exact`). The finer kind is in fine.py. Needs Pillow.

    python coarse.py FIGURE.txt SHEET.png [cells in a row]

The text: `cell N` begins a cell, 42 lines of 24 letters follow. `cell N = M` begins with a copy of cell M, then only changes:
  `LINE  letters`       that whole line anew
  `LINE@COL letters`    some dots of it; `_` leaves a dot as it is, `.` makes it empty
  `shift A-B DX DY`     lines A to B moved
  `lines A-B from N`    these lines from another cell
  `clear A-B`           these lines empty
`|` may stand anywhere to count by (the sprites meet at 6, 12, 18). A line may be given as `A-B`: the same dots in several lines. `#` begins a remark.
Letters: . nothing, k black, w white, r red, c cyan, p purple, g green, u blue, y yellow, o orange, n brown, s light red (skin),
d dark grey, m grey, G light green, b light blue, l light grey."""
import pathlib
import sys

from PIL import Image

INK = dict(zip("kwrcpguyonsdmGbl", ["000000", "FFFFFF", "813338", "75CEC8", "8E3C97", "56AC4D", "2E2C9B", "EDF171", "8E5029", "553800",
                                    "C46C71", "4A4A4A", "7B7B7B", "A9FF9F", "706DEB", "B2B2B2"]))
RGB = {k: tuple(int(v[i:i + 2], 16) for i in (0, 2, 4)) for k, v in INK.items()}
W, H = 24, 42
# The colours that all multicolour sprites share: black and light red, as `Style` has them.
SHARED = "ks"


def read(path):
    """The cells of a text by number: rows of letters."""
    path = pathlib.Path(path)
    cells, now = {}, None
    for nr, raw in enumerate(path.read_text().splitlines(), 1):
        line = raw.split("#")[0].replace("|", "").rstrip()
        if not line:
            continue
        w = line.split()
        try:
            if w[0] == "cell":
                now = [r[:] for r in cells[int(w[3])]] if len(w) > 3 else []
                cells[int(w[1])] = now
            elif w[0] == "shift":
                a, b = map(int, w[1].split("-"))
                dx, dy = int(w[2]), int(w[3])
                old = [r[:] for r in now]
                for y in range(a, b + 1):
                    now[y] = ["."] * W
                for y in range(a, b + 1):
                    if 0 <= y + dy < H:
                        now[y + dy] = [old[y][x - dx] if 0 <= x - dx < W else "." for x in range(W)]
            elif w[0] == "lines":
                a, b = map(int, w[1].split("-"))
                for y in range(a, b + 1):
                    now[y] = cells[int(w[3])][y][:]
            elif w[0] == "clear":
                a, b = map(int, w[1].split("-"))
                for y in range(a, b + 1):
                    now[y] = ["."] * W
            elif len(w) == 1:
                assert len(w[0]) == W and set(w[0]) <= set(INK) | {"."}, f"{len(w[0])} letters"
                now.append(list(w[0]))
            else:
                ys, _, col = w[0].partition("@")
                a, _, b = ys.partition("-")
                for y in range(int(a), int(b or a) + 1):
                    if not col:
                        assert len(w[1]) == W, f"{len(w[1])} letters"
                    for i, c in enumerate(w[1]):
                        assert c in INK or c in "._", c
                        if c != "_":
                            now[y][int(col or 0) + i] = c
        except Exception as e:
            sys.exit(f"{path.name}:{nr}: {e!r}: {raw}")
    for n, c in cells.items():
        if len(c) != H:
            sys.exit(f"{path.stem}: cell {n} has {len(c)} lines")
        for half in (0, 21):  # The sprite rule, said early and with the place.
            part = lambda xs: {c[y][x] for y in range(half, half + 21) for x in xs} - {".", *SHARED}
            l, l2, r2, r = (part(range(i, i + 6)) for i in (0, 6, 12, 18))
            ok = any(l | l2 <= {a, m} and r | r2 <= {b, m} and l <= {a} and r <= {b}
                     for a in INK for b in INK for m in INK)
            if not ok:
                print(f"{path.stem} cell {n} lines {half}-{half + 20}: too many colours: {l} {l2} | {r2} {r}")
    return cells


def cell(dots):
    im = Image.new("RGBA", (W, H))
    for y, row in enumerate(dots):
        for x, c in enumerate(row):
            if c != ".":
                im.putpixel((x, y), RGB[c] + (255,))
    return im


def sheet(cells, size, columns=8):
    im = Image.new("RGBA", size)
    for n, c in cells.items():
        im.paste(cell(c), (n % columns * W, n // columns * H))
    return im


def unlike(name, cells, clips):
    """Tells what the clips need and nobody has drawn, and the other way round."""
    need = {f for c in clips.values() for f in c["frames"]}
    if need != set(cells):
        print(f"{name}: not drawn {sorted(need - set(cells))}, not used {sorted(set(cells) - need)}")


if __name__ == "__main__":
    drawn = read(sys.argv[1])
    across = int(sys.argv[3]) if len(sys.argv) > 3 else 8
    sheet(drawn, (W * across, H * (max(drawn) // across + 1)), across).save(sys.argv[2])
