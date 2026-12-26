# Amiga: work file of the implementation agent

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.
> Later names: `amiga/contract` (`ami-contract`) is `crates/adv-parts`, `amiga/rules` (`ami-rules`) is `crates/adv-rules`, `story`, `orders`,
> `language` and `floor` of `amiga/pack` are in `crates/adv-pack`, and the rest of `ami-…` is called `amiga-…`.

Branch try/editor. Written 2026-12-23 by the Amiga implementation agent, who takes over the first draft of e521669 and
checks its claims again here. Public design: [docs/AMIGA.md](../AMIGA.md). Each task: change, commit, push, CI check, then
update this file.

Marks: **[C]** checked here by reading code, a read-only command or a non-Bevy script. **[T]** only read in an earlier
thread. **[CI]** a CI run. Nothing that needs an emulator or a Bevy build has run on this PC.

## The owner's goal

1. The one ADF stays as good as now. Plus the game split over several floppies: the packer splits it itself (common parts
   on disk 1, rooms grouped so disks change seldom, parts repeated where that saves a swap), reports what lies where, with
   an optional override. The game asks "Insert disk 2", checks the disk (a wrong one must not crash), uses DF1: when it has
   one, one set of disks for A500 and A1200, saves survive swapping. CI tests a forced split, including the wrong disk.
2. Afterwards an HDF for games too big for floppies: boots on MiSTer Minimig and on a real Amiga with a hard disk, loads and saves.
3. Both made by the packer. No compiler on the user's machine. A command line plus a machine-readable size and fault report
   for the editor, written down in docs/AMIGA.md. No Commodore files or ROMs shipped.

## What exists

| Thing | Where | Mark |
|---|---|---|
| Packer `ami-pack`: `disk` writes one 880 KB ADF for both machines; `numbers`, `look`, `orders` | `amiga/pack/src/main.rs`, `adf.rs` | [C] |
| Disk contract: 512-byte sectors, 1760 sectors, list of parts 2 sectors per machine, `PARTS` = 63, saves in the last 22 sectors (`SAVES_AT`) | `amiga/contract/src/disk.rs` | [C] |
| Head already has `disk`, `disks`; each part has `disk` (always 0 today) | `amiga/contract/src/disk.rs` | [C] |
| Packer always writes disk 0 of 1 and refuses more than `SAVES_AT` ("too much for one disk") | `amiga/pack/src/adf.rs` | [C] |
| Game reads DF0 only; faults `NoDisk`, `Protected`, `WrongDisk`, `Broken`; `there`, `changes`, `forget` | `amiga/machine/src/disk.rs` | [C] |
| Saves: two tracks in the last cylinder, `seal` and `open` | `amiga/contract/src/disk.rs`, `amiga/machine/src/saves.rs` | [C] |
| Build driver `make.py`: `code`, `disk`, `tools`, `check` | `amiga/make.py` | [C] |
| Committed machine code | `amiga/made/a500.s`, `aga.s` | [C] |
| CI: `rules` (cargo test of the PC crates, `make.py check`), `disks` (vAmiga core and AROS ROM, `look.cpp` drives it, pictures), editor tour | `.github/workflows/amiga.yml` | [C] |
| The C64 agent's code uses `ami_pack`: `story::Packed`, `Names`, `pack`, `told`, `packed`, `read_story`, `orders::orders` | `c64/` | [C]. Keep these signatures |
| `ir2c`, the program that turns LLVM's C into the Amiga's C, is a Rust crate in the public `kblood/rust-amiga` at `ir2c/` (HEAD 19a8fd6) | rust-amiga | [C]. The draft said "not in the repository": it is public, just not in this one |
| On this PC, per the owner's agent (2026-12-23; I have not run it): `ir2c` built, nightly-2026-12-22 installed. The program is only run, its sources are not read | this PC | [T] |
| On this PC: GCC for m68k at `~/.cargo/amiga/gcc/bin` (as, ld, gcc). A rustc nightly folder at `~/.cargo/amiga/rustc-1.103.0-nightly-...` | this PC | [C] for GCC; [T] for the nightly (`AMIGA_RUST` wants `bin/` and `lib/rustlib`, not checked) |
| Python 3.13 | - | [C] |

## Checked today

