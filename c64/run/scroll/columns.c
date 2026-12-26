/* Rooms that scroll, what the main program does for them: scroll.s shows them, src/ beside this says what lies in the cartridge.

   This file is included by one of the game. Before that define
   SCROLL_IN     an attribute that says where these functions lie
   SCROLL_IS     a function: whether the thing of that number is in this state. 255, 255 is always so, 254 is any state in which it is
                 there at all; other numbers are the game's own (the converter puts in what the game says)
   PARTS         so many things can change at most
   SCROLL_FAR(set)  what to do with the eight bytes that say, bit for bit, which things are on the far layer; may be nothing
   Then, with the interrupts of sprites/events.s running: `open` a room, `patch` what changes in it, and set `nx.look`, `nx.to` or the place
   of the figure to follow, and `nx.move`. */
#include "scroll/scroll.h"
#include "sprites/stage.h"
#include <string.h>

/* The beginning of the room's bank. */
typedef struct {
    u8 ground, last, variants, wide, on[24], row, col, high, across, far[8], parts, none;
    u16 under, colours, others, part_list, records, stride;
} Head;
static Head h __attribute__((section(".spare")));
static u8 bank, variant, column, place_;
extern u8 P_DOTS[], P_TWO[], P_THIRD[], RECORDS[];
extern volatile u8 w_hold, w_left, w_col, w_phase, w_stale, w_dir, b_col, b_job, w_most, w_last;
extern u8 p_cell[2], p_col, p_high, p_wide;
ASM void cart_run(u8 bank, u16 at);
ASM void wide_dots(void);
#define MAP ((u8 *)0x0400)
enum { HIGH = 18, SEE_ = 40, CELL_ROW_ = 320, ROOM_CELLS = HIGH * SEE_ };

static u16 dots_of(u8 col) { return col & 1 ? 0xa000 : 0xe000; }
static u16 cells_of(u8 col) { return col & 1 ? 0x8c00 : 0xcc00; }
static u8 number_of(u8 v, u8 col) { return v * (u8)(h.last + 1) + col; }

/* The colours of what changes, as dark as it is. */
static SCROLL_IN void patch_colours(u8 col, bool seen) {
    u8 nr = 0;
    u16 row = p_cell[0] | (u16)p_cell[1] << 8;
    for (u8 r = 0; r < h.high; r++, row += SEE_)
        for (u8 c = 0; c < h.across; c++, nr++) {
            u8 at = h.col + c - col;
            if (at >= SEE_) continue;
            u8 *to = (u8 *)cells_of(col) + row + at;
            if (seen) {
                *to = MAP[P_TWO[nr]];
                ((u8 *)0xd800)[row + at] = MAP[P_THIRD[nr]];
            } else *to = P_TWO[nr];
        }
}
/* The colours of a column's screen; those of the one that is seen as dark as it is, with the colour RAM. */
static SCROLL_IN void colours(u8 col, bool seen) {
    u16 two = h.colours + (u16)variant * h.wide * (HIGH * 2) + col, to = 0, third = two + (u16)h.wide * HIGH;
    u8 *screen = (u8 *)cells_of(col);
    for (u8 r = 0; r < HIGH; r++, two += h.wide, third += h.wide, to += SEE_) {
        if (seen) {
            cart_mapped(screen + to, bank, two, SEE_, MAP);
            cart_mapped((u8 *)0xd800 + to, bank, third, SEE_, MAP);
        } else cart_copy(screen + to, bank, two, SEE_);
    }
    /* Cells that have other colours from here than from most places. */
    static struct { u16 at; u8 two, third; } some[8];
    u16 list, n;
    cart_copy(&list, bank, h.others + (u16)number_of(variant, col) * 2, 2);
    cart_copy(&n, bank, list, 2);
    for (list += 2; n; list += sizeof some) {
        u8 now = n < 8 ? (u8)n : 8;
        cart_copy(some, bank, list, sizeof some);
        for (u8 i = 0; i < now; i++) {
            screen[some[i].at] = seen ? MAP[some[i].two] : some[i].two;
            if (seen) ((u8 *)0xd800)[some[i].at] = MAP[some[i].third];
        }
        n -= now;
    }
    patch_colours(col, seen);
}
/* Everything of a column onto its screen, but the dots of what changes. */
static SCROLL_IN void whole(u8 col, u8 place, bool seen) {
    static struct { u16 parts[16]; u8 dots_bank; struct { u8 bank, at[2]; } runs[6]; u8 dots[2]; } r;
    cart_copy(&r, bank, h.records + (u16)number_of(variant, col) * 64, sizeof r);
    u16 from = r.dots[0] | (u16)r.dots[1] << 8, to = dots_of(col);
    for (u8 row = 0; row < HIGH; row++, from += h.stride, to += CELL_ROW_) cart_copy((u8 *)to, r.dots_bank, from, CELL_ROW_);
    cart_run(r.runs[place].bank, r.runs[place].at[0] | (u16)r.runs[place].at[1] << 8);
    colours(col, seen);
}
static SCROLL_IN u8 variant_now(void) {
    u8 v = 0;
    for (const u8 *on = h.on; v < h.variants - 1; v++, on += 6)
        if (SCROLL_IS(on[0], on[1]) && SCROLL_IS(on[2], on[3]) && SCROLL_IS(on[4], on[5])) break;
    return v;
}
static SCROLL_IN u8 edge(i16 x) {
    x -= 160;
    return x < 0 ? 0 : x > w_most ? w_most : (u8)x;
}
/* Both screens anew. `x`: who is looked at. */
static SCROLL_IN void both(bool new, i16 x) {
    w_hold = 1;
    variant = variant_now();
    if (new) w_left = edge(x);
    u8 cam = w_left + 7;
    column = cam >> 3;
    place_ = cam >> 2 & 1;
    /* The records of all columns, for who builds the others. */
    cart_copy(RECORDS, bank, h.records + (u16)number_of(variant, 0) * 64, (u16)(h.last + 1) * 64);
    whole(column, place_, true);
    w_col = column;
    w_phase = place_;
    w_dir = 0;
    b_col = column < h.last ? column + 1 : column - 1;
    b_job = 9;
    whole(b_col, b_col < column, false);
}
/* Shows the room of this bank, seen from where `x` is in the middle; NOWHERE: from where it is seen now, and only if it looks different by
   the states of its things. Gives whether it was drawn. */
