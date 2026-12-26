"""Builds the scroll prototype, an EasyFlash cartridge: python make.py FOLDER_OF_LLVM_MOS OUT [--look]

Needs Python with numpy and Pillow, and llvm-mos (used: 23.4.0). OUT gets scroll.crt, scroll.sym, and expect.npz with what the screen must
show, for test.py. --look: pictures of the room as well."""

import pathlib
import subprocess
import sys

import numpy as np

import art

HERE = pathlib.Path(__file__).resolve().parent
BANK = 0x4000
SPRITES, FIRST = 2, 3
PARTS = 7
CAMERAS = art.COLS - 39


def modal(pictures):
    """For each byte the value that it has most often while its column can be seen."""
    out = np.zeros_like(pictures[0])
    for col in range(art.COLS):
        seen = np.stack([pictures[n][:, col] for n in range(len(pictures)) if n // 2 <= col <= n // 2 + 39])
        for i in np.ndindex(out.shape[0], 8):
            out[i[0], col, i[1]] = np.bincount(seen[:, i[0], i[1]]).argmax()
    return out


def program(olds, new, base, cell=8):
    """6502 code that makes `new` of any of `olds`: lda #, then sta for each place with this value. `cell` bytes lie behind each other."""
    new = new.reshape(art.ROWS, 40, cell)
    out = b""
    where = np.any([old.reshape(new.shape) != new for old in olds], axis=0)
    for value in np.unique(new[where]):
        out += bytes([0xA9, value])
        for r, c, i in np.argwhere(where & (new == value)):
            out += bytes([0x8D]) + int(base + (r * 40 + c) * cell + i).to_bytes(2, "little")
    return out + b"\x60"


def copies(cells, source, stride, base):
    """6502 code in at most PARTS parts that copies these cells of 8 bytes: runs of them, cut into pieces of 16, 8, 4, 2 and 1 cells; pieces
    of the same size share a loop."""
    pieces = {16: [], 8: [], 4: [], 2: [], 1: []}
    for r in range(art.ROWS):
        c = 0
        while c < 40:
            if not cells[r, c]:
                c += 1
                continue
            size = next(n for n in pieces if c + n <= 40 and cells[r, c : c + n].all())
            pieces[size].append((source + r * stride + c * 8, base + r * 320 + c * 8))
            c += size
    loops = []
    for size, some in pieces.items():
        most = {16: 3, 8: 6, 4: 12}.get(size, 20)
        for i in range(0, len(some), most):
            body = b"".join(b"\xbd" + a.to_bytes(2, "little") + b"\x9d" + b.to_bytes(2, "little") for a, b in some[i : i + most])
            loops.append((size * 8 * (9 * len(body) // 6 + 5), bytes([0xA2, size * 8 - 1]) + body + bytes([0xCA, 0x10, 253 - len(body)])))
    whole, done, parts = sum(n for n, _ in loops), 0, [b""] * PARTS
    for n, code in loops:
        parts[min(PARTS - 1, int((done + n / 2) * PARTS / whole))] += code
        done += n
    return [p + b"\x60" for p in parts if p]


def run(code, memory, rom):
    """Does what these programs do, as a check; how many steps of the processor it takes, without what the chip steals."""
    at = steps = a = 0
    while True:
        op, where = code[at], int.from_bytes(code[at + 1 : at + 3], "little")
        if op == 0x60:
            assert at == len(code) - 1
            return steps + 6
        if op == 0xA9:
            a, at, steps = code[at + 1], at + 2, steps + 2
        elif op == 0x8D:
            memory[where] = a
            at, steps = at + 3, steps + 4
        else:
            assert op == 0xA2
            n, at, pairs = code[at + 1] + 1, at + 2, 0
            while code[at] == 0xBD:
                a, b = (int.from_bytes(code[at + i : at + i + 2], "little") for i in (1, 4))
                assert code[at + 3] == 0x9D and a + n <= 0xC000
                memory[b : b + n] = rom[a : a + n]
                steps += 9 * n + max(0, (a & 255) + n - 256)
                at, pairs = at + 6, pairs + 1
            assert code[at : at + 2] == b"\xca\x10" and at + 3 + code[at + 2] - 256 == at - 6 * pairs
            at, steps = at + 3, steps + 5 * n + 1


def slabs(dots, states, first):
    """Banks with the dots of some columns each, and the programs that bring one of these columns into its bitmap. dots: 18 x 80 x 8;
    states[c]: all that the bitmap may hold when column c was in it. The last results: steps for each column, and bytes of programs."""
    for per in range(16, 0, -1):
        stride, banks, at = (39 + per) * 8, [], {"bank": [], "dots": [], "lists": []}
        steps, size = [], 0
        for begin in range(0, CAMERAS, per):
            part = np.zeros((art.ROWS, 39 + per, 8), np.uint8)
            some = dots[:, begin : begin + 39 + per]
            part[:, : some.shape[1]] = some
            mine = range(begin, min(begin + per, CAMERAS))
            lists, code = b"", b""
            code_at = 0x8000 + part.size + 32 * len(mine)
            for c in mine:
                new, base = dots[:, c : c + 40], 0xA000 if c & 1 else 0xE000
                at["bank"].append(first + len(banks))
                at["dots"].append(0x8000 + (c - begin) * 8)
                at["lists"].append(0x8000 + part.size + 32 * (c - begin))
                for old in (c - 2, c + 2):
                    # Whatever it holds, a mixture of both columns too: afterwards it is column c.
                    may = [new, *states[c], *(states[old] if 0 <= old < CAMERAS else [])]
                    parts = copies(np.any([(m != new).any(-1) for m in may], axis=0), at["dots"][-1], stride, base)
                    for p in parts:
                        lists += (code_at + len(code) & 0xFFFF).to_bytes(2, "little")
                        code += p
                    lists += bytes(16 - 2 * len(parts))
                    memory = np.zeros(0x10000, np.uint8)
                    rom = np.concatenate([memory[:0x8000], part.flatten(), memory[:BANK]])
                    mixture = np.random.default_rng(c).integers(0, len(may), new.shape)
                    memory[base : base + new.size] = np.choose(mixture, may).flatten()
                    if 0 <= old < CAMERAS:
                        steps.append([run(p, memory, rom) for p in parts])
                    else:
                        [run(p, memory, rom) for p in parts]
                    assert (memory[base : base + new.size] == new.flatten()).all()
            size += len(lists) + len(code)
            banks.append(part.tobytes() + lists + code)
            if len(banks[-1]) > BANK:
                break
        else:
            return banks, stride, at, steps, size
    raise AssertionError("one column does not fit into a bank")


def crt(banks):
    out = b"C64 CARTRIDGE   " + (0x40).to_bytes(4, "big") + bytes([1, 0, 0, 32, 1, 0]) + bytes(6) + b"ADVENTUREBEVY SCROLL TEST".ljust(32, b"\0")
    for nr, bank in enumerate(banks):
        bank = bank.ljust(BANK, b"\xff")
        for half in range(2):
            part = bank[half * 0x2000 :][:0x2000]
            if part.strip(b"\xff"):
                out += b"CHIP" + (0x2010).to_bytes(4, "big") + b"".join(w.to_bytes(2, "big") for w in (2, nr, 0x8000 + half * 0x2000, 0x2000)) + part
    return out


def lines(name, kind, values):
    values = [int(v) for v in values]
    return f"{name}:\n" + "".join(f"\t.{kind} " + ", ".join(map(str, values[i : i + 16])) + "\n" for i in range(0, len(values), 16))


def main(mos, out, look):
    out.mkdir(parents=True, exist_ok=True)
    room = art.Room(art.far_layer())
    two, third = room.colours()
    pictures = [room.bytes(n) for n in range(2 * CAMERAS)]
    middle = modal(pictures)

    # Two pictures of the room: without the far layer's movement, and one over which the far layer is written.
    see = lambda p, c: p[:, c : c + 40]
    plain, stride, plain_at, plain_steps, plain_size = slabs(pictures[0], [[see(pictures[0], c)] for c in range(CAMERAS)], FIRST)
    every = [[see(middle, c), see(pictures[2 * c], c), see(pictures[2 * c + 1], c)] for c in range(CAMERAS)]
    bare, far_stride, far_at, far_steps, far_size = slabs(middle, every, FIRST + len(plain))
    assert stride == far_stride

    # For each column six programs: see scroll.s.
    first = FIRST + len(plain) + len(bare)
    codes, tail, at, bank_of, sizes = [], b"", [], [], np.zeros((CAMERAS, 6), int)
    for c in range(CAMERAS):
        a, b, m = every[c][1], every[c][2], every[c][0]
        dots_at, screen = (0xA000, 0x8C00) if c & 1 else (0xE000, 0xCC00)
        near = lambda p, d: [see(p, k) for k in (c - d, c + d) if 0 <= k < CAMERAS]
        for i, code in enumerate((
            program([m], a, dots_at), program([m], b, dots_at), program([a], b, dots_at), program([b], a, dots_at),
            program(near(two, 2), see(two, c), screen, 1), program(near(third, 1), see(third, c), 0xD800, 1),
        )):  # fmt: skip
            if len(tail) + len(code) > BANK:
                codes.append(tail)
                tail = b""
            at.append(0x8000 + len(tail))
            bank_of.append(first + len(codes))
            sizes[c, i] = len(code)
            tail += code
        for t in at, bank_of:
            t += [0, 0]  # the tables have eight places for each column
    codes.append(tail)

    # Panel and people.
    text = [(10, 3, "speed, 1 to 5"), (10, 4, "frames a step"), (10, 5, "frames late"), (10, 6, "time left, %"), (10, 2, "A D: walk  space: alone  P: far layer")]
    dots, colours = art.panel(text)
    home = dots.tobytes() + colours.tobytes()
    panel_colours = 0x8000 + dots.size
    ida, aksel = art.people("ida", ["walk_side", "stand_side"]), art.people("aksel", ["stand_side", "talk_side"])
    poses = ida["walk_side", 0] + ida["walk_side", 1] + ida["stand_side", 0][:1] + ida["stand_side", 1][:1]
    # Aksel looks to the left.
    others = aksel["stand_side", 1][:1] + aksel["talk_side", 1][:1]
    pose_at = []
    for p, _ in poses + others:
        pose_at.append(0x8000 + len(home))
        home += p.tobytes()
    arrow = [0x80, 0xC0, 0xE0, 0xF0, 0xF8, 0xFC, 0xFE, 0xF8, 0xD8, 0x8C, 0x0C]
    a, b = bytearray(64), bytearray(64)
    for r, bits in enumerate(arrow):
        w = bits << 7
        rim = w | w << 1 | w >> 1
        a[r * 3 + 3], a[r * 3 + 4] = w >> 8 & 255, w & 255
        for k in range(3):
            b[(r + k) * 3] |= rim >> 8 & 255
            b[(r + k) * 3 + 1] |= rim & 255
    pointer_at = 0x8000 + len(home)
    home += bytes(a + b)
    colours_at = 0x8000 + len(home)
    home += two.tobytes() + third.tobytes()

    # The numbers end at column 28 of rows 3 to 6 of the panel, thus in rows 21 to 24 of the screen.
    inc = {
        "SPRITES_IN": SPRITES, "SCREEN_AT": colours_at, "COLOUR_AT": colours_at + two.size, "COLUMNS": art.COLS, "STRIDE": stride, "PROGRAMS": len(at),
        "PANEL_AT": 0x8000, "PANEL_COLOURS": panel_colours, "AKSEL_AT": pose_at[18], "POINTER_AT": pointer_at,
        "PANEL_NUMBERS": 0xE000 + 21 * 320 + 30 * 8,
    }  # fmt: skip
    (out / "gen.inc").write_text("".join(f"{k} = {v}\n" for k, v in inc.items()))
    six = lambda p: [p[i * 64 + 63] for i in range(6)]
    (out / "gen.s").write_text(
        lines("prog_bank", "byte", bank_of) + lines("prog_lo", "byte", [p & 255 for p in at]) + lines("prog_hi", "byte", [p >> 8 for p in at])
        + "".join(
            lines(f"{name}_bank", "byte", t["bank"])
            + "".join(lines(f"{name}_{k}_lo", "byte", [p & 255 for p in t[k]]) + lines(f"{name}_{k}_hi", "byte", [p >> 8 for p in t[k]]) for k in ("dots", "lists"))
            for name, t in (("plain", plain_at), ("far", far_at))
        )
        + lines("pose_lo", "byte", [p & 255 for p in pose_at]) + lines("pose_hi", "byte", [p >> 8 for p in pose_at])
        + lines("pose_dx", "byte", [p[1][0] & 255 for p in poses]) + lines("aksel_dx", "byte", [p[1][0] & 255 for p in others])
        + lines("pose_colours", "byte", [c for p in poses + others for c in six(p[0])]) + lines("digits", "byte", art.digits()[:10].flatten())
    )  # fmt: skip

    tool = lambda n: str(next(p for p in (mos / "bin" / n, mos / "bin" / f"{n}.exe") if p.exists()))
    subprocess.run([tool("clang"), "--target=mos", "-c", f"-I{out}", str(HERE / "scroll.s"), "-o", str(out / "scroll.o")], check=True)
    subprocess.run([tool("ld.lld"), "-T", str(HERE / "link.ld"), str(out / "scroll.o"), "-o", str(out / "scroll.raw")], check=True)
    sym = subprocess.run([tool("llvm-nm"), str(out / "scroll.raw.elf")], check=True, capture_output=True, text=True).stdout
    (out / "scroll.sym").write_text(sym)
    ends = {p[2]: int(p[0], 16) for p in map(str.split, sym.splitlines()) if len(p) == 3}
    raw = (out / "scroll.raw").read_bytes()
    assert len(raw) == 0x2000 + 0x6000, len(raw)
    boot, memory = raw[:0x2000], raw[0x2000:]
    assert max(map(len, [home, *codes])) <= BANK
    banks = [memory[:0x2000] + boot, memory[0x2000:], home, *plain, *bare, *codes]
    image = crt(banks)
    (out / "scroll.crt").write_bytes(image)

    np.savez_compressed(
        out / "expect.npz", seen=np.stack([room.seen(n) for n in range(2 * CAMERAS)]), panel=dots, panel_ink=colours >> 4,
        poses=np.stack([p[0] for p in poses + others]), dx=[p[1][0] for p in poses + others],
    )  # fmt: skip
    print(f"program {ends['__low_end'] - 0x800} bytes; {len(banks)} banks, {len(image)} bytes; {len(plain)} banks of dots, {stride // 8 - 39} columns in each")
    for name, steps, size in ("without far layer", plain_steps, plain_size), ("with it", far_steps, far_size):
        all_of = [sum(s) for s in steps]
        print(f"dots {name}: {size} bytes of programs, {np.mean(all_of):.0f} steps a column, at most {max(all_of)}, a part at most {max(map(max, steps))}")
    for i, name in (slice(0, 2), "far layer, written over"), (slice(2, 4), "far layer, moved"), (4, "screen"), (5, "colour RAM"):
        part = sizes[:, i]
        print(f"{name}: {part.sum()} bytes, a program {part.mean():.0f}, at most {part.max()}")
    print(f"{len(room.clash)} of {art.ROWS * art.COLS} cells lack one of the far layer's colours")
    if look:
        art.show(room.seen(0), out / "room-left.png")
        art.show(room.seen(81), out / "room-right.png")


main(pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]).resolve(), "--look" in sys.argv)