- `python amiga/make.py check` **fails** on try/editor at 04cf1c9: "made/a500.s was not made from these sources". So the
  `rules` job is red. The draft named CI run 51392434674; I have not looked at CI myself yet.
- The cause is the stamp. `make.py` hashes `amiga/Cargo.lock`. Commit 44c995e, which last made `made/`, has a lock whose stamp
  matches the header of `made/a500.s`. Today's lock gives another stamp; every other input is the same [C, read-only script].
- The game's own dependency closure (normal dependencies, from `ami-game`) is the six workspace crates and nothing from
  outside. It is the same in the old and the new lock [C]. The lock changed only for the PC tools in `ami-pack` (lewton, ogg, ...),
  which the Amiga program does not use. So the program does not change.
- Consequence: the stamp rule is too wide, not the machine code. T1 narrows it; no ir2c needed.

## Decisions (mine; the owner can change them)

- **D1.** Disk 1 is the boot disk: boot block, both programs, the lists of both machines, the common parts (story, words,
  letters, panel, the hero, the sounds and tunes that stay in memory) and the saved games. Disks 2 and up: header, list,
  their parts; no boot block.
- **D2.** Saved games stay on disk 1. The game asks for disk 1 to save or load. The story stamp is the same on every disk, so a
  saved game does not care which disk the player had in the drive. Saves therefore survive any swapping.
- **D3.** The packer decides the split: a greedy pass over the walkthrough (`story/first/walkthrough.txt`) so that disk
  changes are few; a part is repeated on two disks only where that saves a change. Override: a text file with
  `room NAME DISK` lines (DISK from 1, `#` comments); a part-level override is not made (a room is the unit, as the
  walkthrough visits rooms). `--disks N` forces N disks (the CI test uses it). The report is JSON with a version number.
- **D4 (open, leaning).** How the game finds a part that is on another disk without reading that disk first. Measured
  in T2: 29 parts for the A500 and 39 for the A1200 in this story; a room costs 3 to 4 parts. A list holds 63 per machine,
  so a story of about 15 rooms or more would overflow it. Leaning: every disk's list names every part of the story,
  with its `disk` field (that field already exists in `Part`), and the list grows in sectors as the packer needs. No
  separate directory. That is a layout change (FORMAT bump, list sectors), so it goes with T6.
- **D5 (open).** HDF: a Rigid Disk Block with one partition that holds the same image as the floppies, read through
  `scsi.device` instead of `trackdisk.device`, or a filing-system volume read through `dos.library`. Decide in the research task (T13).

## Tasks

Each one: change, commit (explicit pathspec), push, CI check, then update this file. Stop and report if a push is rejected.

**T1. Stamp: narrow it to what the program is made from.** Files: `amiga/make.py` (`stamp()`, and a `stamp` action that
prints it), `amiga/made/a500.s` and `aga.s` (first line only; the code does not change, see the checks above).
Check: `python amiga/make.py check` passes; `git diff` of `made/` changes line 1 only; rules job green on push.

**T2. Measure the parts.** Run `ami-pack numbers` for both machines on this PC (non-Bevy; `CARGO_TARGET_DIR` and `CARGO_HOME`
as the owner set them). Record the number of parts, bytes and free space here. This settles D4.
Check: numbers written in this file, command and output quoted.

**T3. Packer: the splitter (PC only).** New `amiga/pack/src/split.rs`, module line in `lib.rs`, tests in `amiga/pack/tests/split.rs`.
Input: the parts with their room and kind, and the walkthrough. Output: disk of every part, the repeats, the number of disk changes on the walkthrough.
Check: `cargo test -p ami-pack split` on this PC; tests: every part placed; disk 1 holds the common parts; no disk over its
capacity; changes not more than the naive order; `--disks 3` gives 3 non-empty disks; a part repeated only where that saves a change.

**T4. Packer: report and override.** Files: `amiga/pack/src/main.rs`, `report.rs` (new), `amiga/make.py` (`disk` takes `--disks`,
`--place`, `--report`). The JSON has `version`, `machines`, `space` (`first`, `next`), `disks[{n, file, used, capacity, parts[]}]`,
`rooms` (name to the disks, from 1, where it lies), `changes`, `changes_first` and `faults[{code, text}]` (room and part
are in the text, not in fields). Faults: a room or the common parts too big for a disk, a story that does not fit on N disks,
an override line that does not read, names a missing room, or a disk the story does not have.
Check: unit tests; `python -m json.tool` on the output; the one-disk ADF is byte-identical to the one made before this task
(sha256 of both, made on this PC with `AMIGA_GCC` set to the folder above).

