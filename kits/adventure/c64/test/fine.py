"""Puts two people into a room of the finished cartridge, in all their pictures and at all heights to each other, and looks at every dot:
people must be as `c64-pack` says (which is as they were drawn), and nothing else may be on the screen. Then it takes the time of what
the interrupts do for them on the way down the picture.

    python fine.py <cartridge> <player.sym> <people of c64-pack --people> <orders> <pal|ntsc> <folder for pictures> <seconds> <hero>+<other> ...

Needs x64sc and xvfb-run."""

import collections
import ctypes
import pathlib
import random
import struct
import sys
import time

from drive import ACTORS, Player, State, come_up
from vice import Fault, Stops, changes_of, grey_dots, png, roms

WIDE, HIGH = 320, 144
# The highest that somebody is moved for want of time, in lines.
MOST = 6


class Cast:
    """What is in the file: for each name its number and its pictures (clip, facing, number, how many, rate, dots)."""

    def __init__(self, path):
        b, i = pathlib.Path(path).read_bytes(), 1
        self.people = {}
        for nr in range(b[0]):
            name, i = b[i + 1 : i + 1 + b[i]].decode(), i + 1 + b[i]
            clips, i = b[i], i + 1
            all_ = []
            for _ in range(clips):
                clip, facing, count, _, rate = struct.unpack("<BBBBH", b[i : i + 6])
                i += 6
                for n in range(count):
                    all_.append((clip, facing, n, count, rate, b[i : i + 48 * 42]))
                    i += 48 * 42
            # The same picture comes in many clips.
            self.people[name] = nr, list({(p[5]): p for p in reversed(all_)}.values())


