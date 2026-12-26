# The Lamp at Gannet Point on DOS

> Folders are those of `kits/adventure` in bevy-retro. `story/first`, `story/xmas`, `assets/` and `art/` are those of
> [AdventureBevy](https://github.com/kblood/AdventureBevy), whose tests play them; `ADVENTURE_HOME` names a checkout of it. The kit's own small
> stories are in `test/`.

The DOS build: a VGA picture of 320 x 240 with 256 colours and square dots, mouse and keys, the same story as the PC. The editor builds it
under **Build**. No compiler is needed on the user's machine. Plan and status: [work/DOS.md](work/DOS.md).

**Status:** it works in DOSBox. The automatic tests pack a story, play it to its end by its walkthrough and once more by mouse clicks, compare
each screen and the first save with those of the PC, and play it by hand on a virtual screen: the pointer, a verb, saving and loading, the way out. The editor and `cargo retro build dos` build the folder.
Both stories of AdventureBevy were played by hand in DOSBox-X in parts: the opening scene, talk, taking and using things, the wide room, the end.
Not tried on a real PC yet, and nobody has listened to it there.

## What the user gets

| | |
|---|---|
| Folder | `RUN.BAT` (starts the host, then the game), `CWSDPMI.EXE` and `CWSDPMI.DOC` (the DPMI host and its licence), `CREDITS.TXT`, `PLAY.COM` (the loader), `PLAYER.BIN` (the game), the packed story `STORY.BIN`, `WORDS.BIN`, `LANGS.BIN` (a story in more than one language: the flags, the names, and each other language's words; not in a one-language story), the pictures `RM*.BIN`, `GR*.BIN`, `FG*.BIN`, `LETTERS.BIN`, the sounds and tunes `SOUND.BIN`, and `GAME.SAV` (written by the game when saving) |
| Machine | a **486 or better** (the target is a fast 486; the tests run DOSBox at cputype=486, and a 386 is not enough) with 4 MB and VGA; a DPMI host (see below); mouse driver (INT 33h); a Sound Blaster (1.x to 16) if there is one, as the variable `BLASTER` tells. The game takes 2.3 MB and the size of `SOUND.BIN` |
| Picture | VGA Mode X, 320 x 240, 256 colours, square dots. Room: rows 0 to 179 (the Amiga's room size). Panel: rows 180 to 239 |
| Controls | mouse (INT 33h): left click a verb in the panel and then a thing in the room or the satchel (no verb: the default action on the thing); a click on empty room walks there; right click looks at a thing or clears a verb; a click ends a line being said; a click on a thing in the satchel takes it in hand, and the next click uses it with what is there. The sentence tells what a click would do. Keys: 1 to 4 choose a verb; 1 to 9 choose an answer; Enter or space ends a line; Esc skips a scene, else clears a verb or the hand, else asks and leaves at the second time. F5 saves the game to GAME.SAV, F9 loads it, M turns the sound off and on |
| Panel | rows 180 to 239: the sentence on the top line, the verbs in a column (the chosen one lit), the satchel in twelve cells by name, with arrows when there is more. The answers to choose from take its place. Not yet: icons |
| Sound | effects and tunes, mixed as the Amiga's four voices are (`dos/shared/mixer.rs`) into a ring that the card plays by itself, without interrupts (rust-dos: `bare/lib/sb.inc`) |
| Speed | live play draws a picture only when something in it has changed. In DOSBox at 12,000 cycles about 7 pictures a second, at 26,000 about 13; time goes at the right pace on both |
| Saves | the same bytes as the Amiga's saved game, one file |

## Build it on your own machine

One command makes the whole game folder, on Windows and on Linux, without DOSBox:

```
python dos/make.py --out <folder>                       the first game
python dos/make.py --story story/xmas --out <folder>    the Christmas game
```

It needs Rust with `rustup target add i686-unknown-linux-gnu`, NASM (on the PATH, or its program in `DOS_NASM`), and on Windows also `rustup component add llvm-tools`,
whose linker is used. `RUN.BAT` in the folder starts the game in DOSBox or on a DOS machine.

## Packer (no compiler needed)

The programs that `kits/adventure/build` runs, shipped with the editor:

```
packstory <story folder> <assets folder> <out folder> [<walkthrough>]   (built: the editor's Build > DOS runs it; the walkthrough adds ORDERS.TXT and CLICKS.TXT for CI)
dos-pack ship <folder> <host> <licence>                                 (built: the host unchanged, its licence, CREDITS.TXT and RUN.BAT)
dos-pack room <story folder> <assets folder> <out.bin> [--preview <out.png>]                  (built: task 3; also writes PANEL.BIN next to out.bin: task 6)
dos-pack rooms <story folder> <assets folder> <walkthrough.txt> <out folder> [--sheet <out.png>]  (built: task 5; also writes P###.BIN per state: task 6)
dos-pack walk <story folder> <assets folder> <out folder> [<room> <x> <y>]                 (built: task 9, the floor and walk-behind: task 9b; writes SPRITE.BIN (the hero's cells), AREA.BIN (walk area, start and room width, seven words), FLOOR.BIN (the floor's dots, corners, see table), LAYERS.BIN (layers in front of the hero: baseline and dots), all in the room's 480-dot width (the camera follows the hero over it); ROOM.BIN (the walk's room: palette, then four planes) and PANEL.BIN as before; the optional room puts the hero at x, y in that room; WALK.COM plays it with the mouse and keys, or with ORDERS.TXT, and writes TRACE.BIN)
```

- Exit code **0**: written. **1**: the story does not fit or cannot be packed; the error text is on the error output, and the editor shows it as the fault. **2**: wrong use of `dos-pack` (`packstory` exits 1 on a usage error too).
- No JSON report: the proposed report (`--report`) was dropped. The editor reads the exit code and the error text only.

## Player

- `PLAY.COM` loads `PLAYER.BIN`, the 32-bit game, and starts it through a DPMI host. The host is needed on a real machine and is licensed
  separately. The chosen host is **CWSDPMI** (release 7, by Charles W. Sandmann, from the DJGPP project); DOS/32A was read
  and not chosen. Its licence text is quoted in [CREDITS.md](https://github.com/kblood/AdventureBevy/blob/main/docs/CREDITS.md).
- Emulator tests run on GitHub only (DOSBox, GPL 2.0; never shipped).

### For anyone who builds a game on this engine

- **CWSDPMI is a separate third-party program.** It is not part of the engine's licence. The engine does not link it; it
  runs it as its own file before the game.
- **What its licence requires when you ship it** (`cwsdpmi.doc` and the licence in the zip): ship `CWSDPMI.EXE` and
  `CWSDPR0.EXE` unmodified (only `CWSPARAM` may change their settings), ship its documentation with it, tell the user they
  may get the source and updated binaries, and name a site where the source can be had. The CWSDPMI release zip names the
  DJGPP sites in [CREDITS.md](https://github.com/kblood/AdventureBevy/blob/main/docs/CREDITS.md).
- **Selling:** the licence says nothing about selling a program that uses it. It does not forbid it and does not clearly
  allow it. Read the licence text yourself and decide; if in doubt, ask its author. The AdventureBevy project does not plan to sell games.
- **Swapping the host:** the game only needs a DPMI host running before `PLAY.COM`. To use another host, put its file in
  the game folder in place of `CWSDPMI.EXE` and change the launch line that starts it, in `RUN.BAT`. Any host must answer INT 2Fh AX=1687h, as CWSDPMI does. Check the licence of any other host
  the same way as above; DOS/32A's licence text was read but is not the chosen one.

## How it is checked

`.github/workflows/adventure.yml` in bevy-retro builds the kit's own story with the command and plays it in DOSBox; AdventureBevy's `dos.yml` does the
same with its first story and also compares every room, dot by dot. What was tried on the way, and what remains: [work/DOS.md](work/DOS.md).
