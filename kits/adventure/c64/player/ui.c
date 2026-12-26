/* Screen, clicks and keys: what amiga/game/src/play.rs does, for a screen of 40 x 25 cells.

   | rows | |
   |---|---|
   | 0 to 17 | the room |
   | 18 | what a click would do |
   | 19, 20 | what is said, in the colour of who says it |
   | 21 to 24 | four verbs, eight things, menu and arrows |
   | 19 to 24 | in place of these: answers, or a page of the program |  */
#include "player.h"
#include "sound.h"
#include <string.h>

/* It runs in the cartridge; what it remembers is in memory. */
#pragma clang section text = ".ui.text" rodata = ".ui.rodata"

/* Memory that holds nothing at the start. */
#define LATER __attribute__((section(".spare")))
#define SIZE(a) (u8)(sizeof(a) / sizeof(*(a)))
enum { BLACK, WHITE, RED, CYAN, PURPLE, GREEN, BLUE, YELLOW, ORANGE, BROWN, ROSE, COAL, GREY, LIME, SKY, PALE };

/* Ticks, as on the Amiga: a done order stays to be read, a message does, clicks on answers that have just come do not count, the last
   picture is seen before the last page comes. Most ticks between two pictures. */
enum { TASK = 110, NOTED = 100, HASTY = 75, LAST = 100, MOST = 10 };
enum { P_NONE, P_START, P_MENU, P_SURE, P_HELP, P_ABOUT, P_END, P_LANG };
/* D_LANG + n: the language n of the cartridge, the first being that of the files. */
enum { D_BEGIN = 200, D_CLOSE, D_SAVE, D_LOAD, D_SOUND, D_ASK, D_HELP, D_ABOUT, D_LANG = 208, D_NOTHING = 255 };
enum { AT_NOTHING, AT_ROOM, AT_VERB, AT_CELL, AT_ROW, AT_MENU, AT_BACK, AT_FORTH };
enum { ROOM_HIGH = 144, ROW_TASK = 18, ROW_SPOKEN = 19, ROW_PLAY = 21, ROWS = 6, CELLS = 8, ITEM_LEFT = 9, ITEM_WIDE = 14, MENU_LEFT = 37 };

/* What test/drive.py looks at. */
#define SEEN __attribute__((used))
SEEN static u8 page;
static bool started, saved, sound_on;
SEEN static u8 verb, held_item, cell;
static u8 dark;
static u16 task_until, note_until, came, ended_at, last, seed;
static bool task_on, note_on;
static i16 came_x;
static u8 came_y;
static bool was_ended;
/* What lies under the pointer, and when that was looked up. */
SEEN static struct { i16 x; u8 y; u16 since; bool known; u8 what, nr; u16 thing; } over;
/* Pictures since the beginning. */
SEEN static u16 pictures;

static bool past(u16 when) { return (i16)(ticks - when) >= 0; }

/* ---------- words ---------- */

static u8 cells[CELL_ROW + 16];
static u8 text[256] LATER;
static char line[160] LATER;
static u8 long_;

static u16 width(const u8 *t, u8 n) {
    u16 w = 0;
    for (; n; n--) w += letter_width[(u8)(*t++ - 32) & 127];
    return w;
}
/* So many letters fit into a row, broken where a word ends. */
static u8 fit(const u8 *t, u16 wide) {
    u16 w = 0;
    u8 end = 0, i = 0;
    for (; t[i]; i++) {
        if (t[i] == ' ') end = i;
        w += letter_width[(u8)(t[i] - 32) & 127];
        if (w > wide) return end ? end : i;
    }
    return i;
}
static void clean(void) { memset(cells, 0, sizeof cells); }
/* Writes into the row that is being made; gives where it ends. */
static u16 write(u16 x, u16 limit, const u8 *t, u8 n) {
    for (; n; n--, t++) {
        u8 l = (u8)(*t - 32) & 127, w = letter_width[l];
        if (x + w > limit) break;
        if (l) put_letter(x & 7, letter_rows + (u16)l * 8, cells + (x & 0xfff8));
        x += w;
    }
    return x;
}
static void put_row(u8 row) { memcpy((u8 *)DOTS + (u16)row * CELL_ROW, cells, CELL_ROW); }
static void paint(u8 row, u8 from, u8 n, u8 colour) { memset((u8 *)SCREEN + (u16)row * 40 + from, colour << 4, n); }
static void wipe(u8 row) {
    memset((u8 *)DOTS + (u16)row * CELL_ROW, 0, CELL_ROW);
    paint(row, 0, 40, BLACK);
}
/* One row of words, in the middle. */
static void middle(u8 row, const u8 *t, u8 n, u8 colour) {
    clean();
    u16 w = width(t, n);
    write(w < 320 ? (320 - w) / 2 : 0, 320, t, n);
    paint(row, 0, 40, BLACK);
    put_row(row);
    paint(row, 0, 40, colour);
}
static void begin_line(void) { long_ = 0; line[0] = 0; }
static void add(const char *t) {
    while (*t && long_ < sizeof line - 1) line[long_++] = *t++;
    line[long_] = 0;
}
static void add_text(u16 nr) {
    static u8 t[128];
    if (long_) add(" ");
    low_text(nr, text);
    memcpy(t, text, 127);
    add((const char *)t);
}

/* ---------- the room ---------- */

