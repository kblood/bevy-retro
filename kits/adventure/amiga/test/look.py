#!/usr/bin/env python3
"""Starts the disk on emulated Amigas and keeps pictures. Only for GitHub: python look.py <look> <roms> <disks> <out> [names of tests]

The ROMs are AROS (free, AROS Public License), from the emulator's own sources; they are fetched for the test and never shipped."""
import os
import shutil
import struct
import subprocess
import sys
import tempfile
import zlib
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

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
    # The hard disk build (D6, `make.py disk --hdf` into dist/hdf): the floppy has the program only, and the story is read from the
    # image as hard drive 0 (DH0:gannet.adf). It saves and loads a game (hdf-save.txt) and keeps the image: hdf-over starts from it.
    # Not playable until these pass.
    ("hdf-aga", "aga", "aros-20260820", 0, "hdf-save.txt", "hdf/gannet.adf", "hdf/game.hdf"),
    # Diagnostic only: what the image gave to the game (the probe words of `diagnose` in game/src/lib.rs). Passes when it runs.
    ("hdf-diag", "aga", "aros-20260820", 0, "hdf-diag.txt", "hdf/gannet.adf", "hdf/game.hdf"),
]
# After them: each goes on with the disk on which the other one has saved its game.
OVER = [
    ("a500-over", "a500", "aros-20260820", 2048, "over.txt", "aga-more/after.adf"),
    ("aga-over", "aga", "aros-20260820", 0, "over.txt", "a500-more/after.adf"),
    # The hard disk image as hdf-aga kept it, with the saved game of hdf-aga on it.
    ("hdf-over", "aga", "aros-20260820", 0, "over.txt", "hdf/gannet.adf", "hdf-aga/after.hdf"),
]
# These do not pass, and it is known why; they are run and reported, but do not make the test fail. One that passes does, so that it is
# taken out of here.
HDF = "the program is started by the boot block, before the system has a dos.library to read the hard disk with (docs/work/AMIGA-HDF.md)"
KNOWN = {"hdf-aga": HDF, "hdf-over": HDF}
# The whole story, which `ami-pack orders` has put together from the walkthrough and whole.txt.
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
# When this AROS takes the processor from a task and an interrupt wakes another one just then, it can lose one of the two for ever: the
# game stands still if it is the task of the drive. AROS has mended it on 2026-11-12 (d0b5fa16ab, "mask interrupts while Switch()
# requeues the outgoing task"); until the emulator brings a newer one we close the same gap, in the copy for the test only.
SWITCH = bytes.fromhex("46fc 2000 2f0d 4e6d 48e5fffe 2b5f0034 3b1f 2b1f 2f0d 4eb9")


def mended(rom, to):
    was = rom.read_bytes()
    if rom.name == "aros-20260820-rom.bin":
        if was.count(SWITCH) != 1:
            sys.exit(f"{rom.name} is not the AROS that is mended here")
        was = was.replace(SWITCH, bytes.fromhex("46fc 2700") + SWITCH[4:])
    (to / rom.name).write_bytes(was)


def png(ppm):
    head, size, dots = ppm.read_bytes().split(b" ", 1)[0], *ppm.read_bytes().split(b" ", 1)[1].split(b"\n", 1)
    wide, high, _ = map(int, size.split())
    rows = b"".join(b"\0" + dots[y * wide * 3 : (y + 1) * wide * 3] for y in range(high))
    part = lambda kind, data: struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))
    ppm.with_suffix(".png").write_bytes(
        b"\x89PNG\r\n\x1a\n" + part(b"IHDR", struct.pack(">IIBBBBB", wide, high, 8, 2, 0, 0, 0))
        + part(b"IDAT", zlib.compress(rows, 9)) + part(b"IEND", b""))
    ppm.unlink()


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
        # Two names: the floppy and the hard disk image (the hdf build). The floppy is from the disks folder; the image is from the
        # disks folder, or else from an earlier try's folder. Each try works on its own copy of the image.
        hard = []
        if len(disk) == 2:
            source = disks / disk[1] if disk[1].startswith("hdf/") else out / disk[1]
            if not source.exists():
                return "no hard disk image to start from", f"== {name}: {disk[1]} is not there\n"
            hard = [str(folder / "game.hdf")]
            shutil.copy(source, hard[0])
        if orders == "whole":
            orders = disks / WHOLE
        else:
            orders = disks / orders if orders.endswith(".orders") else Path(__file__).with_name(orders)
        ours = len(disk) == 2 or (disk and disk[0].startswith("xmas/"))
        game = [] if ours or (disks / "gannet.adf").exists() else sorted(disks.glob("gannet-*.adf"))
        disk_file = disks / disk[0] if ours else (out / disk[0] if disk else disks / "gannet.adf")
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
    command = [look, machine, roms / f"{rom}-rom.bin", roms / f"{rom}-ext.bin", str(fast), disk_file, orders, folder]
    if not (split or two):
        command += hard
    try:
        done = subprocess.run(command, timeout=900, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
        code, said = done.returncode, done.stdout
    except subprocess.TimeoutExpired as e:
        code, said = "too slow", (e.stdout or b"").decode(errors="replace")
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
    for ppm in folder.glob("*.ppm"):
        png(ppm)
    return code, f"== {name}: {rom}, {fast} KB more memory\n{said}"


def main():
    look, roms, disks, out = map(Path, sys.argv[1:5])
    only = sys.argv[5:]
    bad = []
    with tempfile.TemporaryDirectory() as copies, ThreadPoolExecutor(int(os.environ.get("LOOK_JOBS", "4"))) as pool:
        for rom in roms.glob("*.bin"):
            mended(rom, Path(copies))
        roms = Path(copies)
        for tries in [[t for t in TRIES if not only or t[0] in only], [] if only else OVER]:
            for tried, (code, said) in zip(tries, pool.map(lambda t: one(t, look, roms, disks, out), tries)):
                print(said, flush=True)
                if tried[0] in KNOWN:
                    if code:
                        print(f"known, does not count: {tried[0]} ({code}): {KNOWN[tried[0]]}\n", flush=True)
                    else:
                        bad.append(f"{tried[0]} (passes now: take it out of KNOWN)")
                elif code:
                    bad.append(f"{tried[0]} ({code})")
    if bad:
        sys.exit("not good: " + ", ".join(bad))


main()
