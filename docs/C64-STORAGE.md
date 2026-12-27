# C64: where a big game keeps its data

Notes from moving Lemmings 2 (100 levels, about 12.5 MB of prepared level data) to the C64, 27 December 2026.
Each statement says how it is known: **measured** (by us), **documented** (vendor's text), **untried**.

## The short answer

- On a **C64 Ultimate or Ultimate 64**, keep the files on SD/USB (FAT, limited only by the card) and let the program pull them into the
  REU through the Command Interface. **Tried** on a C64 Ultimate, firmware 1.2.1.
- A **cartridge** can now be 4 MB there (documented), and compressed level data may fit (measured, see below).
- A **1541-style disk** is too slow and too small for this much data.

## Choices

| Choice | Room | For | Against |
|---|---|---|---|
| Files on SD/USB, loaded to the REU by the program | card size; REU up to 16 MB | no serial bus, no disk images | Ultimate only; not in VICE |
| REU image preloaded from the menu | 16 MB | no loading code | set up by hand |
| Files on SD/USB through the Software IEC drive | card size | ordinary KERNAL `LOAD`; also a DMA load through the Command Interface | Ultimate only; speed not stated |
| Cartridge `.crt` | up to 4 MB on Ultimate (1 MB for EasyFlash) | starts by itself | which types can use 4 MB is untested |
| D64 / D71 / D81 | 170 / 340 / 800 KB | real C64 and VICE | about 400 bytes a second with the stock ROM |
| DNP (CMD native) | up to 16 MB | large directory tree | the Ultimate emulates 1541, 1571 and 1581 only; DNP is read as a file system; whether Software IEC serves it is not stated |

## Ultimate: what is documented

- Drives emulated in hardware: 1541, 1571, 1581.
- Load into the REU, Ultimate-DOS target: open with `$01 $02`, then `$01 $21 addr(4 bytes) len(4 bytes)`, low byte first.
- Load a whole REU file, Control target: `$04 $08 <filename>`. Errors include `84,REU NOT ENABLED`.
- Software IEC target: `$05 $10` and `$05 $11` load a file straight into C64 memory by DMA.
- The Command Interface lives at `$DF1C`-`$DF1F`, inside the REU's I/O page.
- C64 Ultimate firmware 1.2.0: cartridge images up to 4 MB; a cartridge may ask for the Command Interface while running.
- C64 Ultimate firmware 1.2.1: fixes to the Software IEC drive; IEC Drive is `UCI Only`, `Enabled` or `Disabled`.
- Ultimate 64 and 64-II firmware 3.15: 4 MB cartridge ROM, CRT types 86 and 87 (Megabyter, TwoMegabyter).
- The pages do not say which firmware first had the REU load commands.

## Tried on a C64 Ultimate, firmware 1.2.1 (measured)

- Open, seek and load-to-REU work (Ultimate-DOS target, identifies as `ULTIMATE-II DOS V1.2`). 512 KB arrived byte for byte, from
  `/Temp` and from a 60 MB file on a USB stick. So one big file of ready-made REU images needs no packing and no unpacking.
- A USB stick with two partitions appeared as `/USB0L0` and `/USB0L1`, so try several paths. A missing file answers status 81.
- "Command Interface" is off by default. The REST API can switch it on:
  `PUT /v1/configs/C64%20and%20Cartridge%20Settings/Command%20Interface?value=Enabled` (not saved to flash).
- Real screenshots come from the video stream: `PUT /v1/streams/video:start?ip=239.0.1.64:11000` and join the multicast group.
  A unicast address was answered with "Network Host Resolve Error". Packets are a 12-byte header and 4 lines of 384 4-bit pixels.
- `readmem` sees memory as the CPU has it mapped: a bitmap under BASIC ROM reads back as ROM. Check pictures with the video stream,
  not with memory dumps: a game can pass memory checks while its screen is blank.
- VIC bank bits in `$DD00` are inverted: `11` is bank 0, `00` is bank 3.

## Cartridge and REU together

- EasyFlash has RAM at `$DF00`, where the REU's registers are. A normal EasyFlash switches the REU off on the Ultimate; a file marked
  REU-aware (subtype 1) that leaves `$DF00`-`$DF1F` alone may use both. Documented, untried.
- Magic Desk banks at `$DE00`, so it does not clash.
- CRT type 85 (Magic Desk 16) was refused by a C64 Ultimate with firmware 1.2.1 (measured, HTTP 501 from the REST API).

## Sizes (measured on 100 Lemmings 2 levels, one 512 KB REU image each)

| | Size |
|---|---|
| 1 KB blocks that hold anything | 12.5 MB |
| Per level, differing from level to level | about 150 KB |
| Each image, simple run-length coding (zero runs) | 6.6 MB |
| Each image, zlib level 9 | 2.4 MB |
| Each image, LZMA | 1.7 MB |

zlib and LZMA are PC yardsticks. No 6502 unpacker has been chosen or timed, so "fits in a 4 MB cartridge" is likely, not shown.

The REU cannot copy from itself to itself: moving a level into place goes through C64 RAM, two DMA transfers.

## Traps we fell into with KERNAL loading

- `LOAD` (`$FFD5`) takes **A = 0** to load. `SETNAM` leaves the name's length in A, so a wrapper that forgets `lda #0` **verifies**:
  nothing is written and no error is returned. It looked like a broken drive or emulator for a long time.
- With secondary address 1, the file's two address bytes are **not** stored in memory.
- A buffer at `$C100` may be at most `$0F00` bytes: beyond `$CFFF` a load writes into the I/O registers.
- The REU's contents survive between VICE runs with `-reuimagerw`; start each test from a fresh image.

## Open

- How long a REU load takes (not noticeable for 512 KB from USB, not timed reliably).
- Which cartridge types use more than 1 MB on the C64 Ultimate.
- A 6502 unpacker and its speed on this data.
- The "CPU Speed" setting (1, 2, 4) made no measurable difference to a busy loop on firmware 1.2.1; cause unknown.

## Sources

- <https://1541u-documentation.readthedocs.io/en/latest/uci/ultimate_dos_target.html>
- <https://1541u-documentation.readthedocs.io/en/latest/uci/control_target.html>
- <https://1541u-documentation.readthedocs.io/en/latest/uci/software_iec_target.html>
- <https://1541u-documentation.readthedocs.io/en/latest/howto/mm_drive.html>
- <https://1541u-documentation.readthedocs.io/en/latest/howto/cartridges.html>
- <https://1541u-documentation.readthedocs.io/en/latest/howto/release_3.15.html>
- <https://downloads.commodore-international.com/documentation/changelog-1.2.1.txt>