/* Colours by how dark it is: both halves of a byte at once. In the page of the memory that the boot code leaves. */
#define MAP ((u8 *)0x0400)
static const u8 darker[16] = {0, 15, 9, 14, 6, 11, 0, 10, 9, 0, 8, 0, 11, 5, 4, 12};
static u8 dim[16];
SEEN static u8 level, bank_shown;
SEEN static i16 left;
static Part parts[PARTS];
static u8 part_count, part_shown[PARTS], ground;
static u16 list_long[PARTS];

static void light(u8 to) {
    level = to;
    for (u8 i = 0; i < 16; i++) {
        u8 c = i;
        for (u8 n = to; n; n--) c = darker[c];
        dim[i] = c;
    }
    u8 *m = MAP;
    for (u8 h = 0; h < 16; h++)
        for (u8 l = 0; l < 16; l++) *m++ = dim[h] << 4 | dim[l];
}
static void draw_colours(void) {
    if (wide) { low_wide_colours(); return; }
    cart_mapped((u8 *)SCREEN, bank_shown, 0x8000 + 5760, 720, MAP);
    cart_mapped((u8 *)COLOURS, bank_shown, 0x8000 + 6480, 720, MAP);
}
/* From top to bottom, dots and colours together. */
static void draw_room(u8 bank) {
    bank_shown = bank;
    wide_shut();
    u16 dots = 0, cell = 0;
    for (u8 row = 0; row < 18; row++, dots += CELL_ROW, cell += 40) {
        cart_copy((u8 *)DOTS + dots, bank, 0x8000 + dots, CELL_ROW);
        cart_mapped((u8 *)SCREEN + cell, bank, 0x8000 + 5760 + cell, 40, MAP);
        cart_mapped((u8 *)COLOURS + cell, bank, 0x8000 + 6480 + cell, 40, MAP);
    }
    static u8 head[2];
    cart_copy(head, bank, 0x8000 + 7200, 2);
    ground = head[0];
    part_count = head[1] < PARTS ? head[1] : PARTS;
    cart_copy(parts, bank, 0x8000 + 7202, (u16)part_count * sizeof(Part));
    for (u8 i = 0; i < part_count; i++) {
        cart_copy(&list_long[i], bank, parts[i].at, 2);
        list_long[i] = list_long[i] * 12 + 2;
    }
    memset(part_shown, NO, sizeof part_shown);
}
/* Which picture of a part is to be seen now, or NO. */
static u8 part_now(u8 i) {
    const Part *p = &parts[i];
    if (p->object != NO && (s.hidden[p->object & 63] || (p->state < 254 && s.states[p->object & 63] != p->state))) return NO;
    if (!p->ticks) return 0;
    static u8 at[PARTS];
    static u16 next[PARTS];
    if (past(next[i])) {
        next[i] = ticks + p->ticks;
        at[i]++;
    }
    if (at[i] >= p->count) at[i] = 0;
    return at[i];
}
static void draw_parts(void) {
    static u8 want[PARTS];
    bool gone = false;
    if (wide) {
        for (u8 i = 0; i < part_count; i++) {
            want[i] = part_now(i);
            if (want[i] != part_shown[i]) gone = true;
            part_shown[i] = want[i];
        }
        if (gone) low_wide_patch(parts, list_long, want);
        return;
    }
    for (u8 i = 0; i < part_count; i++) {
        want[i] = part_now(i);
        if (want[i] == NO && part_shown[i] != NO) {
            cart_restore(bank_shown, parts[i].at, MAP);
            gone = true;
        }
    }
    /* What lay in the same cells comes back. */
    if (gone) memset(part_shown, NO, sizeof part_shown);
    for (u8 i = 0; i < part_count; i++) {
        if (want[i] == part_shown[i]) continue;
        part_shown[i] = want[i];
        u16 at = parts[i].at;
        for (u8 n = want[i]; n; n--) at += list_long[i];
        cart_cells(bank_shown, at, MAP);
    }
}

/* ---------- people ---------- */

/* What each of the two buffers of a place holds. */
static u8 slot_bank[PEOPLE][2], slot_nr[PEOPLE];
static u16 slot_at[PEOPLE][2];

