/* Runs a game of `c64/check` (`cargo run -p c64-check -- <folder>` writes it) through the player's rules as 6502 code, in the simulator
   mos-sim, compares the sums on its tape and tells what the ticks cost. */
#include "rules.h"
#include <stdio.h>
#include <stdlib.h>

/* Out of the folder: story.bin, ticks.bin, tape.bin. */
__asm__(".section .rodata.game,\"a\"\n.globl the_story\nthe_story: .incbin \"story.bin\"\n.globl the_ticks\nthe_ticks: .incbin \"ticks.bin\"\n"
        ".globl the_tape\nthe_tape: .incbin \"tape.bin\"\n");
extern const u8 the_story[], the_tape[];
extern const u16 the_ticks[];
const u8 *story;

u16 part_ticks(u16 text, u8 part) {
    const u16 *t = (const u16 *)((const u8 *)the_ticks + the_ticks[text]);
    while (part && *t) { part--; t++; }
    return *t;
}

u16 rules_dump(u8 *to);
#define CLOCK (*(volatile unsigned long *)0xfff0)

static u8 room[400];
static u16 sum(void) {
    u16 n = rules_dump(room), k = 0x1234;
    for (u16 i = 0; i < n; i++) k = (u16)((k << 1 | k >> 15) + room[i]);
    return k;
}

int main(void) {
    story = the_story;
    CLOCK = 0;
    rules_begin(1);
    unsigned long first = CLOCK, all = 0, most = 0, ticks = 0, calls = 0, inputs = 0;
    /* How many ticks cost more than n * 2000 cycles. */
    static u16 over[24];
    const u8 *t = the_tape;
    for (u16 step = 0; *t != 255; step++) {
        for (u8 n = *t++; n;) {
            CLOCK = 0;
            /* As the player does it when it makes some ten pictures a second. */
            u8 now = rules_ticks(n < 5 ? n : 5);
            n -= now;
            if (!n) rules_settle();
            unsigned long c = CLOCK;
            ticks += now;
            calls++;
            all += c;
            if (c > most) most = c;
            u8 at = c / 2000 > 23 ? 23 : (u8)(c / 2000);
            over[at]++;
            while (rules_event().kind) {}
        }
#define W(i) (u16)(t[i] | t[i + 1] << 8)
        CLOCK = 0;
        switch (*t) {
            case 0: t += 1; break;
            case 1: rules_go((i16)W(1), (i16)W(3)); t += 5; break;
            case 2: rules_act(t[1], W(2), W(4)); t += 6; break;
            case 3: rules_choose(t[1]); t += 2; break;
            case 4: rules_next_line(); t += 1; break;
            default: rules_skip(); t += 1;
        }
        unsigned long c = CLOCK;
        if (c > inputs) inputs = c;
        while (rules_event().kind) {}
        if (sum() != W(0)) { printf("Another game at step %u\n", step); return 1; }
        t += 2;
    }
    if (!s.ended) { printf("Not at the end\n"); return 1; }
    printf("The same game to the end. %lu ticks, %lu cycles each, at most %lu at once in %lu steps; an input at most %lu, the beginning %lu\n", ticks, all / ticks, most, calls, inputs, first);
    for (u8 i = 0; i < 24; i++) printf("%u: %u\n", i * 2000, over[i]);
    return 0;
}
