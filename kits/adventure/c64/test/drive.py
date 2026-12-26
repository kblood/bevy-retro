"""Plays the cartridge in VICE as somebody at the machine would: puts the pointer somewhere, clicks, looks into the memory what came of it.

    python drive.py story.crt player.sym orders.txt pictures/ [ntsc]

The orders are those of `c64-pack --orders`:
    page 1             waits until this page is open (0: none)
    run 60             ticks
    calm 6000          until the story waits for the player, at most so many ticks
    talking            until somebody speaks
    act 2 4 6 150 103  verb + 1 or 0, thing, item + 1 or 0, dots of the room where the thing may be
    choose 0 7         the first of seven things to say
    row 200            the row of a page that does this
    go 100 160         a click on the floor
    key 64             a key by its number in irq.s
    is 1 3 4           room and satchel, as the PC has them after the same steps
    save 18            saves so many times; 17 use every place in the cartridge
    load               loads, and all must be as it was saved
    picture name       a picture of the screen, as PNG
No sound, no window. VICE and the stand-in for the ROMs of a C64: `vice.py` in bevy-retro's c64/test."""

import ctypes
import pathlib
import struct
import sys
import time

try:
    import vice as _
except ModuleNotFoundError:
    # In the repository it lies with what other games use too; a folder with a copy of the tests has it beside this.
    sys.path.insert(1, str(pathlib.Path(__file__).resolve().parents[4] / "c64/test"))
from vice import Fault, Vice, changes_of, dressed, png, roms, symbols as addresses

u8, u16, u32, i16 = ctypes.c_uint8, ctypes.c_uint16, ctypes.c_uint32, ctypes.c_int16
ACTORS, THREADS, FRAMES = 8, 8, 24


class Packed(ctypes.LittleEndianStructure):
    _pack_ = 1
    _layout_ = "ms"


class Spot(Packed):
    _fields_ = [("x", i16), ("y", i16)]


class Way(Packed):
    _fields_ = [("has", u8), ("corner", u8), ("last", u8), ("first", Spot), ("end", Spot), ("then", Spot)]


class Speech(Packed):
    _fields_ = [("id", u16), ("by", u16), ("who", u8), ("heard", u8), ("part", u8), ("text", u16), ("left", u16)]


class State(Packed):
    """`State` of rules.h."""

    _fields_ = [
        ("hero", u8), ("room", u8), ("fresh", u8), ("ended", u8),
        ("room_", u8 * ACTORS), ("facing", u8 * ACTORS), ("at", Spot * ACTORS), ("shown", u8 * ACTORS), ("shown_time", u16 * ACTORS),
        ("stride", u32 * ACTORS), ("walk", u16 * ACTORS), ("walk_by", u16 * ACTORS), ("arrive", u8 * ACTORS), ("way", Way * ACTORS),
        ("from_", Spot * ACTORS), ("along", Spot * ACTORS), ("far", u16 * ACTORS), ("pace", u16 * ACTORS), ("gone", u32 * ACTORS),
        ("clip", u16 * ACTORS), ("clip_by", u16 * ACTORS), ("clip_name", u8 * ACTORS), ("clip_hold", u8 * ACTORS),
        ("clip_time", u16 * ACTORS), ("clip_length", u16 * ACTORS), ("states", u8 * 64), ("hidden", u8 * 64), ("items", u8 * 32),
        ("held", u8), ("vars", u32 * 64), ("memories", u8 * 128), ("used", u8 * 32), ("visited", u32),
        ("id", u16 * THREADS), ("wait", u16 * THREADS), ("kind", u8 * THREADS), ("name", u8 * THREADS), ("deep", u8 * THREADS),
        ("why", u8 * THREADS), ("who", u8 * THREADS), ("what", u8 * (THREADS * FRAMES)), ("flags", u8 * (THREADS * FRAMES)),
        ("at_l", u8 * (THREADS * FRAMES)), ("at_h", u8 * (THREADS * FRAMES)),
        ("act", u8 * 15), ("choice", u8 * 16), ("choices", u8), ("speech", Speech * ACTORS), ("speaking", u8), ("next", u16),
        ("random", ctypes.c_uint64), ("look", u8),
    ]  # fmt: skip

    def holds(self, t):
        frames = range(t * FRAMES, t * FRAMES + self.deep[t])
        return any(self.flags[f] & 6 or self.what[f] == 1 for f in frames)

    def choosing(self):
        return any(self.id[t] and self.why[t] == 6 for t in range(THREADS))

    def busy(self):
        if self.ended or self.choosing():
            return False
        return any(self.id[t] and (self.kind[t] == 1 or self.holds(t)) for t in range(THREADS)) or self.walk[self.hero] != 0

    def talks(self):
        return any(self.speech[i].heard for i in range(self.speaking))