static void hide(u8 i) {
    nx.y[i] = 0;
    nx.on &= i ? (u8)~0x70 : (u8)~0x0e;
}
/* One person into three sprites; `i`: 0 is the nearer one. `k`: their place in memory. */
static void place(u8 i, u8 k, u8 who, const Cut *c) {
    u8 b = slot_nr[k];
    if (slot_bank[k][b] != c->bank || slot_at[k][b] != c->at) {
        b ^= 1;
        if (slot_bank[k][b] != c->bank || slot_at[k][b] != c->at) {
            u16 to = (u16)(k * 2 + b) * 384;
            if (wide) cart_people(to, c->bank, c->at);
            else cart_copy((u8 *)SPRITES + to, c->bank, c->at, 384);
            slot_bank[k][b] = c->bank;
            slot_at[k][b] = c->at;
        }
        slot_nr[k] = b;
    }
    const u8 *dots = (const u8 *)SPRITES + (u16)(k * 2 + b) * 384;
    u8 base = (k * 2 + b) * 6, o = i * 3;
    static i16 y_was[PEOPLE], y_is[PEOPLE];
    if (y_was[k] != A(at, who).y) {
        y_was[k] = A(at, who).y;
        y_is[k] = (y_was[k] + 8) / 20;
    }
    i16 x = 0, y = y_is[k] + c->dy + 50;
    /* In a room that scrolls, the interrupt knows better. */
    if (!wide) x = ((A(at, who).x + 8) >> 4) - left + c->dx + 24;
    for (u8 n = 0; n < 3; n++) {
        u8 far = dots[n * 64 + 63] >> 3 & 30;
        i16 at = x + far;
        nx.apart[k * 3 + n] = far;
        if (at < 0 || at > 343) at = 0;
        nx.x[o + n] = (u8)at;
        if (at > 255) nx.xh |= 2 << (o + n);
        nx.p1[o + n] = base + n;
        nx.p2[o + n] = base + 3 + n;
        nx.c1[o + n] = dim[dots[n * 64 + 63] & 15];
        /* 128: it is needed early, see irq.s. */
        nx.c2[o + n] = dim[dots[n * 64 + 255] & 15] | (dots[n * 64 + 255] & 128);
    }
    if (y < 30 || y > 190) { hide(i); return; }
    nx.y[i] = (u8)y;
    nx.on |= i ? 0x70 : 0x0e;
}
static void wait_picture(void) { while (nx_ready) {} }
/* They are to be where they are at once, and not on the way there. */
static bool jump;
static void draw_people(void) {
    wait_picture();
    /* The hero and whoever else comes first. */
    static u8 who[PEOPLE], old[PEOPLE];
    who[0] = who[1] = NO;
    if (A(room_, s.hero) == s.room) who[0] = s.hero;
    for (u8 i = 0; i < ACTORS; i++)
        if (i != s.hero && A(room_, i) == s.room) { who[1] = i; break; }
    static Cut cuts[PEOPLE];
    for (u8 k = 0; k < PEOPLE; k++) {
        cuts[k].bank = 0;
        if (who[k] != NO) cuts[k] = low_person(who[k]);
        if (old[k] != who[k]) jump = true;
        old[k] = who[k];
    }
    nx.snap = jump;
    jump = false;
    nx.xh = nx.on = 0;
    nx.y[0] = nx.y[1] = 0;
    u8 near = 0;
    if (who[0] == NO || (who[1] != NO && A(at, who[1]).y > A(at, who[0]).y)) near = 1;
    for (u8 i = 0; i < PEOPLE; i++) {
        u8 k = i ^ near;
        if (cuts[k].bank) place(i, k, who[k], &cuts[k]);
    }
    if (level == 4) nx.on = nx.y[0] = nx.y[1] = 0;
    nx.near = near;
    if (wide) low_wide_people(who, cuts, last, page);
    /* Most pictures differ from the one before only in what the sprites show. */
    static u8 y0, y1, found[2], sets[2], lit = NO;
    if (nx.y[0] != y0 || nx.y[1] != y1 || cuts[near].set != sets[0] || cuts[near ^ 1].set != sets[1] || level != lit) {
        y0 = nx.y[0];
        y1 = nx.y[1];
        sets[0] = cuts[near].set;
        sets[1] = cuts[near ^ 1].set;
        lit = level;
        low_lines(sets);
        for (u8 i = 0; i < 8; i++) nx.col[i] = dim[nx.col[i]];
        found[0] = nx.y[0];
        found[1] = nx.y[1];
    }
    nx.y[0] = found[0];
    nx.y[1] = found[1];
    nx.ground = dim[ground];
    nx.same = dim[ROSE];
    nx_ready = 1;
}

/* Where the picture is looked from, and what it shows by the states of its objects. */
static void look_there(bool new) {
    i16 x = s.look ? s.look_at.x >> 4 : A(room_, s.hero) == s.room ? A(at, s.hero).x >> 4 : left + 160;
    View v = low_view(new ? -1000 : left, x);
    if (v.wide) {
        if (!low_wide(v.bank, new ? x : NOWHERE, parts, list_long)) return;
        bank_shown = v.bank;
        ground = wide_ground();
        part_count = wide_parts();
        /* They have to be on both screens. */
        if (new) memset(slot_bank, 0, sizeof slot_bank);
        memset(part_shown, 254, sizeof part_shown);
        if (new) jump = true;
        over.known = false;
        if (!level) draw_parts();
        w_hold = level != 0;
        return;
    }
    if (!v.bank || (!new && v.bank == bank_shown)) return;
    left = v.left;
    over.known = false;
    /* Nobody stands in the old picture where they are in the new one. */
    if (!new) draw_people();
    draw_room(v.bank);
}
static void set_light(void) {
    u8 fade = s.fade >> 8;
    if (!started || s.ended || fade < dark) fade = dark;
    fade = (fade + 8) >> 4;
    if (fade == level) return;
    w_hold = 1;
    light(fade);
    draw_colours();
    if (wide) w_hold = level != 0;
    else memset(part_shown, NO, sizeof part_shown);
}
static void draw_picture(void) {
    look_there(false);
    set_light();
    draw_parts();
    draw_people();
}

/* ---------- the panel ---------- */

/* Rows in place of verbs and things: from where in which text, and what a click on them means. */
SEEN static struct { u16 text; const char *own; u8 from, n, what; } rows[24] LATER;
SEEN static u8 row_count, row_first, choice_count;
static u16 choice[CHOICES];
/* What the screen shows, to draw only what is new. */
enum { M_BLANK, M_QUIET, M_PLAY, M_ROWS, M_NEW };
static u8 mode;
static u8 shown_colour[25][3];
static u16 spoken_text;
static u8 spoken_part;
static u16 shown_order[4];
static u8 cell_items[CELLS], cell_more;

