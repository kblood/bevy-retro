"""Plays scroll.crt in VICE and measures: python test.py FOLDER pal|ntsc OUT

FOLDER is what make.py wrote. No window, no sound; the emulator is driven as in ../test/drive.py. These run at the same time, each in a
VICE of its own, with and without the far layer:
1. Laps through the room at every speed, as fast as VICE can: is every step of the same size, what time is left?
2. Turns at random moments, each in an exact picture: does the room wait?
3. In real time, a stop in every picture, with turns: the whole screen, dot by dot, must be what art.py says. OUT gets some of them, and a film."""

import json
import pathlib
import struct
import subprocess
import sys
import time
from collections import Counter

import numpy as np
from PIL import Image

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "test"))
from drive import Fault, Vice, roms  # noqa: E402

folder, tv, out = pathlib.Path(sys.argv[1]).resolve(), sys.argv[2], pathlib.Path(sys.argv[3]).resolve()
out.mkdir(parents=True, exist_ok=True)
at = {p[2]: int(p[0], 16) for p in (l.split() for l in (folder / "scroll.sym").read_text().splitlines()) if len(p) == 3}
expect = np.load(folder / "expect.npz")
SPEEDS = ("0.5", "1.0", "60 a second", "1.5", "2.0")
RATE = 50.125 if tv == "pal" else 59.826
CYCLES = 312 * 63 if tv == "pal" else 263 * 65
LOG, STATS = 0x7000, 0x6F00
# Pictures between two turns. Two that are closer can cost a picture: the other bitmap is made for the new way and then for the old one.
NEXT_TURN = 6


class Machine(Vice):
    def byte(self, name):
        return self.peek(at[name], 1)[0]

    def word(self, name):
        return int.from_bytes(self.peek(at[name], 2), "little")

    def set(self, name, *values):
        self.poke(at[name], values)

    def until(self, true, why, most=3000):
        """`most`: pictures of the C64. A slow PC may take a minute for a thousand of them; only if there is no new one for so long is it over."""
        since, begin, old = time.time(), self.word("frame"), None
        while not true():
            now = self.word("frame")
            if now != old:
                since, old = time.time(), now
            if (now - begin) & 0xFFFF > most or time.time() - since > 60:
                raise Fault(f"waited for {why}: " + ", ".join(f"{n} {self.byte(n)}" for n in ("ev", "busy", "below", "hold", "build", "frame", "dir", "miss")) + f", registers {self.registers()}")
            self.go()
            time.sleep(0.01)

    def stop_at(self, address):
        return self.ask(0x12, struct.pack("<HHBBBB", address, address, 1, 1, 4, 0))

    def no_stop(self, stop):
        self.ask(0x13, stop[:4])

    def set_far(self, far):
        if self.byte("far") != far:
            self.set("want_far", far)
            self.until(lambda: self.byte("far") == far and self.byte("hold") == 0, "the other picture")

    def next_stop(self):
        self.go()
        while True:
            _, _, size, kind, _, _ = struct.unpack("<BBIBBI", self.read(12))
            self.read(size)
            if kind == 0x62:
                return


def start(more):
    v = Machine(folder / "scroll.crt", folder, more=more, system=f"-{tv}")
    # Before it runs, the memory may hold anything.
    v.until(lambda: v.peek(0x314, 2) == struct.pack("<H", at["irq"]) and v.byte("stat_nr") in range(1, 50) and v.byte("hold") == 0, "the start")
    return v


def lap(v, speed, far):
    """There and back; from the left end."""
    v.set("dir", 255)
    v.until(lambda: v.byte("dir") == 0, "the left end")
    v.set_far(far)
    v.set("speed", speed)
    v.set("late", 0, 0)
    for name in ("miss", "worst_end", "worst_build", "overrun"):
        v.set(name, 0)
    v.set("worst_mid", 0, 0)
    v.set("worst_col", 0, 0)
    first = v.byte("stat_nr")
    steps, free, columns = Counter(), [], []
    for way in (1, 255):
        v.set("demo_way", way)
        v.set("demo_wait", 30)
        v.until(lambda: v.byte("dir") == way, "a way to begin")
        v.until(lambda: v.byte("dir") == 0, "the end of the room")
        raw = np.frombuffer(v.peek(LOG, 2048), np.uint8)
        here = (v.word("logp") - LOG) // 2
        seen = np.roll(raw[::2] + 256 * (raw[1::2].astype(int) >> 4), -here)
        move = np.diff(seen) * (1 if way == 1 else -1)
        # The part in which the room moves, without its first and last step.
        go = np.nonzero(move)[0]
        go = go[go > 0]
        begin = go[np.nonzero(np.diff(np.concatenate([[-99], go])) > 40)[0][-1]]
        steps.update(move[begin + 4 : go[-1] - 3].tolist())
        columns.append(np.diff(np.nonzero(np.diff(seen[begin : go[-1]] >> 3))[0]).tolist())
    last = v.byte("stat_nr")
    stats = np.frombuffer(v.peek(STATS, 128), "<u2").reshape(32, 2)
    for i in range(first + 1, last):
        if (last - i) & 255 <= 32:
            (_, was), (idle, cam) = stats[(i - 1) & 31], stats[i & 31]
            if 0 < was < 326 and 0 < cam < 326 and was != cam:
                free.append(int(idle))
    r = {
        "speed": SPEEDS[speed], "far": far, "steps": dict(sorted(steps.items())), "late": v.word("late"), "missed": v.byte("miss"),
        "pictures_per_column": [min(map(min, columns)), max(map(max, columns))], "bitmap_ready_after": v.byte("worst_build"),
        "colour_ram_cycles": v.word("worst_col"), "colour_ram_end": v.byte("worst_end"), "far_cycles": v.word("worst_mid"), "work_late": v.byte("overrun"),
        "free_percent": [min(free, default=0) / 100, max(free, default=0) / 100],
    }  # fmt: skip
    return r


