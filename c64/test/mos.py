"""Builds programs for the 6502 with llvm-mos (https://github.com/llvm-mos/llvm-mos-sdk): `Mos(its folder)`."""

import pathlib
import subprocess
import sys


class Mos:
    def __init__(self, folder):
        self.bin = pathlib.Path(folder).expanduser().resolve() / "bin"

    def tool(self, name):
        found = [p for p in (self.bin / name, self.bin / f"{name}.bat", self.bin / f"{name}.exe") if p.exists()]
        if not found:
            sys.exit(f"no {name} in {self.bin}")
        return str(found[0]) if name != "mos-common-clang" or len(found) < 2 else str(self.bin / f"{name}.bat")

    def build(self, sources, flags, link, to):
        """Compiles and links everything at once, without what llvm-mos itself would put around it. Gives what the script says goes into
        `to`.raw; `to`.map and `to`.raw.elf lie beside it."""
        more = ["-Oz", "-flto", "-Wall", "-Wextra", "-nostartfiles", "-fno-ident", f"-T{link}", f"-Wl,-Map,{to.name}.map", "-Wl,--emit-relocs"]
        to.parent.mkdir(exist_ok=True, parents=True)
        if subprocess.run([self.tool("mos-common-clang"), *more, *flags, *map(str, sources), "-o", f"{to.name}.raw"], cwd=to.parent).returncode:
            sys.exit("not built")
        return to.with_suffix(".raw").read_bytes()

    def symbols(self, to):
        """The addresses of everything, also into `to`.sym, for tests that look into the memory."""
        text = subprocess.run([self.tool("llvm-nm"), f"{to.name}.raw.elf"], cwd=to.parent, check=True, capture_output=True, text=True).stdout
        to.with_suffix(".sym").write_text(text)
        return {p[2]: int(p[0], 16) for p in (line.split() for line in text.splitlines()) if len(p) == 3}