static bool lines(void) { return page || choice_count; }
static void clear_rows(void) { row_count = row_first = 0; mode = M_NEW; }
static void add_row(u16 nr, const char *own, u8 what) {
    if (own) strcpy((char *)text, own);
    else low_text(nr, text);
    u8 at = 0;
    while (text[at] && row_count < SIZE(rows)) {
        u8 n = fit(text + at, at ? 282 : 290);
        rows[row_count].text = nr;
        rows[row_count].own = own;
        rows[row_count].from = at;
        rows[row_count].n = n;
        rows[row_count++].what = what;
        at += n;
    }
}
/* Behind the last row of the page that begins there: no text goes on on the next page. */
static u8 row_end(u8 from) {
    u8 end = from + ROWS;
    if (end >= row_count) return row_count;
    while (end > from + 1 && rows[end].from) end--;
    return end;
}
static u8 row_what(u8 row) { return row_first + row < row_end(row_first) ? rows[row_first + row].what : D_NOTHING; }
static void turn_rows(bool forth) {
    if (forth) {
        u8 next = row_end(row_first);
        if (next < row_count) row_first = next;
    } else {
        u8 at = 0;
        while (at < row_first && row_end(at) < row_first) at = row_end(at);
        row_first = at;
    }
    mode = M_NEW;
}
static u8 joining(void) { return low_joining(verb); }
/* Asked for often, and it looks through all scripts: 0: not known yet. */
static u8 lock_is;
static bool locked(void) {
    if (s.ended) return true;
    if (choice_count) return false;
    if (!lock_is) lock_is = rules_locked() + 1;
    return lock_is == 2;
}
static u8 speaks(void) { return rules_spoken(); }

/* What a click on this thing would do, in words. */
static void order(u16 thing) {
    u8 v;
    begin_line();
    if (held_item != NO && (v = joining()) != NO) {
        u16 held = (u16)ITEM << 8 | held_item;
        add_text(low_verb(v, false));
        add_text(low_label(held));
        if (thing != held) {
            u16 with = low_verb(v, true);
            if (with != NONE) add_text(with);
            if (thing != NONE) add_text(low_label(thing));
        }
    } else if (verb != NO) {
        add_text(low_verb(verb, false));
        if (thing != NONE) add_text(low_label(thing));
    } else if (thing != NONE) {
        v = low_likely(thing);
        if (v == NO) add("Go to");
        else add_text(low_verb(v, false));
        add_text(low_label(thing));
    }
}
/* The row above: a message, what was ordered, or what a click would do. */
static char kept[128] LATER;
static void keep_line(void) {
    memcpy(kept, line, sizeof kept);
    kept[sizeof kept - 1] = 0;
    shown_order[3] = 0xfffe;
}
static void say(const char *a, const char *b) {
    begin_line();
    add(a);
    add(b);
    keep_line();
    note_on = true;
    note_until = ticks + NOTED;
}
static void draw_sentence(void) {
    static u16 now[4];
    if (note_on && past(note_until)) note_on = false;
    if (task_on && past(task_until)) task_on = false;
    bool title = !note_on && (!started || s.ended);
    now[0] = title ? 1 : note_on ? 2 : 0;
    now[1] = NONE;
    now[2] = (u16)verb << 8 | held_item;
    now[3] = 0;
    if (!now[0] && !locked() && !lines() && speaks() == NO) {
        now[1] = over.thing;
        if (now[1] == NONE && verb == NO && held_item == NO) now[0] = task_on ? 3 : 4;
        else now[0] = 5;
    }
    if (!memcmp(now, shown_order, sizeof now)) return;
    memcpy(shown_order, now, sizeof now);
    switch (now[0]) {
        case 1:
            begin_line();
            if (s.ended) add("The End:");
            add_text(low_title());
            break;
        case 2:
        case 3: strcpy(line, kept); break;
        case 5: order(over.thing); break;
        default: line[0] = 0;
    }
    if (!line[0]) wipe(ROW_TASK);
    else middle(ROW_TASK, (u8 *)line, strlen(line), now[0] == 1 ? YELLOW : now[0] == 5 ? CYAN : WHITE);
}
static void draw_spoken(void) {
    u8 i = speaks();
    u16 nr = i == NO ? NONE : s.speech[i].text;
    u8 part = i == NO ? 0 : s.speech[i].part;
    if (nr == spoken_text && part == spoken_part) return;
    spoken_text = nr;
    spoken_part = part;
    if (nr == NONE) {
        wipe(ROW_SPOKEN);
        wipe(ROW_SPOKEN + 1);
        return;
    }
    low_text(nr, text);
    u8 *t = text;
    for (; part; part--) {
        while (*t && *t != 12) t++;
        if (*t) t++;
    }
    for (u8 *e = t; *e; e++)
        if (*e == 12) { *e = 0; break; }
    u8 n = fit(t, 312), colour = voice[s.speech[i].who & 7];
    middle(ROW_SPOKEN, t, n, colour);
    t += n;
    if (*t == ' ') t++;
    n = fit(t, 312);
    if (n) middle(ROW_SPOKEN + 1, t, n, colour);
    else wipe(ROW_SPOKEN + 1);
}
static void colour_cells(u8 row, u8 which, u8 from, u8 n, u8 colour) {
    if (shown_colour[row][which] == colour) return;
    shown_colour[row][which] = colour;
    paint(row, from, n, colour);
}
static void draw_play(void) {
    u8 more = (cell ? 1 : 0) | (s.held > cell + CELLS ? 2 : 0), n = low_verbs();
    for (u8 r = 0; r < 4; r++) {
        u8 a = cell + r < s.held ? s.items[cell + r] : NO, b = cell + r + 4 < s.held ? s.items[cell + r + 4] : NO;
        if (mode != M_PLAY || cell_items[r] != a || cell_items[r + 4] != b || cell_more != more) {
            cell_items[r] = a;
            cell_items[r + 4] = b;
            clean();
            if (r < n) write(4, 72, text, low_text(low_verb(r, false), text));
            if (a != NO) write(ITEM_LEFT * 8, ITEM_LEFT * 8 + 110, text, low_text(low_label((u16)ITEM << 8 | a), text));
            if (b != NO) write((ITEM_LEFT + ITEM_WIDE) * 8, MENU_LEFT * 8 - 2, text, low_text(low_label((u16)ITEM << 8 | b), text));
            if (!r) write(MENU_LEFT * 8 - 2, 320, (const u8 *)"Menu", 4);
            if (r == 2 && more & 1) write(MENU_LEFT * 8, 320, (const u8 *)"up", 2);
            if (r == 3 && more & 2) write(MENU_LEFT * 8, 320, (const u8 *)"more", 4);
            put_row(ROW_PLAY + r);
            memset(shown_colour[ROW_PLAY + r], NO, 3);
        }
        u8 c = verb == r ? YELLOW : over.what == AT_VERB && over.nr == r ? WHITE : SKY;
        colour_cells(ROW_PLAY + r, 0, 0, ITEM_LEFT, c);
        /* A name that is nearly too long reaches into the cell of the menu, so that has a colour of its own. */
        for (u8 k = 0; k < 2; k++) {
            u8 it = k ? b : a, at = r + k * 4;
            c = it == NO ? PALE : held_item == it ? YELLOW : over.what == AT_CELL && over.nr == at ? WHITE : PALE;
            colour_cells(ROW_PLAY + r, 1 + k, ITEM_LEFT + k * ITEM_WIDE, ITEM_WIDE, c);
        }
        bool lit = (r == 0 && over.what == AT_MENU) || (r == 2 && over.what == AT_BACK) || (r == 3 && over.what == AT_FORTH);
        paint(ROW_PLAY + r, MENU_LEFT, 3, lit ? WHITE : SKY);
    }
    cell_more = more;
}
/* ---------- languages ---------- */

