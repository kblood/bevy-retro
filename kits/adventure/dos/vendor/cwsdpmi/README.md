# CWSDPMI release 7 (vendored)

`CWSDPMI.EXE` is the DPMI host of the DOS player. `CWSDPMI.DOC` is its licence text, which travels with it.
Both are shipped unmodified: no CWSPARAM or STUBEDIT is run on them. Do not edit them.

- Author and licence: Charles W. Sandmann, 1995 to 2010, from the DJGPP project. The file says the files may be
  redistributed under the GPL (with source) or without the source code provided, with the notice to users below.
- Source (the CWSDPMI source, for users who want it): https://www.delorie.com/pub/djgpp/current/v2misc/csdpmi7s.zip
- Binary distribution this came from: https://www.delorie.com/pub/djgpp/current/v2misc/csdpmi7b.zip
  (`bin/CWSDPMI.EXE` and `bin/cwsdpmi.doc` in that zip).

Why vendored: delorie.com did not resolve in CI (curl exit 6), so the DOS workflows failed at the fetch.
The copies here are the ones from the DOS player artifact (`dos-player`) of CI build run 51612567149, which was built
from the zip at that time, unmodified. `SHA256SUMS` lists their hashes; CI checks them before using the files. The
checksums were taken from those copies, so they show the files are unchanged since, not that they match the zip byte
for byte. If delorie is reachable, compare `bin/CWSDPMI.EXE` from the zip with `SHA256SUMS` and report any difference.

The DOS player's documentation names both sites (dos/pack/src/dpmi.rs and docs/CREDITS.md).
