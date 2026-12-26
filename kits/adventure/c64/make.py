"""Builds the player, player.bin, with llvm-mos (https://github.com/llvm-mos/llvm-mos-sdk). Only for changes of the player: the
finished one is in the repository, and `c64-pack` needs nothing else. CI builds it too and compares.

    python c64/make.py <folder of llvm-mos> [--check]

player.bin: 8 KB for the top of bank 0, 40 KB for the memory from $0800 on, 16 KB for bank 3 and 8 KB each
for the tops of banks 4, 5 and 6.
target-player/player.sym (not in the repository) has the addresses of everything, for tests that look into the memory."""

import pathlib
import subprocess
import sys

from calls import faults

here = pathlib.Path(__file__).resolve().parent
mos = pathlib.Path(sys.argv[1]) / "bin"
check = "--check" in sys.argv
player = here / "player"
out = here / "target-player"
out.mkdir(exist_ok=True)


def tool(name):
    found = [p for p in (mos / name, mos / f"{name}.bat", mos / f"{name}.exe") if p.exists()]
    return str(found[0]) if name != "mos-common-clang" or len(found) < 2 else str(mos / f"{name}.bat")


run = here.parents[2] / "c64/run"
sources = [str(p) for p in (run / "start/boot.s", player / "low.s", player / "irq.s", run / "scroll/scroll.s", run / "math/math.s", run / "flash/flash.s", run / "sound/sound.s",
                            *(player / n for n in ("low.c", "lines.c", "wide.c", "rules.c", "save.c", "sound.c", "ui.c")))]
flags = ["-Oz", "-flto", "-DSTORY_AT=0x8000", "-Wall", "-Wextra", f"-I{run}", f"-I{player}", "-nostartfiles", "-fno-ident", f"-T{player / 'link.ld'}", "-Wl,-Map,player.map", "-Wl,--emit-relocs"]
if subprocess.run([tool("mos-common-clang"), *flags, *sources, "-o", "player.raw"], cwd=out).returncode:
    sys.exit("not built")
raw = (out / "player.raw").read_bytes()
SIZES = {"boot": 0x2000, "low": 0x7800, "hidden": 0x2800, "ui": 0x4000, "cold": 0x2000, "click": 0x2000, "tables": 0x2000}
if len(raw) != sum(SIZES.values()):
    sys.exit(f"player.raw has {len(raw)} bytes")
wrong = faults(tool("llvm-objdump"), tool("llvm-nm"), out / "player.raw.elf")
if wrong:
    sys.exit("calls into a bank that is not in sight:\n" + "\n".join(wrong))
sym = subprocess.run([tool("llvm-nm"), "player.raw.elf"], cwd=out, check=True, capture_output=True, text=True).stdout
(out / "player.sym").write_text(sym)
at = {p[2]: int(p[0], 16) for p in (line.split() for line in sym.splitlines()) if len(p) == 3}
ends = {"low": 0x8000, "hidden": 0x28C00, "behind": 0x2A000, "ui": 0x3C000, "cold": 0x4C000, "click": 0x5C000, "tables": 0x6C000, "spare": 0xCC00}
print("free:", ", ".join(f"{name} {end - at[f'__{name}_end']}" for name, end in ends.items()))
image = raw
if check:
    if (here / "player.bin").read_bytes() != image:
        sys.exit("player.bin is not what these sources give: run make.py and commit it")
    print("player.bin is what the sources give")
else:
    (here / "player.bin").write_bytes(image)
    print(f"player.bin: {len(image)} bytes")