/* The flag of language n by its code: Denmark, the United Kingdom; none for another. */
static u8 flag_of(u8 n) {
    const u8 *c = low_language_code(n);
    if (c[0] == 'd' && c[1] == 'a') return FLAG_DK;
    if (c[0] == 'e' && c[1] == 'n') return FLAG_UK;
    return NO_FLAG;
}
/* The colours of the flag's three cells: white, and the field. Re-set after each painting of the row. */
static void flag_colours(u8 row, u8 flag) { memset((u8 *)SCREEN + (u16)row * 40, WHITE << 4 | (flag == FLAG_DK ? RED : BLUE), 3); }
/* The language a row of the page of languages stands for, or NO_FLAG for a row that is no language. */
static u8 language_flag(u8 what) {
    if (what < D_LANG || what >= D_LANG + low_languages()) return NO_FLAG;
    return flag_of(what - D_LANG);
}

static void draw_rows(void) {
    u8 end = row_end(row_first);
    for (u8 r = 0; r < ROWS; r++) {
        u8 row = ROW_SPOKEN + r, nr = row_first + r, what = row_what(r), flag = language_flag(what), c = SKY;
        if (mode != M_ROWS) {
            clean();
            if (nr < end) {
                if (rows[nr].own) strcpy((char *)text, rows[nr].own);
                else low_text(rows[nr].text, text);
                u8 *t = text + rows[nr].from, n = rows[nr].n;
                write(rows[nr].from ? 12 : flag ? 32 : 4, 298, t, n);
            }
            if (flag) low_flag(flag, cells);
            if (r == 0 && row_first) write(MENU_LEFT * 8, 320, (const u8 *)"up", 2);
            if (r == ROWS - 1 && end < row_count) write(MENU_LEFT * 8, 320, (const u8 *)"more", 4);
            put_row(row);
            memset(shown_colour[row], NO, 3);
        }
        if (what != D_NOTHING) {
            c = PALE;
            /* All rows of the same line light up. */
            if (page != P_HELP && page != P_ABOUT && over.what == AT_ROW && row_what(over.nr) == what) c = WHITE;
        }
        colour_cells(row, 0, 0, MENU_LEFT, c);
        if (flag) flag_colours(row, flag);
        c = (r ? over.what == AT_FORTH : over.what == AT_BACK) ? WHITE : SKY;
        colour_cells(row, 1, MENU_LEFT, 3, c);
    }
}
static void draw_panel(void) {
    draw_sentence();
    if (lines()) {
        draw_rows();
        mode = M_ROWS;
        spoken_text = 0xfffe;
        return;
    }
    draw_spoken();
    if (locked()) {
        if (mode != M_QUIET)
            for (u8 r = ROW_PLAY; r < 25; r++) wipe(r);
        mode = M_QUIET;
        return;
    }
    draw_play();
    mode = M_PLAY;
}

/* ---------- what lies where ---------- */