**T5. Regenerate the machine code.** Needed before any change to contract, rules, screen, sound, machine or game. On this
PC: `make.py code` with `AMIGA_IR2C`, `AMIGA_RUST` (nightly-2026-12-22) and `AMIGA_GCC` set (the header of `make.py` lists
them); the LLVM tools come from inside `AMIGA_RUST`. Then the made files are committed. The CI job below is the cross-check.
Files: `.github/workflows/amiga.yml` (new job `code`). It builds `ir2c` from
`kblood/rust-amiga` at 19a8fd6, installs nightly-2026-12-22 with rust-src and llvm-tools as `AMIGA_RUST`, takes GCC from the
cached vsix as `AMIGA_GCC`, runs `make.py code a500 aga`, compares with `made/`, and uploads the result as an artifact.
Check: the job is green; the result is compared byte for byte, and the first run's answer goes in this file. Needed before any change to contract, rules, screen, sound, machine or game.

**T6. Layout: per-disk lists and the directory (D4).** Files: `amiga/contract/src/disk.rs`, `lib.rs` (`FORMAT`), `amiga/pack/src/adf.rs`.
The packer writes one file per disk, each with its own header and boot block only on disk 1. Check: contract and pack unit tests
on this PC; the machine code regenerated by T5 and committed from its artifact; `make.py check` green.

**T7. Game: the disk prompt.** Files: `amiga/machine/src/parts.rs`, `disk.rs`, `amiga/game/src/` (the text). When a part is on another disk:
"Insert disk N", poll until the right one is in, check the head (magic, format, disk number, stamp). A wrong disk is asked for
again and does not crash. Check: CI emulator test (T9).

**T8. Game: DF1 and saves.** Files: `amiga/machine/src/disk.rs` (unit 1), `saves.rs`. If DF1 has the disk, it is read there
without a prompt. Saves go to disk 1 (D2), with a prompt when disk 1 is not in. Check: emulator test: save on disk 3, swap, load it.

**T9. Emulator harness.** Files: `amiga/test/look.cpp`, `look.py`, new order files `amiga/test/split.txt`. Orders: insert a
disk, insert the wrong one, put one into DF1. Check: local `python -m py_compile`; the test runs in CI.

**T10. CI: the split.** Files: `amiga.yml` (job `split`): `--disks 3` forced, the auto split with two and three disks, the wrong
disk in the middle of the walkthrough, for both machines. Pictures as an artifact. Check: job green in CI.

**T11. The packer for the user.** Files: `amiga.yml` uploads `ami-pack` for Windows and Linux as an artifact. Check: the Windows
binary runs here on `numbers` (non-Bevy build, same environment as T2).

**T12. Docs.** Files: `docs/AMIGA.md` (floppies section, report format, how to run the packer, what CI does and does not
cover). Check: `ami-pack numbers` figures match the table.

**T13. HDF: research first.** New `docs/work/AMIGA-HDF.md`: RDB layout, `scsi.device` raw access against `dos.library`, what
Kickstart 1.3 and 3 boot from an IDE hard disk, MiSTer Minimig's HDF format, what vAmiga can attach. Decide D5. Check: each claim with a source.

**T14. HDF: the packer.** `ami-pack hdf --out game.hdf`: RDB, partition, boot block, the same parts. Check: unit test reads the RDB back and checks its checksums.

**T15. HDF: the game.** Raw partition access through `scsi.device`; saves in the partition. Check: CI boot in vAmiga with an HDF on the A1200.

**T16. CI: the HDF.** A job in `amiga.yml` boots the HDF in vAmiga, loads a game and saves. Check: green in CI.

**T17. Docs and the hardware list.** The HDF section of `docs/AMIGA.md`, and a checklist for MiSTer Minimig and a real Amiga
with a hard disk. Those are not tested by CI; the owner tests them. I do not touch the MiSTer or Desk 09 without a word from the owner.

## Progress

