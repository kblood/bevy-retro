# Amiga HDF: research (T13) and decision D5

**Solved on 2026-12-26:** the game is started by AmigaDOS and not by the boot block, see "The hard disk" in [../AMIGA.md](../AMIGA.md). What follows is how it was before; `use_hdf`, `diagnose` and the try
`hdf-diag` are gone.

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.
> Later names: `amiga/contract` (`ami-contract`) is `crates/adv-parts`, `amiga/rules` (`ami-rules`) is `crates/adv-rules`, `story`, `orders`,
> `language` and `floor` of `amiga/pack` are in `crates/adv-pack`, and the rest of `ami-…` is called `amiga-…`.

Written by the implementation agent. Each claim names its source. Where the source was only a search snippet, that is said.

## What is checked

1. **Linux `include/uapi/linux/affs_hardblocks.h`** (read in full, from the Android kernel mirror
   `android.googlesource.com/kernel/common/+/b83173bf86a9`). Gives the RDB and PART block layouts, the IDs `RDSK` and `PART`,
   the summed-longs field and the 16-block search limit (`RDB_ALLOCATION_LIMIT`). The struct field offsets were counted by hand
   from it: the RDB header is 256 bytes, the PART header 256 bytes, the environment table starts at byte 128 of a PART block.
2. **Linux `block/partitions/amiga.c`** (read in full, mirror `kernel/common/+/e6cfc1098ef0`). Gives:
   - the checksum rule: the block's first `SummedLongs & 0x7F` longs sum to zero (`checksum_block(...) == 0`);
   - the RDB is looked for in blocks 0 to 15, and a damaged word at offset 0xD0 is ignored in one retry;
   - the partition list: `rdb_PartitionList` is a block number, each PART block links to the next with `pb_Next`, up to 16;
   - the partition's byte range: `(HighCyl + 1 - LowCyl) * Heads * Sectors * blksize` bytes, starting at
     `LowCyl * Heads * Sectors * blksize`, using environment entries 3 (heads), 5 (sectors per track), 9 (LowCyl),
     10 (HighCyl), 16 (DOS type).
   The other environment entries are not read by the kernel. Their names (HDToolbox's table) are from memory of the Amiga
   Devices manual and are not checked here.
3. **FS-UAE "Hard drives"** (`fs-uae.net/devel/docs/hard-drives.html`, search snippet, not read in full): HDF files are raw
   images of a hard disk; a file with an RDB has `RDSK` at its start; a partition-only image has no partition table.
4. **MiSTer forum** (`misterfpga.org`, search snippets only, not read in full): a user reports RDB-type `.hdf` files work after
   a firmware update, and a `WB3X.hdf` gave "Not a DOS disk" on MiSTer. The cause is not given.
5. **Amiga Developer CD v2.1, Devices manual, HardBlocks** (discmaster, search snippet only): the 1988 spec the Linux header
   follows. Not read.
6. **Kickstart 1.3 and 3.x boot from an IDE disk**: search results were forum posts and guides for WinUAE and FS-UAE (A1200
   with Kickstart 3.1, IDE0, DH0: as the first partition). No primary source found. Not verified.
7. **vAmiga**: no vAmiga documentation came up in the search. The emulator's own manual must be checked when T15 runs in CI.

Not found and so not claimed: any official MiSTer Minimig specification of the HDF format. Its behaviour is only known from
forum reports above.

## Decision D5

- **Format:** a raw image, no header. 512-byte blocks. Block 0 is the RDB (`RDSK`), block 1 the first PART block (`PART`),
  and the partition starts at cylinder 1 (block 32). Geometry: 1 head, 32 sectors, so one cylinder is 16 KB. The image has
  a whole number of cylinders.
- **The partition is the one-disk ADF image, unchanged.** Sector `n` of the partition is sector `n` of the disk, so the game
  keeps its sector numbers and only changes the reader (T15). The DOS type is `DOS\0` and the partition name is `DH0`, so
  the boot block runs as it does from a floppy.
- **Why one partition:** the disk layout is already sector-addressed, and one partition is the smallest change to the game.
  A bigger game needs a larger partition, which the packer makes from the data (rounded to whole cylinders).
- **Why an RDB:** Kickstart's hard-drive path and MiSTer's forum reports both point to RDB-type images; a bare partition
  image is formatted inside the Amiga, which the game does not need.

Unverified, to settle in CI (T15/T16) or on real hardware (T17):

- whether a Kickstart 1.3 or 3.x boots a `DOS\0` partition whose data is not a filesystem (the boot block should run before
  any mount; not checked);
- the value of `rdb_HighRDSKBlock` (set to 1) and bit 0 of `pb_Flags` as "bootable" (set to 1): both from memory, not checked;
- the environment entries the kernel does not read (block size, buffers, mask), as HDToolbox writes them: from memory.

## D6: how the game gets to the HDF (T15, chosen 2026-12-23)

**Chosen: boot from the floppy as now, and read the game's parts from the hard disk through dos.library.** The HDF's partition
is an OFS volume (`DOS\0`) with one file, the one-disk image. The game opens that file by its name on DH0: and reads it.

Why not the other two:

- **Boot straight from the HDF:** the boot block is in the ADF and loads the program with trackdisk.device. Booting from the
  HDF needs a second boot block that reads the program through the hard disk driver, and that driver's name differs by ROM:
  the AROS ROM the CI test uses has `ata.device` (in the `ext` ROM) and no `scsi.device` (checked by grep of the ROM files of
  vAmiga commit 6691bdd8, `Resources/Assets.xcassets/Binary/aros-20260820-{rom,ext}.bin`). Real Kickstart 3.x names it
  `scsi.device`. Raw device reads would need two code paths for the two names, which the CI test cannot show work on a real
  machine.
- **Raw reads of the partition:** same device problem, and the game would have to find the partition offset itself.

Via dos.library, the partition is read by the Amiga's own file system, under any name the driver has. It works with the
Kickstart that has the RDB partition handled by the system, which is the case for the 1.3 and later systems this project targets
(unverified for 1.3 itself; to check on MiSTer).

Consequences, to decide:

1. **The single ADF cannot stay byte-identical.** The game's program is in the ADF, and the code that reads the HDF is part of
   that program. Any change to `amiga/game` or `amiga/machine` changes `made/` and the ADF. The earlier rule for this lane
   allows that only when the single-disk tests still pass. A separate HDF-only program would keep the ADF identical but means
   two programs to keep in step. Recommendation: change the ADF, and show the single-disk emulator tries still pass in CI.
2. **The OFS volume.** The packer must write the root block, the bitmap, the file header with its extension blocks, and the
   data blocks with their 24-byte headers (OFS: 488 data bytes per block). Layout from the Linux AFFS definitions
   (`fs/affs/amigaffs.h`, read: block types T_HEADER 2, T_DATA 8, ST_FILE -3, FS_OFS `DOS\0`). The order of the block pointer
   table in a file header is not yet checked (to read from `fs/affs/affs_file.c`).
3. **The emulator attach.** vAmiga has `HardDrive::init(HDFFile)` and a controller connected with `Opt::HDC_CONNECT` (read from
   `Core/Peripherals/Drive/HardDrive.h` at the pinned commit). The harness does not yet attach an HDF, and the A1200 config
   must have the controller. Not yet checked.
4. **CI:** the A1200 test uses the AROS ext ROM's `ata.device`. Whether AROS mounts an RDB OFS partition from it is unknown until
   a CI run shows it.

Next steps once the decision in 1 is made: T15a the packer OFS volume with a read-back test; T15b the game opens DH0 and reads
the parts (the ADF changes, see 1); T16 the harness attaches the HDF and a CI run boots, loads and saves; T17 docs and the
checklist.

## T15a status (packer, 2026-12-23)

`amiga/pack/src/ofs.rs` writes the volume: root block at the middle, bitmap (bit set = free, from block 2), file header with
the table from the end, extension blocks of 72 pointers, data blocks of 488 bytes with their 24-byte headers. The HDF's
partition is this volume with the one-disk image as the file `gannet.adf`. Checked on this PC: unit tests read the file back
for sizes from 0 to the whole disk and find a corrupted block; the bitmap is checked against the blocks the file uses.
Not checked against AmigaDOS: the data sequence number is 1-based (AmigaOS developer documentation; the Linux code is not
clear); the directory hash is the Linux one. The CI boot in vAmiga with the AROS ROM is the test (T16).

## T15b status (superseded by T15c below): the reader did not fit the plain ADF (2026-12-23)

Kept as the record of why the reader is now behind a feature. The size problem is gone: the reader is not in the plain program.

The game side is written but NOT committed: `machine/src/os.rs` (dos.library calls Open, Close, Read, Seek with their
offsets -30, -36, -42, -66), `machine/src/disk.rs` (`use_hdf`: when `DH0:gannet.adf` opens, reads and seeks go to the file;
writes, saves and the floppy path are unchanged), `machine/src/lib.rs` (opens dos.library), `game/src/lib.rs` (calls
`use_hdf` at the start). `make.py code a500 aga` and `make.py check` pass with it locally.

The one-disk ADF does not fit any more. Measured with `make.py disk --disks 1 --report` and the packer's report:

- program: A500 133608 bytes (was 132308), AGA 141084 (was 139780): +1300 and +1304 bytes;
- the story needs 604160 bytes on disk 1; the disk has 602624 for it (`space.first`): **1536 bytes (3 sectors) short**;
- without `--disks 1` the packer splits the story over two disks (786 KB and 190 KB), so `--hdf` (one disk only) stops.

Not done about the size, because the instruction was not to cut game content: the owner must choose. Options, with what each costs:

1. Free at least 1536 bytes on the boot disk: shrink the reader (its checks are in eight `Disk` methods; a single helper
   might save a few hundred bytes, not known to be enough), or shrink other code.
2. Give the boot disk three more sectors: a change to the disk layout (`amiga/contract/src/disk.rs`), which moves the save area
   or the list; this changes what every disk holds.
3. Let the HDF path run from a two-disk ADF: the HDF would then need the content of both disks (today it holds only disk 1),
   and the single-disk CI tries would need to become two-disk tries.

The committed CI still passes: its program is the old one, which fits. Committing the reader without one of the three
choices would make the CI `disks` step fail, because `--hdf` needs one disk.

## T14 status

`ami-pack disk ... --hdf FILE` writes the image of the one disk (`amiga/pack/src/hdf.rs`). Checked on this PC: the three unit
tests (`cargo test -p ami-pack --lib hdf`) read the image back and check both checksums, the cylinder count and the padding;
the full `ami-pack` test suite passes; the one-disk ADF is byte-identical with and without `--hdf`
(sha256 `506975f2a2f5415061224959a36d787517183beeeb6de4c28136dc0508416b3d`, built locally with the same tools); an independent
Python check of the built image confirms both headers sum to zero and the partition equals the ADF. The CI `disks` job writes
`dist/game.hdf` next to `gannet.adf` and uploads both in the artifact `amiga-disks`.

Not done: the game reading the partition (T15), the CI boot test in vAmiga (T16), the HDF section of `docs/AMIGA.md` and the
hardware checklist (T17). These need the game code and the emulator in CI.

## T15c: the reader behind the `hdf` feature; the HDF build (2026-12-23, parent's decision)

Decision (parent): one program, two builds. The plain ADF has no reader; the HDF build has it, and its floppy carries only the
program. The ADF rule "byte-identical" is dropped, and the one-disk ADF's size no longer limits the HDF.

- **Game side** (commit a7a905d): the reader is `amiga/machine/src/hdf.rs`, compiled only with the Cargo feature `hdf`
  (ami-machine; ami-game forwards it). `Disk` has one early return per method behind `#[cfg(feature = "hdf")]`; dos.library
  (Open -30, Read -42, Write -48, Seek -66) is opened only in that build. Saves go to the image too (`Write`).
  `make.py code a500 aga` (plain) regenerates `made/a500.s`, `made/aga.s`, which differ from HEAD only in symbol names and the
  order of four string constants (checked by normalising the names). `make.py code hdf-a500 hdf-aga` builds the HDF programs into
  `made/hdf-a500.s` and `made/hdf-aga.s`. `make.py check` covers all four.
- **Packer** (commit 65c9ff9): `ami-pack disk --hdf FILE --out FLOPPY` writes the floppy with both programs and no parts
  (281 KB used), and the image with the story on its one disk, which has no program (594 KB of 869 KB used: the program takes
  no room there). The image is one file `gannet.adf` of an OFS volume in the partition (`hdf.rs`, `ofs.rs`). A story that needs
  more than one disk is refused with `--hdf needs a story that fits on one disk`. The plain build is one disk at 868 of 869 KB,
  programs 132308 and 139780 bytes, as before.
- **Make and CI**: `python make.py disk --out dist/hdf --hdf dist/hdf/game.hdf` builds the HDF set from `made/hdf-*.s`. The CI
  disks job does that in `dist/hdf`, so the plain `dist/gannet.adf` is not overwritten.
- **Checked on this PC**: `cargo test --locked -p ami-pack` passes (all suites); `make.py code hdf-a500` and `hdf-aga` compile;
  `make.py check` passes; the plain and HDF sets were built into the scratchpad.
- **Not checked here**: anything in the emulator. Known limit: one story disk in the image. A story on more disks needs one file
  per disk and a game change to pick the file by disk number; not built.

## T16 status: the emulator test of the HDF build (2026-12-23)

- `amiga/test/look.cpp`: an optional eighth argument is the hard disk image. With it the A1200 gets the IDE controller
  (`Opt::HDC_CONNECT`) and the image is attached as hard drive 0 (`v.hd0.attach`, VAmiga API at the pinned commit 6691bdd8).
  A new order `hdf NAME` keeps the image (`v.hd0.writeToFile`).
- `amiga/test/look.py`: try `hdf-aga` runs `hdf-save.txt` (the save and the load of `proof.txt`, with the floppy kept in, then
  `hdf after.hdf`); try `hdf-over` (after the others) starts from the image `hdf-aga` kept and runs `over.txt`, which loads a
  game saved elsewhere. Each try copies the image into its own folder first.
- **CI run 51421666123 (f16cdac): red.** Two causes:
  1. My own regression (fixed in the next commit): the workflow edit that moved the HDF build to `dist/hdf` also removed the
     only step that made the plain `dist/gannet.adf`. Every plain try then failed with `Unsupported file type` (the file was
     missing). The plain step is back in `amiga.yml`.
  2. `hdf-aga` is real: vAmiga attached the image without a fault, and the game never got past `page 1` (60 s, the telemetry all
     zeros). The telemetry is written only in `play`, so zeros mean the game stopped earlier, most likely in its start (`begin`)
     where the disk is read. `hdf-over` then had no image to start from.
  Ruled out by reading (not by a run): the RDB environment table (reserved blocks 2, sectors per block 1, DOS type, flags);
  the root block position (Linux `affs/super.c`: root at `(reserved + N - 1) / 2`; with N = 1888 blocks that is 944, which
  is what the packer writes); the partition start (cylinder 1, block 32).
  Not settled: whether AROS mounts `DH0` at all, and whether the game's `use_hdf` opens the file. The probe slots are full
  (0 to 11 are in use), and the telemetry is copied only in `play`, so no probe shows this before play. What would settle it:
  a probe written in `use_hdf` (open result) and in the first `Image` read, shown before the start.
- **Status:** not playable. `hdf-aga` must pass (boot from the floppy, read the story from DH0, save, reload) before `hdf-over`
  means anything.
- Open questions the CI run answers: whether AROS mounts the RDB partition `DH0` with the OFS volume; whether the sequence number
  of the data blocks (1-based) is accepted; whether the A1200's IDE is the one the ROM reads.
- The split test stays red and documented; this is not related.

Next: T17 (the HDF section of `docs/AMIGA.md` and the hardware checklist for a real A1200 and a MiSTer Minimig: not tested by CI).


## T16 attempts on `hdf-aga` (2026-12-23): stopped after two fixes, not playable

- **Attempt 1, a probe** (fede92a, b3efcf5): `diagnose()` in `game/src/lib.rs` (hdf build only, to be removed) writes the open
  result and the reads of sectors 0 and 2 into the probe words. The probe read garbage at 6 s and at 60 s. The harness finds the
  game's words only by its eight marks (`look.cpp` `Player::find`), and they were never found, so the probe could not show anything.
- **What the screens showed** (run 51430053363, `hdf-diag` pictures at 6, 30, 60 s): a Workbench screen with the guru-style box
  **"Software Failure! Program failed. Task: 0x127F8 Exec Bootstrap Task. Error: 0x8000000B Line 1111 (F) Emulator/Coprocessor error.
  PC: 0xFFFFFFE2."** PC 0xFFFFFFE2 is `0 - 30`: `Open` (dos.library LVO -30) called through a null library base. Only our HDF
  code uses dos.library (`machine/src/os.rs`, `hdf.rs`); the boot block does not.
- **Attempt 2, wait for dos.library** (d049a4a): `os::open_dos()` now returns whether dos.library opened; `Disk::use_hdf` retries
  it every tick for a minute (3000 ticks) before it opens the image, and never calls through a null base. The crash dialog is gone.
  The screen stays plain grey at 30 s and 60 s (run 51432315231, `hdf-diag` pictures), the probe still reads garbage, and
  `hdf-aga` still says "page 1 3000: waited too long". So the game is waiting, not running: most likely dos.library is not
  open during the boot block at all (the bootstrap task runs before DOS starts), which the retry cannot fix.
- **Not settled:** whether dos.library ever opens during the boot block on AROS; whether the game's `begin` reads the image. Both
  would be settled by a probe that the harness can find: the game's marks must be written before anything can block, or the
  harness must search for them after a wait.
- **Options for the next step** (not started; the parent decides):
  1. Read the image without dos.library: the hard disk controller device (`scsi.device` or `ate/ide` on AROS) with
     `HD_SCSICMD` and READ(10) through exec. Works during boot; more code, no dos.
  2. Boot the game from the floppy, but do not open the image until DOS is up: the game waits in its own loop after
     `startup-sequence` starts, which needs a different start (for example a Workbench task), not the boot block.
  3. Keep the HDF build out of the plan and say so; the plain ADF stays as the only playable build.
- **Plain build:** the plain tries (a500, aga, a500-more, aga-more, a500-1mb, a500-over, aga-over) pass in run 51425334484 and
  in each later run. The split test (`split-a500`, `split-aga`) stays red and documented.
- **2026-12-25:** the tries `hdf-aga` and `hdf-over` are now in `KNOWN` of `look.py`: run and reported, but not counted, until option 1 or 2 is built.
- The diagnostic probe, the `hdf-diag` try and the `diagnose()` function are temporary and come out with the HDF work.