static void under(i16 x, u8 y) {
    over.what = AT_NOTHING;
    over.nr = 0;
    over.thing = NONE;
    if (y >= ROOM_HIGH) {
        u8 row = y >> 3, col = (u8)(x >> 3);
        if (lines()) {
            if (row < ROW_SPOKEN) return;
            row -= ROW_SPOKEN;
            if (col >= MENU_LEFT && row == 0 && row_first) over.what = AT_BACK;
            else if (col >= MENU_LEFT && row == ROWS - 1 && row_end(row_first) < row_count) over.what = AT_FORTH;
            else {
                over.what = AT_ROW;
                over.nr = row;
            }
            return;
        }
        if (row < ROW_PLAY || locked()) return;
        row -= ROW_PLAY;
        if (col < ITEM_LEFT) {
            if (row >= low_verbs()) return;
            over.what = AT_VERB;
            over.nr = row;
        } else if (col >= MENU_LEFT) {
            over.what = row < 2 ? AT_MENU : row == 2 ? AT_BACK : AT_FORTH;
        } else {
            over.what = AT_CELL;
            over.nr = row + (col >= ITEM_LEFT + ITEM_WIDE ? 4 : 0);
            u8 nr = cell + over.nr;
            if (nr < s.held) over.thing = (u16)ITEM << 8 | s.items[nr];
        }
        return;
    }
    over.what = AT_ROOM;
    if (lines() || s.ended) return;
    over.thing = low_hit(x + left, (i16)y * 5 / 4, verb != NO || held_item != NO);
}
static void look_under(void) {
    i16 x = mouse_x;
    u8 y = mouse_y;
    if (over.known && over.x == x && over.y == y && ticks - over.since < 10) return;
    over.x = x;
    over.y = y;
    over.since = ticks;
    over.known = true;
    under(x, y);
}
static void point(void) {
    bool on = over.thing != NONE;
    if (over.what == AT_ROW) on = row_what(over.nr) != D_NOTHING;
    if (over.what == AT_VERB || over.what >= AT_MENU) on = true;
    light_pointer = on && (lines() || speaks() == NO) ? YELLOW : WHITE;
    show_pointer = !locked() || lines();
}

/* ---------- what the player does ---------- */

