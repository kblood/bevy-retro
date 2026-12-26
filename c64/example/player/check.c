/* For test.py: tries what can be tried without looking at the screen, then does what `ask` says. */
#include "example.h"
#include <string.h>

/* 1: right, 2: wrong; in the order of NAMES in test.py. */
SHOWN u8 told[16], asked;
/* Written by test.py; `asked` counts what has been done. */
SHOWN volatile struct { u8 what; } ask;
extern i16 foot_x[2];
extern u8 foot_y[2], frame[2];
/* The orders of a voice as sound.s has read them, picture by picture. */
SHOWN u8 log_[64][5];
extern volatile u8 v_bank[5], v_lo[5], v_hi[5], v_wait[5], r_lo[5], r_hi[5], r_width[5], r_ctrl[5], r_rate[5];

static u8 pattern(u16 at) { return (u8)(at * 7) ^ (u8)(at >> 8); }
static u8 room_[600] __attribute__((aligned(256)));
static u8 nr;
static void tell(bool good) { told[nr++] = good ? 1 : 2; }

static bool numbers(void) {
    static const u16 some[] = {0, 1, 2, 7, 127, 128, 255, 256, 257, 999, 0x1234, 0x7fff, 0x8000, 0xabcd, 0xff00, 0xffff};
    for (u8 i = 0; i < SIZE(some); i++)
        for (u8 k = 0; k < SIZE(some); k++) {
            u32 all = (u32)some[i] * some[k];
            if (mul16(some[i], some[k]) != all) return false;
            if (some[k] && div32(all, some[k]) != some[i]) return false;
            if (some[k] && div32(all + some[k] - 1, some[k]) != some[i]) return false;
        }
    return true;
}
/* From all places in a page, and of all lengths around one. */
static bool copies(void) {
    for (u16 n = 1; n < 520; n += n < 8 ? 1 : 83)
        for (u8 k = 0; k < 4; k++) {
            u16 from = 0x9f80 + k * 77;
            memset(room_, 0x55, sizeof room_);
            cart_copy(room_ + k, data.pattern.bank, from, n);
            for (u16 i = 0; i < n; i++)
                if (room_[k + i] != pattern(from + i)) return false;
            if (room_[k + n] != 0x55 || (k && room_[k - 1] != 0x55)) return false;
        }
    return bank_now == DATA;
}
static bool mapped(void) {
    u8 *map = (u8 *)0x0400;
    for (u16 i = 0; i < 256; i++) map[i] = i ^ 0x5a;
    cart_mapped(room_, data.pattern.bank, 0x8123, 500, map);
    for (u16 i = 0; i < 256; i++) map[i] = i;
    for (u16 i = 0; i < 500; i++)
        if (room_[i] != (pattern(0x8123 + i) ^ 0x5a)) return false;
    return true;
}
static bool letter(void) {
    static const u8 one[8] = {0x80, 0xff, 0, 0x18, 0x3c, 0x66, 0xc3, 1};
    for (u8 shift = 0; shift < 8; shift++) {
        memset(room_, 0, 32);
        room_[8] = 0x80;
        put_letter(shift, one, room_ + 8);
        for (u8 i = 0; i < 8; i++) {
            u16 want = (u16)(one[i] << 8) >> shift;
            if (!i) want |= 0x8000;
            if (room_[8 + i] != want >> 8 || room_[16 + i] != (u8)want) return false;
        }
        if (room_[7] || room_[24]) return false;
    }
    return true;
}
static bool people(void) {
    const Place *p = &data.figure[1][1];
    static u8 want[384];
    cart_copy(want, p->bank, p->at, 384);
    cart_people(3 * 384, p->bank, p->at);
    return !memcmp((u8 *)SPRITES + 3 * 384, want, 384);
}
#if SCROLLS
/* More often than there are places, so that both chips are emptied. */
static bool games(void) {
    if (keep_load()) return false;
    for (u8 i = 0; i < 18; i++) {
        keep_.n = 1000 + i;
        memset(keep_.more, i, sizeof keep_.more);
        if (!keep_save()) return false;
        keep_.n = 0;
        if (!keep_load() || keep_.n != 1000 + i || keep_.more[199] != i) return false;
    }
    return true;
}
static bool sounds(void) {
    v_lo[3] = (u8)data.chime.at;
    v_hi[3] = data.chime.at >> 8;
    v_wait[3] = 1;
    u16 last = ticks;
    while (last == ticks) {}
    last = ticks;
    v_bank[3] = data.chime.bank;
    for (u8 i = 0; i < SIZE(log_); i++) {
        while (last == ticks) {}
        last++;
        /* `ticks` goes up right before sound.s has its turn, in the same interrupt. */
        log_[i][0] = r_lo[3];
        log_[i][1] = r_hi[3];
        log_[i][2] = r_width[3];
        log_[i][3] = r_ctrl[3];
        log_[i][4] = r_rate[3];
        if (last != ticks) return false;
    }
    return !v_bank[3];
}
#endif

void check(void) {
    tell(numbers());
    tell(copies());
    tell(mapped());
    tell(letter());
    tell(people());
#if SCROLLS
    tell(games());
    tell(sounds());
    for (u8 i = 0; i < 5; i++) v_bank[i] = 0;
#endif
    asked = 1;
}
/* From the main loop: 1: the things of the room are as `state` says now; 2: the cells of the list are drawn, 3: they are gone again. */
void check_ask(void) {
    u8 what = ask.what;
    if (!what) return;
#if SCROLLS
    if (what == 1) room_look();
#else
    if (what == 2) cart_cells(data.list.bank, data.list.at, MAP);
    if (what == 3) cart_restore(data.list.bank, data.list.at, MAP);
#endif
    ask.what = 0;
    asked++;
}
