# Study: SuperCPU, turbo and REU for the Commodore 64 player

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.

Status 2026-12-25: a study. Nothing was built, run or flashed, and no code changed. Each part says what was **read** in a source and
what is **reckoned** from it. Nothing here was measured on a SuperCPU, an Ultimate or MultiCore by us.

## Verdict

1. **Possible, but a SuperCPU build should not come first.** First make the normal cartridge safe at high speed and let it switch on
   the turbo of the C64 Ultimate's own firmware. Reckoned: most of the gain, for a small part of the work, and still one cartridge.
2. **The unchanged cartridge gains less on a SuperCPU than "20 MHz" suggests.** Rules, menus and tables run from the cartridge, and
   cartridge reads stay at about 1 MHz there. A SuperCPU version must first copy them into its fast memory.
3. **On MultiCore a SuperCPU version can still be an EasyFlash cartridge.** On a real SuperCPU it probably can not: CMD's manual rules
   out cartridges that start the way EasyFlash does. There it would have to be a disk (`.d81`) or another kind of cartridge.
4. **We have no REU support today, only a plan.** And MultiCore's SuperCPU core has no REU since 0.3.4: there it is SuperCPU **or**
   REU. The SuperCPU's own 16 MB does the REU's job.
5. **Commodore's and CMD's ROMs do not block CI.** VICE has its own replacement for the SuperCPU ROM. Whether VICE's SuperCPU
   emulator can start our EasyFlash is doubtful, and nobody has tried.

**Recommended:** option A below, then one evening of tests on the C64 Ultimate, then decide on B.

## Is there REU support already?

No (read in the code). Player, packer and tests never touch the REU. What exists is a plan: "REU: optional" in
[TARGETS.md](TARGETS.md), row H "not started" in [C64.md](C64.md), and "left out" in [c64/scroll/README.md](../../c64/scroll/README.md).

**The clash with EasyFlash is real, but has a way around it.** A normal EasyFlash has 256 bytes of RAM at $DF00, where the REU has its
registers. The Ultimate's documentation says it switches the REU off for a normal EasyFlash (CRT type 32, subtype 0), and has a
subtype 1, "REU-aware", which leaves $DF00-$DF1F free. Our player only uses $DE00 and $DE02, so it would qualify. `cart.rs` still
writes subtype 0: the planned mark is not there yet.

## The machines

| | C64 Ultimate, own firmware | C64 Ultimate with MultiCore, core `c64scpu` | Real SuperCPU (V2) |
|---|---|---|---|
| Processor | 6510, up to 64 MHz | 65816, 20 MHz or 1 MHz | 65816, 20 MHz |
| Writing what the VIC shows | no penalty documented | as the SuperCPU: about 1 byte per microsecond | the same |
| Running from cartridge | not documented for an emulated cartridge; a real one is always at 1 MHz | about 1 MHz | about 1 MHz |
| Extra memory | REU (up to 16 MB) | 16 MB SuperRAM | up to 16 MB SuperRAM |
| REU | yes, with subtype 1 | **no** | yes, by CMD's manual |
| Our EasyFlash | yes | EasyFlash works at 20 MHz on their board; ours not tried | **probably not** |
| ROMs the user must supply | - | SuperCPU, BASIC, KERNAL, character ROM | - |

## MultiCore

<https://github.com/Jondalar/TRX64U-MultiCore>, by Jondalar, GPL-3.0. A hobby firmware for the C64 Ultimate that loads whole machines
("cores"). First published 2026-10-23, latest release **0.3.7** of 2026-12-22. The SuperCPU core now has its own repository,
<https://github.com/trx64-mc/c64scpu>, version 0.4.0. All of this was read in the README, manual, design notes, source and releases.

**Installing.** It **replaces the firmware in the flash memory**: an update file on a USB stick, "Run Update". It first saves the old flash
to the stick, and the original firmware stays startable from the boot menu (hold C= when switching on). The author gives no warranty; a
power cut while flashing can leave a dead board that needs a USB-Blaster. That is the owner's decision; nothing was installed for this study.

**State.** The README calls the core "maintained", its manual still says "experimental". Tested by the author on the C64 Ultimate only.
Timing, registers and mirroring follow VICE's SuperCPU. SuperRAM sits behind a small cache; a miss costs more than on the original.

**REU.** The manual, the design notes and the source say it was removed in 0.3.4, "the 16 MB RAM the thing has anyway". The core's README
still lists one; I take that line to be out of date.

**Loading.** `.prg`, `.p00`, `.d64`, `.g64`, `.d81` and `.crt`.

