#!/usr/bin/env python3
"""Builds the Amiga programs and the disk.

    python make.py code  a500 aga    Rust to assembler, into made/ (needs ir2c)
    python make.py disk              made/ to one disk for both, into the folder of --out (needs only as, ld and cargo);
                                     with --disks auto|N, --place FILE and --report FILE as amiga-pack reads them; with --hdf FILE
                                     no floppies, but a hard disk that starts by itself
    python make.py tools             what the editor needs to make disks by itself, into the folder of --out (as `disk`)
    python make.py check             whether made/ belongs to the sources as they are now
    python make.py stamp             the stamp that made/ has to carry, printed
    python make.py bare              the folder `bare` of rust-amiga, printed

How that is done, and the environment it needs (AMIGA_GCC, and for `code` AMIGA_RUST and AMIGA_IR2C), stands in bare/build.py of the
repository rust-amiga, which cargo fetches. made/ is kept in this repository, for a machine without ir2c.
"""
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

HOME = Path(__file__).resolve().parent
EXE = ".exe" if os.name == "nt" else ""


def bare():
    """The folder `bare` of rust-amiga, at the commit that Cargo.toml names: what every game without an operating system needs."""
    told = subprocess.run(["cargo", "metadata", "--locked", "--format-version", "1"], cwd=HOME, check=True, stdout=subprocess.PIPE).stdout
    return next(Path(p["manifest_path"]).parents[1] for p in json.loads(told)["packages"] if p["name"] == "amiga-bare")


sys.path.insert(0, str(bare()))
sys.dont_write_bytecode = True
from build import MACHINES, Game, run  # noqa: E402

# The plain programs, and the `hdf-` ones: the same sources with the `hdf` feature (started from a hard disk, where the disks are files), and the
# `two-` ones: with the `two` feature (the second disk is read from drive 1). The plain ones are one drive, as before.
GAME = Game(HOME, "amiga-game", "gannet", {
    f"{more and more + '-'}{machine}": (machine, (["aga"] if machine == "aga" else []) + ([more] if more else []))
    for more in ("", "hdf", "two") for machine in MACHINES
})
TARGET = GAME.target


def disk(out, options):
    """`options` are amiga-pack's own: --disks auto|N, --place FILE, --report FILE. With --hdf FILE the `hdf-` programs and the disks
    go to that file, the image of a hard disk, and there are no floppies. With --two (make.py's own, not
    amiga-pack's) the programs are the `two-` ones: the second disk is read from drive 1."""
    out.mkdir(parents=True, exist_ok=True)
    prefix = "hdf-" if "--hdf" in options else "two-" if "--two" in options else ""
    options = [o for o in options if o != "--two"]
    a500, aga = (GAME.program(prefix + m) for m in MACHINES)
    first = ["--launch", a500 / "launch.o"] if "--hdf" in options else ["--boot", a500 / "boot.o", "--out", out / "gannet.adf"]
    run("cargo", "run", "--release", "--locked", "-p", "amiga-pack", "-j", os.environ.get("AMIGA_JOBS", "2"), "--", "disk",
        "--a500", a500 / "game.elf", "--aga", aga / "game.elf", *first, *options, cwd=HOME)


def from_here(words):
    """The files named after --place, --report, --hdf and --story, as they are named from where make.py is called (amiga-pack runs in amiga/)."""
    return [str(Path(w).resolve()) if i and words[i - 1] in ("--place", "--report", "--hdf", "--story") else w for i, w in enumerate(words)]


def tools(out):
    out.mkdir(parents=True, exist_ok=True)
    for program in [way + machine for way in ("", "hdf-") for machine in MACHINES]:
        shutil.copy(GAME.program(program) / "game.elf", out / f"{program}.elf")
    for first in ("boot.o", "launch.o"):
        shutil.copy(TARGET / "disks/a500" / first, out)
    run("cargo", "build", "--release", "--locked", "-p", "amiga-pack", "-j", os.environ.get("AMIGA_JOBS", "2"), cwd=HOME)
    shutil.copy(TARGET / f"release/amiga-pack{EXE}", out)


def main():
    what, *names = sys.argv[1:] or ["help"]
    out = TARGET / "disks"
    if "--out" in names:
        at = names.index("--out")
        out = Path(names[at + 1]).resolve()
        del names[at:at + 2]
    options = from_here(names)
    if what == "disk":
        disk(out, options)
    elif what == "tools":
        tools(out)
    elif not GAME.main(what, names):
        sys.exit(__doc__)


main()
