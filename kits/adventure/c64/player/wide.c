/* Rooms that scroll, what the main program does for them: scroll.s shows them, c64/pack/src/scroll.rs says what lies in the cartridge.
   All of it runs in the bank of the tables. */
#include "player.h"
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
extern u8 is_pal;
ASM void cart_run(u8 bank, u16 at);
ASM void wide_dots(void);
ASM u32 mul16(u16 a, u16 b);
ASM u16 div32(u32 a, u16 b);
#define MAP ((u8 *)0x0400)
#define LOW __attribute__((noinline))
enum { HIGH = 18, SEE_ = 40, ROOM_CELLS = HIGH * SEE_ };

static u16 dots_of(u8 col) { return col & 1 ? 0xa000 : 0xe000; }
static u16 cells_of(u8 col) { return col & 1 ? 0x8c00 : 0xcc00; }
static u8 number_of(u8 v, u8 col) { return v * (u8)(h.last + 1) + col; }

/* The colours of what changes, as dark as it is. */
static IN_TABLES void patch_colours(u8 col, bool seen) {
    u8 nr = 0;
    u16 row = p_cell[0] | (u16)p_cell[1] << 8;
    for (u8 r = 0; r < h.high; r++, row += SEE_)
        for (u8 c = 0; c < h.across; c++, nr++) {
            u8 at = h.col + c - col;
            if (at >= SEE_) continue;
            u8 *to = (u8 *)cells_of(col) + row + at;
            if (seen) {
                *to = MAP[P_TWO[nr]];
                ((u8 *)COLOURS)[row + at] = MAP[P_THIRD[nr]];
            } else *to = P_TWO[nr];
        }
}
/* The colours of a column's screen; those of the one that is seen as dark as it is, with the colour RAM. */
static IN_TABLES void colours(u8 col, bool seen) {
    u16 two = h.colours + (u16)variant * h.wide * (HIGH * 2) + col, to = 0, third = two + (u16)h.wide * HIGH;
    u8 *screen = (u8 *)cells_of(col);
    for (u8 r = 0; r < HIGH; r++, two += h.wide, third += h.wide, to += SEE_) {
        if (seen) {
            cart_mapped(screen + to, bank, two, SEE_, MAP);
            cart_mapped((u8 *)COLOURS + to, bank, third, SEE_, MAP);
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
            if (seen) ((u8 *)COLOURS)[some[i].at] = MAP[some[i].third];
        }
        n -= now;
    }
    patch_colours(col, seen);
}
/* Everything of a column onto its screen, but the dots of what changes. */
static IN_TABLES void whole(u8 col, u8 place, bool seen) {
    static struct { u16 parts[16]; u8 dots_bank; struct { u8 bank, at[2]; } runs[6]; u8 dots[2]; } r;
    cart_copy(&r, bank, h.records + (u16)number_of(variant, col) * 64, sizeof r);
    u16 from = r.dots[0] | (u16)r.dots[1] << 8, to = dots_of(col);
    for (u8 row = 0; row < HIGH; row++, from += h.stride, to += CELL_ROW) cart_copy((u8 *)to, r.dots_bank, from, CELL_ROW);
    cart_run(r.runs[place].bank, r.runs[place].at[0] | (u16)r.runs[place].at[1] << 8);
    colours(col, seen);
}
static IN_TABLES bool is(u8 object, u8 state) {
    if (object == NO || state == NO) return true;
    return !s.hidden[object & 63] && (state == 254 || s.states[object & 63] == state);
}
static IN_TABLES u8 variant_now(void) {
    u8 v = 0;
    for (const u8 *on = h.on; v < h.variants - 1; v++, on += 6)
        if (is(on[0], on[1]) && is(on[2], on[3]) && is(on[4], on[5])) break;
    return v;
}
static IN_TABLES u8 edge(i16 x) {
    x -= 160;
    return x < 0 ? 0 : x > w_most ? w_most : (u8)x;
}
/* Both screens anew. `x`: who is looked at. */
static IN_TABLES void both(bool new, i16 x) {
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
static IN_TABLES bool open(u8 to, i16 x, Part *parts, u16 *longs) {
    bool new = to != bank || !wide || x != NOWHERE;
    if (!new && variant == variant_now()) return false;
    if (new) {
        w_hold = 1;
        bank = to;
        cart_copy(&h, bank, 0x8000, sizeof h);
        w_last = h.last;
        w_most = h.last * 8;
        memcpy(far_set, h.far, 8);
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
LOW bool low_wide(u8 to, i16 x, Part *parts, u16 *longs) {
    SEE(HOME);
    bool r = open(to, x, parts, longs);
    SHUT();
    return r;
}
u8 wide_parts(void) { return h.parts; }
u8 wide_ground(void) { return h.ground; }
LOW void low_wide_colours(void) { SEE(HOME); colours(w_col, true); SHUT(); }

/* What changes: the bare cells, and over them each part in its picture. */
static IN_TABLES void patch(const Part *parts, const u16 *longs, const u8 *want) {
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
LOW void low_wide_patch(const Part *parts, const u16 *longs, const u8 *want) { SEE(HOME); patch(parts, longs, want); SHUT(); }

/* Where people are, how fast they go in each picture of the screen, and how far. */
static IN_TABLES void people_(const u8 *who, const Cut *cuts, u16 last, bool still) {
    for (u8 k = 0; k < PEOPLE; k++) {
        u8 w = who[k];
        i16 v = 0;
        if (w == NO || !cuts[k].bank) continue;
        i16 x = A(at, w).x * 4, end = x;
        u16 far = A(far, w), step = rules_step(w);
        static struct { u16 far, step; i16 along, v; } was[PEOPLE];
        i16 along = A(along, w).x;
        if (A(walk, w) && far && along && !still) {
            /* The way is `far` << 8 steps long. */
            if (was[k].far != far || was[k].along != along || was[k].step != step) {
                u16 a = along < 0 ? -along : along;
                v = (i16)div32(mul16(a, step) >> 6, far);
                was[k].far = far;
                was[k].step = step;
                was[k].along = along;
                was[k].v = v = along < 0 ? -v : v;
            }
            v = was[k].v;
            end = (A(from, w).x + along) * 4;
            for (u8 n = (u8)(ticks - last); n; n--) {
                x += v;
                if (v < 0 ? x <= end : x >= end) { x = end; v = 0; break; }
            }
            /* The rules know 50 pictures a second. */
            if (!is_pal) v -= v / 6;
        }
        nx.at[k] = x;
        nx.end[k] = end;
        nx.by[k] = v;
        nx.dx[k] = (u8)cuts[k].dx;
    }
    nx.look = 1;
    if (s.look) nx.to = edge(s.look_at.x >> 4);
    else if (who[0] != NO) nx.look = 0;
    else nx.to = w_left;
    nx.move = 1;
}
LOW void low_wide_people(const u8 *who, const Cut *cuts, u16 last, bool still) { SEE(HOME); people_(who, cuts, last, still); SHUT(); }
/* The far layer goes by one dot, two of the PC's, when the room goes by four. */
void wide_far(void) { far_by = wide ? (u8)(((r_left + 6) >> 2) - 1) * 2 : 0; }
void wide_shut(void) {
    if (!wide) return;
    /* What was drawn on the first screen is not to be seen now. */
    memset((u8 *)SCREEN, 0, ROOM_CELLS);
    wide = 0;
    memset(far_set, 0, sizeof far_set);
    far_by = 0;
}
