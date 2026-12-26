#!/usr/bin/env python3
"""Builds the Amiga programs and the disk.

    python make.py code  a500 aga    Rust to assembler, into made/ (needs ir2c, which is not in this repository)
    python make.py disk              made/ to one disk for both, into the folder of --out (needs only as, ld and cargo);
                                     with --disks auto|N, --place FILE, --report FILE and --hdf FILE as ami-pack reads them
    python make.py tools             what the editor needs to make disks by itself, into the folder of --out (as `disk`)
    python make.py check             whether made/ belongs to the sources as they are now
    python make.py stamp             the stamp that made/ has to carry, printed

Rust's own compiler makes wrong code for these processors. So `code` lets rustc write LLVM's bitcode, joins it, lets ir2c turn it
into C and GCC turn that into assembler. The result is kept in the repository, for a machine without ir2c.

Environment:
  AMIGA_GCC      folder with m68k-amiga-elf-as, -ld and -gcc (15.1, from the MIT/GPL package vscode-amiga-debug 1.8.2)
  AMIGA_RUST     folder of a nightly toolchain with rust-src and llvm-tools (tested: nightly-2026-12-22)
  AMIGA_IR2C     the program ir2c
  CARGO_TARGET_DIR, CARGO_HOME as always; AMIGA_JOBS for cargo's -j (default 2)
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

HOME = Path(__file__).resolve().parent
EXE = ".exe" if os.name == "nt" else ""
TARGET = Path(os.environ.get("CARGO_TARGET_DIR", HOME / "target"))
MACHINES = {"a500": ["-m68000"], "aga": ["-m68020", "-msoft-float"]}
# The plain programs, and the `hdf-` ones: the same sources with the `hdf` feature (the game reads its disks from the image), and the
# `two-` ones: with the `two` feature (the second disk is read from drive 1). The plain ones are one drive, as before.
CODES = list(MACHINES) + [f"hdf-{m}" for m in MACHINES] + [f"two-{m}" for m in MACHINES]
# What GCC may ask for and only Rust has.
KEEP = "amiga_main,vertical_blank,input_events,__muldi3,__udivdi3,__umoddi3,__divdi3,__moddi3,__ashldi3,__lshrdi3,__ashrdi3"
# The meaning of LLVM's code, not of C; the last four keep GCC from faults of its own on this processor.
FLAGS = """-O2 -ffreestanding -fwrapv -fno-strict-aliasing -fno-delete-null-pointer-checks -fno-math-errno
 -fno-finite-loops -fno-stack-protector -fno-tree-loop-distribute-patterns -fomit-frame-pointer -ffunction-sections
 -fdata-sections -fno-common -w -fno-auto-inc-dec -fno-caller-saves
 -fno-forward-propagate -fno-fold-mem-offsets""".split()


def run(*command, **more):
    command = [str(c) for c in command]
    print("+", " ".join(command)[:200], flush=True)
    subprocess.run(command, check=True, **more)


def tool(variable, name):
    folder = os.environ.get(variable)
    if not folder:
        sys.exit(f"{variable} is not set, see the head of make.py")
    return Path(folder) / (name + EXE)


CRATES = ["contract", "rules", "screen", "sound", "machine", "game"]


def built_from():
    """The packages outside this folder that the program is made from, as Cargo.lock writes them. The lock also lists the dev
    dependencies of our crates and the PC's tools (ami-pack), which the program does not use: so this follows the normal
    dependencies only, from each crate's Cargo.toml."""
    import tomllib
    lock = {}
    for p in tomllib.loads((HOME / "Cargo.lock").read_text(encoding="utf-8"))["package"]:
        lock.setdefault(p["name"], []).append(p)
    members = {f"ami-{c}": HOME / c / "Cargo.toml" for c in CRATES}
    todo, seen, out = ["ami-game"], set(), []
    while todo:
        name = todo.pop()
        if name in seen:
            continue
        seen.add(name)
        if name in members:
            todo += tomllib.loads(members[name].read_text(encoding="utf-8")).get("dependencies", {})
            continue
        for p in lock.get(name, []):
            out.append(f'{name} {p["version"]} {p.get("source", "")} {p.get("checksum", "")}')
            for ref in p.get("dependencies", []):
                todo.append(ref.split(" ")[0])
    return sorted(out)