- Tested by them: EasyFlash at 20 MHz and Magic Desk.
- **Not** tested by them: EasyFlash at 1 MHz, starting cold with a cartridge, removing it, a real cartridge in the port, and
  **writing the flash back to the file, which is how our saved games work**. The setting is `Save Changed Cartridge`.
- One cartridge game (*Lykia*, not an EasyFlash) is known to fail.
- To start an EasyFlash at all, the core restarts the processor when the cartridge takes over. That is their addition; a real
  SuperCPU does not do it.

**Network.** The stock firmware does not run underneath, so its REST interface is gone. MultiCore has a similar one of its own:

| | |
|---|---|
| Read and write memory | same addresses as the Ultimate (`machine:readmem`, `machine:writemem`); a token is needed |
| Start a cartridge the Ultimate's way (`runners:run_crt`) | route exists, but the SuperCPU core does not register what it calls, so by the source it answers 501 |
| Start a cartridge its own way | `POST /v1/ops/c64scpu.run_crt` with a path to a file on the stick; may ask on the screen first |
| Files | the boot menu has FTP on port 21, without a password |

So a remote test is likely possible, but scripts for the Ultimate need changes. Read in the source on the main branch, not tried.

## What the SuperCPU does (read in CMD's manual and in VICE)

- **Finding it:** bit 7 of $D0BC is 0 with a SuperCPU. Bits 7 and 6 of $D0B0 are 01 for a V2. MultiCore reports itself as a V2. The Ultimate
  can also answer at $D0BC, so check $D0B0 as well before using 65816 instructions.
- **Speed:** a write to $D07A gives 1 MHz, to $D07B 20 MHz.
- **Memory the VIC sees** is a slow copy ("mirroring"). One write is buffered; the next must wait. Reads are always fast.
- **Which part is copied** can be limited. A V2 has a mode for $C000-$FFFF, all our picture needs today. The scrolling prototype
  also shows $8000-$BFFF, and no single mode covers both: leave everything mirrored there.
- **SuperRAM** can hold code and data; the REU's kind of copying does not reach it.
- **REU:** "fully compatible" and no need to slow down, says CMD. VICE's emulation of the two together is marked unfinished.
- **Cartridges:** "Cartridges that use the 'Ultimax' memory map will not work with the SuperCPU." EasyFlash always starts in that map. I
  searched for reports of a real EasyFlash on a real SuperCPU and found none.

## What speed would give the player

Known, measured in VICE earlier ([c64/scroll/README.md](../../c64/scroll/README.md)): 26 pictures a second standing, 14 walking, 8 or 9
reckoned while also scrolling. A walking picture takes 71,000 steps; PAL has 19,656 in a fiftieth of a second.

**Everything below is reckoned, not measured.** The picture can not change more than 50 (NTSC 60) times a second at any speed.

| | Now | Ultimate turbo, option A | SuperCPU, unchanged cartridge | SuperCPU version, option B |
|---|---|---|---|---|
| Walking, pictures a second | 14 | up to 50, if the cartridge's memory is fast too | better than 14; how much is unknown | up to 50 |
| Walking and scrolling | 8-9 | up to 50 | unknown | up to 50 |
| One new column of a wide room | 33,400 steps, 1.7 pictures of time | under a tenth of a picture at 20 MHz | little better: its programs run from cartridge | about a third of a picture |
| Parallax (far layer) | 2,700 steps more | hardly counts | - | hardly counts |

- **Wide rooms get simpler, not only faster.** The prototype spends about 134 of its 175 KB per room on prepared programs, only to
  save time. A fast processor could copy the plain dots and colours instead. But a room packed that way no longer scrolls on a normal C64.
- **The art does not get better.** Colours, sprites and dots are the VIC's. Speed buys smoothness, wide rooms, parallax and
  quicker menus. The game's own pace stays right, because it counts pictures and not steps.
- **A REU alone** (1 MHz) helps only with copying: scrolling from about half of all time to 5 % (reckoned in TARGETS.md). It does nothing
  for the 71,000 steps of a walking picture, which I take to be mostly calculation.

## Does fast code break the player?

Read in `c64/player`, judged without running:

