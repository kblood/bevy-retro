"""Plays the cartridges of `make.py --check` in VICE: each method in c64/run must do what it says, and each dot on the screen must be as the
PC says.

    python test.py <folder of make.py> <all|plain|example> <pal|ntsc>

Needs x64sc and xvfb-run."""

import pathlib
import struct
import sys
import time

sys.path.append(str(pathlib.Path(__file__).resolve().parent.parent / "test"))
from vice import Fault, Vice, png, roms, symbols  # noqa: E402

NAMES = ("mul16, div32", "cart_copy", "cart_mapped", "put_letter", "cart_people", "saved games in flash", "sound orders, one a tick")
folder, name, system = pathlib.Path(sys.argv[1]).resolve(), sys.argv[2], sys.argv[3]
here, plain = folder / name, name == "plain"
at = symbols(here / "image.sym")
bad = []


def check(what, good, more=""):
    print("ok   " if good else "FAIL ", what, more, flush=True)
    if not good:
        bad.append(what)


def byte(n, i=0):
    return v.peek(at[n] + i, 1)[0]


def word(n):
    return struct.unpack("<H", v.peek(at[n], 2))[0]


def until(what, true, seconds=20):
    since = time.time()
    while not true():
        if time.time() - since > seconds:
            raise Fault(f"waited for {what}")
        v.go()
        time.sleep(0.004)


def ticks(n):
    """So many pictures of the screen, so that what was written is on it."""
    begin = word("ticks")
    until("time to go by", lambda: (word("ticks") - begin) & 0xFFFF >= n)


def ask(what):
    before = byte("asked")
    v.poke(at["ask"], [what])
    until("the main program", lambda: byte("asked") != before)


figures = (here / "figures.bin").read_bytes()
ROOM = (here / "room.bin").read_bytes()
# While the room can go on both ways the chip hides some dots at both sides.
EDGES = (8, 310)


def dressed(rows, left, edges, high):
    """The room with both figures, the first one nearer. Where the lines are is what lines.c has made of it."""
    lines = v.peek(at["line_of"], 2)
    x_of = struct.unpack("<hh", v.peek(at["foot_x"], 4))
    frame = v.peek(at["frame"], 2)
    out = [bytearray(r) for r in rows]
    for k in (1, 0):
        one = figures[(k * 2 + frame[k]) * 48 * 42 :][: 48 * 42]
        # `shown` has the foot in the middle; the picture's own corner is where its first sprite is.
        x0, y0 = x_of[k] - left - 24, lines[k] - 50
        for i, c in enumerate(one):
            x, y = x0 + i % 48, y0 + i // 48
            if c != 255 and edges[0] <= x < edges[1] and 0 <= y < high:
                out[y][x] = c
    return out


def compare(want, edges, high):
    """How many dots are wrong. The later kind of the chip makes a light grey dot where a colour is changed: such single ones do not count.
    VICE's picture may lie a line too high."""
    w, rows, _ = v.picture()
    best = None
    for up in (0, 1):
        wrong = [(x, y) for y in range(up, high) for x in range(*edges) if rows[y - up][x] & 15 != want[y][x]]
        real = [q for q in wrong if rows[q[1] - up][q[0]] & 15 != 15 or {(q[0] - 1, q[1]), (q[0] + 1, q[1])} & set(wrong)]
        if best is None or len(real) < len(best):
            best = real
    return best


def fault_picture(n):
    (here / f"fault-{n}.png").write_bytes(png(*v.picture()))


def figures_everywhere(want_rows, left, edges, high, heights):
    """Both figures at many heights to each other."""
    worst = 0, None
    for i, (a, b) in enumerate(heights):
        v.poke(at["foot_y"], [a, b])
        v.poke(at["frame"], [i & 1, i >> 1 & 1])
        ticks(5)
        wrong = compare(dressed(want_rows, left(), edges, high), edges, high)
        if len(wrong) > worst[0]:
            worst = len(wrong), (a, b, wrong[:4])
            fault_picture(name)
    return worst


