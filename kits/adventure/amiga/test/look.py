#!/usr/bin/env python3
"""Starts the disk on emulated Amigas and keeps pictures. Only for GitHub: python look.py <look> <roms> <disks> <out> [names of tests]

The ROMs are AROS (free, AROS Public License), from the emulator's own sources; they are fetched for the test and never shipped."""
import os
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

# What every game needs for this is in rust-amiga, at the commit that this kit names.
sys.dont_write_bytecode = True
bare = subprocess.run([sys.executable, Path(__file__).resolve().parents[1] / "make.py", "bare"], check=True, stdout=subprocess.PIPE, text=True)
sys.path.insert(0, str(Path(bare.stdout.strip()) / "test"))
import emulate  # noqa: E402

# Name of the test, machine, ROM, more fast memory in KB, orders, and the disk if it is not that of the first game. The first game is on
# as many disks as it needs (gannet.adf, or gannet-1.adf, gannet-2.adf ...); with more than one, the player of look.cpp changes them
# when the game asks.
# This AROS does not start on 1 MB, so the A500 gets 2 MB more; our boot block puts the game into the slow memory all the same.
# The older AROS starts on 1 MB, but takes half of it: there the game must say that it is not enough.
TRIES = [
    ("a500", "a500", "aros-20260820", 2048, "whole"),
    ("aga", "aga", "aros-20260820", 0, "whole"),
    ("a500-more", "a500", "aros-20260820", 2048, "proof.txt"),
    ("aga-more", "aga", "aros-20260820", 0, "proof.txt"),
    ("a500-1mb", "a500", "aros-svn55696", 0, "small.txt"),
    # The Christmas story, one disk, to its end in Danish and in English.
    ("xmas-a500", "a500", "aros-20260820", 2048, "xmas/whole.orders", "xmas/gannet.adf"),
    ("xmas-aga", "aga", "aros-20260820", 0, "xmas/whole.orders", "xmas/gannet.adf"),
    ("xmas-en-a500", "a500", "aros-20260820", 2048, "xmas/en.orders", "xmas/gannet.adf"),
    ("xmas-en-aga", "aga", "aros-20260820", 0, "xmas/en.orders", "xmas/gannet.adf"),
    # Two disks, made by `make.py disk --disks 2` into dist/split: the shed is on disk 2 only, so the game asks for it there.
    ("split-a500", "a500", "aros-20260820", 2048, "split", "gannet-1.adf"),
    ("split-aga", "aga", "aros-20260820", 0, "split", "gannet-1.adf"),
    # Two drives, no swap: gannet-1 in DF0 and gannet-2 in DF1 from the start. The game reads disk 2 from DF1 and walks to the shed.
    ("two-a500", "a500", "aros-20260820", 2048, "two", "gannet-1.adf"),
    ("two-aga", "aga", "aros-20260820", 0, "two", "gannet-1.adf"),
    # Started from a hard disk (`make.py disk --hdf`), with nothing in the drive: the whole story, and with the story on two disks, both of
    # which are files there, the walk into the shed, whose parts are on the second.
    ("hdf-a500", "a500", "aros-20260820", 2048, "whole", "hdf/game.hdf"),
    ("hdf-aga", "aga", "aros-20260820", 0, "whole", "hdf/game.hdf"),
    ("hdf-two-a500", "a500", "aros-20260820", 2048, "hdf-two", "hdf/two.hdf"),
    ("hdf-two-aga", "aga", "aros-20260820", 0, "hdf-two", "hdf/two.hdf"),
    # A game is saved there and loaded again; the hard disk is kept as after.hdf.
    ("hdf-a500-more", "a500", "aros-20260820", 2048, "hdf-save.txt", "hdf/game.hdf"),
    ("hdf-aga-more", "aga", "aros-20260820", 0, "hdf-save.txt", "hdf/game.hdf"),
]
# After them: each goes on with the disk on which the other one has saved its game.
OVER = [
    ("a500-over", "a500", "aros-20260820", 2048, "over.txt", "aga-more/after.adf"),
    ("aga-over", "aga", "aros-20260820", 0, "over.txt", "a500-more/after.adf"),
    ("hdf-a500-over", "a500", "aros-20260820", 2048, "over.txt", "hdf-aga-more/after.hdf"),
    ("hdf-aga-over", "aga", "aros-20260820", 0, "over.txt", "hdf-a500-more/after.hdf"),
]
# The whole story, which `amiga-pack orders` has put together from the walkthrough and whole.txt.
WHOLE = "whole.orders"
# After the click on the shed door: disk 1 goes out, the game asks for disk 2 and gets disk 1 (the wrong one) first, then disk 2.
SPLIT_TAIL = """out
run 400
picture 10-no-disk 2
probe
in gannet-1.adf
run 200
probe
disk probe-1.adf
out
run 300
in gannet-2.adf
run 300
probe
disk probe-2.adf
picture 11-disk-2 1
tasks
numbers
calm 6000
picture 12-shed 20
is 2 3
"""


