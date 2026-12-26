// Starts a disk on an emulated Amiga without a window, moves the mouse, presses keys and keeps pictures.
// Written for this project; it is linked with the emulator vAmiga (MPL-2.0) only for tests and is never shipped.
//
// The orders that every game has stand in bare/test/look.h of rust-amiga (the machine, mouse, keys, disks, pictures). These are the
// orders of this kit's player; times in pictures (50 a second):
//   probe                 what the game saw of its disk last: the words of game/src/told.rs from SEEN, 12 of them
// The game tells where everything is (game/src/told.rs), so these need no known places. Each has a time to do it in:
//   page 1 3000             wait until this page is open (0: none), 3000 pictures at most
//   lit 300                 until the light is on in the room
//   calm 3000               until nobody speaks, walks or acts any more; the space bar ends each line after a while
//   talking 20              until somebody speaks, and 20 pictures more
//   point 60 226            the mouse to a place of the screen
//   act 2 4 6 150 103 ...   verb + 1 or 0, thing, item + 1 or 0, dots of the room where the thing may be: clicks all of them
//   choose 0 7              the first of seven things to say
//   row 200                 click on the row that does this (pages.rs, `Do`)
//   lang 1                  the language that was picked on the page of languages must be this one: 0 is the language of the files,
//                           1 the next of the story's languages (told.rs, LANGUAGE); a fault otherwise
//   go 100 160              click on the floor, after some others if it is not in sight
//   is 1 3 4                room, and what is in the satchel; anything else is a fault
//   numbers                 what the game has measured
#include "look.h"

// The running game, as game/src/told.rs shows it, and a player who has only a mouse and a few keys.
struct Player : Look {
    enum { PICTURES = 8, ROOM, CAMERA, MOUSE, FLAGS = 13, OVER, PAGE, ITEMS, CHOICES = 49, ROWS, VERB = 56, HELD, PEOPLE, WALKED = 76,
           DRAWN = 84, LOADED = 92, MEMORY = 100, PARTS = 108, WRONG = 110, STACK, FAULT, START, SEEN = 114, SEEN_LEN = 12, LANGUAGE = 126, WANTED = 127 };
    enum { SPEAKING = 1, LOCKED = 2, BUSY = 4, DARK = 8, ENDED = 16, LINES = 32 };
    static constexpr int PANEL = 184;

    // Of a game that was switched off: its words may still lie in the memory.
    int old = -1;

    Player(VAmiga &v) : Look(v) {}