- **Step 1** (this file, first draft taken over): committed c7356e9, pushed.
- **T1** stamp narrowed, `make.py stamp` added; `make.py check` passes here; `made/*.s` header line rewritten, nothing else
  changed. Commit 8d54077, pushed. The CI run for 8d54077 was cancelled by a later push to the same branch (concurrency
  group), so the rules job of that commit is still to be read: CI result pending in this file.
- **T2** measured on this PC, `ami-pack numbers` (release build, non-Bevy, 33 s; `--locked`):
  - A500: 29 parts, 480148 bytes, 350720 bytes on the disk (packed, rounded to sectors).
  - A1200: 39 parts, 716138 bytes, 484352 bytes on the disk.
  - The shared parts are stored once. The single disk is 863 KB of 869 KB full, as docs/AMIGA.md says (not re-measured).
- **T3** splitter in `amiga/pack/src/split.rs` (greedy walk, copies that save a change, fixed `--disks N`), tests in
  `amiga/pack/tests/split.rs` (9, pass on this PC). Commits 82642d2 (splitter, `orders::visits`) and ba0b051 (faults with codes).
  On the real story (`story/first`, 3 rooms, 94-step walk): one disk fits, 0 changes; forced 2 disks gives 1 change on the
  walk (8 without copies); forced 3 gives 0 changes. The walkthrough is short, so the numbers say little about bigger stories.
- **T4** report and override, commit 029f659, pushed; CI run 51399347472 queued when this was written (result to read). `report.rs` (new) and `ami-pack disk --report FILE
  [--disks auto|N] [--place FILE]`; `make.py disk` passes these through (`--report` and `--place` are made absolute).
  Space: disk 1 has the room left after the programs of both machines, the other disks the whole part area.
  The one-disk shortcut: if all distinct parts fit on disk 1 nothing is split. Check on this PC: unit tests pass; `python -m
  json.tool` on the report of the real story and on an override with faults; the one-disk ADF is byte-identical to a build of
  HEAD (sha256 416de95374fb419cfcbeaac48195a3eaead2e3aca41656aabec11f531262cccc both ways; the HEAD build was made from
  `git archive` in a scratch folder, the checkout was not touched). A story that needs several disks gives the report and an
  error, not an ADF: several-disk ADFs are T6.

- **T5** made here, with the tools the parent named (ir2c in the editor's target folder, nightly-2026-12-22 as `AMIGA_RUST`,
  GCC 15.1 as `AMIGA_GCC`): `make.py code a500 aga` writes `made/*.s` byte-identical to the committed files (git shows no
  change under `amiga/made`). The workflow has a new job `code` (rust-amiga at 19a8fd6, `--locked`; the nightly from rustup;
  GCC from the vsix by sha). CI result of 1ef2be7: **red**. Linux makes different code from the same sources: not only symbol
  hashes (`Cs…`, `g_anon_…`, `_llvm_…`) but register allocation and frame sizes (about 13000 lines per machine differ after
  normalising the hashes). So a byte compare across hosts can never pass. Changed (commit pending): the job still builds and
  uploads its `made/`, and shows `git diff --stat` for information. `made/` stays what the PC made; `make.py check` (stamp)
  guards it. The byte compare was my design error; the owner should decide whether CI should keep a Linux copy at all.
- **T4 regression, found by CI (disks job of 1ef2be7, step "The same with a story changed in the editor").** The packer read
  `walkthrough.txt` from `--story`, and the editor's staged story has none, so `ami-pack disk` failed (uncaught io error).
  Fixed (commit pending): no walkthrough means an empty walk: nothing copied, no changes counted. Checked: the one-disk ADF is
  still `416de953…` with and without the walkthrough.
- **T6** per-disk layout (D4), in `adf::disks`. Disk 1 boots and has the programs; disks 2 and up have no boot block. Each
  machine's list names every entry of every disk, in the same order on each disk; each entry has the disk and the sector on
  that disk. `FORMAT` stays 3: the fields `disk` and `disks` were already there, and a bump would change the one-disk ADF.
  The bump waits until the game reads the disk field (T7); until then a multi-disk set must not be shipped.
  Output: `gannet.adf` for one disk, `gannet-1.adf`, `gannet-2.adf` ... for more. Faults: `too-many-parts` (a list holds 63
  entries per machine, copies included). Tests: `amiga/pack/tests/disks.rs` (2, pass). Real story forced to 2 disks
  (`--disks 2`): 733 KB and 190 KB; read back with an independent Python reader (LZ4 decoded): every part equals the same part in
  the one-disk ADF, the lists are identical on both disks, room 0 is on both disks, room 1 on disk 2, the commons on disk 1.
  CI: 63a79f1 (T6 commit) was cancelled twice by later pushes to the same branch (concurrency group; 57748b1 and 0f90ad8 by
  other lanes). Run 51403159588 on 0f90ad8, which contains 63a79f1, is green: rules, code and disks (the single ADF test and
  the editor tour). So T6 is verified in CI. The game still reads disk 1 only (T7).
