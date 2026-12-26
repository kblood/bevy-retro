/* A pointer that follows the mouse or the stick, and the numbers behind it: to see on a real machine that the input works. */
#include <conio.h>
#include <stdio.h>
#include <string.h>
#include "input.h"

#define P(a) (*(volatile unsigned char *)(a))

void demo_irq(void);            /* demo_irq.s */

int main(void)
{
    unsigned x, lclicks = 0, rclicks = 0;
    unsigned char i;
    static const unsigned char arrow[9] = { 0x80, 0xc0, 0xe0, 0xf0, 0xf8, 0xfc, 0xe0, 0x90, 0x08 };

    clrscr();
    bordercolor(0);
    bgcolor(0);
    textcolor(1);
    cputsxy(0, 0, "MUS I PORT 1, JOYSTICK I PORT 2");
    cputsxy(0, 2, "X:");
    cputsxy(0, 3, "Y:");
    cputsxy(0, 4, "VENSTRE KLIK:");
    cputsxy(0, 5, "HOEJRE KLIK:");
    cputsxy(0, 7, "POT X:");
    cputsxy(0, 8, "POT Y:");
    memset((void *)0x0340, 0, 63);
    for (i = 0; i < 9; i++) P(0x0340 + i * 3) = arrow[i];
    P(0x07f8) = 13;
    P(0xd027) = 1;
    P(0xd015) = 1;
    ri_init();
    demo_irq();

    for (;;) {
        while (P(0xd012) != 200) ;
        x = ri_x + 24;
        P(0xd000) = (unsigned char)x;
        P(0xd010) = x >> 8;
        P(0xd001) = ri_y + 50;
        if (ri_pressed & RI_LEFT) ++lclicks;
        if (ri_pressed & RI_RIGHT) ++rclicks;
        ri_pressed = 0;
        P(0xd020) = ri_buttons & RI_LEFT ? 5 : ri_buttons & RI_RIGHT ? 2 : 0;
        if (ri_joy & 1 && ri_y > 1) ri_y -= 2;
        if (ri_joy & 2 && ri_y < 198) ri_y += 2;
        if (ri_joy & 4 && ri_x > 1) ri_x -= 2;
        if (ri_joy & 8 && ri_x < 318) ri_x += 2;
        gotoxy(14, 2); cprintf("%3u", ri_x);
        gotoxy(14, 3); cprintf("%3u", ri_y);
        gotoxy(14, 4); cprintf("%3u", lclicks);
        gotoxy(14, 5); cprintf("%3u", rclicks);
        gotoxy(14, 7); cprintf("%3u", P(0xd419));
        gotoxy(14, 8); cprintf("%3u", P(0xd41a));
    }
    return 0;
}