static SCROLL_IN bool open(u8 to, i16 x, Part *parts, u16 *longs) {
    bool new = to != bank || !wide || x != NOWHERE;
    if (!new && variant == variant_now()) return false;
    if (new) {
        w_hold = 1;
        bank = to;
        cart_copy(&h, bank, 0x8000, sizeof h);
        w_last = h.last;
        w_most = h.last * 8;
        SCROLL_FAR(h.far);
        u16 cell = h.row * SEE_;
        p_cell[0] = (u8)cell;
        p_cell[1] = cell >> 8;
        p_col = h.col;
        p_high = h.high;
        p_wide = h.across;
        if (h.parts > PARTS) h.parts = PARTS;
        u16 at = h.part_list;
        for (u8 i = 0; i < h.parts; i++, at += 8) {
            cart_copy(&parts[i], bank, at, sizeof(Part));
            cart_copy(&longs[i], bank, at + 6, 2);
        }
        memset(P_TWO, 0, 192);
    }
    both(new, x);
    wide = 1;
    return true;
}
/* The beginning of a room's bank says how many things change, and its ground colour. */
static inline u8 scroll_parts(void) { return h.parts; }
static inline u8 scroll_ground(void) { return h.ground; }

/* What changes: the bare cells, and over them each part in its picture. */
static SCROLL_IN void patch(const Part *parts, const u16 *longs, const u8 *want) {
    u16 n = h.high * h.across;
    cart_copy(P_DOTS, bank, h.under, n * 8);
    cart_copy(P_TWO, bank, h.under + n * 8, n);
    cart_copy(P_THIRD, bank, h.under + n * 9, n);
    for (u8 i = 0; i < h.parts; i++) {
        if (want[i] == NO) continue;
        u16 at = parts[i].at, count;
        for (u8 k = want[i]; k; k--) at += longs[i];
        cart_copy(&count, bank, at, 2);
        at += 2;
        for (u8 k = (u8)count; k; k--, at += 12) {
            static struct { u16 nr; u8 dots[8], two, third; } cell;
            cart_copy(&cell, bank, at, 12);
            u8 nr = (u8)cell.nr;
            memcpy(P_DOTS + nr * 8, cell.dots, 8);
            P_TWO[nr] = cell.two;
            P_THIRD[nr] = cell.third;
        }
    }
    w_stale = 3;
    if (w_hold) {
        /* The interrupt leaves the screens alone now. */
        wide_dots();
        patch_colours(w_col, true);
    }
}
