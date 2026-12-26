/* Rooms that scroll: bevy-retro's c64/run/scroll/columns.c with the things of a story, and its people. All of it runs in the bank of the
   tables. */
#include "player.h"

#define SCROLL_IN IN_TABLES
#define SCROLL_IS is
#define SCROLL_FAR(set) memcpy(far_set, set, 8)
static IN_TABLES bool is(u8 object, u8 state) {
    if (object == NO || state == NO) return true;
    return !s.hidden[object & 63] && (state == 254 || s.states[object & 63] == state);
}
#include "scroll/columns.c"

extern u8 is_pal;
#define LOW __attribute__((noinline))

LOW bool low_wide(u8 to, i16 x, Part *parts, u16 *longs) {
    SEE(HOME);
    bool r = open(to, x, parts, longs);
    SHUT();
    return r;
}
u8 wide_parts(void) { return scroll_parts(); }
u8 wide_ground(void) { return scroll_ground(); }
LOW void low_wide_colours(void) { SEE(HOME); colours(w_col, true); SHUT(); }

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