- **T7** committed 913555b; CI run 51404599124 on it is green: rules, code and disks (the single ADF test). The game asks
  `Insert disk N into the drive.` (N counted from 1; `pages::INSERT`, `INSERT_END`). `Store::find` prefers a copy of a part on
  the disk in the drive (`Parts::drive()`); `Store::new` merges parts only when disk and sector are both equal. The one-disk ADF
  is no longer `416de953…`: it is `49f32a96…` after T7 and was rebuilt here for the T8 change below. Not yet tested: the
  game asking for disk 2 (needs T9 and T10).
- **T8** part 1 (saves), in `play.rs`: a save or a load asks for disk 1 first when it is not in the drive (`first_disk`,
  using the same `wait` as the parts loader; `ask` was split so both share it). The one-disk ADF packs at 867 of 869 KB.
  Not yet: DF1 reads (unit 1 of trackdisk is not opened; `Disk` has one request), and the emulator test "save on disk 3,
  swap, load it" (T9).

- **T8** part 1 is committed as 394aeb5: CI run 51405658987 is green (rules, code, disks).
- **T9 and T10** (part, written, CI pending): `amiga/test/look.py` has two tries, `split-a500` and `split-aga`. The orders are
  the walkthrough's (`whole.orders`) up to the click on the shed door, then: disk 1 out, `run 400`, a picture of the prompt,
  the wrong disk (gannet-1), `run 200`, disk 2 (gannet-2), then the shed picture and `is 2 3`. The shed is on disk 2 only (the
  report of a two-disk build: lamproom and shed on disk 2, quay on both). The disks come from a new step in the `disks` job:
  `make.py disk --disks 2 --out dist/split` (gannet-1.adf, gannet-2.adf). The check: `look` must reach the shed with disk 2,
  and the picture of the prompt is kept for the artifact. Not yet: a forced `--disks 3` and the auto split (T10 says both),
  and no check that the prompt text is on screen (the picture only).

- **T9/T10 CI: red**, runs 51407401376 (af81975) and 51408107519 (6207571), disks job, `split-a500` and `split-aga`.
  The prompt is on screen (picture 10, 7 colours). After the wrong disk (gannet-1) and then disk 2 (gannet-2), the picture is
  still the prompt (11-disk-2, 7 colours) 10 s later; `trackdisk.device` is idle (no read pending); the game stays in quay
  (room 1), `calm 6000: no rest`. The harness logs no error for any `in`.
  Ruled out: gannet-2's header (GANT, format 3, disk 1 of 2, stamp c01b0f02, the same as disk 1); its size (901120 bytes, as
  gannet-1); the harness failing to insert it; the trackdisk read of the list (no read pending, so the game is not reading).
  Not ruled out: the game's `Parts::look` for disk 2 returning false in the emulator (the `ours` read failing, or `there`/
  `changes` answering differently for a disk put in after the wrong one). Settling it needs the emulator: a probe that prints
  the return of `look` and of the read in `ours`, or a CI run with the trackdisk error codes. This PC cannot run it.

- **T9/T10 probe (CI pending):** `ami_machine::parts::seen` (9 words: the disk asked for, the drive's changes, whether a disk
  is there, the read of the list, the head's disk and disks, its stamp, the game's stamp, the disk taken to be in the drive,
  how often `look` ran) is copied by the game's wait into told words `SEEN`..`SEEN+8` (114..122). `test/look.cpp` `probe` prints
  them; the split test prints them after the wrong disk and after disk 2. `disk probe-N.adf` keeps what the drive holds, and
  `look.py` checks it against the file that was put in (the disk change reaches the emulated drive). Single ADF: 868 of 869 KB.
  The result of the probe goes here with the fix.