def stamp():
    """Of everything the assembler is made from. Line ends do not count. Cargo.lock counts for the packages the program is made from."""
    files = [HOME / "Cargo.toml", HOME / "amiga.json"]
    for crate in CRATES:
        files += [HOME / crate / "Cargo.toml", *sorted((HOME / crate / "src").rglob("*.rs"))]
    h = hashlib.sha256(" ".join(FLAGS).encode())
    for f in files:
        h.update(f.relative_to(HOME).as_posix().encode() + b"\0" + f.read_bytes().replace(b"\r\n", b"\n") + b"\0")
    for line in built_from():
        h.update(line.encode() + b"\0")
    return h.hexdigest()


def right(steps):
    """GCC can load a number of 8 bytes behind the place that reads a half of it. The flags above keep it from that; this looks."""
    for f in steps.read_text(errors="replace").split("\n;; Function ")[1:]:
        steps = [s for s in f.split("\n(") if s.startswith("insn")]
        for one, two in zip(steps, steps[1:]):
            late = re.match(r"[^\n]*\(set \(reg:DI (\d+) ", two)
            if late and f"[orig:{late[1]}+" in one:
                sys.exit(f"GCC made wrong code of {f.split()[0]}: say it in another way there, see docs/AMIGA.md")


def code(machine):
    # `hdf-a500` and `hdf-aga`: the same sources with the `hdf` feature, the game read from the hard disk image (D6); `two-` the same
    # with the `two` feature, the second disk read from drive 1.
    base = machine.removeprefix("hdf-").removeprefix("two-")
    rust = Path(os.environ.get("AMIGA_RUST") or sys.exit("AMIGA_RUST is not set, see the head of make.py"))
    work = TARGET / "code" / machine
    work.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, RUSTC=str(rust / "bin" / f"rustc{EXE}"), CARGO_TARGET_DIR=str(TARGET / "amiga"))
    # The way to the sources must not get into the program: it would differ from machine to machine.
    env["RUSTFLAGS"] = f"--remap-path-prefix={HOME}= --remap-path-prefix={rust}=rust -Zlocation-detail=line"
    features = (["aga"] if base == "aga" else []) + (["hdf"] if machine.startswith("hdf-") else []) + (["two"] if machine.startswith("two-") else [])
    more = ["--features", ",".join(features)] if features else []
    run(rust / "bin" / f"cargo{EXE}", "rustc", "-p", "ami-game", "--release", "--target", HOME / "amiga.json", "-j",
        os.environ.get("AMIGA_JOBS", "2"), "-Zbuild-std=core,compiler_builtins", "-Zbuild-std-features=compiler-builtins-mem",
        "-Zjson-target-spec", *more, cwd=HOME, env=env)
    llvm = next((rust / "lib/rustlib").glob(f"*/bin/llvm-link{EXE}")).parent
    joined, text, c = work / "all.bc", work / "all.ll", work / "all.c"
    run(llvm / f"llvm-link{EXE}", TARGET / "amiga/amiga/release/libami_game.a", "-o", joined)
    run(llvm / f"opt{EXE}", "-passes=internalize,globaldce,lto<O3>,function(scalarizer<load-store>),globaldce",
        f"-internalize-public-api-list={KEEP}", "-vectorize-loops=false", "-vectorize-slp=false", "-strip-debug", "-S",
        joined, "-o", text)
    run(os.environ.get("AMIGA_IR2C") or sys.exit("AMIGA_IR2C is not set"), text, "-o", c)
    out = HOME / "made" / f"{machine}.s"
    steps = work / "steps.txt"
    run(tool("AMIGA_GCC", "m68k-amiga-elf-gcc"), *MACHINES[base], *FLAGS, f"-fdump-rtl-reload={steps}", "-S", c, "-o", out)
    right(steps)
    lines = [l for l in out.read_text().splitlines() if not l.startswith(("\t.file", "\t.ident", "#", "|"))]
    out.write_text(f"| Made by make.py from sources with this stamp: {stamp()}\n" + "\n".join(lines) + "\n", newline="\n")


