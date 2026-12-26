"""Whether the player calls anything that lies in a bank of the cartridge which is not in sight then: `faults(objdump, nm, elf)`. The banks
share their addresses, so such a call would run into something else. Looked for are ways from a function in one bank to a function in
another that do not go through one that changes the bank."""

import bisect
import collections
import re
import subprocess

BANKS = (".ui", ".cold", ".click", ".tables")
CODE = (*BANKS, ".text", ".first")


def faults(objdump, nm, elf):
    run = lambda *a: subprocess.run([*a, elf], check=True, capture_output=True, text=True).stdout.splitlines()
    heads = [p for p in (line.split() for line in run(objdump, "-h")) if len(p) > 3 and p[0].isdigit()]
    base = {p[1]: (int(p[3], 16), int(p[2], 16)) for p in heads}

    def section(at):
        return next((s for s in CODE if s in base and base[s][0] <= at < sum(base[s])), None)

    symbols = sorted((int(p[0], 16), p[2]) for p in (line.split() for line in run(nm)) if len(p) == 3 and p[1] in "tT" and section(int(p[0], 16)) and not p[2].startswith("__"))
    places, by_name = [a for a, _ in symbols], {n: a for a, n in symbols}

    def name(at):
        i = bisect.bisect_right(places, at) - 1
        return symbols[i][1] if i >= 0 and section(places[i]) == section(at) else None

    calls, changes, last = collections.defaultdict(set), set(), 0
    for line in run(objdump, "-d", "-r"):
        code = re.match(r"^\s*([0-9a-f]+): (?:[0-9a-f]{2} )+\s*(\S+)\s*(\S*)", line)
        if code:
            last = int(code[1], 16)
            if code[2] in ("sta", "stx", "sty") and code[3] == "$de00":
                changes.add(name(last))
        to = re.search(r"R_MOS_\S+\s+(.+?)([+-]0x[0-9a-f]+)?$", line)
        if to:
            at = base[to[1]][0] if to[1] in base else by_name.get(to[1])
            if at is not None:
                at += int(to[2] or "0", 16)
                calls[name(last)].add(name(at) if section(at) else None)
    where = {n: section(a) for a, n in symbols}
    changes |= {f for f in calls if "see_ways" in calls[f]}

    def reach(f, way, seen, bank):
        for to in calls[f] - seen - {None}:
            seen.add(to)
            if where[to] in BANKS:
                if where[to] != bank:
                    yield " > ".join((*way, to))
            elif to not in changes:
                yield from reach(to, (*way, to), seen, bank)

    if len(changes) < 20 or sum(map(len, calls.values())) < 300:
        return [f"calls.py does not understand the program any more: {len(changes)} change banks"]
    return [w for f, s in where.items() if s in BANKS for w in reach(f, (f,), {f}, s)]