    bool there() override {
        if (!find()) return false;
        if (word(PICTURES) == old) return false;
        old = -1;
        return true;
    }
    int wanted() override { return word(WANTED); }
    void off() override { if (there()) old = word(PICTURES); }
    void fault() override {
        std::cout << "  told:";
        for (int i = PICTURES; i <= START; i++) std::cout << " " << word(i);
        std::cout << std::endl;
        numbers();
    }
    void pictures(int n) {
        int from = word(PICTURES);
        wait("the next picture", 1500, [&] { return u16(word(PICTURES) - from) >= n; });
    }
    void point(int x, int y) {
        for (int tries = 0; tries < 20; tries++) {
            int dx = x - place(MOUSE), dy = y - place(MOUSE + 1);
            if (!dx && !dy) return pictures(2);
            move(dx, dy);
            pictures(2);
        }
        throw std::runtime_error("the pointer does not come to its place");
    }
    void click() {
        button(true, 3);
        pictures(2);
    }
    void calm(int most) {
        int still = 0, spoken = 0, seen = -1;
        for (int i = 0; still < 3; i++) {
            if (i > most) throw std::runtime_error("no rest");
            go(1);
            if (!there() || word(PICTURES) == seen) continue;
            seen = word(PICTURES);
            int f = word(FLAGS);
            bool speaks = f & SPEAKING, asks = word(CHOICES) > 0;
            still = !(f & BUSY) && (asks || !speaks) && (!(f & DARK) || f & ENDED) ? still + 1 : 0;
            if (!speaks || asks) spoken = i;
            // As fast as somebody who reads fast.
            if (i - spoken > 40) {
                key(0x40, 3);
                spoken = i;
            }
        }
    }
    // A click on what lies under one of these dots of the room, if it is this thing.
    bool hit(int thing, const std::vector<std::pair<int, int>> &dots) {
        for (auto [x, y] : dots) {
            int sx = x - place(CAMERA);
            if (sx < 2 || sx > 317 || y < 1 || y > 178) continue;
            point(sx, y);
            if (word(OVER) == thing) {
                click();
                return true;
            }
        }
        return false;
    }
    std::vector<std::pair<int, int>> body(int who) {
        for (int i = 0; i < word(PEOPLE); i++)
            if (int p = PEOPLE + 1 + i * 4; word(p) == who) {
                int x = place(p + 1), y = place(p + 2);
                return {{x, y - 25}, {x, y - 35}, {x, y - 12}, {x - 5, y - 28}, {x + 5, y - 28}, {x, y - 45}, {x, y - 4}};
            }
        throw std::runtime_error("nobody like that is here");
    }
    void item(int nr) {
        for (int i = 0; i < word(ITEMS); i++)
            if (word(ITEMS + 1 + i) == nr) {
                point(57 + i % 8 * 30 + 14, PANEL + 12 + i / 8 * 30 + 14);
                return click();
            }
        throw std::runtime_error("that is not in the satchel");
    }
    // Towards something that is not in sight.
    void nearer(int x) {
        for (int y = 176; y > 120; y -= 6) {
            point(x > place(CAMERA) + 160 ? 306 : 14, y);
            if (word(OVER) == 0xffff) {
                click();
                return calm(1500);
            }
        }
        throw std::runtime_error("no floor to walk on");
    }
    void act(int verb, int thing, int with, std::vector<std::pair<int, int>> dots) {
        for (int tries = 0; tries < 8; tries++) {
            if (thing >> 8 == 2) dots = body(thing & 255);
            auto seen = [&](auto d) { return d.first > place(CAMERA) + 4 && d.first < place(CAMERA) + 316; };
            if (thing >> 8 != 1 && std::none_of(dots.begin(), dots.end(), seen)) {
                nearer(dots[0].first);
                continue;
            }
            if (verb && !with) {
                if (word(VERB) != verb) {
                    point(28, PANEL + 12 + (verb - 1) * 15 + 7);
                    click();
                }
                if (word(VERB) != verb) throw std::runtime_error("the verb was not taken");
            }
            if (with && word(HELD) != with) {
                item(with - 1);
                if (word(HELD) != with) throw std::runtime_error("the thing did not come into the hand");
            }
            if (thing >> 8 == 1) return item(thing & 255);
            if (hit(thing, dots)) return;
            // Somebody is in the way: a verb or a thing in hand can mean the hero too.
            button(false, 3);
            nearer(place(CAMERA) + (tries % 2 ? 0 : 319));
        }
        throw std::runtime_error("the thing can not be found");
    }
    bool row(int what) {
        for (int i = 0; i < 6; i++)
            if (word(ROWS + i) == what) {
                point(60 + i, PANEL + 3 + i * 11 + 5);
                click();
                return true;
            }
        return false;
    }
    void choose(int nr, int of) {
        if (word(CHOICES) != of) throw std::runtime_error("there are " + std::to_string(word(CHOICES)) + " things to say");
        // A click on something that has just come under a mouse at rest does not count.
        go(80);
        for (int page = 0; !row(nr); page++) {
            if (page == 3) throw std::runtime_error("that can not be said");
            point(309, PANEL + 64);
            click();
        }
    }
    void is(std::istream &words) {
        int room;
        words >> room;
        std::vector<int> items, have;
        for (int i; words >> i;) items.push_back(i);
        for (int i = 0; i < word(ITEMS); i++) have.push_back(word(ITEMS + 1 + i));
        if (word(ROOM) != room || have != items) {
            std::string all;
            for (int i : have) all += " " + std::to_string(i);
            throw std::runtime_error("not as on the PC: room " + std::to_string(word(ROOM)) + ", satchel" + all);
        }
        if (word(FAULT)) throw std::runtime_error("a fault of the story: " + std::to_string(word(FAULT)));
    }
    void numbers() {
        for (int r = 0; r < 8; r++)
            if (word(LOADED + r) || word(WALKED + r))
                std::cout << "  room " << r << ": loaded in " << word(LOADED + r) / 50.0 << " s, " << word(DRAWN + r) * 50.0 / std::max(1, word(WALKED + r))
                          << " pictures a second in " << word(WALKED + r) / 50.0 << " s of walking" << std::endl;
        std::cout << "  first page after " << word(START) / 50.0 << " s, chip memory free " << number(MEMORY) << " of " << number(MEMORY + 2)
                  << ", other " << number(MEMORY + 4) << " of " << number(MEMORY + 6) << ", parts in memory " << word(PARTS) << " of "
                  << word(PARTS + 1) << ", stack left " << word(STACK) << ", wrong sums " << word(WRONG) << std::endl;
    }

    bool order(const std::string &what, std::istream &words, const std::string &line) override {
        if (what == "numbers") {
            numbers();
            return true;
        } else if (what == "probe") {
            // What the game saw of the disk last (amiga_bare::parts::seen, 12 words).
            std::cout << at / 50.0 << " s, probe:";
            for (int i = SEEN; i < SEEN + SEEN_LEN; i++) std::cout << " " << word(i);
            std::cout << std::endl;
            return true;
        } else if (what == "is") {
            is(words);
            return true;
        }
        if (std::set<std::string>{"lit", "page", "calm", "talking", "point", "act", "choose", "row", "lang", "go"}.count(what) == 0) return false;
        int x = 0, y = 0;
        words >> x >> y;
        if (what == "lit") wait(line, x, [&] { return !(word(FLAGS) & DARK); });
        else if (what == "page") wait(line, y, [&] { return word(PAGE) == x; });
        else if (what == "calm") calm(x);
        else if (what == "talking") {
            wait(line, 1500, [&] { return word(FLAGS) & SPEAKING; });
            go(x);
        } else if (what == "point") point(x, y);
        else if (what == "act") {
            int with = 0;
            words >> with;
            std::vector<std::pair<int, int>> dots;
            for (int dx, dy; words >> dx >> dy;) dots.push_back({dx, dy});
            act(x, y, with, dots);
        } else if (what == "choose") choose(x, y);
        else if (what == "row") {
            // The game tells of the page first and of its rows a moment later: a picture of the beam can come between.
            wait(line, 50, [&] {
                for (int i = 0; i < 6; i++) if (word(ROWS + i) == x) return true;
                return false;
            });
            row(x);
        } else if (what == "lang") {
            if (int got = word(LANGUAGE); got != x) throw std::runtime_error("the language is " + std::to_string(got) + ", not " + std::to_string(x));
        } else if (what == "go") {
            int sx = x - place(CAMERA);
            for (int i = 0; i < 5 && (sx < 2 || sx > 317); i++) {
                nearer(x);
                go(50); // the camera comes after
                sx = x - place(CAMERA);
            }
            point(sx, y);
            click();
        }
        return true;
    }
};

int main(int n, char **a) { return look<Player>(n, a); }
