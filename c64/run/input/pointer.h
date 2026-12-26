/* pointer.s: a mouse in port 1, a joystick in port 2, keys. */
#ifndef C64_POINTER_H
#define C64_POINTER_H
#include "run.h"
ZP u16 mouse_x IN_ZP;
ZP u8 mouse_y IN_ZP, pr_in IN_ZP, pr_out IN_ZP, held_key IN_ZP, light_pointer IN_ZP, show_pointer IN_ZP;
/* What was pressed, from `pr_out` on: 1 left, 2 right button, 2 more than the number of a key; and where. */
extern u8 pr_kind[8], pr_x[8], pr_xh[8], pr_y[8];
/* With SCROLLS: where the room was seen from then. The game says where they lie. */
extern u8 pr_left[8];
#endif
