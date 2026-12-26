#!/usr/bin/env python3
"""Makes a DOS game folder on this PC, as .github/workflows/dos.yml and dos-tools.yml do:

    python dos/make.py [--story story/first] [--out dist/dos]    the folder to copy to a DOS machine; RUN.BAT starts the game
    python dos/make.py --orders ...                              the same with the walkthrough as orders, which plays by itself (tests)
    python dos/make.py --tools <folder>                          only what makes such folders without this one: dos-tools (the packer) and
                                                                 dos-player (the player and its DPMI host), for the editor and adv-build

    python dos/make.py --player <folder>                         only PLAYER.BIN and PLAY.COM, and what a test wants to know of them:
                                                                 PLAYER.MAP (the places of its names) and PLAY.LST (the loader by lines)

    python dos/make.py --bare                                    where the folder `bare` of rust-dos is, which cargo fetches: lib/modex.inc
                                                                 for the small programs in card, room and walk, and cwsdpmi

Needed: Rust with `rustup target add i686-unknown-linux-gnu`, NASM (on the PATH, or its program in DOS_NASM), and a linker for ELF: GNU
binutils (ld, objcopy, nm), or the LLVM tools of any toolchain of rustup (`rustup component add llvm-tools`), which are what Windows has.
The folder is not tested here; DOSBox plays it."""
import argparse
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

HOME = Path(__file__).resolve().parent
# Where story/ and assets/ are.
STORIES = Path(os.environ.get("ADVENTURE_HOME", HOME.parent))
TARGET = Path(os.environ.get("CARGO_TARGET_DIR", HOME / "target")).resolve()
ENV = dict(os.environ, CARGO_TARGET_DIR=str(TARGET))
X86 = "i686-unknown-linux-gnu"
KEEP = ["rules_far", "rules_unwind", "rules_panic", "rules_line", "rules_esp", "player_run"]
# The place of the player in the loader's block, see dos/play/play.asm.
MOST = 122880


def run(*command, **more):
    print("+", *(str(c) for c in command), flush=True)
    return subprocess.run([str(c) for c in command], check=True, **more)


def bare():
    """The folder `bare` of rust-dos, at the commit that pack/Cargo.toml names: Mode X for NASM, and the DPMI host."""
    told = subprocess.run(["cargo", "metadata", "--locked", "--format-version", "1"], cwd=HOME, check=True, stdout=subprocess.PIPE).stdout
    return next(Path(p["manifest_path"]).parents[1] for p in json.loads(told)["packages"] if p["name"] == "dos-ship")


def llvm():
    """The folder with rust-lld, llvm-objcopy and llvm-nm of a toolchain that has them."""
    home = Path(os.environ.get("RUSTUP_HOME", Path.home() / ".rustup"))
    for lld in sorted(home.glob("toolchains/*/lib/rustlib/*/bin/rust-lld*"), reverse=True):
        if list(lld.parent.glob("llvm-objcopy*")) and list(lld.parent.glob("llvm-nm*")):
            return lld.parent
    sys.exit("no GNU ld for ELF and no LLVM tools: run `rustup component add llvm-tools`")


def tools():
    if os.name != "nt" and all(shutil.which(t) for t in ("ld", "objcopy", "nm")):
        return ["ld"], "objcopy", "nm"
    folder = llvm()
    # GNU ld starts at 0 by -Ttext alone, and leaves out the unwinder of `core`, which nothing calls (the player aborts).
    more = ["--image-base=0", "--defsym=rust_eh_personality=0"]
    return [folder / "rust-lld", "-flavor", "gnu", *more], folder / "llvm-objcopy", folder / "llvm-nm"


def nameless():
    """For cargo, when it builds the player: the places in its panics name files of this repository and of cargo, not the folders of
    whoever builds it, for the program is given to others. This is added to player/.cargo/config.toml; flags in the environment would
    take its place, and the player would be for a newer processor than a 486."""
    homes = {HOME.parents[2]: "retro", Path(os.environ.get("CARGO_HOME", Path.home() / ".cargo")).resolve(): "cargo"}
    return ["--config", f"target.{X86}.rustflags=" + json.dumps([f"--remap-path-prefix={a}={b}" for a, b in homes.items()])]


