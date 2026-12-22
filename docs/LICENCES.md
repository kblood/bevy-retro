# Licences

**In short:** `retro build` writes a file `LICENCES.TXT` beside the program. Pass it on with the game, and on DOS `CWSDPMI.TXT` too.

The kit is MIT or Apache-2.0, as you like. A game made with it also contains other people's crates. This is what they declared on 2026-12-22 for the
example game [Skiff](../games/skiff), read from the crates of the committed `Cargo.lock` with `cargo tree`. It is no legal advice, and your own
dependencies come on top.

Skiff needs 179 crates on the PC, 179 for DOS and 173 for the Amiga, the kit's own included: 189 different ones in all. 40 on each are only used
while compiling and are not in the program. Of the Amiga's crates only two are not in the other lists, `amiga` and its `retro-machine`, both
from rust-amiga and MIT or Apache-2.0.

| Licence | Crates | What it asks of a game you ship |
|---|---|---|
| MIT, by itself or as one of a choice | 176 | its copyright line and text |
| Apache-2.0, with a choice of BSD or CC0 for four | 5: `approx`, `blake3`, `constant_time_eq`, `moxcms`, `pxfm` | its text; none of them has a `NOTICE` file |
| Zlib | 4: `const_panic`, `foldhash`, `slotmap`, `typewit` | nothing in a program; the notice has to stay in the source |
| MIT-0 | 3: `encase` and its two macros | nothing |
| MIT or Apache-2.0, and Unicode-3.0 | 1: `unicode-ident` | nothing: it is only used while compiling |

**None is under the GPL or another licence that asks for your source, and none forbids selling.** Every crate names a licence. Five carry no text
of it in their package (`accesskit`, `constgebra`, `mutants`, `encase_derive`, `encase_derive_impl`); it is in their repositories.

Also in the program, but not a crate of the list: Rust's standard library, MIT or Apache-2.0, with mathematics that go back to musl (MIT).

`LICENCES.TXT` is made anew by each `retro build`, from the crates that really are in that program for that machine, your own dependencies
included. Of a choice with MIT it holds the MIT text, otherwise every text the package has, and `NOTICE` files always. It names each crate whose
package holds no text or no licence; look at those yourself, and at everything that is no crate: pictures, music, C code.

**DOS.** The `.EXE` begins with the DPMI host CWSDPMI, which has its own terms; `retro build dos` puts them beside the program as
`CWSDPMI.TXT`, and that file goes along. A disk image that starts by itself (`--disk`) also holds FreeDOS and the mouse driver
CuteMouse, which are under the GPL. They are separate programs, but whoever passes the image on has to offer their source: see `FREEDOS.TXT` on
the disk. A driver `GLIDE2X.OVL` belongs to the maker of the card and is never part of a game.