- **Safe:** the interrupts wait for a line of the picture, not for a number of steps. Game time and flash timeouts count pictures.
- **Likely to go wrong:** two short waits in `irq.s` that do count steps, at `wait:` (12 steps before a person's colours change) and
  `panel:` (before $D016 changes). At speed they end too early: probably a flicker in one line, no crash.
- **To check:** the keyboard scan reads soon after it selects a row, and a real keyboard may need longer. Mouse and flash writing too.
- **Remedy:** wait for the raster position, or go to 1 MHz in the interrupt and back. One author who made a turbo version of his game reports
  that a raster loop broke from 4x on; MultiCore's measurements found the picture and interrupts steady at 64x.

## Options

| | What | Effort | Risk |
|---|---|---|---|
| **A** | **Same cartridge, safe at speed.** Replace the two waits; find the turbo and switch it on; a line in the manual about the setting. Helps the Ultimate at once and is needed for everything else | small | low. The player must allow it in the menu ("Turbo Control"); CI can not test it, as VICE has no Ultimate turbo |
| **R** | **REU, optional.** Subtype 1, find it, use it for copying while scrolling. For normal C64s, the Ultimate and the MiSTer | medium | medium: MiSTer and Ultimate treat $DF00 differently. Pointless on MultiCore's SuperCPU |
| **B** | **SuperCPU version, still EasyFlash.** At the start, copy rules, menus, tables and rooms to SuperRAM and run them there; mostly the same C code | medium to large | medium: memory above 64 KB needs hand-written 65816 routines; depends on a young hobby core; saving is untested there |
| **C** | **B for a real SuperCPU**, from a `.d81` or another cartridge type, saving to disk | large | high: no such machine known here to test on |
| **D** | **Everything in native 65816 code** | very large | high, for little: the VIC's memory is then the limit, not the processor |

A separate version makes sense from B on: it needs its own memory layout. A and R stay in the one normal cartridge.

**Tools.** llvm-mos knows the 65816's instructions (`mosw65816`, read in its source). I found no sign that its C compiler makes 16-bit native
code. So: C as now, compiled as fast 6502 code, plus a few routines in assembler.

## Testing in CI

- VICE's `xscpu64` needs a SuperCPU ROM and a character ROM. VICE's source contains **its own replacement** for the first; for the
  second our tests already use a stand-in. So we need no ROM of Commodore or CMD.
- **The replacement is missing in Debian's package** (read in its file list; Ubuntu's list did not load). CI would take it
  from VICE's source; check its licence first.
- **Open: whether `xscpu64` starts an EasyFlash.** A comment in MultiCore's source on VICE's memory table suggests it does not. If so, B
  needs a second way to start for tests, such as a `.prg` that finds its data in SuperRAM.
- As before, emulators run in CI only.

## To test on the C64 Ultimate

Without flashing anything, with the original firmware:

1. Today's cartridge with the turbo set by hand to 20 and to 64 MHz: does it start, what flickers, do keys and mouse work? Pictures a
   second while walking. This also answers whether an emulated cartridge is fast.
2. Does saving work, then "Save Cartridge", restart, load?
3. After A: does the game switch the turbo on by itself, and does it stay quiet when the menu forbids it?
4. For R: a cartridge with subtype 1 and the REU on. Does a pattern come back?

Only if the owner decides to install MultiCore: the unchanged cartridge at 20 and 1 MHz; pictures a second; saving and the write-back to the
file; which commands work over the network.

**Unknown until then:** how much of a walking picture is spent in cartridge code; every "up to 50" above; whether a real SuperCPU really
refuses an EasyFlash; whether the owner has a real one.

## Sources

- **SuperCPU:** CMD, *SuperCPU 128 V2 User's Guide* (text on archive.org): mirroring modes, registers, cartridges, REU.
- **EasyFlash:** skoe, *EasyFlash Programmer's Guide*: starts in Ultimax, RAM at $DF00.
- **VICE:** manual and source (`scpu64*.c`, `data/SCPU64`); <https://packages.debian.org/sid/amd64/vice/filelist>.
- **Ultimate:** <https://1541u-documentation.readthedocs.io>, pages on turbo and cartridges; an author's report on 64 MHz,
  <http://dreisechzig.net/c64turbo.html>.
- **MultiCore:** README, INSTALL, manual chapters 11 and 16, `docs/turbo-measurements-gideon.md`, specs T182 (the core), T268 (REST) and
  T310 (cartridges), `coreapp/src/rest.cc`; in `trx64-mc/c64scpu`: README, `cores/c64scpu/app/lib/c64scpu.cc`, `scpu_mem.v`.
- **llvm-mos:** `MOSDevices.td`.
- **Ours** (parts of it lie in bevy-retro's `c64/run` by now)**:** `c64/player` (`boot.s`, `irq.s`, `low.s`, `flash.s`, `link.ld`, `ui.c`, `save.c`), `c64/pack/src/cart.rs`, `c64/scroll/README.md`.
