/*
 * Diagnosis only (CI, dos.yml play job): runs the rules32 library, the same build the DOS player links, as an ordinary
 * 32-bit program. No DPMI, no far calls, no DOS memory: if its save is 296 bytes like the host's, the problem is in the
 * DOS player's set-up; if it is 0, the rules32 build itself does not save this game.
 *
 *   usage: rules_check <story.bin> <words.bin> <out folder>
 * Writes GAME.BIN (rules_game_size bytes after begin, to compare with the player's GAMEDUMP.BIN) and SAVE.BIN (the save).
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

/* The staticlib refers to the unwinder's personality routine; the rules are built with panic = "abort", so it is never called. */
void rust_eh_personality(void) {}

size_t rules_game_size(void);
void rules_init(void *g);
void rules_begin(void *g, const uint8_t *story, size_t story_len, const uint8_t *words, size_t words_len, uint64_t seed);
size_t rules_save(void *g, uint8_t *out, size_t cap);

static uint8_t *slurp(const char *path, size_t *len) {
    FILE *f = fopen(path, "rb");
    if (!f) { perror(path); exit(2); }
    fseek(f, 0, SEEK_END);
    long n = ftell(f);
    fseek(f, 0, SEEK_SET);
    uint8_t *b = malloc((size_t)n);
    if (!b || fread(b, 1, (size_t)n, f) != (size_t)n) { fprintf(stderr, "read %s\n", path); exit(2); }
    fclose(f);
    *len = (size_t)n;
    return b;
}

static void spill(const char *dir, const char *name, const uint8_t *b, size_t n) {
    char path[512];
    snprintf(path, sizeof path, "%s/%s", dir, name);
    FILE *f = fopen(path, "wb");
    if (!f) { perror(path); exit(2); }
    fwrite(b, 1, n, f);
    fclose(f);
}

int main(int argc, char **argv) {
    if (argc != 4) { fprintf(stderr, "usage: rules_check <story.bin> <words.bin> <out folder>\n"); return 2; }
    size_t story_len, words_len;
    uint8_t *story = slurp(argv[1], &story_len);
    uint8_t *words = slurp(argv[2], &words_len);

    size_t gsize = rules_game_size();
    uint8_t *game = calloc(1, gsize);
    rules_init(game);
    rules_begin(game, story, story_len, words, words_len, 1);

    uint8_t save[4096];
    size_t n = rules_save(game, save, sizeof save);
    printf("rules32 as a plain 32-bit program: game %zu bytes, story %zu, words %zu, save %zu bytes\n", gsize, story_len, words_len, n);
    spill(argv[3], "GAME.BIN", game, gsize);
    spill(argv[3], "SAVE.BIN", save, n);
    return 0;
}
