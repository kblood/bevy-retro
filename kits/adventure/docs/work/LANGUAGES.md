# Languages: how the packers fit a second language

> Working notes from AdventureBevy, where this kit began: `crates/adv-editor`, `story/`, `art/`, `EDITOR.md` and lane or commit names are of that repository.
> Later names: `amiga/contract` (`ami-contract`) is `crates/adv-parts`, `amiga/rules` (`ami-rules`) is `crates/adv-rules`, `story`, `orders`,
> `language` and `floor` of `amiga/pack` are in `crates/adv-pack`, and the rest of `ami-…` is called `amiga-…`.

State 2026-12-24, branch `try/editor`. The program side is done: the reader (`adv-script`, `lang.rs`), the core (`adv-core`, `set_language`), the PC and web player (flags, Language row, remembered choice). The packers do not read `lang/*.txt` yet; they read only the `.adv` files. The language format is in [../SCRIPT.md](../SCRIPT.md), "Languages".

## What each packer has to fit

| Target | Packer | Limit today | Used by `story/first` | Notes |
|---|---|---|---|---|
| C64 | `c64/pack` (`story.crt`) | EasyFlash cartridge 296 KB; rules budget 8 KB | rules 6,968 bytes, 14 bytes left in bank 4 (`cold`); about 30 spare banks | Rules are code and stay as they are; text is data and can go in spare banks |
| Amiga | `amiga/pack` (one ADF) | 869 KB usable on the ADF | `story/xmas` with both languages on one ADF: 621 KB of 869 on disk 1 | Each language's words are a part of their own; the flags and names are in the panel. See [AMIGA.md](AMIGA.md), "Languages" |
| DOS | `dos/packstory` (`STORY.BIN`, `WORDS.BIN`, `LANGS.BIN`) | `LANGS.BIN` at most 192 KB (`LANGS_CAP`); player image at most 120 KB (100,004 bytes now) | one language: no `LANGS.BIN`, `STORY.BIN` and `WORDS.BIN` unchanged | `story/xmas` (two languages): `STORY.BIN` 2,325 bytes, `WORDS.BIN` 7,044 bytes (Danish), `LANGS.BIN` 9,186 bytes (flags, names, English words 7,070 bytes) |

The English translation of `story/xmas` is measured on the Amiga (621 KB of 869 on one ADF, see [AMIGA.md](AMIGA.md)). The
other targets have not measured it yet; their packers must report its size before the language is switched on for them.

## How the packers should read the files (proposal, not built)

All three use the same functions of `adv-script`: `texts(story)` lists every key with its source text, `code_of(file)` gives
the code of a `lang/<code>.txt` file, and `warnings(story)` gives the same warnings as the PC does. A packer gives every key a
number in its own table, as it does for the source text today. A language is a second table indexed by the same numbers, where
an empty entry means "use the source text". The keys themselves are not stored on the target.

- **C64:** built, see docs/C64.md (Languages): each language's index of words in bank 6, its texts in the spare banks, chosen on
  a page of flags. The rules and the 8 KB budget do not change.
- **Amiga:** built: a `Words` part per language (id = its number from 1), the flags and names in the panel, and the game asks
  for the language before it begins. Not yet played in the emulator: see the "Not done" list.
- **DOS:** built: `LANGS.BIN` beside `WORDS.BIN` (format in `dos/shared/langs.rs`). The flags are the PC's own drawing (`ami_pack::language`). In live play the player asks for `LANGS.BIN`, shows the page of flags (mouse, or Left/Right with Enter or Space, a digit, or Esc for the language of the files), then begins the game in that language's words. Saves keep no language, as on the PC. The orders (walkthrough) do not show the page. Not yet run in DOSBox: see the "Not done" list.

## Not done

- Amiga in the emulator: `amiga/test/look.py` has no try for `story/xmas` yet, so the Danish and English orders
  (`whole-xmas.txt`, `whole-xmas-en.txt`) are only made and read on the PC, not played on the Amiga. Pictures of `story/xmas` too.
- Amiga Settings row for the language (the choice is made at the start only); the words of the menus stay English.
- The editor: `adv-editor` shows and edits no translations. Saving rewrites the `.adv` files only, so the `lang/` files are
  left as they are. `adv-edit` now keeps the `language` word of the story line.
- Keys move when a line is added before others, and a translation then stands on the wrong line without a warning (see
  SCRIPT.md). The editor should carry translations with their lines.
- DOS in DOSBox: the page of flags and the language choice are not run in CI yet (the play job's live step runs `story/first`, which has no page, and it is red on the save, see docs/work/DOS.md row 11). The play job does pack `story/xmas` and checks its `LANGS.BIN`, and that step is green.
- Only the Christmas story has a translation. The first story and `space` have none, and show no flags.
