"""How much of the machine's time does the real game need? python real.py CARTRIDGE.crt PLAYER.sym pal|ntsc

It waits for each picture in one small loop, `wait_picture` in ../player/ui.c. In a copy of the cartridge this loop also counts: what is not
counted there the game needs. Both files are those of the c64 workflow; the story is Christmas, whose first room is the square."""

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "test"))
from drive import Player, Vice, come_up, roms  # noqa: E402

COUNT = 0xCBF8  # in what the player leaves free
STEPS = 14  # of the processor, for each time round


def patched(crt, ready):
    """The loop is ldx nx_ready, bne -4, rts."""
    loop, out, at, done = bytes([0xA6, ready, 0xD0, 0xFC, 0x60]), bytearray(crt), 0x40, 0
    while at < len(crt):
        size, _, _, load, length = struct.unpack(">IHHHH", crt[at + 4 : at + 16])
        chip = crt[at + 16 : at + 16 + length]
        i = chip.find(loop)
        if i >= 0:
            free = len(chip) - 40
            assert not any(chip[free:]), "no room for the counting loop"
            here = load + free
            low, high = COUNT.to_bytes(2, "little"), (COUNT + 1).to_bytes(2, "little")
            code = bytes([0xA6, ready, 0xF0, 11, 0xEE, *low, 0xD0, 0xF7, 0xEE, *high, 0x4C, *here.to_bytes(2, "little"), 0x60])
            out[at + 16 + free : at + 16 + free + len(code)] = code
            out[at + 16 + i : at + 16 + i + 3] = bytes([0x4C, *here.to_bytes(2, "little")])
            done += 1
        at += size
    assert done == 1 and len(out) == len(crt), f"{done} loops"
    return bytes(out)


def main():
    crt, symbols, tv = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), sys.argv[3]
    folder = pathlib.Path("real").absolute()
    folder.mkdir(exist_ok=True)
    roms(folder)
    at = {p[2]: int(p[0], 16) & 0xFFFF for p in map(str.split, symbols.read_text().splitlines()) if len(p) == 3}
    (folder / "counts.crt").write_bytes(patched(crt.read_bytes(), at["nx_ready"]))
    v = Vice(folder / "counts.crt", folder, system=f"-{tv}")
    # A tick is a 50th of a second on both.
    tick = (985248 if tv == "pal" else 1022727) / 50
    count = lambda: int.from_bytes(v.peek(COUNT, 2), "little")
    try:
        come_up(v, at)
        p = Player(v, at, folder)
        for line in ("page 7", "row 208", "page 1", "run 60", "row 200", "page 0", "run 340", "calm 6000"):
            p.order(line)

        def measure(name, going):
            """Short pieces, as the counter has 16 bits; the longest calm part of them counts."""
            p.look()
            ticks = pictures = waited = 0
            left = p.left
            while going() and ticks < 200:
                t, n, c = p.word("ticks"), p.word("pictures"), count()
                p.run(10)
                t, n, c = p.word("ticks") - t & 0xFFFF, p.word("pictures") - n & 0xFFFF, count() - c & 0xFFFF
                ticks, pictures, waited = ticks + t, pictures + n, waited + c
                p.look()
            if ticks:
                need = 1 - waited * STEPS / (ticks * tick)
                print(f"{tv}, {name}: {ticks} ticks, {pictures * 50 / ticks:.1f} pictures a second, needs {need:.1%} of the time (waited {waited} rounds), "
                      f"{need * ticks * tick / max(pictures, 1):.0f} steps of the processor a picture; the room moved by {p.left - left} dots", flush=True)

        hero = lambda: (p.s.at[p.s.hero].x >> 4, p.s.at[p.s.hero].y >> 4)
        measure("standing", lambda: True)
        for x in (300, 10, 300):
            p.look()
            y = hero()[1]
            p.press(1, x, y * 4 // 5)
            p.look()
            measure(f"walking from {hero()[0]} to {p.left + x}", lambda: p.s.walk[p.s.hero] != 0)
            p.wait(lambda: not p.s.busy(), 1500, "the hero to stand")
        # Does the loop count at all? Now and then it is told that the picture has not been taken yet.
        before = count()
        for _ in range(60):
            v.poke(at["nx_ready"], [1])
            p.run(3)
        waits = count() - before & 0xFFFF
        print(f"{tv}, for comparison: when it has to wait, the loop counts {waits}", flush=True)
        assert waits, "the counting loop does not count"
    finally:
        v.close()


main()