static void drop(void) {
    verb = held_item = NO;
    over.known = false;
}
/* A language by its name in itself, or by its code. */
static const char *language_name(u8 n) {
    static char code[3];
    const u8 *c = low_language_code(n);
    if (flag_of(n) == FLAG_DK) return "Dansk";
    if (flag_of(n) == FLAG_UK) return "English";
    code[0] = c[0];
    code[1] = c[1];
    return code;
}
static void open_page(u8 to) {
    page = to;
    drop();
    note_on = false;
    choice_count = 0;
    clear_rows();
    switch (to) {
        case P_LANG:
            add_row(0, "Choose a language.", D_NOTHING);
            for (u8 i = 0; i < low_languages(); i++) add_row(0, language_name(i), D_LANG + i);
            break;
        case P_START:
            add_row(0, "The lighthouse has gone dark,", D_NOTHING);
            add_row(0, "and the keeper says it is not broken.", D_NOTHING);
            if (saved) add_row(0, "Go on where you were", D_LOAD);
            add_row(0, saved ? "Begin anew" : "Begin", D_BEGIN);
            add_row(0, "How to play", D_HELP);
            add_row(0, "About this game", D_ABOUT);
            break;
        case P_MENU:
            add_row(0, "Back to the game", D_CLOSE);
            add_row(0, "Save", D_SAVE);
            add_row(0, "Load", D_LOAD);
            add_row(0, sound_on ? "Sound on" : "Sound off", D_SOUND);
            add_row(0, "How to play", D_HELP);
            add_row(0, "Begin anew", D_ASK);
            break;
        case P_SURE:
            add_row(0, "Begin anew? What was not saved is lost.", D_NOTHING);
            add_row(0, "No, go on", D_CLOSE);
            add_row(0, "Yes, begin anew", D_BEGIN);
            break;
        case P_HELP:
            add_row(0, "Mouse in port 1 or joystick in port 2.", D_CLOSE);
            add_row(0, "Left button, fire: go there, or do what is likely", D_CLOSE);
            add_row(0, "Right button, long fire: look, or put away", D_CLOSE);
            add_row(0, "Space: next line. Stop: skip a scene, or the menu", D_CLOSE);
            add_row(0, "1 to 9: a verb or an answer. H: to the next thing", D_CLOSE);
            add_row(0, "F5: save. F7: load. M: sound on or off", D_CLOSE);
            break;
        case P_ABOUT:
            add_row(0, "Story, pictures, sounds and program were made", D_CLOSE);
            add_row(0, "for this game. Pictures and story: CC0.", D_CLOSE);
            add_row(0, "Program: MIT or Apache 2.0, with parts of the", D_CLOSE);
            add_row(0, "runtime of llvm-mos.", D_CLOSE);
            break;
        case P_END:
            add_row(0, "Begin again", D_BEGIN);
            add_row(0, "About this game", D_ABOUT);
            break;
    }
}
/* Back to where the page was opened. */
static void close_page(void) {
    open_page(s.ended ? P_END : started ? P_NONE : P_START);
    last = ticks;
}
static void act(u8 v, u16 thing, u16 with) {
    order(thing);
    keep_line();
    task_on = true;
    task_until = ticks + TASK;
    low_act(v, thing, with);
    drop();
}
static bool next_line(void) {
    if (speaks() == NO) return false;
    low_next_line();
    over.known = false;
    return true;
}
static bool hasty(i16 x, u8 y) {
    i16 dx = x - came_x;
    i8 dy = y - came_y;
    if (page || (u16)(ticks - came) >= HASTY || dx > 3 || dx < -3 || dy > 3 || dy < -3) return false;
    came = ticks;
    came_x = x;
    came_y = y;
    return true;
}
static void begin(void) {
    seed += ticks;
    started = true;
    cell = 0;
    low_begin(seed);
    was_ended = false;
    open_page(P_NONE);
}
static void save(void) {
    if (!started || s.ended) {
        say("Not saved: ", "the story is over.");
        return;
    }
    if (save_game()) {
        saved = true;
        say("Saved.", "");
    } else say("Not saved: ", "the cartridge does not keep it.");
    last = ticks;
}
static void load(void) {
    u8 is = load_game();
    if (is == 1) {
        started = true;
        was_ended = false;
        low_go_on();
        open_page(P_NONE);
        say("Loaded.", "");
    } else {
        /* That game is gone; what was written down is no game either. */
        say("Not loaded: ", "there is no saved game.");
    }
    last = ticks;
}
static void turn_sound(void) {
    sound_on = !sound_on;
    sound_allow(sound_on);
}
/* The words of the game in that language from here on. The title is drawn again, for it was drawn in the other one. */
static void choose_language(u8 n) {
    low_language(n);
    mode = M_NEW;
    spoken_text = 0xfffe;
    memset(shown_order, 0xff, sizeof shown_order);
    open_page(P_START);
}
static void do_row(u8 what) {
    if (what >= D_LANG && what < D_LANG + low_languages()) {
        choose_language(what - D_LANG);
        return;
    }
    switch (what) {
        case D_BEGIN: begin(); break;
        case D_CLOSE: close_page(); break;
        case D_SAVE: close_page(); save(); break;
        case D_LOAD: load(); break;
        case D_SOUND: turn_sound(); open_page(P_MENU); break;
        case D_ASK: open_page(P_SURE); break;
        case D_HELP: open_page(P_HELP); break;
        case D_ABOUT: open_page(P_ABOUT); break;
    }
}
static void click_room(i16 x, u8 y) {
    if (page) {
        if (page == P_START) do_row(saved ? D_LOAD : D_BEGIN);
        else if (page == P_END) do_row(D_BEGIN);
        else if (page != P_LANG) close_page();
    } else if (next_line() || s.ended) {
    } else if (choice_count) {
        hasty(x, y);
    } else if (locked()) {
        if (rules_skippable()) say("Stop skips the scene", "");
    } else if (over.thing != NONE) {
        act(held_item != NO ? joining() : verb, over.thing, held_item != NO ? (u16)ITEM << 8 | held_item : NONE);
    } else {
        /* The verb was a slip; a thing in hand is carried along. */
        verb = NO;
        task_on = false;
        low_go(x + left, (i16)y * 5 / 4);
        over.known = false;
    }
}
static void choose_verb(u8 nr) {
    if (nr >= low_verbs() || locked()) return;
    held_item = NO;
    over.known = false;
    verb = verb == nr ? NO : nr;
}
static void click_panel(i16 x, u8 y) {
    u8 nr = over.nr;
    u16 thing = over.thing;
    over.known = false;
    if (over.what == AT_ROW) {
        u8 what = row_what(nr);
        if (page) do_row(what);
        else if (!hasty(x, y) && what != D_NOTHING) low_choose(what);
        return;
    }
    if (lines()) {
        if (over.what == AT_BACK || over.what == AT_FORTH) turn_rows(over.what == AT_FORTH);
        return;
    }
    if (over.what == AT_MENU) { open_page(P_MENU); return; }
    if (next_line() || locked()) return;
    switch (over.what) {
        case AT_BACK: cell = cell >= CELLS ? cell - CELLS : 0; break;
        case AT_FORTH: if (s.held > cell + CELLS) cell += CELLS; break;
        case AT_VERB: choose_verb(nr); break;
        case AT_CELL: {
            if (thing == NONE) break;
            u8 join = joining();
            /* Twice on the same thing: use it by itself. */
            if (held_item != NO) act(join, thing, held_item == (u8)thing ? NONE : (u16)ITEM << 8 | held_item);
            else if (verb != NO && verb != join) act(verb, thing, NONE);
            else held_item = (u8)thing;
        }
    }
}
/* Lets the pointer jump to the next thing in the room, for whoever looks for them. */
static void next_thing(void) {
    static Spot at;
    if (low_next_thing(over.thing, left, left + 320, &at) == NONE) return;
    i16 y = at.y * 4 / 5;
    y = y < 4 ? 4 : y > 140 ? 140 : y;
    __asm__ volatile("sei");
    mouse_x = at.x - left;
    mouse_y = (u8)y;
    __asm__ volatile("cli");
    over.known = false;
}
enum { K_RETURN = 2, K_F1 = 5, K_F5 = 7, K_F7 = 4, K_H = 30, K_M = 37, K_LEFT = 58, K_SPACE = 61, K_STOP = 64 };
static const u8 digits[9] = {57, 60, 9, 12, 17, 20, 25, 28, 33};
static void key(u8 k) {
    u8 digit = NO;
    for (u8 i = 0; i < 9; i++)
        if (digits[i] == k) digit = i;
    if (k == K_LEFT) k = K_STOP;
    if (page) {
        if (page == P_LANG && digit != NO && digit < low_languages()) do_row(D_LANG + digit);
        else if ((k == K_SPACE || k == K_RETURN) && page == P_START) do_row(saved ? D_LOAD : D_BEGIN);
        else if (k == K_STOP && (page == P_START || page == P_END)) return;
        else if (k == K_SPACE || k == K_RETURN || k == K_STOP || k == K_F1) close_page();
        else if (k == K_M) turn_sound();
        else if (digit != NO && row_what(digit) != D_NOTHING) do_row(row_what(digit));
        return;
    }
    if (s.ended) return;
    if (digit != NO) {
        if (choice_count) low_choose(digit);
        else choose_verb(digit);
        return;
    }
    switch (k) {
        case K_SPACE:
        case K_RETURN: next_line(); break;
        case K_STOP:
            if (locked() && low_skip()) break;
            if (held_item != NO || verb != NO) drop();
            else open_page(P_MENU);
            break;
        case K_H: next_thing(); break;
        case K_M:
            turn_sound();
            say(sound_on ? "Sound on" : "Sound off", "");
            break;
        case K_F1: open_page(P_HELP); break;
        case K_F5: save(); break;
        case K_F7: load(); break;
    }
}
static void press(u8 kind, i16 x, u8 y) {
    lock_is = 0;
    if (note_on && lines()) note_on = false;
    if (kind > 2) { key(kind - 2); return; }
    under(x, y);
    over.known = false;
    if (kind == 1) {
        if (y < ROOM_HIGH) click_room(x, y);
        else click_panel(x, y);
        return;
    }
    if (page) close_page();
    else if (held_item != NO || verb != NO) drop();
    else if (locked() || over.thing == NONE) next_line();
    else {
        verb = LOOK;
        act(LOOK, over.thing, NONE);
    }
}