def program(machine):
    work = TARGET / "disks" / machine
    work.mkdir(parents=True, exist_ok=True)
    cpu = MACHINES[machine.removeprefix("hdf-").removeprefix("two-")][0]
    for name, file in [("boot", "start/boot.s"), ("start", "start/start.s"), ("game", f"made/{machine}.s")]:
        # The boot block must do for every processor.
        run(tool("AMIGA_GCC", "m68k-amiga-elf-as"), "-m68000" if name != "game" else cpu, HOME / file, "-o", work / f"{name}.o")
    run(tool("AMIGA_GCC", "m68k-amiga-elf-ld"), "-T", HOME / "start/program.ld", "--emit-relocs", "--gc-sections", "-Map",
        work / "map.txt", work / "start.o", work / "game.o", "-o", work / "game.elf")
    return work


def disk(out, options):
    """`options` are ami-pack's own: --disks auto|N, --place FILE, --report FILE, --hdf FILE. With --hdf the floppy has the
    `hdf-` programs (the game reads the hard disk image), and the image goes to the file after --hdf. With --two (make.py's own, not
    ami-pack's) the programs are the `two-` ones: the second disk is read from drive 1."""
    out.mkdir(parents=True, exist_ok=True)
    prefix = "hdf-" if "--hdf" in options else "two-" if "--two" in options else ""
    options = [o for o in options if o != "--two"]
    a500, aga = (program(prefix + m) for m in MACHINES)
    run("cargo", "run", "--release", "--locked", "-p", "ami-pack", "-j", os.environ.get("AMIGA_JOBS", "2"), "--", "disk",
        "--a500", a500 / "game.elf", "--aga", aga / "game.elf", "--boot", a500 / "boot.o", "--out", out / "gannet.adf", *options,
        cwd=HOME)


def from_here(words):
    """The files named after --place, --report, --hdf and --story, as they are named from where make.py is called (ami-pack runs in amiga/)."""
    return [str(Path(w).resolve()) if i and words[i - 1] in ("--place", "--report", "--hdf", "--story") else w for i, w in enumerate(words)]


def tools(out):
    out.mkdir(parents=True, exist_ok=True)
    for machine in MACHINES:
        shutil.copy(program(machine) / "game.elf", out / f"{machine}.elf")
    shutil.copy(TARGET / "disks/a500/boot.o", out)
    run("cargo", "build", "--release", "--locked", "-p", "ami-pack", "-j", os.environ.get("AMIGA_JOBS", "2"), cwd=HOME)
    shutil.copy(TARGET / f"release/ami-pack{EXE}", out)


def main():
    what, *names = sys.argv[1:] or ["help"]
    out = TARGET / "disks"
    if "--out" in names:
        at = names.index("--out")
        out = Path(names[at + 1]).resolve()
        del names[at:at + 2]
    options = from_here(names)
    names = names or CODES
    if what == "code":
        for m in names:
            code(m)
    elif what == "disk":
        disk(out, options)
    elif what == "tools":
        tools(out)
    elif what == "check":
        for m in names:
            head = (HOME / "made" / f"{m}.s").open().readline()
            if stamp() not in head:
                sys.exit(f"made/{m}.s was not made from these sources: run `python make.py code {m}` and commit it")
        print("made/ belongs to these sources")
    elif what == "stamp":
        print(stamp())
    else:
        sys.exit(__doc__)


main()
