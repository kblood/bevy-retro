/* A 1351 mouse in port 1 and a joystick in port 2: see input.s and README.md. */
#ifndef RETRO_C64_INPUT_H
#define RETRO_C64_INPUT_H

#define RI_LEFT  0x10
#define RI_RIGHT 0x01

void ri_init(void);                        /* once */
void ri_poll(void);                        /* once in every picture, from the interrupt */
void ri_select(void);                      /* last in that interrupt */

extern volatile unsigned ri_x;             /* 0..319 */
extern volatile unsigned char ri_y;        /* 0..199 */
extern volatile unsigned char ri_buttons;  /* held: RI_LEFT, RI_RIGHT */
extern volatile unsigned char ri_pressed;  /* went down since it was last cleared */
extern volatile unsigned char ri_joy;      /* 1 up, 2 down, 4 left, 8 right, 16 fire */

#endif
