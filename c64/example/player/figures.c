#include "example.h"
#define LINES_IN __attribute__((noinline))
#ifdef PLAIN
#define PANEL_LINE 250
#else
#define PANEL_LINE 194
#endif
#define LINES_FIRST 0
#include "sprites/lines.c"
void find_lines(const u8 *both) {
    memcpy(more, both, 12);
    take();
    lines();
}