class Stage:
    def __init__(self, v, at, p, cast, out):
        self.v, self.at, self.p, self.cast, self.out = v, at, p, cast, out
        self.room, self.faults, self.seen, self.grey, self.moved = p.s.room, [], 0, 0, collections.Counter()
        # No time goes by for the story while a page is open. The view stays where it is.
        v.poke(at["page"], [2])
        self.left = p.left
        self.look_at(self.left + 160)
        self.walk = 1
        self.pages = 0

    def set(self, field, i, value):
        f = getattr(State, field)
        size = ctypes.sizeof(dict((n, t) for n, t in State._fields_)[field]) // ACTORS
        self.v.poke(self.at["s"] + f.offset + i * size, value.to_bytes(size, "little", signed=value < 0))

    def look_at(self, x):
        end = State.look.offset
        self.v.poke(self.at["s"] + end, bytes([1]) + struct.pack("<hh", x << 4, 0))

    def put(self, nr, picture, x, y):
        """Somebody in one of their pictures, at a place of the PC's floor."""
        clip, facing, n, _, rate, _ = picture
        time_ = (n * 65536 + 65535) // max(rate, 1) if n else 0
        while time_ * rate >> 16 > n:
            time_ -= 1
        at = self.at["s"] + State.at.offset + nr * 4
        self.v.poke(at, struct.pack("<hh", x << 4, y))
        self.set("room_", nr, self.room)
        self.set("facing", nr, facing)
        self.set("shown", nr, clip)
        if clip == 1:
            self.set("stride", nr, ((n << 24) + (1 << 20)) // max(rate, 1) if n else 0)
        else:
            self.set("shown_time", nr, min(time_, 65535))

    def nobody(self):
        for i in range(ACTORS):
            self.set("room_", i, 255)

    def settle(self, pictures=3):
        """Until the program has drawn so many pictures and the screen shows the last one."""
        begin, since = self.p.word("pictures"), time.time()
        while (self.p.word("pictures") - begin) & 0xFFFF < pictures or self.p.byte("nx_ready"):
            self.v.go()
            time.sleep(0.001)
            if time.time() - since > 20:
                raise Fault("the program stands still")
        begin = self.p.word("ticks")
        while (self.p.word("ticks") - begin) & 0xFFFF < 3:
            self.v.go()
            time.sleep(0.001)

    def point(self, x, y):
        self.v.poke(self.at["mouse_x"], [x & 255, x >> 8, y])
        self.pointer = x - 1, y - 1

    def rows(self):
        return [r[:WIDE] for r in self.v.picture()[1][: HIGH + 1]]

    def empty(self):
        """What the room alone has at each dot; some of it moves."""
        self.nobody()
        self.point(300, 190)
        self.base = None
        for _ in range(12):
            self.settle(2)
            rows = self.rows()
            if self.base is None:
                self.base = [[0] * WIDE for _ in rows]
            for old, new in zip(self.base, rows):
                for x, c in enumerate(new):
                    old[x] |= 1 << (c & 15)

    def check(self, people, what):
        """`people`: the pictures, places and numbers of the nearer one and the other one."""
        # What is on the screen, and not what the program is about to show.
        nx = self.v.ram(self.at["keep_y"], 2)
        dim = self.v.peek(self.at["dim"], 16)
        want = {}
        for i, (nr, picture, x, y) in reversed(list(enumerate(people))):
            top = (y + 8) // 20 - 42
            have = nx[i] - 50
            self.moved[abs(have - top)] += 1
            if abs(have - top) > MOST:
                self.fault(f"{what}: somebody is {have - top} lines from their place")
                return
            for k, c in enumerate(picture[5]):
                if c != 255:
                    want[x - self.left - 24 + k % 48, have + k // 48] = dim[c]
        rows = self.rows()
        best = None
        for up in (0, 1):
            wrong, grey = [], 0
            for y in range(1, HIGH - 1):
                row, base = rows[y - up], self.base[y - up]
                for x in range(*self.sides):
                    c = want.get((x, y))
                    if (row[x] & 15 != c) if c is not None else not base[x] >> (row[x] & 15) & 1:
                        if not (self.pointer[0] <= x < self.pointer[0] + 24 and self.pointer[1] - 1 <= y <= self.pointer[1] + 21):
                            wrong.append((x, y, row[x] & 15, c))
            alone = grey_dots(wrong, nx)
            grey, wrong = len(alone), [w for w in wrong if w not in alone]
            if best is None or len(wrong) + grey < best[0]:
                best = len(wrong) + grey, wrong, grey
        self.grey += best[2]
        best = best[1]
        self.seen += 1
        if best:
            low = min(w[1] for w in best) - nx[0] + 50, max(w[1] for w in best) - nx[0] + 50
            self.fault(f"{what}: {len(best)} dots are wrong, in lines {low[0]} to {low[1]} of the nearer one: {best[:3]}; heights {nx[0]} {nx[1]}, changes {changes_of(self.v, self.at['l_line'])}")

    def fault(self, text):
        self.faults.append(text)
        if len(self.faults) < 4:
            (self.out / f"fault-{len(self.faults)}.png").write_bytes(png(*self.v.picture()))

    def pair(self, names, seconds, dice, least=102):
        """Both in pictures by chance, at all heights to each other; now and then at an edge, always with the pointer over them."""
        (a, mine), (b, other) = (self.cast.people[n] for n in names)
        # Who is not the hero is seen only as the first of all others.
        self.nobody()
        self.v.poke(self.at["s"], [a])
        since, count, turn = time.time(), 0, 0
        deck = [[], []]
        while time.time() - since < seconds or turn < least:
            for d, all_ in zip(deck, (mine, other)):
                if not d:
                    d.extend(dice.sample(all_, len(all_)))
            pa, pb = deck[0].pop(), deck[1].pop()
            apart = turn % 51 - 25
            line = dice.randint(max(118, 118 - apart), min(143, 143 - apart))
            x = self.left + (dice.choice([-20, -8, 0, 6, 14, 300, 310, 318, 330]) if turn % 6 == 5 else dice.randint(40, 280))
            x2 = min(self.left + 335, max(self.left - 20, x + dice.randint(-30, 30)))
            ya, yb = line * 20, (line + apart) * 20
            self.put(a, pa, x, ya)
            self.put(b, pb, x2, yb)
            self.point(max(1, min(300, x - self.left + dice.randint(-20, 12))), max(20, min(140, line - dice.randint(-8, 45))))
            if self.p.wide:
                # Here the interrupt has them walk from the last place to this one.
                self.settle(2)
                self.v.poke(self.at["s_x"], struct.pack("<hh", x * 64, x2 * 64))
            self.settle(2)
            people = [(a, pa, x, ya), (b, pb, x2, yb)]
            if yb > ya:
                people.reverse()
            self.check(people, f"{'+'.join(names)} {pa[:3]} {pb[:3]} at {x},{line} and {x2},{line + apart}")
            turn += 1
        return turn

    def clear(self, names):
        """Both clear of each other, for somebody to look at: the first picture of each."""
        self.nobody()
        people = []
        for i, name in enumerate(names):
            nr, all_ = self.cast.people[name]
            if not i:
                self.v.poke(self.at["s"], [nr])
            people.append((nr, all_[0], self.left + 200 + i * 50, 138 * 20))
        for nr, picture, x, y in people:
            self.put(nr, picture, x, y)
        self.point(20, 190)
        if self.p.wide:
            self.settle(2)
            self.v.poke(self.at["s_x"], struct.pack("<hh", *(q[2] * 64 for q in people)))
        self.settle(4)
        self.check(people, f"{'+'.join(names)} beside each other")

    def light(self, level):
        """So dark, 0 to 4 as the player counts it."""
        self.v.poke(self.at["s"] + State.look.offset + 7, struct.pack("<H", level << 12))
        self.settle(4)
        if self.p.byte("level") != level:
            raise Fault(f"it does not get as dark as {level}")
        self.empty()

    def worst(self, names):
        """The picture of each of them with the most changes of colour."""
        out = []
        for name in names:
            nr, pictures = self.cast.people[name]
            best = None
            for p in pictures[:: max(1, len(pictures) // 12)]:
                self.nobody()
                self.put(nr, p, self.left + 160, 140 * 20)
                self.settle(2)
                n = len(changes_of(self.v, self.at["l_line"]))
                if best is None or n > best[0]:
                    best = n, p
            out.append(best[1])
        return out

    def cost(self, names):
        """Steps that the program needs to work out new lines, with the interrupts that come in between, for some heights."""
        v, at, out = self.v, self.at, []
        length, all_ = (63, 312) if v.pal else (65, 263)
        for n in range(16):
            for k, name in enumerate(names):
                self.put(self.cast.people[name][0], self.poses[k], self.left + 150 + k * 20, (120 + n * (5, 3)[k] % 23) * 20)
            v.stop_at(at["low_lines"])
            v.next_stop_any(at["low_lines"])
            _, line, step = v.clock()
            v.no_stop()
            sp = v.stack()
            back = int.from_bytes(v.peek(0x100 + sp + 1, 2), "little") + 1
            v.stop_at(back)
            v.next_stop_any(back)
            _, line2, step2 = v.clock()
            v.no_stop()
            out.append((line2 - line) % all_ * length + step2 - step)
            self.settle(2)
        return sorted(out)

    def times(self, names):
        """How long the interrupts take from the first line of the room to the panel, and how near a colour comes to its last line."""
        v, at = self.v, self.at
        length = 63 if v.pal else 65
        out = []
        for apart in (-25, -21, -14, -9, -5, 0, 4, 7, 12, 18, 25):
            pa, pb = self.poses
            a, b = (self.cast.people[n][0] for n in names)
            self.put(a, pa, self.left + 150, 130 * 20)
            self.put(b, pb, self.left + 170, (130 + apart) * 20)
            self.point(150, 100)
            self.settle()
            changes = changes_of(v, at["l_line"])
            v.stop_at(at["irq"], at["leave"], at["coloured"], at["panel"])
            spent, began, worst, came, seen = 0, None, 0, [], []
            for _ in range(60):
                v.next_stop_any(at["irq"], at["leave"])
                pc, line, step = v.clock()
                now = line * length + step
                if pc == at["irq"]:
                    began = now if line < 200 else None
                elif pc == at["leave"] and began is not None:
                    # The way to `irq` and from `leave` back to the program.
                    spent += now - began + 60
                    began = None
                elif pc == at["coloured"]:
                    came.append((line, step))
                elif pc == at["panel"]:
                    worst = max(worst, spent)
                    spent, began, seen, came = 0, None, came or seen, []
            v.no_stop()
            # How long after the beginning of its line each colour came.
            late = [min(((l - c[0]) * length + s for l, s in seen if 0 <= l - c[0] < 3), default=None) for c in changes]
            out.append((apart, len(changes), worst, late))
        return out


class Clocked(Stops):
    def stack(self):
        self.clock()
        b = self.ask(0x31, b"\0")
        found = {b[i + 1]: b[i + 2] for i in range(2, len(b) - 3, 4)}
        return found[self.names["SP"]]

    def next_stop_any(self, *always):
        """At one of these addresses in any case, at others only while what lies behind the window is seen."""
        self.go()
        while True:
            _, _, size, kind, _, _ = struct.unpack("<BBIBBI", self.read(12))
            self.read(size)
            if kind == 0x62:
                if self.clock()[0] in always or self.peek(1, 1)[0] & 3 == 1:
                    return
                self.go()


def main():
    crt, sym, people, orders, tv, out, seconds, *pairs = sys.argv[1:]
    out = pathlib.Path(out)
    out.mkdir(exist_ok=True, parents=True)
    at = {p[2]: int(p[0], 16) & 0xFFFF for p in (line.split() for line in open(sym)) if len(p) == 3}
    folder = pathlib.Path("roms").absolute()
    folder.mkdir(exist_ok=True)
    roms(folder)
    v = Clocked(pathlib.Path(crt).absolute(), folder, more=("+sound", "-warp"), system=f"-{tv}")
    v.pal = tv == "pal"
    told, dice = [], random.Random(1)
    faults = 0
    try:
        come_up(v, at)
        p = Player(v, at, out)
        lines = pathlib.Path(orders).read_text().splitlines()
        for line in lines:
            if line.startswith("#"):
                break
            if line and not line.startswith("picture"):
                p.order(line)
        p.order("calm 9000")
        stage = Stage(v, at, p, Cast(people), out)
        stage.sides = (7, 311) if p.wide and not p.byte("r_16") & 8 else (0, 320)
        stage.empty()
        for pair in pairs:
            names = pair.split("+")
            n = stage.pair(names, float(seconds) / len(pairs), dice)
            stage.clear(names)
            (out / f"{pair}.png").write_bytes(png(*v.picture()))
            for level in 1, 2, 3:
                stage.light(level)
                n += stage.pair(names, 0, dice, 12)
            stage.light(0)
            stage.poses = stage.worst(names)
            times = stage.times(names)
            line = 63 if v.pal else 65
            told.append(f"{tv} {pair}: new lines cost {stage.cost(names)} steps")
            told.append(f"{tv} {pair}: {n} pictures; time for apart/changes: " + ", ".join(f"{a}/{e} {t} steps = {t / line:.0f} lines, colours after {b}" for a, e, t, b in times))
        told.append(f"{stage.seen} pictures looked at, {len(stage.faults)} wrong; {stage.grey} grey dots of the chip at the waist; people moved by lines: {dict(sorted(stage.moved.items()))}")
        told += stage.faults[:9]
        faults = len(stage.faults)
    except (Fault, OSError) as e:
        told.append(f"stopped: {e}")
        faults = 1
        try:
            (out / "stopped.png").write_bytes(png(*v.picture()))
        except (Fault, OSError):
            pass
    finally:
        v.close()
    print("\n".join(told))
    sys.exit(bool(faults))


if __name__ == "__main__":
    main()
