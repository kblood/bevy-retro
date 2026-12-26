/* A small cartridge that uses the methods of c64/run. A room that scrolls (PLAIN: a picture that does not), two figures, a pointer moved
   by a mouse in port 1 or a stick in port 2. A click on the picture: the first figure goes there, and the view with it. The right button
   or key F1: the lamp. Every click is heard, and a tune goes round. */
#include "example.h"
#include <string.h>

SHOWN Data data;
extern volatile u8 v_bank[5], v_lo[5], v_hi[5], v_wait[5], r_ctrl[5], r_rate[5];
ZP u8 sound_loud IN_ZP;
/* The figures: where their feet are in the room, which picture; the changes of colour in the picture as sprites/lines.c wants them. */
SHOWN i16 foot_x[2] = {60, 210};
SHOWN u8 foot_y[2] = {140, 132}, frame[2];
static u8 changes[12];
/* The line of the screen where each begins, after sprites/lines.c has moved it by a few if there was no time for its colours. */
SHOWN u8 line_of[2];
/* What each place in memory holds: two for each figure, so that one can be filled while the other is seen. */
static u8 slot[2], held[2][2] = {{NO, NO}, {NO, NO}};

static void copy(void *to, const Place *from, u16 n) { cart_copy(to, from->bank, from->at, n); }

static void figures(void) {
    while (nx_ready) {}
    nx.on = nx.xh = 0;
    for (u8 k = 0; k < 2; k++) {
        u8 b = slot[k];
        if (held[k][b] != frame[k]) {
            b ^= 1;
            if (held[k][b] != frame[k]) {
                const Place *p = &data.figure[k][frame[k]];
                cart_people((u16)(k * 2 + b) * 384, p->bank, p->at);
                held[k][b] = frame[k];
            }
            slot[k] = b;
        }
        const u8 *dots = (const u8 *)SPRITES + (u16)(k * 2 + b) * 384;
        for (u8 n = 0; n < 3; n++) {
            u8 o = k * 3 + n, far = dots[n * 64 + 63] >> 3 & 30;
            i16 x = foot_x[k] + data.dx[k] + 24 + far;
            if (x < 0 || x > 343) x = 0;
            nx.x[o] = (u8)x;
            if (x > 255) nx.xh |= 2 << o;
            nx.p1[o] = (k * 2 + b) * 6 + n;
            nx.p2[o] = nx.p1[o] + 3;
            nx.c1[o] = dots[n * 64 + 63] & 15;
            /* 128: needed from the lower half's first line on. */
            nx.c2[o] = dots[n * 64 + 255] & 143;
#if SCROLLS
            nx.apart[o] = far;
#endif
        }
#if SCROLLS
        /* The interrupt takes them along with the room. */
        nx.at[k] = nx.end[k] = foot_x[k] * 64;
        nx.by[k] = 0;
        nx.dx[k] = (u8)data.dx[k];
#endif
        nx.y[k] = foot_y[k] + data.dy[k] + 50;
        nx.on |= k ? 0x70 : 0x0e;
    }
#if SCROLLS
    nx.near = 0;
    nx.move = nx.snap = 1;
#endif
    find_lines(changes);
    line_of[0] = nx.y[0];
    line_of[1] = nx.y[1];
    nx.ground = data.ground[SCROLLS];
    nx.same = 10;
    nx_ready = 1;
}

#if SCROLLS
static void play(u8 row, const Place *what) {
    v_bank[row] = 0;
    r_ctrl[row] = r_rate[row] = 0;
    v_lo[row] = (u8)what->at;
    v_hi[row] = what->at >> 8;
    v_wait[row] = 2;
    v_bank[row] = what->bank;
}
/* A row of letters below the picture, each eight dots high; `at`: the dot where the first one begins. */
static void letters(u16 at) {
    static u8 dots[8];
    copy(dots, &data.letter, 8);
    for (u8 i = 0; i < 20; i++, at += 7) put_letter(at & 7, dots, (u8 *)DOTS + 20 * 320 + (at & ~7));
}
#endif

int main(void) {
    static const u8 chip[][2] = {
        {0x11, 0}, {0x20, 0}, {0x21, 0}, {0x15, 0}, {0x17, 0}, {0x1b, 0}, {0x1c, 0x6c}, {0x1d, 0}, {0x25, 0}, {0x2e, 1},
    };
    for (u8 i = 0; i < SIZE(chip); i++) REG(0xd000 + chip[i][0]) = chip[i][1];
    for (u8 i = 0;; ) { MAP[i] = i; if (!++i) break; }
    cart_copy(&data, DATA, 0x8000, sizeof data);
    memset((u8 *)DOTS, 0, 8000);
    copy(changes, &data.changes[0], 6);
    copy(changes + 6, &data.changes[1], 6);
#if SCROLLS
    memset((u8 *)SCREEN, 0x10, 1000);
    /* The pointer: sprites 0 and 7, black and white. */
    static const u8 arrow[] = {0xc0, 0xe0, 0xf0, 0xf8, 0xfc, 0xf0, 0xd8, 0x18};
    memset((u8 *)SPRITES + 0x600, 0, 128);
    for (u8 i = 0; i < SIZE(arrow); i++) *((u8 *)SPRITES + 0x600 + i * 3) = arrow[i];
    memcpy((u8 *)0xb7c0 + 0x600, (u8 *)SPRITES + 0x600, 128);
    for (u8 i = 0; i < 2; i++) {
        ((u8 *)SCREEN)[0x3f8 + i * 7] = 0x600 / 64 + i;
        ((u8 *)0x8ff8)[i * 7] = 0x600 / 64 + 223 + i;
    }
    light_pointer = 1;
    show_pointer = 1;
    letters(3);
    irq_begin();
    sound_loud = 12;
    state[0] = state[1] = 1;
    room_open(foot_x[0]);
    for (u8 i = 0; i < 3; i++) play(i, &data.tune[i]);
#else
    u16 at = data.picture.at;
    cart_copy((u8 *)DOTS, data.picture.bank, at, 8000);
    cart_mapped((u8 *)SCREEN, data.picture.bank, at + 8000, 1000, MAP);
    cart_mapped((u8 *)COLOURS, data.picture.bank, at + 9000, 1000, MAP);
    irq_begin();
#endif
#ifdef CHECK
    check();
#endif
    for (;;) {
#if SCROLLS && !defined(CHECK)
        static i16 goal = 60;
        static u16 last;
        while (pr_out != pr_in) {
            u8 i = pr_out;
            if (pr_kind[i] == 1) goal = (pr_x[i] | pr_xh[i] << 8) + pr_left[i];
            else if (pr_kind[i] == 2 || pr_kind[i] == 2 + 5) { state[0] ^= 1; room_look(); }
            pr_out = (i + 1) & 7;
            play(3, &data.chime);
        }
        for (; last != ticks; last++) {
            if (foot_x[0] < goal) foot_x[0]++;
            if (foot_x[0] > goal) foot_x[0]--;
        }
        frame[0] = foot_x[0] == goal ? 0 : (u8)(ticks >> 3) & 1;
#endif
#ifdef CHECK
        check_ask();
#endif
        figures();
    }
}
