"""Walks to and fro in the first room of the finished cartridge, which scrolls, and looks at every single picture of the screen: each
dot of the room must be what the packer says for that column and that place of the far layer, each dot of the people what their sprites and
their colours say, and the room must go on in each picture.

    python scroll.py <story.crt> <player.sym> <columns of c64-pack --columns> <pal|ntsc> <folder for pictures> [every nth picture]

Needs x64sc and xvfb-run."""

import pathlib
import struct
import sys
import time

from drive import Player, come_up
from vice import Fault, Stops, changes_of, dressed, grey_dots, png, roms

WIDE, HIGH = 160, 144


class Room:
    def __init__(self, path):
        self.raw = pathlib.Path(path).read_bytes()
        self.variants, self.columns = self.raw[:2]

    def rows(self, variant, column, phase):
        at = 2 + ((variant * self.columns + column) * 2 + phase) * WIDE * HIGH
        return [self.raw[at + y * WIDE : at + (y + 1) * WIDE] for y in range(HIGH)]


def patch(v, at, ground):
    """The rectangle of what changes, as the player has it in memory: its cells and their dots."""
    cell, col, high, wide = struct.unpack("<HBBB", v.peek(at["p_cell"], 5))
    n = high * wide
    dots, two, third = v.peek(at["P_DOTS"], n * 8), v.peek(at["P_TWO"], n), v.peek(at["P_THIRD"], n)
    out = {}
    for i in range(n):
        four = ground, two[i] >> 4, two[i] & 15, third[i] & 15
        for y in range(8):
            for x in range(4):
                out[(col + i % wide) * 4 + x, (cell // 40 + i // wide) * 8 + y] = four[dots[i * 8 + y] >> (6 - 2 * x) & 3]
    return out


def look(v, at, room, left, half, rects):
    """Compares what is on the screen with the room seen from there; gives how many dots are wrong, and where the first ones are."""
    cam = left + 7
    column, phase, right = cam >> 3, cam >> 2 & 1, 7 - (cam & 7)
    want = room.rows(v.variant, column, phase)
    io = v.peek(0xD000, 0x11)
    xs = [io[i * 2] + (io[16] >> i & 1) * 256 for i in range(8)]
    # The pointer hides what is behind it.
    boxes = [(xs[i] - 24, xs[i], io[i * 2 + 1] - 50, io[i * 2 + 1] - 29) for i in (0, 7)]
    keep = {n: v.peek(at["keep_" + n], k) for n, k in (("on", 1), ("y", 2), ("p", 6), ("c", 6), ("p2", 6))}
    lower = [v.peek(at[f"c3{n}"] + 1, 1)[0] for n in "abcdef"]
    people = {}
    halves = dressed(v, xs[1:7], keep["y"], keep["on"][0], keep["p"], keep["c"], keep["p2"], lower, v.peek(0xD025, 2), changes_of(v, at["l_line"]))
    for half in halves[1] + halves[0]:
        people.update(half)
    v.people += len(people)
    v.told = f"heights {list(keep['y'])}, places {xs}, colours {list(keep['c'])} {lower}, changes {changes_of(v, at['l_line'])}"
    w, rows, colours = v.picture()
    a, b = (7, 311) if half else (0, 320)
    best = None
    for up in (1, 0):
        wrong = []
        for y in range(1, HIGH - 1):
            line, dots = rows[y - up], want[y]
            hidden = [q for q in boxes if q[2] - 1 <= y <= q[3]]
            for x in range(a, b):
                k = (x - right) >> 1
                if not 0 <= k < WIDE:
                    continue
                c = people.get((x, y), dots[k])
                if line[x] & 15 == c or (x, y) not in people and line[x] & 15 in [r.get((column * 4 + k, y), c) for r in rects]:
                    continue
                if not any(q[0] <= x < q[1] for q in hidden):
                    wrong.append((x, y, line[x] & 15, c, (x, y) in people))
        grey = grey_dots(wrong, keep["y"])
        wrong = [q for q in wrong if q not in grey]
        if best is None or len(wrong) + len(grey) < best[0]:
            best = len(wrong) + len(grey), wrong, len(grey)
    v.grey += best[2]
    return best[1], (w, rows, colours)


def main():
    crt, sym, columns, tv, out = sys.argv[1:6]
    every = int(sys.argv[6]) if len(sys.argv) > 6 else 0
    out = pathlib.Path(out)
    out.mkdir(exist_ok=True)
    at = {p[2]: int(p[0], 16) & 0xFFFF for p in (line.split() for line in open(sym)) if len(p) == 3}
    folder = pathlib.Path("roms").absolute()
    folder.mkdir(exist_ok=True)
    roms(folder)
    room = Room(columns)
    v = Stops(pathlib.Path(crt).absolute(), folder, system=f"-{tv}")
    faults, seen, v.people, v.grey = [], 0, 0, 0
    try:
        come_up(v, at)
        p = Player(v, at, out)
        for order in "page 1", "run 60", "row 200", "page 0", "run 90", "calm 6000":
            p.order(order)
        if not p.byte("wide"):
            raise Fault("this room does not scroll")
        v.variant, v.ground = p.byte("variant"), p.byte("ground")
        for to in 470, 20:
            p.look()
            # There by several clicks: what is not seen can not be clicked.
            # Where the panel begins: the room is on the screen, and the next step has not begun.
            v.stop_at(at["panel"])
            stood = frames = held = 0
            behind = None
            pictures, moved, since = p.word("pictures"), 0, time.time()
            v.next_stop()
            left, rect = p.byte("r_left"), patch(v, at, v.ground)
            while stood < 25 and time.time() - since < 100:
                p.look()
                hero = p.s.at[p.s.hero].x >> 4
                if not p.s.busy() and abs(hero - to) > 6 and stood > 4:
                    i, x = p.byte("pr_in"), max(4, min(315, to - p.left))
                    for name, value in ("pr_kind", 1), ("pr_x", x & 255), ("pr_xh", x >> 8), ("pr_y", 125), ("pr_left", p.left):
                        v.poke(at[name] + i, [value])
                    v.poke(at["pr_in"], [(i + 1) & 7])
                    stood = 0
                v.next_stop()
                now, half = p.byte("r_left"), not p.byte("r_16") & 8
                if abs(now - left) > 2:
                    faults.append(f"it jumped from {left} to {now}")
                at_x = struct.unpack("<h", v.peek(at["s_x"], 2))[0] / 64 - 160 - now
                held += now == left and 0 < now < (room.columns - 1) * 8 and abs(at_x) > 11
                moved += abs(now - left)
                stood = stood + 1 if now == left and not p.s.busy() else 0
                before, left = left, now
                stale = p.byte("w_stale") >> ((left + 7 >> 3) & 1) & 1
                # The program may be about to change it: then the screen has what was there before.
                old, rect = rect, patch(v, at, v.ground)
                wrong, picture = look(v, at, room, left, half, (old, rect))
                frames += 1
                seen += 1
                if every and seen % every == 0:
                    (out / f"{seen:04}.png").write_bytes(png(*picture))
                if wrong and not stale:
                    faults.append(f"on the way to {to}, picture {frames}, seen from {left}: {len(wrong)} dots are wrong: {wrong[:4]}")
                    state = {n: p.byte(n) for n in ("w_left", "w_col", "w_phase", "b_col", "b_job", "w_stale", "step_busy", "build_busy", "r_16", "r_dd")}
                    faults[-1] += f", {v.told}, {state}, before that from {before}"
                    if len(faults) < 6:
                        (out / f"fault-{len(faults)}.png").write_bytes(png(*picture))
            made = (p.word("pictures") - pictures) & 0xFFFF
            print(f"{tv}: to {to}: {frames} pictures of the screen, the room went {moved} dots and stood still in {held} pictures in which "
                  f"it should have gone on; {made} pictures of the program", flush=True)
            if moved < 60:
                faults.append(f"on the way to {to} the room hardly moved")
            v.no_stop()
    finally:
        v.close()
    print(f"{seen} pictures looked at with {v.people // max(seen, 1)} dots of people in each, {v.grey} grey dots of the chip, {len(faults)} faults")
    print("\n".join(faults[:6]))
    sys.exit(bool(faults))


main()
