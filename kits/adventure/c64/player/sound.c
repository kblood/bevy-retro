/* What is to be heard: the table that c64/pack/src/sounds.rs makes. sound.s plays it. */
#include "player.h"
#include "sound.h"

extern volatile u8 v_bank[5], v_lo[5], v_hi[5], v_wait[5], r_ctrl[5], r_rate[5];
ZP u8 sound_loud __attribute__((section(".zp")));
/* The tune that is heard; the sound for things that are taken, if the story names it, too. */
static u8 tune, got;

static IN_TABLES void start(u8 row, const u8 *at) {
    v_bank[row] = 0;
    /* One picture of silence, or whatever this voice did before would go on. */
    r_ctrl[row] = r_rate[row] = 0;
    v_lo[row] = at[1];
    v_hi[row] = at[2];
    v_wait[row] = 2;
    v_bank[row] = at[0];
}
/* got, how many sounds; six bytes for each sound, the last one is that for things; nine for each tune. */
static IN_TABLES void play(u8 nr) {
    const u8 *t = (const u8 *)HEADS[4];
    got = t[0];
    if (nr == NO) nr = t[1];
    t += 2 + (u16)nr * 6;
    /* Both voices at once: the second one may turn over the first. */
    start(3, t);
    start(4, t + 3);
}
static IN_TABLES void change(u8 nr) {
    static const u8 none[3] = {0, 0, 0};
    const u8 *t = (const u8 *)HEADS[4];
    t += 2 + (u16)(t[1] + 1) * 6 + (u16)nr * 9;
    for (u8 i = 0; i < 3; i++, t += 3) start(i, nr == NO ? none : t);
}
__attribute__((noinline)) bool sound_play(u8 nr) { SEE(HOME); play(nr); SHUT(); return nr == got; }
void sound_got(void) { sound_play(NO); }
__attribute__((noinline)) void sound_music(u8 nr) {
    if (nr == tune) return;
    tune = nr;
    SEE(HOME);
    change(nr);
    SHUT();
}
void sound_allow(bool on) { sound_loud = on ? 15 : 0; }
void sound_begin(void) {
    for (u8 i = 0; i < 25; i++) REG(0xd400 + i) = 0;
    tune = NO;
    sound_loud = 15;
}