- **T9/T10 probe result (CI 51409612704, commit 232ea80), both machines:** the probe words after
  gannet-1 went in: the header read was gannet-1's (disk 0 of 2), refused correctly. After gannet-2 went in: the drive changes
  counted up (4), a disk was there, the read was OK, but the header was still gannet-1's (disk 0 of 2): stale. The drive held
  gannet-2 (the dump after the run matches it byte for byte). The stamps agree (3842). So the cause is the device's track cache:
  the game read track 0 of gannet-1 before, `forget()` (CLEAR) did not drop it, and the header read of track 0 returned it.
  Fix attempt 1 (commit after 232ea80): after `forget()`, read the first sector of track 1 (replaces the kept track), then read
  the header. The probe stays. Single ADF: 868 of 869 KB.
  **Result of fix attempt 1 (CI 51411254664, commit 89869e8): red, both machines.** The probe after gannet-2 went in still read
  gannet-1's header (disk 0 of 2, read OK), so the stale header is not only the one track kept. The harness dump after the run
  holds gannet-2 (byte for byte), so the drive has the right disk. The read still returns the old disk's header. The cause is
  below the game's disk check (trackdisk.device or the emulator's disk change), and the game's check is doing what it should
  with the header it gets. Not yet tried: a motor cycle before the read, or a check of the CLEAR result. Stopped here: two
  attempts (the probe, then fix attempt 1) are not enough to settle it, and the next step needs a decision (see the report).

- **T9/T10 last diagnostic (commit pending):** the probe now has 12 words: 9 the clear command's result (0 ok), 10 the change
  count after the header read, 11 the first two bytes of the header read ('GA' expected). The game does a motor cycle before the
  header read, and the track-1 read of attempt 1 is gone. The harness empties the drive for six seconds between the eject
  and the insert of gannet-2 (before, it replaced gannet-1 at once, with no empty drive). One attempt, then stop and report.

  **Result (commit c6891ad, CI run 51413614631, `disks` job failed; `split-a500` and `split-aga` both "not good (1)"):**
  - Probe words (slot order: 0 asked, 1 changes at start, 2 there, 3 read result, 4 header disk|disks<<8, 5 header stamp, 6 game stamp, 7 taken, 8 look count, 9 clear result, 10 changes after header read, 11 first two header bytes), identical on A500 and AGA:
    - drive empty: `1 0 0 0 512 3842 3842 0 51 0 0 18241`
    - gannet-1 in (wrong disk): `1 1 1 0 512 3842 3842 0 54 0 1 18241`
    - gannet-2 in (after the empty gap): `1 2 1 0 512 3842 3842 0 64 0 2 18241`
  - The clear command returns 0 (ok). The change count goes 0, 1, 2 with each swap, so the change signal reaches the emulated drive. The drive holds the right disk (`the drive held gannet-2.adf: yes`, on both machines).
  - The header read after gannet-2 is still gannet-1's (disk field 0 of 2, not 1 of 2). The motor cycle before the read and the empty gap do not change it.
  - Conclusion: the cause is below the game's check, in the emulated drive's track data after a disk change (the read returns the track buffered for gannet-1). The game-side fixes so far do not change it. Stopped as instructed. Next step is outside this lane: a harness or emulator-side check of how vAmiga serves track reads after a disk change (the `in` order), or a decision to keep the split test red.

## HDF progress (T13, T14)

- T13 done: research and decision D5 in `docs/work/AMIGA-HDF.md`, with sources (Linux RDB header and amiga.c, read in full).
- T14 done locally: `ami-pack disk ... --hdf FILE` (`amiga/pack/src/hdf.rs`). Three unit tests pass; the one-disk ADF is
  byte-identical with and without `--hdf`. CI's `disks` job now also writes `dist/game.hdf` (artifact `amiga-disks`). CI run 51416350285 (fce69b0): `rules` and `code` green; `disks` step 6 (the one-disk ADF and `game.hdf`) green; every single-disk emulator try green (a500, aga, a500-more, aga-more, a500-1mb, a500-over, aga-over); only `split-a500` and `split-aga` red, as documented (same probe pattern as before).
- Next: T15 (the game reads the partition through scsi.device) needs the game code and the emulator in CI, one step at a time.