# After the same walk into the shed: disk 2 is in DF1 from the start, so the game must find its parts there, with no prompt.
TWO_TAIL = """calm 6000
picture 12-shed 20
is 2 3
"""


def walk_to_shed(whole):
    lines = whole.read_text(encoding="utf-8").splitlines()
    door = lines.index("# click shed_door")
    act = next(i for i in range(door, len(lines)) if lines[i].startswith("act "))
    return "\n".join(lines[: act + 1]) + "\n"


def split_orders(whole):
    return walk_to_shed(whole) + SPLIT_TAIL


def two_orders(whole):
    # gannet-2 goes into DF1 once the title page is up, not before the boot: with it in DF1 from the start the loading picture
    # had 1 colour at 18 s (a500; 6 without it). It is still in DF1 with no swap before the game asks for its parts.
    walk = walk_to_shed(whole)
    head, mark, rest = walk.partition("page 1 3000\n")
    if not mark:
        sys.exit("the walkthrough has no 'page 1 3000' to put gannet-2 in DF1 after")
    return head + mark + "in1 gannet-2.adf\n" + rest + TWO_TAIL


def one(tried, look, roms, disks, out):
    name, machine, rom, fast, orders, *disk = tried
    folder = out / name
    folder.mkdir(parents=True, exist_ok=True)
    split = orders == "split"
    two = orders == "two"
    if split or two:
        # The disks are copied into the folder: the orders put them in by their names.
        for copy in (disks / ("two" if two else "split")).glob("gannet-*.adf"):
            shutil.copy(copy, folder)
        if split:
            (folder / "split.orders").write_text(split_orders(disks / WHOLE), encoding="utf-8")
            disk_file, orders = folder / disk[0], folder / "split.orders"
        else:
            (folder / "two.orders").write_text(two_orders(disks / WHOLE), encoding="utf-8")
            disk_file, orders = folder / disk[0], folder / "two.orders"
    else:
        # A hard disk instead of a floppy: from the disks folder, or as an earlier try kept it. Each try works on its own copy.
        hard = None
        if disk and disk[0].endswith(".hdf"):
            source = (disks if disk[0].startswith("hdf/") else out) / disk[0]
            if not source.exists():
                return "no hard disk to start from", f"== {name}: {disk[0]} is not there\n"
            hard = folder / "game.hdf"
            shutil.copy(source, hard)
        if orders == "whole":
            orders = disks / WHOLE
        elif orders == "hdf-two":
            orders = folder / "hdf-two.orders"
            orders.write_text(walk_to_shed(disks / WHOLE) + TWO_TAIL, encoding="utf-8")
        else:
            orders = disks / orders if orders.endswith(".orders") else Path(__file__).with_name(orders)
        ours = hard or (disk and disk[0].startswith("xmas/"))
        game = [] if ours or (disks / "gannet.adf").exists() else sorted(disks.glob("gannet-*.adf"))
        disk_file = None if hard else disks / disk[0] if ours else (out / disk[0] if disk else disks / "gannet.adf")
        if game:
            # Copies, for the game saves on the first one. That one may come from an earlier try.
            for copy in game:
                shutil.copy(copy, folder)
            if disk:
                shutil.copy(disk_file, folder / game[0].name)
            disk_file = folder / game[0].name
            names = " ".join(d.name for d in game)
            text = f"disks {names}\n" + orders.read_text(encoding="utf-8")
            orders = folder / "with-disks.orders"
            orders.write_text(text, encoding="utf-8")
    code, said = emulate.look(look, machine, roms, disk_file, orders, folder, rom, fast, None if split or two else hard)
    if split:
        # What the drive held after each insert, as the harness kept it (`disk probe-N.adf`), against the disk that was put in.
        for n in (1, 2):
            kept = folder / f"probe-{n}.adf"
            if not kept.exists():
                code, said = code or "no probe", said + f"probe-{n}.adf was not kept\n"
                continue
            same = kept.read_bytes() == (folder / f"gannet-{n}.adf").read_bytes()
            said += f"the drive held gannet-{n}.adf: {'yes' if same else 'NO'}\n"
            if not same:
                code = code or f"the drive held another disk after gannet-{n}.adf went in"
    else:
        for copy in folder.glob("gannet-*.adf"):
            if not two:
                copy.unlink()
    return code, f"== {name}: {rom}, {fast} KB more memory\n{said}"


def main():
    look, roms, disks, out = map(Path, sys.argv[1:5])
    only = sys.argv[5:]
    bad = []
    with tempfile.TemporaryDirectory() as copies, ThreadPoolExecutor(int(os.environ.get("LOOK_JOBS", "4"))) as pool:
        for rom in roms.glob("*.bin"):
            emulate.mended(rom, Path(copies))
        roms = Path(copies)
        for tries in [[t for t in TRIES if not only or t[0] in only], [] if only else OVER]:
            for tried, (code, said) in zip(tries, pool.map(lambda t: one(t, look, roms, disks, out), tries)):
                print(said, flush=True)
                if code:
                    bad.append(f"{tried[0]} ({code})")
    if bad:
        sys.exit("not good: " + ", ".join(bad))


main()
