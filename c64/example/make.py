"""Builds the example: `python c64/example/make.py <folder of llvm-mos> [folder]` writes example/example.crt, which any EasyFlash or emulator plays.

--check: also the two that test.py asks more of. With each come its symbols and what should be seen."""

import pathlib
import subprocess
import sys

here = pathlib.Path(__file__).resolve().parent
sys.path.append(str(here.parent / "test"))
from mos import Mos  # noqa: E402

args = [a for a in sys.argv[1:] if a != "--check"]
mos, out = Mos(args[0]), pathlib.Path(args[1] if len(args) > 1 else here / "build").resolve()
run, player = here.parent / "run", here / "player"
ALL = [run / "start/boot.s", player / "parts.S", run / "math/math.s", player / "main.c", player / "figures.c"]
MORE = [run / "scroll/scroll.s", run / "sound/sound.s", run / "flash/flash.s", player / "room.c", player / "games.c"]


def cartridge(name, sources, flags):
    image = mos.build(sources, [*flags, f"-I{run}", f"-I{player}"], player / "link.ld", out / name / "image")
    mos.symbols(out / name / "image")
    print(f"{name}: {len(image)} bytes", flush=True)
    raw = out / name / "image.raw"
    subprocess.run(["cargo", "run", "-q", "--manifest-path", here.parent / "Cargo.toml", "-p", "retro-c64-example", "--", raw, out / name], check=True)


cartridge("example", [*ALL, *MORE], [])
if "--check" in sys.argv:
    cartridge("all", [*ALL, *MORE, player / "check.c"], ["-DCHECK"])
    cartridge("plain", [*ALL, player / "check.c"], ["-DCHECK", "-DPLAIN"])