def come_up(vice, at):
    """Waits until the player is in memory and shows its first page."""
    since = time.time()
    # A story in several languages opens the language page (7) first; the title page (1) comes after a language is chosen.
    while vice.peek(0x314, 2) != struct.pack("<H", at["irq"]) or vice.peek(at["page"], 1) not in (b"\1", b"\7") or vice.peek(at["nx_ready"], 1) != b"\0":
        if time.time() - since > 60:
            irq, page, ready = vice.peek(0x314, 2), vice.peek(at["page"], 1), vice.peek(at["nx_ready"], 1)
            hero, room, fresh, ended = vice.peek(at["s"], 4)  # the first bytes of State: hero, room, fresh, ended
            raise Fault(
                f"the player does not come up: irq vector {struct.unpack('<H', irq)[0]:04x} (want {at['irq']:04x}), page {page[0]} (want 1 or 7), "
                f"nx_ready {ready[0]} (want 0), room {room}, fresh {fresh}, ended {ended}"
            )
        vice.go()
        time.sleep(0.02)


class Player:
    def __init__(self, vice, symbols, out):
        self.v, self.at, self.out = vice, symbols, out
        self.walked = []
        self.look()

    def byte(self, name):
        return self.v.peek(self.at[name], 1)[0]

    def word(self, name):
        return int.from_bytes(self.v.peek(self.at[name], 2), "little")

    def look(self):
        self.s = State.from_buffer_copy(self.v.peek(self.at["s"], ctypes.sizeof(State)))
        self.ticks, self.pictures = self.word("ticks"), self.word("pictures")
        over = self.v.peek(self.at["over"], 10)
        self.what, self.nr, self.thing = over[6], over[7], over[8] | over[9] << 8
        self.wide = self.byte("wide")
        self.left = self.byte("r_left") if self.wide else self.word("left")

    def wait(self, until, most, why):
        """Lets it run until something is true; `most` in ticks. A machine that stands still is noticed by the clock."""
        begin, since = self.word("ticks"), time.time()
        while True:
            self.look()
            if until():
                return
            passed = (self.ticks - begin) & 0xFFFF
            if passed > most:
                raise Fault(f"waited {passed} ticks for {why}")
            if time.time() - since > 60:
                raise Fault(f"waited a minute for {why}, {passed} ticks went by")
            self.v.go()
            time.sleep(0.004)

    def dump(self):
        """What keeps the story busy, for a calm that does not come to rest: threads, walks, speech, fades."""
        s, out = self.s, []
        for t in range(THREADS):
            if s.id[t]:
                f = range(t * FRAMES, t * FRAMES + s.deep[t])
                out.append(f"thread {t} id {s.id[t]} kind {s.kind[t]} why {s.why[t]} wait {s.wait[t]} holds {s.holds(t)} "
                           f"frames {[(s.flags[i], s.what[i]) for i in f]}")
        out.append(f"hero {s.hero} walk {list(s.walk)} clip {list(s.clip)} clip_time {list(s.clip_time)} "
                   f"clip_length {list(s.clip_length)} speaking {s.speaking} ended {s.ended} choosing {s.choosing()}")
        return "\n".join(out)

    def run(self, ticks):
        begin = self.word("ticks")
        self.wait(lambda: (self.ticks - begin) & 0xFFFF >= ticks, ticks + 3000, f"{ticks} ticks")

    def press(self, kind, x=None, y=None):
        if x is not None:
            self.point(x, y)
        x = self.word("mouse_x")
        y = self.byte("mouse_y")
        i = self.byte("pr_in")
        for name, value in (("pr_kind", kind), ("pr_x", x & 255), ("pr_xh", x >> 8), ("pr_y", y), ("pr_left", self.left & 255)):
            self.v.poke(self.at[name] + i, [value])
        self.v.poke(self.at["pr_in"], [(i + 1) & 7])
        before = self.pictures
        self.wait(lambda: self.byte("pr_out") == self.byte("pr_in"), 600, "a click to be seen")
        before = self.pictures
        self.wait(lambda: self.pictures != before and self.pictures != (before + 1) & 0xFFFF, 600, "a picture")

    def point(self, x, y):
        self.v.poke(self.at["mouse_x"], [x & 255, x >> 8, y])
        before = self.pictures
        self.wait(lambda: (self.pictures - before) & 0xFFFF > 2, 600, "the pointer")

    def people(self):
        """How many of a hundred dots of each half of each person are on the screen as they should be: [[upper, lower], ...]. VICE's picture
        may lie a line too high, with everything in it."""
        nx = bytearray(self.v.peek(self.at["nx"], 35))
        self.sides = 0, 320
        if self.wide:
            # The interrupt has them move, and the border hides both sides on the way.
            nx[0:6] = self.v.peek(self.at["r_x"], 6)
            nx[8] = self.byte("r_xh")
            if not self.byte("r_16") & 8:
                self.sides = 7, 311
        w, rows, _ = self.v.picture()
        xs = [nx[n] + (nx[8] >> (n + 1) & 1) * 256 for n in range(6)]
        people = dressed(self.v, xs, nx[6:8], nx[9], nx[10:16], nx[16:22], nx[22:28], nx[28:34], self.v.peek(0xD025, 2), changes_of(self.v, self.at["nx"] + 36))
        return max((self.fit(people, nx[9], rows, up) for up in (0, 1)), key=lambda have: sum(map(sum, have)))

    def fit(self, people, on, rows, up):
        out = []
        for i, halves in enumerate(people):
            if not on >> (1 + i * 3) & 1:
                continue
            have = []
            for half in halves:
                dots = [(x, y - up, c) for (x, y), c in half.items() if self.sides[0] <= x < self.sides[1] and up <= y < 144 + up]
                good = sum(rows[y][x] & 15 == c for x, y, c in dots)
                have.append(100 * good // max(len(dots), 1) if len(dots) > 20 else 100)
            out.append(have)
        return out

    def seen(self):
        """The people's dots must be on the screen. The pointer or somebody else may hide some, and what moves is between two pictures."""
        for _ in range(12):
            have = self.people()
            if all(h >= 60 for halves in have for h in halves):
                return have
            self.run(3)
        raise Fault(f"people are not on the screen as they should be: {have} of 100 dots, upper and lower halves")

    def cell(self, nr):
        """A click on a thing in the satchel."""
        have = list(self.s.items[: self.s.held])
        if nr not in have:
            raise Fault(f"the satchel has no thing {nr}")
        at = have.index(nr)
        for _ in range(5):
            first = self.byte("cell")
            if first <= at < first + 8:
                break
            self.press(1, 305, 188 if at < first else 196)
        at -= first
        self.press(1, 80 + at // 4 * 112, 172 + at % 4 * 8)

    def nearer(self, x):
        """Walks towards a place that is not in sight."""
        for y in (138, 130, 120):
            sx = 316 if x > self.left + 160 else 3
            self.point(sx, y)
            if self.thing == 0xFFFF:
                self.press(1)
                break
        self.wait(lambda: not self.s.busy(), 1500, "the hero to stand")

    def shift(self, thing):
        """So much more to the right are things of a far layer that lags behind when the room scrolls."""
        far = 0
        if self.wide and thing < 64:
            far = self.v.peek(self.at["far_set"] + thing // 8, 1)[0] >> thing % 8 & 1
        return (((self.left + 6) >> 2) - 1) * 2 if far else 0

    def act(self, verb, thing, item, dots):
        of = dots
        for tries in range(8):
            self.look()
            dots = [(x + self.shift(thing), y) for x, y in of]
            if thing >> 8 == 2:
                a = self.s.at[thing & 255]
                dots = [((a.x >> 4) + dx, (a.y >> 4) - dy) for dy in (30, 45, 20, 10, 55) for dx in (0, 6, -6)]
            if thing >> 8 != 1 and not any(4 < x - self.left < 316 for x, _ in dots):
                self.nearer(dots[0][0])
                continue
            # The verb is taken only while the hero stands: the orders have no calm after a click, so it may still be walking.
            self.wait(lambda: not self.s.busy(), 3000, "the hero to stand before a verb")
            if verb and not item:
                # A click on the verb can be dropped (order 51 of the xmas test): it is tried again, a few frames apart.
                for _ in range(3):
                    if self.byte("verb") == verb - 1:
                        break
                    self.press(1, 20, 172 + (verb - 1) * 8)
                    self.run(30)
                if self.byte("verb") != verb - 1:
                    raise Fault("the verb was not taken")
            if item:
                # As for the verb: a click on the satchel can be dropped (order 92 of the xmas test), so it is tried again.
                for _ in range(3):
                    if self.byte("held_item") == item - 1:
                        break
                    self.cell(item - 1)
                    self.run(30)
                if self.byte("held_item") != item - 1:
                    raise Fault("the thing did not come into the hand")
            if thing >> 8 == 1:
                return self.cell(thing & 255)
            for x, y in dots:
                if 4 < x - self.left < 316:
                    self.point(x - self.left, min(y * 4 // 5, 143))
                    if self.thing == thing:
                        return self.press(1)
            # Somebody is in the way.
            self.press(2)
            self.nearer(self.left + (0 if tries % 2 else 319))
        raise Fault("the thing can not be found")

    def row(self, what):
        # A page has its number a little before it has its rows.
        self.wait(lambda: self.byte("row_count"), 600, "the rows")
        for _ in range(4):
            raw = self.v.peek(self.at["rows"], 24 * 7)
            rows = [(raw[i * 7 + 4], raw[i * 7 + 6]) for i in range(self.byte("row_count"))]
            first = self.byte("row_first")
            end = min(first + 6, len(rows))
            while end < len(rows) and end > first + 1 and rows[end][0]:
                end -= 1
            for i in range(first, end):
                if rows[i][1] == what:
                    return self.press(1, 60 + i, 156 + (i - first) * 8)
            self.press(1, 308, 196)
        raise Fault(f"no row does {what}")

    def order(self, words):
        what, *rest = words.split()
        n = [int(w) if w.lstrip("-").isdigit() else w for w in rest]
        if what == "run":
            self.run(n[0])
        elif what == "page":
            self.wait(lambda: self.byte("page") == n[0] and (n[0] or self.byte("level") == 0), 9000, f"page {n[0]}")
        elif what == "calm":
            begin = self.ticks, self.pictures
            try:
                self.wait(lambda: not self.s.busy(), n[0], "the story to rest")
            except Fault as e:
                raise Fault(f"{e}\n{self.dump()}") from None
            self.wait(lambda: self.byte("level") == 0 and self.byte("choice_count") == (self.s.choices if self.s.choosing() else 0) or self.s.ended, 600, "the light")
            self.walked.append(((self.ticks - begin[0]) & 0xFFFF, (self.pictures - begin[1]) & 0xFFFF))
        elif what == "talking":
            self.wait(self.s_talks, 1500, "a word")
        elif what == "act":
            self.act(n[0], n[1], n[2], list(zip(n[3::2], n[4::2])))
        elif what == "choose":
            if self.byte("choice_count") != n[1]:
                raise Fault(f"there are {self.byte('choice_count')} things to say")
            # A click on something that has just come under a mouse at rest does not count.
            self.run(80)
            self.row(n[0])
        elif what == "row":
            self.row(n[0])
        elif what == "go":
            self.press(1, n[0] - self.left, n[1] * 4 // 5)
        elif what == "key":
            self.press({40: 61, 45: 64}.get(n[0], n[0]) + 2)
        elif what == "save":
            for i in range(n[0]):
                self.press(7 + 2)
                self.run(40)
                self.look()
            self.kept = {f: bytes(getattr(self.s, f)) for f in ("at", "items", "states", "hidden", "vars", "memories", "room_", "facing")}
        elif what == "load":
            before = bytes(self.s.at)
            self.press(4 + 2)
            self.run(40)
            self.look()
            other = [f for f, b in self.kept.items() if bytes(getattr(self.s, f)) != b]
            if other or before == self.kept["at"]:
                raise Fault(f"not as it was saved: {other}, or nobody had moved")
        elif what == "is":
            have = [self.s.room, *self.s.items[: self.s.held]]
            if have != n:
                raise Fault(f"not as on the PC: room and satchel {have}")
        elif what == "picture":
            (self.out / f"{n[0]}.png").write_bytes(png(*self.v.picture()))
            print(n[0], "people", self.seen())
        else:
            raise Fault("no such order")

    def s_talks(self):
        return self.s.talks()


def main():
    crt, symbols, orders, out = map(pathlib.Path, sys.argv[1:5])
    out.mkdir(exist_ok=True, parents=True)
    folder = pathlib.Path("roms").absolute()
    folder.mkdir(exist_ok=True)
    roms(folder)
    at = addresses(symbols)
    vice = Vice(crt.absolute(), folder, system="-ntsc" if "ntsc" in sys.argv[5:] else "-pal")
    begin, done, nr, line = time.time(), 0, 0, ""
    p = None
    try:
        come_up(vice, at)
        p = Player(vice, at, out)
        for nr, line in enumerate(orders.read_text().splitlines(), 1):
            if line and not line.startswith("#"):
                p.order(line)
                done += 1
            elif line:
                step = line
        ticks, pictures = sum(w[0] for w in p.walked), sum(w[1] for w in p.walked)
        if not p.s.ended:
            raise Fault("not at the end")
        print(f"The whole story, {done} orders in {time.time() - begin:.0f} s. {pictures * 50 / max(ticks, 1):.1f} pictures a second while something happens.")
    except (Fault, OSError) as e:
        print(f"Order {nr}, `{line}`: {e}")
        if p:
            s = p.s
            names = ("page", "level", "verb", "held_item", "cell", "bank_shown", "pr_in", "pr_out", "nx_ready", "event", "is_pal")
            try:
                more = ", ".join(f"{n} {p.byte(n)}" for n in names if n in at)
                print(f"ticks {p.ticks}, pictures {p.pictures}, room {s.room}, over {p.what} {p.nr} {p.thing:x}, left {p.left}, ended {s.ended}, speaking {s.speaking}, hero at {s.at[s.hero].x >> 4} {s.at[s.hero].y >> 4}, {more}")
                spots = []
                for _ in range(12):
                    spots.append(vice.registers())
                    vice.go()
                    time.sleep(0.003)
                print("PC A X Y SP:", " ".join(spots))
                print("stack", vice.peek(0x1C0, 64).hex(), "ports", vice.peek(0, 2).hex(), "zp", vice.peek(0x22, 64).hex())
                print("$0314", vice.peek(0x314, 6).hex(), "$0800", vice.peek(0x800, 24).hex(), "$FF40", vice.peek(0xFF40, 32).hex(), "VIC", vice.peek(0xD010, 24).hex())
                (out / "99-fault.png").write_bytes(png(*vice.picture()))
            except (Fault, OSError) as e:
                print(e)
        return 1
    finally:
        vice.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
