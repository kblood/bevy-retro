/* Rooms that scroll: see columns.c. */
#ifndef C64_SCROLL_H
#define C64_SCROLL_H
#include "run.h"

/* What changes in a picture: whose it is, the state in which it is seen, how many pictures it has, ticks for each (0: it stands still), and
   where the list of cells of the first one lies. */
typedef struct { u8 object, state, count, ticks; u16 at; } Part;
/* The interrupt has both figures and the view move. While `w_hold` is set, it leaves the screens to this program. */
extern volatile u8 wide, w_hold, r_left;
enum { NOWHERE = -32768 };
#endif