## Hand test files (CI artifact)

- The two-disk set for a test by hand is in the artifact `amiga-disks` of every `amiga` run that passes the `disks`
  job's upload step: `split/gannet-1.adf` and `split/gannet-2.adf` (the single disk is `gannet.adf` in the same artifact).
  Download it from the run's page on GitHub, then insert gannet-1.adf and, when the game asks, gannet-2.adf.
- (The split test stayed red until 2026-12-25; see below.)

## Why the `amiga` run was red, and the end of T9/T10 (2026-12-25)

- **The plain tries** looked for `dist/gannet.adf`, but since 47cb9fb the first game needs two disks (791 KB and 190 KB). `look` now changes the
  disks when the game asks (told word `WANTED`), and the Christmas game, which is one disk, is played to its end as well.
- **The stale header after a swap (T9/T10)** was neither the emulator nor the game's check: the trackdisk.device of AROS keeps the last four
  tracks it has decoded (since 839ea77ad7, July 2026) and never drops them for a new disk. `maybe_detect` would, but only for a disk whose
  format is not known, and `TestInsert` finds the format out as soon as a disk goes in. `CMD_CLEAR` does not touch them. (Read in the AROS sources.)
  So after a wrong disk its header came back for the right one, and other tracks of the old disk could have come back as well.
- **The fix:** when the drive's change count has moved, `parts.rs` reads eight other tracks first (`fresh`), which pushes all four out;
  only then the header. It takes about two seconds a swap. A real Kickstart is not known to need it; not tried there.
- `hdf-aga` and `hdf-over` can not pass as the HDF build is made (see `AMIGA-HDF.md`); they are reported, but do not count (`KNOWN`). Since 2026-12-26 the game is started by AmigaDOS, and all hard disk tries pass.

## Traps

- The lock and the stamp: any change to contract, rules, screen, sound, machine or game changes `made/` and needs T5 first.
- `amiga/Cargo.toml` `--locked` in CI: no new crate without updating `Cargo.lock` in the same commit.
- Only `amiga/**`, `.github/workflows/amiga.yml`, `docs/AMIGA.md` and `docs/work/AMIGA*.md` are mine. The C64 and
  editor code uses `ami_pack`: keep its signatures or tell the owner.
- No Commodore ROM or file in the repo. AROS ROMs come from the emulator's sources in CI and are never committed.
- Never compile Bevy or run an emulator on this PC; CI does. Tests silent.
- The checkout is shared: `git commit -- <paths>`, never `add -A`, never reset, stash, rebase or switch.

## MiSTer result, 2026-12-24 (test sub-agent)

Second pass (same day). Files left on the rig for hand tests: `/media/fat/games/Amiga/AdventureBevy/gannet-1.adf` and
`gannet-2.adf` (MD5 cb0e8550... and 3bddf820...); test profile `/media/fat/config/AdventureBevy.cfg` (Kickstart 3.1,
two floppy drives). Run 51440007658 (head d732a46), core `_Computer/Minimig_20260907`.

- **Works:** both disks at boot, by MGL: `<file delay="1" type="f" index="0" .../gannet-1.adf/>` and `<file delay="2"
  type="f" index="1" .../gannet-2.adf/>`. The game starts, and at the shed door it asks "Insert disk 2 into the drive."
  The game reads DF0 only, so the mounted DF1 does not help yet.
- **Not verified:** the swap in the OSD (F12, Enter on the DF0 row, Down, Enter, F12). Thirteen seconds later the prompt is
  still there. Whether the OSD mounted gannet-2 is not known: no OSD picture, Main's log goes to the console, and the ADFs
  are not held open by Main. The wrong disk and the A500 profile were not tried.
- **From Main's source:** a mid-game MGL cannot swap a disk: `xml_load` always loads the RBF, so the core resets. A swap
  has to go through the OSD. Each floppy row is `dfx:`, one per drive; the row number is the MGL index. Drive count is
  the second byte of `mm_floppyTYPE` (speed, drives) at 0x410 in the profile: drives 1 gives two drives.

## T8 part 2: DF1 reads (2026-12-24)

