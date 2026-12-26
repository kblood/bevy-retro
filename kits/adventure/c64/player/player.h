/* The player: what its parts have in common. Where things lie and why: docs/C64.md.
   low.c, low.s: whatever looks into the cartridge (always in memory). ui.c: screen and clicks (memory behind the cartridge's window). */
#ifndef PLAYER_H
#define PLAYER_H
#include "rules.h"

#define REG(at) (*(volatile u8 *)(at))

enum { SCREEN = 0xcc00, DOTS = 0xe000, COLOURS = 0xd800, SPRITES = 0xc000, SPRITES_B = 0xb7c0 };
enum { LETTERS = 128, PARTS = 32, PEOPLE = 2, CELL_ROW = 320 };

/* ---------- irq.s ---------- */

/* A whole picture of people. `first`, `second`: who stands nearer comes first; three sprites each. */
typedef struct {
    u8 x[6], y[2], xh, on;
    u8 p1[6], c1[6], p2[6], c2[6];
    u8 same, ground, line[8], what[8], reg[8], col[8];
    /* In a room that scrolls, for the hero and the other one, in 64ths of a dot: see scroll.s. */
    i16 at[2], end[2], by[2];
    u8 dx[2], apart[6], near, look, to, snap, move;
} Stage;
extern Stage nx;
#pragma clang diagnostic ignored "-Wignored-attributes"
#define ZP extern volatile
ZP u8 nx_ready __attribute__((section(".zp"))), mouse_y __attribute__((section(".zp"))), pr_in __attribute__((section(".zp"))), pr_out __attribute__((section(".zp")));
ZP u8 held_key __attribute__((section(".zp"))), light_pointer __attribute__((section(".zp"))), show_pointer __attribute__((section(".zp")));
ZP u16 ticks __attribute__((section(".zp"))), mouse_x __attribute__((section(".zp")));
extern u8 pr_kind[8], pr_x[8], pr_xh[8], pr_y[8], pr_left[8];
__attribute__((leaf)) void irq_begin(void);

/* ---------- banks ---------- */

#define BANK (*(volatile u8 *)0xde00)
/* Banks: the screen's program (ui.c) is seen but for moments in here; the story with the ways, and once more with the clicks; the tables,
   with what reads them. */
enum { UI = 3, RULES = 4, CLICKS = 5, HOME = 6 };
#define SEE(bank) do { bank_now = (bank); BANK = (bank); __asm__ volatile("" ::: "memory"); } while (0)
#define SHUT() do { __asm__ volatile("" ::: "memory"); bank_now = UI; BANK = UI; } while (0)
#define IN_TABLES __attribute__((noinline, section(".tables.text")))
/* What is seen now: the interrupt looks elsewhere for a moment, for the sound. */
ZP u8 bank_now __attribute__((section(".zp")));
/* At $9fa0, the top of the lower half of the home bank (96 bytes): where the tables are (five pointers), the stamp by which a saved
   game knows its story (byte 10), the title (from byte 14), the number of languages (byte 64), the index of words of each (66 + 2 i)
   and its two-letter code (74 + 2 i). */
#define HEADS ((const u16 *)0x9fa0)

/* ---------- low.s ---------- */

#define ASM __attribute__((leaf))
ASM void cart_copy(void *to, u8 bank, u16 at, u16 n);
/* The six sprites of a person, 384 bytes, for both screens. */
ASM void cart_people(u16 to, u8 bank, u16 at);
/* Each byte looked up in a table, which must begin a page below $8000. */
ASM void cart_mapped(void *to, u8 bank, u16 at, u16 n, const u8 *map);
/* A list of cells of a room, see rooms.rs. */
ASM void cart_cells(u8 bank, u16 at, const u8 *map);
/* The same cells as they are in the picture without its parts. */
ASM void cart_restore(u8 bank, u16 at, const u8 *map);
/* A letter into a row of cells. */
ASM void put_letter(u8 shift, const u8 *from, u8 *to);

/* ---------- low.c ---------- */

/* The tables of the home bank, its letters in memory. */
void low_open(void);
extern u8 letter_width[LETTERS], letter_rows[LETTERS * 8], voice[ACTORS];
extern u8 stamp[4];

/* The rules, with the story in sight. */
void low_begin(u32 seed);
void low_go_on(void);
/* As many of `n` ticks as can go by at once; gives how many. */
u8 low_ticks(u8 n);
bool low_go(i16 x, i16 y);
bool low_act(u8 verb, u16 target, u16 with);
bool low_choose(u8 n);
bool low_next_line(void);
bool low_skip(void);
u16 low_hit(i16 x, i16 y, bool hero);
u8 low_likely(u16 thing);
u8 low_joining(u8 verb);
/* Numbers of texts. */
u16 low_choice(u8 n);
u16 low_label(u16 thing);
u16 low_verb(u8 nr, bool joiner);
u16 low_title(void);
/* The middle of the next thing in the room after this one that lies between two edges; NONE: there is none. */
u16 low_next_thing(u16 thing, i16 left, i16 right, Spot *at);
u8 low_verbs(void);
/* A text, 0-ended; gives its length. */
u8 low_text(u16 nr, u8 *to);
/* The languages of the cartridge: the first is that of the files. The words are read in the language chosen. */
u8 low_languages(void);
void low_language(u8 n);
const u8 *low_language_code(u8 n);
/* The flag: 24 x 8 points, three cells of 8 x 8 written into `to` (cells of the row); see low.c. */
enum { NO_FLAG, FLAG_DK, FLAG_UK };
void low_flag(u8 flag, u8 *to);

/* The picture of the room that suits the states of its objects and somebody at `x`, seen from `left` by now. */
typedef struct { u8 bank; i16 left; bool wide; } View;
View low_view(i16 left, i16 x);
typedef struct { u8 object, state, count, ticks; u16 at; } Part;

/* ---------- wide.c, scroll.s ---------- */

/* The room scrolls: the interrupt has both people and the view move. While `w_hold` is set, it leaves the screens to this program. */
extern volatile u8 wide, w_hold, r_left;
enum { NOWHERE = -32768 };
/* Shows the room of this bank, seen from where `x` is in the middle; NOWHERE: from where it is seen now, and only if it looks different
   by the states of its objects. Gives whether it was drawn. */
bool low_wide(u8 bank, i16 x, Part *parts, u16 *longs);
void wide_shut(void);
u8 wide_parts(void);
u8 wide_ground(void);
void low_wide_colours(void);
/* Which picture each part shows now. */
void low_wide_patch(const Part *parts, const u16 *longs, const u8 *want);

/* Which picture somebody shows; bank 0: none. `set`: which changes of colour it has. As the cartridge has it. */
typedef struct { u8 bank; u16 at; i8 dx, dy; u8 set; } Cut;
Cut low_person(u8 who);
/* What a set of changes says, while the bank with the tables is seen: two changes, each the first line of the picture that may have the
   colour (255: there is none), the last that may be without it, and sprite and colour. */
void low_set(u8 set, u8 *to);
/* The lines at which something happens in the next picture, for people at the heights in `nx.y`: those are changed by a line or a few if
   there would be no time. `sets`: the changes of colour of both, the nearer one first. The colours are those of a bright room. Asked only
   when something is not as it was. */
void low_lines(const u8 *sets);
/* `last`: up to when the rules have come; `still`: they stand still. */
void low_wide_people(const u8 *who, const Cut *cuts, u16 last, bool still);
/* Reckons how far the things of the far layer lie to the right of where the story has them: for `rules_hit` and the next thing. */
void wide_far(void);
#endif