def turns(v, speed, far):
    """It stops in every picture, so that the turns are in the same ones however fast the PC is."""
    v.set_far(far)
    rng = np.random.default_rng(5)
    v.set("dir", 255)
    v.until(lambda: v.byte("dir") == 0, "the left end")
    v.set("speed", speed)
    v.set("demo_wait", 0)
    v.set("dir", 1)
    stop = v.stop_at(at["e_seen"])
    while v.word("cam") <= 160:
        v.next_stop()
    v.set("late", 0, 0)
    way, waits = 1, []
    for _ in range(40):
        before, cam = v.word("late"), v.word("cam")
        # Not to an end of the room, where the demo turns by itself.
        way = 1 if cam < 60 else 255 if cam > 270 else 256 - way
        v.set("dir", way)
        for _ in range(int(rng.integers(NEXT_TURN, 60))):
            v.next_stop()
        waits.append(v.word("late") - before)
    v.no_stop(stop)
    return {"speed": SPEEDS[speed], "far": far, "turns": len(waits), "that_waited": sum(w > 0 for w in waits), "longest": max(waits)}


def screen(v):
    """What must be seen now: 200 rows of 320 numbers of colours."""
    c = v.peek(at["c_x"], 17)
    xs, xh, on, _, _, _, _, hc, ac = c[:6], c[6], c[7], *c[8:14]
    cam, n = c[14] | c[15] << 8, c[16] if v.byte("s_far") else 0
    want = np.zeros((200, 320), np.uint8)
    x = np.arange(7, 311)
    want[:144, 7:311] = expect["seen"][n][:, (x - 7 + cam) // 2]
    dots, ink = expect["panel"], expect["panel_ink"]
    for r in range(7):
        for k in range(40):
            want[144 + r * 8 : 152 + r * 8, k * 8 : k * 8 + 8] = np.unpackbits(dots[r, k][:, None], axis=1) * ink[r, k]
    room = want[:144]

    def sprite(x, y, colours, numbers):
        """A sprite of 21 rows; numbers of its dots, colour of each."""
        for dy, dx in np.argwhere(numbers):
            sx, sy = x + dx, y + dy
            if 7 <= sx < 311 and 0 <= sy < 144:
                room[sy, sx] = colours[numbers[dy, dx]]

    def two(raw):
        b = np.unpackbits(raw.reshape(21, 3), axis=1).reshape(21, 12, 2)
        return np.repeat(b[..., 0] * 2 + b[..., 1], 2, 1)

    mx, my = v.word("mouse_x"), v.byte("mouse_y")
    mouse = v.peek(0xC600, 128)
    one = lambda i: np.unpackbits(np.frombuffer(mouse[i * 64 : i * 64 + 63], np.uint8).reshape(21, 3), axis=1)
    sprite(mx - 1, my - 1, (0, 0), one(1))
    for first, line, pose in ((3, 153, ac // 6), (0, 164, hc // 6)):
        for half in (0, 1):
            for i in (2, 1, 0):
                if on >> (first + i + 1) & 1:
                    raw = expect["poses"][pose][(half * 3 + i) * 64 :][:64]
                    left = xs[first + i] + (xh >> (first + i + 1) & 1) * 256 - 24
                    sprite(left, line - 50 - 21 + half * 21, (0, 0, raw[63] & 15, 10), two(raw[:63]))
    sprite(mx - 1, my - 1, (0, 7), one(0))
    return cam, n, want


def standing(v, far):
    v.set_far(far)
    v.set("demo", 0)
    v.set("dir", 0)
    begin = v.byte("stat_nr")
    v.until(lambda: (v.byte("stat_nr") - begin) & 255 >= 4, "numbers")
    v.set("demo", 1)
    return v.word("idle_seen") / 100


def pictures(v, far, speed, count, film):
    """A stop in each picture, below the room, before anything of the next one."""
    name = f"far{far}-speed{speed}"
    rng = np.random.default_rng(7)
    # A long way, then turns after a few pictures each.
    turn, at_picture = set(), count // 2
    while at_picture < count:
        turn.add(at_picture)
        at_picture += int(rng.integers(6, 40))
    way = 1
    v.set("dir", 255)
    v.until(lambda: v.byte("dir") == 0, "the left end")
    v.set_far(far)
    v.set("speed", speed)
    v.set("demo_way", 1)
    v.set("demo_wait", 1)
    v.until(lambda: v.word("cam") > 6, "the room to move")
    v.stop_at(at["e_seen"])
    for _ in range(3):
        v.next_stop()
    good, bad, frames, up = 0, [], [], None
    # Numbers in the panel change, the test does not know when.
    known = np.ones((200, 320), bool)
    known[168:, 208:240] = False
    prior = screen(v)
    v.next_stop()
    for i in range(count):
        if i in turn:
            way = 256 - way
            v.set("dir", way)
        now = screen(v)
        w, rows, palette = v.picture()
        have = np.frombuffer(b"".join(rows), np.uint8).reshape(len(rows), w) & 15
        # The registers of the next picture are set already; the one drawn is that of the stop before.
        cam, n, want = prior
        if up is None:
            # VICE's picture may lie a line too high.
            up = min((0, 1), key=lambda u: (have[: 199 - u] != want[u : 199]).sum())
        wrong = (have[: 200 - up] != want[up:200]) & known[up:200]
        if wrong.any():
            ys, xs = np.nonzero(wrong)
            bad.append({"picture": i, "cam": cam, "n": n, "dots": len(ys), "rows": [int(ys.min()) + up, int(ys.max()) + up], "columns": [int(xs.min()), int(xs.max())]})
            if len(bad) <= 4:
                for which, dots in ("have", have), ("want", want):
                    save(dots, palette, out / f"wrong-{name}-{len(bad)}-{which}.png")
        else:
            good += 1
        if i % film == 0:
            frames.append(image(have, palette))
        if i in (0, count // 4, count // 2 - 1):
            save(have, palette, out / f"{name}-{cam:03}.png")
        prior = now
        v.next_stop()
    frames[0].save(out / f"{name}.gif", save_all=True, append_images=frames[1:], duration=max(20, round(1000 * film / RATE / 10) * 10), loop=0)
    return {"far": far, "speed": SPEEDS[speed], "turns": len(turn), "pictures": count, "right_in_every_dot": good, "wrong": bad[:6]}


def image(dots, palette):
    im = Image.fromarray(np.ascontiguousarray(dots)).convert("L")
    im.putpalette(b"".join(bytes(c) for c in palette[:16]))
    return im


def save(dots, palette, path):
    im = image(dots, palette)
    im.resize((im.width * 2, im.height * 2), Image.Resampling.NEAREST).save(path)


def part(kind, far):
    """One of the parts: its results, and what is wrong."""
    failed = []

    def check(ok, what):
        if not ok:
            failed.append(f"{what}, far layer {far}")

    v, found = start(("+sound", "+warp" if kind.startswith("pictures") else "-warp")), []
    try:
        if kind == "laps":
            found.append({"far": far, "standing_free_percent": standing(v, far)})
            for speed in range(5):
                r = lap(v, speed, far)
                found.append(r)
                # Twice the pace of the game is a little too much for NTSC, which has fewer steps of the processor in a picture.
                check(speed == 4 and tv == "ntsc" or r["late"] == r["missed"] == r["work_late"] == 0 and len(r["steps"]) <= 2, f"not even: speed {r['speed']}")
        elif kind == "turns":
            for speed in range(5):
                r = turns(v, speed, far)
                found.append(r)
                # Twice the pace of the game: on PAL a turn costs one picture now and then, see README.md.
                fast = speed == 4 and (tv == "ntsc" or r["longest"] <= 1 and r["that_waited"] <= 4)
                check(fast or r["that_waited"] == 0, f"the room waits after a turn: speed {r['speed']}")
        else:
            r = pictures(v, far, int(kind[-1]), 240, 2)
            found.append(r)
            check(not r["wrong"], f"the screen is wrong at speed {r['speed']}")
    except Fault as e:
        failed.append(f"{kind}, far layer {far}: {e}")
    finally:
        v.close()
    return found, failed


def main():
    if len(sys.argv) > 4:
        found, failed = part(sys.argv[4], int(sys.argv[5]))
        print(json.dumps({"found": found, "failed": failed}))
        return
    roms(folder)
    parts = [(kind, far) for kind in ("pictures2", "pictures4", "laps", "turns") for far in (1, 0)]
    running, result, failed = [], {"tv": tv}, []
    for kind, far in parts:
        running.append(subprocess.Popen([sys.executable, __file__, *sys.argv[1:4], kind, str(far)], stdout=subprocess.PIPE, text=True))
        time.sleep(1.5)  # xvfb-run looks for a free number, and two at once find the same
    for (kind, far), p in zip(parts, running):
        told = p.communicate()[0]
        if p.returncode:
            failed.append(f"{kind}, far layer {far}: the test itself broke")
            continue
        r = json.loads(told.splitlines()[-1])
        result.setdefault(kind, []).extend(r["found"])
        failed += r["failed"]
        for one in r["found"]:
            print(kind, json.dumps(one), flush=True)
    result["faults"] = failed
    (out / "result.json").write_text(json.dumps(result, indent=1))
    for f in failed:
        print("FAULT", f)
    sys.exit(bool(failed))


main()