def player(out, notes=False):
    """PLAYER.BIN and PLAY.COM; with `notes` also PLAYER.MAP and PLAY.LST."""
    nasm = os.environ.get("DOS_NASM") or shutil.which("nasm") or sys.exit("no NASM: put it on the PATH, or its program in DOS_NASM")
    ld, objcopy, nm = tools()
    # The player: a flat image at address 0, its zero variables in it.
    env = {name: value for name, value in ENV.items() if name not in ("RUSTFLAGS", "CARGO_ENCODED_RUSTFLAGS")}
    run("cargo", *nameless(), "build", "--release", "--target", X86, cwd=HOME / "player", env=env)
    work = TARGET / "loader"
    work.mkdir(parents=True, exist_ok=True)
    elf, image = work / "player.elf", out / "PLAYER.BIN"
    names = [w for name in KEEP for w in ("-u", name)]
    run(*ld, "-m", "elf_i386", "-Ttext=0", "-T", HOME / "player/no-unwinding.ld", "-e", "rules_far", *names, "--gc-sections", "-o", elf, "--whole-archive",
        TARGET / X86 / "release/libdos_player.a")
    run(objcopy, "-O", "binary", "--set-section-flags", ".bss=alloc,load,contents", elf, image)
    if image.stat().st_size > MOST:
        sys.exit(f"the player has {image.stat().st_size} bytes, at most {MOST} fit")
    if any(str(folder).encode() in image.read_bytes() for folder in (Path.home(), HOME.parents[2])):
        sys.exit(f"{image} names folders of this machine")

    # The loader, which calls the player by the places of its names.
    said = run(nm, elf, stdout=subprocess.PIPE, text=True).stdout
    rows = [line.split() for line in said.splitlines()]
    (work / "PLAYER.INC").write_text("".join(f"{r[2]} equ 0x{r[0]}\n" for r in rows if len(r) == 3 and r[2].startswith("rules_")), newline="\n")
    more = ["-l", out / "PLAY.LST"] if notes else []
    if notes:
        (out / "PLAYER.MAP").write_text("".join(f"{line}\n" for line in sorted(said.splitlines())), newline="\n")
    run(nasm, "-f", "bin", *more, "-i", f"{work}{os.sep}", "-i", f"{bare() / 'lib'}{os.sep}", HOME / "play/play.asm", "-o", out / "PLAY.COM")


def programs(to):
    """The packer and the player in folders of their own, by the names that kits/adventure/build looks for."""
    exe = ".exe" if os.name == "nt" else ""
    (to / "dos-tools").mkdir(parents=True, exist_ok=True)
    (to / "dos-player").mkdir(exist_ok=True)
    player(to / "dos-player")
    run("cargo", "build", "--release", "-q", cwd=HOME / "packstory", env=ENV)
    run("cargo", "build", "--release", "--locked", "-q", "-p", "dos-pack", cwd=HOME, env=ENV)
    shutil.copy(TARGET / f"release/dos-packstory{exe}", to / f"dos-tools/packstory{exe}")
    shutil.copy(TARGET / f"release/dos-pack{exe}", to / "dos-tools")
    host = bare() / "cwsdpmi"
    for name in ("CWSDPMI.EXE", "CWSDPMI.DOC"):
        shutil.copy(host / name, to / "dos-player")


def main():
    args = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    args.add_argument("--story", type=Path, default=STORIES / "story/first")
    args.add_argument("--assets", type=Path, default=STORIES / "assets")
    args.add_argument("--out", type=Path, default=HOME.parent / "dist/dos")
    args.add_argument("--orders", action="store_true")
    args.add_argument("--tools", type=Path)
    args.add_argument("--player", type=Path)
    args.add_argument("--bare", action="store_true")
    a = args.parse_args()
    if a.bare:
        return print(bare())
    if a.player:
        a.player.mkdir(parents=True, exist_ok=True)
        return player(a.player.resolve(), notes=True)
    if a.tools:
        return programs(a.tools.resolve())
    story, assets, out = a.story.resolve(), a.assets.resolve(), a.out.resolve()
    if out.exists() and any(out.iterdir()) and not (out / "PLAY.COM").exists():
        sys.exit(f"{out} is not empty and is no DOS game: choose another folder")
    out.mkdir(parents=True, exist_ok=True)
    player(out)

    # The story, and what a DOS machine needs to run it.
    walk = [story / "walkthrough.txt"] if a.orders else []
    run("cargo", "run", "--release", "-q", "--", story, assets, out, *walk, cwd=HOME / "packstory", env=ENV)
    host = bare() / "cwsdpmi"
    run("cargo", "run", "--release", "--locked", "-q", "-p", "dos-pack", "--", "ship", out, host / "CWSDPMI.EXE", host / "CWSDPMI.DOC", cwd=HOME, env=ENV)
    print(f"{out}: {sum(f.stat().st_size for f in out.iterdir()) // 1024} KB, RUN.BAT starts it")


main()