- **Build split.** The second drive is in the `two` build only: `make.py code two-a500 two-aga` and `make.py disk --disks 2 --two`
  (the program with `two`). The plain single ADF is the HEAD program with the same code paths, so it stays one disk: 132564 bytes
  of program (HEAD 132308), disk 1 at 869 of 869 KB. A two-drive program in the single ADF did not fit (the story needed a second
  disk, "room 0 has no disk left"), so the second drive is not in the plain build.
- **Code.** `machine/src/disk.rs`: `select(drive)`, drive 1 opened once with its own request and port (`Request::open_unit`); a read
  that is begun finishes on the drive that began it. `machine/src/parts.rs`: `look` first finds the drive that is known to hold
  the disk (no read), then reads the drives whose contents are not known (a drive found with another disk is skipped until its
  changes count moves). A part keeps its drive and is selected again before each step.
- **CI.** `amiga.yml` builds `dist/two` (gannet-1.adf and gannet-2.adf, in the `amiga-disks` artifact). `look.py` has the tries
  `two-a500` and `two-aga`: gannet-1 in DF0 and gannet-2 in DF1 (put in after the title page), the walk to the shed, then `is 2 3`. No swap.
- **Status:** CI run 51467884865 (c8484d1): `two-aga` passed; `two-a500` failed on its first picture only (01-loading had 1 colour
  at 18 s, 6 expected). Cause: gannet-2 was put into DF1 before the boot, which changed the loading screen. Fix attempt 1 (af4f6e8):
  `look.py` puts gannet-2 into DF1 after `page 1 3000`, still before the walk. CI run 51469465849 (af4f6e8): `two-a500` and `two-aga`
  both pass (shed reached, `is 2 3` ok). The single-disk tries stay green. The other drives (DF2, DF3) are not used: a default
  A500 or A1200 has only DF0 and DF1 in the emulator.

- **2026-12-24, two-drive MiSTer run: not done.** The rig was held by another bench run (RustBench, lock D-bench 01:10:18), so nothing was written or loaded on it. Set used: the `two/` folder of run 51469465849 (af4f6e8). The emulator result of that run: `two-a500` and `two-aga` reach the shed picture; `split-*`, `hdf-aga` and `hdf-over` are still red.

## Editor's new-game tour: the packer panic (2026-12-24)

- **Cause.** `amiga/pack/src/palette.rs` `shake` drew its dice with `roll(self.free.len())`. A game with no number free to choose
  (its pictures all have their colours given) gave `roll(0)`: a division by zero, which stopped `make.py disk` on the editor's new game
  (`crates/adv-editor/tours/new.txt`).
- **Fix.** `shake` returns at once when no number is free or there are no sources (nothing to shake). The test
  `palette::tests::solves_without_free_numbers` solves those cases; without the fix it panics with the same divide by zero, with it
  it passes (checked locally: `cargo test -p ami-pack solves_without_free`).
- **Not verified.** Only the palette step is checked. Whether the rest of the packer finishes on the new game is unknown until a
  `build amiga` runs on it. The new game is made by the editor, so that build is the editor lane's to run.
- **For the editor lane.** `new.txt` (line 20) still says the Amiga packer stops on this game. It can now take `build amiga` and a
  shot after the `build c64` line. That file is not the Amiga lane's, so it was not edited here.

## DOS lane: save in play returns 0 bytes (2026-12-24)

- **Asked.** `Game::save` returns 0 in the DOS player after one click (docs/work/DOS.md, d0d1ca4), so `State::all` seems to fail a
  count bound.
- **Host tests, all save after every step now.** `same.rs`: `saves_after_one_click` (a walk click from a new game, then a grid of
  walk clicks across the 320 x 240 screen); `every_answer_is_the_same` (every verb and item on every thing, at every walkthrough step,
  each trial saved); `wild_players_see_the_same` (random inputs, saved after each one; 40 games of 300 inputs at most, run once wide).
  All pass: no state reached on the host fails `State::all`. The bug is not reproduced.
- **Amiga.** The Amiga saves with the same `Game::save`, so the same states are covered there; no failure found on the Amiga.
- **Still open.** The DOS failure is in a live 32-bit game. What remains is either a state the host tests never reach, or the DOS side
  (a buffer or memory overlap in the loader or the player). The count that fails would show it: the message of `can_save` names
  held, choices, speaking and the deepest thread against their bounds; the DOS player should print the same numbers at the failure.