/* ---------- time ---------- */

/* Another room: out goes the light, in comes the new picture. */
static void enter(void) {
    if (bank_shown)
        while (level < 4) {
            u16 now = ticks;
            w_hold = 1;
            light(level + 1);
            draw_colours();
            memset(part_shown, NO, sizeof part_shown);
            wait_picture();
            nx.move = 0;
            for (u8 i = 0; i < 6; i++) nx.c1[i] = nx.c2[i] = nx.col[i] = BLACK;
            nx.ground = dim[ground];
            nx.same = dim[ROSE];
            if (level == 4) nx.on = 0;
            nx_ready = 1;
            while (ticks - now < 4) {}
        }
    else light(4);
    drop();
    task_on = false;
    dark = 64;
    look_there(true);
    last = ticks;
}
static bool news(void) {
    bool moved = false, got = false, played = false;
    for (;;) {
        Event e = rules_event();
        switch (e.kind) {
            case E_NONE:
                if (got && !played) sound_got();
                return moved;
            case E_ENTERED: enter(); moved = true; break;
            case E_SOUND: played |= sound_play(e.nr); break;
            case E_MUSIC: sound_music(e.nr); break;
            case E_GOT:
                got = true;
                for (u8 i = 0; i < s.held; i++)
                    if (s.items[i] == e.nr) cell = i & ~(CELLS - 1);
                break;
            case E_LOST:
                if (held_item == e.nr) held_item = NO;
                break;
            case E_ENDED:
                ended_at = ticks;
                open_page(P_NONE);
                break;
        }
    }
}
static void pass(void) {
    news();
    u16 now = ticks;
    u8 passed = now - last < MOST ? (u8)(now - last) : MOST;
    last = now;
    while (passed) {
        u8 n = page ? passed : low_ticks(passed), step = s.ended ? n * 2 : n * 4;
        dark = dark > step ? dark - step : 0;
        passed -= n;
        if (!page && news()) break;
    }
    rules_settle();
    lock_is = 0;
    if (s.ended && !was_ended && started) {
        was_ended = true;
        dark = 64;
    }
    if (s.ended && !page && (u16)(ticks - ended_at) > LAST) open_page(P_END);
    if (page) return;
    /* Another question, or none any more. */
    u8 n = rules_choosing() != NO ? s.choices : 0;
    bool same = n == choice_count;
    static u16 is[CHOICES];
    for (u8 i = 0; i < n; i++) {
        is[i] = low_choice(i);
        same &= is[i] == choice[i];
    }
    if (!same) {
        clear_rows();
        for (u8 i = 0; i < n; i++) add_row(choice[i] = is[i], 0, i);
        choice_count = n;
        came = ticks;
        came_x = mouse_x;
        came_y = mouse_y;
    }
    if (choice_count || locked()) {
        if (verb != NO || held_item != NO) drop();
    }
    if (cell >= s.held) cell = s.held ? (s.held - 1) & ~(CELLS - 1) : 0;
}

int main(void) {
    static const u8 chip[][2] = {
        {0x11, 0}, {0x20, 0}, {0x21, 0}, {0x15, 0}, {0x17, 0}, {0x1b, 0}, {0x1c, 0x6c}, {0x1d, 0}, {0x25, 0}, {0x2e, 0},
    };
    for (u8 i = 0; i < SIZE(chip); i++) REG(0xd000 + chip[i][0]) = chip[i][1];
    memset((u8 *)SCREEN, 0, 1000);
    memset((u8 *)DOTS, 0, 8000);
    verb = held_item = NO;
    level = 4;
    mode = M_NEW;
    spoken_text = 0xfffe;
    shown_order[3] = 0xfffe;
    sound_on = true;
    for (u8 k = 0; k < PEOPLE; k++) slot_bank[k][0] = slot_bank[k][1] = 0;
    light(4);
    low_open();
    sound_begin();
    irq_begin();
    saved = have_game();
    low_begin(0);
    news();
    open_page(low_languages() > 1 ? P_LANG : P_START);
    last = ticks;
    for (;;) {
        while (pr_out != pr_in) {
            u8 i = pr_out;
            i16 x = pr_x[i] | (i16)pr_xh[i] << 8;
            u8 kind = pr_kind[i], y = pr_y[i];
            if (wide) left = pr_left[i];
            pr_out = (i + 1) & 7;
            press(kind, x, y);
        }
        pass();
        if (wide) left = r_left;
        look_under();
        point();
        draw_panel();
        draw_picture();
        pictures++;
    }
}