def picture_that_stands():
    raw = (here / "picture.bin").read_bytes()
    rows = lambda n: [bytes(c for d in raw[(n * 200 + y) * 160 :][:160] for c in (d, d)) for y in range(200)]
    all_ = (0, 320)
    heights = [(60 + i * 5 % 97, 60 + i * 37 % 89) for i in range(40)]
    for what, n in ((0, 0), (2, 1), (3, 0)):
        if what:
            ask(what)
        worst = figures_everywhere(rows(n), lambda: 0, all_, 192, heights if not what else heights[:3])
        check(("the picture and both figures", "", "cart_cells", "cart_restore")[what], worst[0] == 0, worst if worst[0] else "")


def room(state, left):
    """The room as the chip shows it, with the lamp (1) and the moon (2)."""
    n = 160 * 144
    one, shift = ROOM[(state * (len(ROOM) // n // 4) + left) * n :][:n], 7 - (left + 7) % 8
    # The first column begins right of the screen's left edge by what the chip's fine scroll register says.
    wide = [bytes(c for d in one[y * 160 :][:160] for c in (d, d)) for y in range(144)]
    return [bytes(shift) + r[: 320 - shift] for r in wide]


def seen():
    return byte("r_left")


def room_that_scrolls():
    lefts = len(ROOM) // (160 * 144 * 4)
    edges = EDGES
    for what, state in (("the lamp and the moon", 3), ("neither", 0), ("the lamp", 1), ("the moon", 2)):
        v.poke(at["state"], [state & 1, state >> 1])
        ask(1)
        faults = []
        for goal in (range(0, lefts, 1) if state in (3, 0) else (0, 77, lefts - 1)) if state != 0 else range(lefts - 1, -1, -3):
            # The view follows the first figure.
            v.poke(at["foot_x"], struct.pack("<h", goal + 160 + (8 if goal > seen() else -8)))
            until(f"the view to come to {goal} from {seen()}", lambda: seen() == goal)
            ticks(3)
            wrong = compare(dressed(room(state, goal), goal, edges, 144), edges, 144)
            if wrong:
                faults.append((goal, len(wrong), wrong[:3]))
                fault_picture(f"room-{state}-{goal}")
        check(f"the room with {what}", not faults, faults[:4])
    left = seen()
    heights = [(60 + i * 5 % 87, 60 + i * 37 % 83) for i in range(40)]
    worst = figures_everywhere(room(2, left), seen, edges, 144, heights)
    check("figures at all heights", worst[0] == 0, worst if worst[0] else "")


def somebody_plays():
    """The example as it is: a click on the floor, and the right button for the lamp."""

    def press(kind, x, y):
        i = byte("pr_in")
        for name_, value in (("pr_kind", kind), ("pr_x", x & 255), ("pr_xh", x >> 8), ("pr_y", y), ("pr_left", seen())):
            v.poke(at[name_] + i, [value])
        v.poke(at["pr_in"], [(i + 1) & 7])

    v.poke(at["show_pointer"], [0])
    for goal in (300, 200, 90):
        press(1, goal - seen(), 120)
        until(f"the figure to go to {goal}", lambda: struct.unpack("<h", v.peek(at["foot_x"], 2))[0] == goal)
        ticks(30)
        wrong = compare(dressed(room(3, seen()), seen(), EDGES, 144), EDGES, 144)
        check(f"a click: it goes to {goal}, and the room with it", not wrong, wrong[:4])
        if wrong:
            fault_picture(f"walk-{goal}")
    press(2, 9, 9), ticks(20)
    wrong = compare(dressed(room(2, seen()), seen(), EDGES, 144), EDGES, 144)
    check("the right button: the lamp goes out", not wrong, wrong[:4])
    check("the tune goes on", all(v.peek(at["v_bank"], 3)))


def pointer():
    """What a mouse and a stick would show is written where the program reads it in place of the chips."""
    x, y = lambda: word("mouse_x"), lambda: byte("mouse_y")
    put = lambda px, py: v.poke(at["mouse_x"], [px & 255, px >> 8, py])

    def pot(px, py):
        v.poke(0x340, [px, py])
        ticks(2)

    def presses():
        i, out = byte("pr_out"), []
        while i != byte("pr_in"):
            out.append(byte("pr_kind", i))
            i = (i + 1) & 7
        v.poke(at["pr_out"], [i])
        return out

    v.poke(0x342, [0xFF, 0xFF])
    pot(0x40, 0x40), put(160, 100), presses()
    pot(0x54, 0x40), check("mouse to the right: half of 20", (x(), y()) == (170, 100), (x(), y()))
    pot(0x7E, 0x40), put(160, 100)
    pot(0x02, 0x40), check("its counter goes round upwards", x() == 162, x())
    pot(0x7E, 0x40), check("and downwards", x() == 160, x())
    pot(0x7F, 0x40), pot(0x7E, 0x40), pot(0x7D, 0x40), check("one step is noise", x() == 160, x())
    pot(0x40, 0x40), put(160, 100)
    pot(0x40, 0x54), check("mouse up, pointer up", (x(), y()) == (160, 90), (x(), y()))
    pot(0x40, 0x40), check("mouse down", y() == 100, y())
    put(250, 100), pot(0x54, 0x40), check("past 255", x() == 260, x())
    put(315, 100), pot(0x68, 0x40), check("right edge", x() == 319, x())
    put(3, 100), pot(0x40, 0x40), check("left edge", x() == 0, x())
    put(100, 3), pot(0x40, 0x68), check("top edge", y() == 0, y())
    put(100, 195), pot(0x40, 0x40), check("bottom edge", y() == 199, y())
    v.poke(0x343, [0xEF]), ticks(30), check("a held left button is one press", (k := presses()) == [1], k)
    v.poke(0x343, [0xFF]), ticks(3)
    v.poke(0x343, [0xFE]), ticks(3), v.poke(0x343, [0xFF]), ticks(3), check("right button", (k := presses()) == [2], k)
    put(100, 100), v.poke(0x342, [0xF7]), ticks(15), v.poke(0x342, [0xFF]), ticks(3)
    check("stick to the right, faster by and by", x() > 115 and y() == 100, (x(), y()))
    v.poke(0x342, [0xEF]), ticks(6), v.poke(0x342, [0xFF]), ticks(3), check("its button, short: left", (k := presses()) == [1], k)
    v.poke(0x342, [0xEF]), ticks(40), v.poke(0x342, [0xFF]), ticks(3), check("long: right", (k := presses()) == [2], k)
    put(160, 100), ticks(3)
    w, rows, _ = v.picture()
    check("the pointer is seen", any(rows[y][160] & 15 == 1 and rows[y][161] & 15 == 1 for y in (100, 101)))


tools = here / "roms"
tools.mkdir(exist_ok=True)
roms(tools)
v = Vice(here / "example.crt", tools, more=("-sounddev", "dummy", "-warp") if plain else ("+sound", "-warp"), system=f"-{system}")
try:
    if name == "example":
        until("the program to come up", lambda: all(v.peek(at["v_bank"], 3)), 40)
        ticks(20)
        somebody_plays()
    else:
        until("the program to come up", lambda: byte("asked") == 1, 40)
        for what, how in zip(NAMES[: 5 if plain else 7], v.peek(at["told"], 16)):
            check(what, how == 1)
    if plain:
        picture_that_stands()
    elif name == "all":
        want = (here / "sound.bin").read_bytes()
        have = v.peek(at["log_"], 64 * 5)
        first = next((i for i in range(4) if have[i * 5 :][: len(want)] == want), None)
        check("the sound's registers", first is not None, "" if first is not None else (have[:20].hex(), want[:20].hex()))
        pointer()
        v.poke(at["show_pointer"], [0])
        room_that_scrolls()
except (Fault, OSError) as e:
    fault_picture("end")
    spots = []
    for _ in range(8):
        spots.append(v.registers())
        v.go()
        time.sleep(0.003)
    print("PC/A/X/Y/SP", *spots, "$01", v.peek(1, 1).hex())
    check(f"to the end: {e}", False)
finally:
    v.close()
print(f"{name} {system}: {len(bad)} failed")
sys.exit(1 if bad else 0)
