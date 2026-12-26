/* At which line of the screen each thing happens that a picture of two figures needs on the way down: see `next` in events.s, which these
   numbers belong to. Where eight sprites are, the program has 44 steps in a line, and next to none in one in which the chip reads letters.

   This file is included by one of the game. Before that define
   LINES_IN      an attribute that says where these functions lie; they must not be inlined
   PANEL_LINE    where the panel begins, as PANEL in events.s; 250 or more if there is none
   LINES_FIRST   which of both should rather not be moved
   Then set `nx.y` and `nx.on`, fill `more` and call `take()` when the changes are others, and call `lines()`. */
#include "stage.h"
#include <string.h>

enum { BOTH = 4, PANEL = 6, END = 8, COLOUR = 10, NEAR = 128 };

/* The heights that are asked for, and which changes of colour. */
static u8 asked[2], sets[2] = {255, 255};
/* Two changes of each: first and last line in the picture (0: there is none), register of the chip, colour. */
static u8 lo[4], hi[4], reg[4], colour[4];
/* The heights that are tried, and those of the next halves' first lines. */
static u8 at[2], mid[2], n, line, start;
/* Everything since the last lower half came as soon as it could. */
static bool tight;

/* The line, or the next if the chip has that one for itself. */
static LINES_IN u8 good(u8 l) { return (l & 7) == 3 ? l + 1 : l; }
static LINES_IN void put(u8 what) {
    /* So soon after the last one that it does not pay to leave. */
    if (n && (u8)(line - nx.line[n - 1]) < 8) what |= NEAR;
    nx.line[n] = line;
    nx.what[n++] = what;
}
/* The next lower half; `start`: the first line in which something may begin. */
static LINES_IN bool half(void) {
    u8 i = mid[1] < mid[0], what = i << 1;
    if (mid[0] == mid[1]) {
        mid[1] = 255;
        what = BOTH;
    }
    line = mid[i];
    mid[i] = 255;
    if (line < start) return false;
    put(what);
    /* It must come exactly at its line; a colour is there on the third. */
    start = good(good(line + 1) + 1);
    tight = true;
    return true;
}
/* Whether all can be done with people at these heights. */
static LINES_IN bool plan(void) {
    /* The next change of each. */
    u8 next[2] = {0, 2};
    n = start = 0;
    tight = false;
    for (u8 i = 0; i < 2; i++) mid[i] = at[i] ? at[i] + 21 : 255;
    if (mid[0] != mid[1] && (u8)(mid[1] - mid[0] + 3) < 7) return false;
    for (;;) {
        /* What must be done first. */
        u8 best = 4, last = 255, who = 0;
        for (u8 i = 0; i < 2; i++) {
            u8 c = next[i];
            if (!at[i] || c == (i + 1) * 2 || !hi[c]) continue;
            u8 l = at[i] + hi[c];
            if (l < last) {
                last = l;
                best = c;
                who = i;
            }
        }
        if (best == 4) break;
        u8 first = at[who] + lo[best];
        /* A colour that comes on a line is there at its end; the lower half of somebody needs a line between. */
        for (;;) {
            if (first < start) first = start;
            first = good(first);
            u8 m = mid[0] < mid[1] ? mid[0] : mid[1];
            /* For both together two lines, and also when there has been no pause. */
            u8 then = good(first + 1);
            if (first > start) tight = false;
            if (mid[0] == mid[1] || tight) then = good(then + 1);
            if (then < m) break;
            if (!half()) return false;
        }
        if (first > last || first > PANEL_LINE - 5) return false;
        next[who]++;
        nx.reg[n] = reg[best];
        nx.col[n] = colour[best];
        line = first;
        put(COLOUR);
        start = good(first + 1);
    }
    while ((mid[0] & mid[1]) != 255)
        if (!half()) return false;
    return true;
}
/* Whether somebody's lower half would begin in a line that the chip has for itself, or its colours come in the one after it. */
static LINES_IN bool bad(u8 y) { return y && (u8)((y + 21 & 7) - 2) < 2; }
/* Moves them as little as it takes, first `h`, who walks more. */
static LINES_IN void find(u8 h) {
    u8 o = h ^ 1;
    for (i8 r = 0; r <= 6; r++)
        /* 0, -1, 1, -2, 2 ... */
        for (i8 a = 0; a >= -r; a = a < 0 ? -a : ~a) {
            at[o] = asked[o] ? asked[o] + a : 0;
            if (bad(at[o])) continue;
            for (i8 b = 0; b >= -r; b = b < 0 ? -b : ~b) {
                if (a != r && a != -r && b != r && b != -r) continue;
                at[h] = asked[h] ? asked[h] + b : 0;
                if (!bad(at[h]) && plan()) return;
            }
        }
    /* It has not been seen, and then rather a wrong colour than wrong halves. */
    memcpy(at, asked, 2);
    memset(hi, 0, 4);
    memset(sets, 255, 2);
    plan();
}
static LINES_IN void lines(void) {
    /* Both in lines that are too near to each other: the same line then. */
    if (nx.y[0] && nx.y[1] && (u8)(nx.y[1] - nx.y[0] + 3) < 7) nx.y[1] = nx.y[0];
    memcpy(asked, nx.y, 2);
    find(LINES_FIRST);
    memcpy(nx.y, at, 2);
#if PANEL_LINE < 250
    line = PANEL_LINE;
    put(PANEL);
    nx.what[n - 1] = PANEL;
#endif
    nx.line[n] = 251;
    nx.what[n] = END;
}
/* What is said of the changes: for each figure two, with the first line of the picture that may have the colour (255: there is none), the
   last that may be without it, and 16 * sprite + colour. */
static u8 more[12];
static LINES_IN void take(void) {
    const u8 *m = more;
    for (u8 c = 0; c < 4; c++, m += 3) {
        hi[c] = 0;
        if (*m == 255) continue;
        lo[c] = m[0] + 1;
        hi[c] = m[1];
        reg[c] = (c > 1 ? 0x2b : 0x28) + (m[2] >> 4);
        colour[c] = m[2] & 15;
    }
}
