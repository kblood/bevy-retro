# Licences

The kit is MIT or Apache-2.0, as you like. A game made with it also contains other people's crates. This is what they declared on 2026-12-22 for the
example game [Skiff](../games/skiff), read from the crates of the committed `Cargo.lock` with `cargo tree`. It is no legal advice, and your own
dependencies come on top.

Skiff needs 179 crates on the PC and 179 for DOS, the kit's own included; 171 are the same, so 187 in all. 40 on each are only used while
compiling. The Amiga's own crates are not counted yet.

| Licence | Crates | What it asks of a game you ship |
|---|---|---|
| MIT, by itself or as one of a choice | 174 | its copyright line and text |
| Apache-2.0, with a choice of BSD or CC0 for four | 5: `approx`, `blake3`, `constant_time_eq`, `moxcms`, `pxfm` | its text; none of them has a `NOTICE` file |
| Zlib | 4: `const_panic`, `foldhash`, `slotmap`, `typewit` | nothing in a program; the notice has to stay in the source |
| MIT-0 | 3: `encase` and its two macros | nothing |
| MIT or Apache-2.0, and Unicode-3.0 | 1: `unicode-ident` | the notice for Unicode's tables |

**None is under the GPL or another licence that asks for your source, and none forbids selling.** Every crate names a licence. Five carry no text
of it in their package (`accesskit`, `constgebra`, `mutants`, `encase_derive`, `encase_derive_impl`); it is in their repositories.

Also in the program, but not a crate of the list: Rust's standard library, MIT or Apache-2.0.

**DOS.** The `.EXE` begins with the DPMI host CWSDPMI, which has its own terms; `retro build dos` puts them beside the program as
`CWSDPMI.TXT`, and that file goes along. A disk image that starts by itself (`--disk`) also holds FreeDOS, which is under the GPL. It is a
separate program, but whoever passes the image on has to offer its source: see `FREEDOS.TXT` on the disk. A driver `GLIDE2X.OVL` belongs to
the maker of the card and is never part of a game.

So a game needs one more file with the notices of these crates. The kit does not write it yet; `cargo about` or `cargo bundle-licenses` can.
