// Starts a disk on an emulated Amiga without a window, moves the mouse, presses keys and keeps pictures.
// Written for this project; it is linked with the emulator vAmiga (MPL-2.0) only for tests and is never shipped.
//
//   look <a500|aga> <rom> <extended rom> <fast memory in KB> <disk> <orders> <folder for the pictures> [hard disk image]
//   With a hard disk image (the hdf build, D6) the A1200 gets its IDE controller and the image as hard drive 0; the disk is the
//   floppy with the program only.
//
// Orders, one on a line, times in pictures (50 a second):
//   probe                 what the game saw of its disk last: the words of game/src/told.rs from SEEN, 12 of them
//   run 200                 let the machine run
//   move 40 -10             the mouse, in counts (one count is one place on the screen)
//   left, right             press and let go a button
//   key 40                  press and let go a key, its Amiga code in hexadecimal
//   picture quay 20         keep the screen as quay.ppm; fewer than 20 colours is a fault
//   disk after.adf          keep the disk as it is now
//   hdf after.hdf           keep the hard disk image as it is now (with a hard disk image only)
//   out                     take the disk out
//   in after.adf protected  put in a disk that was kept, protected or not
//   disks a-1.adf a-2.adf   the disks of the game, the first of them is in the drive: from now on the player puts in the one that the
//                           game asks for, as somebody at the machine would. `disk` then keeps the first one, `out` leaves the drive
//                           empty until an `in`, which is the first one again, and `reset` starts from the first one
//   reset                   switch off and on again, the disk stays in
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
//   tasks                   what each task of the system waits for, and whose the blitter is
//   watch walk.txt          note where the processor is while it works; `watch` alone ends it and writes them down. The first line
//                           of the file is the place of the words of told.rs, so that the addresses can be found in the linker's map
#include "vaconfig.h"
#include "VAmiga.h"
#include "Emulator.h"
#include "Amiga.h"
#include <algorithm>
#include <chrono>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <vector>

using namespace vamiga;

// Where the processor was, while `watch` is on, and how often.
static std::map<u32, int> places;
static bool watching = false;

static void run(VAmiga &v, int frames) {
    // Whole pictures, one after the other: the same orders always give the same pictures.
    v.call([&] {
        Amiga &amiga = v.getAmiga();
        for (int i = 0; i < frames; i++) {
            const auto frame = amiga.agnus.pos.frame;
            // Every fourth row of the beam.
            for (Cycle next = amiga.agnus.clock; watching && amiga.agnus.pos.frame == frame;) {
                amiga.cpu.execute();
                if (amiga.agnus.clock >= next) places[amiga.cpu.getPC0()]++, next += 4 * 227 * 8;
            }
            amiga.computeFrame();
        }
    });
}

static int picture(VAmiga &v, const std::filesystem::path &file) {
    // The part of the picture a screen shows, every row twice.
    const int left = 4 * 0x31 - 4 * int(HBLANK_MIN), top = 26, wide = 716, high = 285;
    std::set<u32> colours;
    std::ofstream out(file, std::ios::binary);
    out << "P6 " << wide << " " << 2 * high << " 255\n";
    v.call([&] {
        const Texel *dots = v.getAmiga().denise.pixelEngine.stablePtr();
        for (int y = 0; y < 2 * high; y++) {
            for (int x = 0; x < wide; x++) {
                u32 c = u32(dots[(top + y / 2) * HPIXELS + left + x]);
                colours.insert(c & 0xFFFFFF);
                out.put(char(c)).put(char(c >> 8)).put(char(c >> 16));
            }
        }
    });
    return int(colours.size());
}

// The running game, as game/src/told.rs shows it, and a player who has only a mouse and a few keys.
struct Player {
    enum { PICTURES = 8, ROOM, CAMERA, MOUSE, FLAGS = 13, OVER, PAGE, ITEMS, CHOICES = 49, ROWS, VERB = 56, HELD, PEOPLE, WALKED = 76,
           DRAWN = 84, LOADED = 92, MEMORY = 100, PARTS = 108, WRONG = 110, STACK, FAULT, START, SEEN = 114, SEEN_LEN = 12, LANGUAGE = 126, WANTED = 127 };
    enum { SPEAKING = 1, LOCKED = 2, BUSY = 4, DARK = 8, ENDED = 16, LINES = 32 };
    static constexpr int PANEL = 184;

    VAmiga &v;
    std::function<void(int)> go;
    u32 at = 0;
    // Of a game that was switched off: its words may still lie in the memory.
    int old = -1;
    // The disks of the game (`disks`), which of them is in the drive (0: none, and the player leaves it so), and how often one was changed.
    std::vector<std::filesystem::path> disks;
    int inside = 1, swaps = 0;

    // The disk that is in goes back to its file, with what was saved on it.
    void put(int nr, const std::function<void(int)> &wait) {
        if (inside == nr) return;
        if (inside) v.df0.writeToFile(disks[inside - 1]);
        v.df0.ejectDisk();
        wait(150);
        v.df0.insert(disks[nr - 1], false);
        inside = nr;
        swaps++;
    }
    void serve(const std::function<void(int)> &wait) {
        if (disks.empty() || !inside || !there()) return;
        int nr = word(WANTED);
        if (nr && nr <= int(disks.size())) put(nr, wait);
    }

    int word(int i) { return v.mem.debugger.spypeek16(Accessor::CPU, at + 2 * i); }
    int place(int i) { return i16(word(i)); }
    long number(int i) { return long(word(i)) << 16 | word(i + 1); }
    static u16 mark(int i) { return u16(i * 0x1b35) ^ 0x4a7d; }

    bool find() {
        auto here = [&](u32 a) {
            for (int i = 0; i < 8; i++) if (v.mem.debugger.spypeek16(Accessor::CPU, a + 2 * i) != mark(i)) return false;
            return true;
        };
        if (at && here(at)) return true;
        at = 0;
        for (auto [from, to] : {std::pair<u32, u32>{0xC00000, 0xC80000}, {0, 0x200000}, {0x200000, 0x400000}})
            for (u32 a = from; a < to; a += 2)
                if (here(a)) { at = a; return true; }
        return false;
    }
    bool there() {
        if (!find()) return false;
        if (word(PICTURES) == old) return false;
        old = -1;
        return true;
    }
    void wait(const std::string &what, int most, const std::function<bool()> &done) {
        for (int i = 0; !(there() && done()); i++) {
            if (i > most) throw std::runtime_error("waited too long: " + what);
            go(1);
        }
    }
    void pictures(int n) {
        int from = word(PICTURES);
        wait("the next picture", 1500, [&] { return u16(word(PICTURES) - from) >= n; });
    }
    void point(int x, int y) {
        for (int tries = 0; tries < 20; tries++) {
            int dx = x - place(MOUSE), dy = y - place(MOUSE + 1);
            if (!dx && !dy) return pictures(2);
            while (dx || dy) {
                int sx = std::clamp(dx, -30, 30), sy = std::clamp(dy, -30, 30);
                v.controlPort1.mouse.setDxDy(sx, sy);
                go(1);
                dx -= sx, dy -= sy;
            }
            go(2);
            pictures(2);
        }
        throw std::runtime_error("the pointer does not come to its place");
    }
    void click() {
        v.controlPort1.mouse.trigger(GamePadAction::PRESS_LEFT);
        go(3);
        v.controlPort1.mouse.trigger(GamePadAction::RELEASE_LEFT);
        go(3);
        pictures(2);
    }
    void key(int code) {
        v.keyboard.press(KeyCode(code));
        go(3);
        v.keyboard.release(KeyCode(code));
        go(3);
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
                key(0x40);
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
            v.controlPort1.mouse.trigger(GamePadAction::PRESS_RIGHT);
            go(3);
            v.controlPort1.mouse.trigger(GamePadAction::RELEASE_RIGHT);
            go(3);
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
    // The lists of Exec, for when something stands still. What has no name is not looked at.
    void tasks() {
        auto half = [&](u32 a) { return v.mem.debugger.spypeek16(Accessor::CPU, a); };
        auto full = [&](u32 a) { return u32(half(a)) << 16 | half(a + 2); };
        auto name = [&](u32 node) {
            std::string s;
            for (u32 a = full(node + 10); a && s.size() < 40; a++) {
                char c = char(half(a & ~1) >> (a & 1 ? 0 : 8));
                if (!c) break;
                s += c < ' ' || c > '~' ? '?' : c;
            }
            return s;
        };
        auto each = [&](u32 list, auto f) {
            u32 node = full(list);
            for (int i = 0; i < 60 && node && full(node); i++, node = full(node)) f(node);
        };
        const u32 exec = full(4);
        auto show = [&](u32 t) {
            std::cout << "  task $" << t << " `" << name(t) << "`: priority and state " << half(t + 8) << " " << half(t + 14) << ", waits for $"
                      << full(t + 22) << ", has $" << full(t + 26) << std::endl;
        };
        std::cout << std::hex << "  dma $" << half(0xdff002) << ", interrupts $" << half(0xdff01c) << " $" << half(0xdff01e) << std::endl;
        show(full(exec + 276));
        each(exec + 406, show);
        each(exec + 420, show);
        // The drive's task once more by the word of its device: it may be lost, ready (state 3) and in no list.
        each(exec + 350, [&](u32 d) {
            if (name(d) != "trackdisk.device") return;
            for (u32 a = d + 34; a < d + 400; a += 2)
                if (u32 t = full(a); t > 0x400 && t < 0x200000 && !(t & 1) && half(t + 8) >> 8 == 1 && name(t) == "trackdisk.device") {
                    show(t);
                    break;
                }
        });
        each(exec + 378, [&](u32 l) {
            if (name(l) == "graphics.library") std::cout << "  the blitter belongs to $" << full(l + 188) << ", first who waits $" << full(l + 174) << std::endl;
        });
        std::cout << std::dec;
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
};

static int work(char **a) {
    VAmiga v;
    v.launch();
    const bool aga = std::string(a[1]) == "aga";
    v.set(Opt::AMIGA_VIDEO_FORMAT, i64(TV::PAL));
    v.set(Opt::CPU_REVISION, i64(aga ? CPURev::M68EC020 : CPURev::M68000));
    v.set(Opt::CPU_OVERCLOCKING, aga ? 2 : 0);
    v.set(Opt::AGNUS_REVISION, i64(aga ? AgnusRevision::AGA : AgnusRevision::OCS));
    v.set(Opt::DENISE_REVISION, i64(aga ? DeniseRev::AGA : DeniseRev::OCS));
    v.set(Opt::MOBO_MODEL, i64(aga ? MotherboardModel::A1200 : MotherboardModel::A500));
    v.set(Opt::MEM_CHIP_RAM, aga ? 2048 : 512);
    v.set(Opt::MEM_SLOW_RAM, aga ? 0 : 512);
    v.set(Opt::MEM_FAST_RAM, std::atoi(a[4]));
    const bool hdf = a[8] != nullptr;
    v.set(Opt::HDC_CONNECT, hdf, 0);
    v.set(Opt::MON_PALETTE, i64(Palette::RGB)); // the colours as they are, not as an old screen shows them
    v.set(Opt::DENISE_FRAME_SKIPPING, 0); // else a picture may be 16 old
    v.mem.loadRom(std::filesystem::path(a[2]));
    v.mem.loadExt(std::filesystem::path(a[3]));
    v.warpOn(1);
    v.set(Opt::DRIVE_CONNECT, true, 1); // DF1, for the orders `in1` and `out1` (the game reads it without a prompt)
    v.df0.insert(std::filesystem::path(a[5]), false);
    if (hdf) v.hd0.attach(std::filesystem::path(a[8]));
    v.powerOn();

    const std::filesystem::path folder = a[7];
    std::filesystem::create_directories(folder);
    std::ifstream orders(a[6]);
    if (!orders) throw std::runtime_error("no such file with orders");
    int faults = 0, at = 0;
    auto start = std::chrono::steady_clock::now();
    auto plain = [&](int frames) { run(v, frames); at += frames; };
    Player player{v, {}};
    auto go = [&](int frames) {
        // Whoever sits there sees within a second that a disk is asked for.
        for (; frames > 0; frames -= 50) {
            plain(std::min(frames, 50));
            player.serve(plain);
        }
    };
    player.go = go;
    for (std::string line; std::getline(orders, line);) try {
        std::istringstream words(line);
        std::string what;
        if (!(words >> what) || what[0] == '#') continue;
        auto &mouse = v.controlPort1.mouse;
        if (what == "run") {
            int frames = 0;
            words >> frames;
            go(frames);
        } else if (what == "move") {
            int x = 0, y = 0;
            words >> x >> y;
            // The counters have eight bits: no more than a hand would do in one picture.
            while (x || y) {
                int dx = std::clamp(x, -30, 30), dy = std::clamp(y, -30, 30);
                mouse.setDxDy(dx, dy);
                go(1);
                x -= dx;
                y -= dy;
            }
            go(2);
        } else if (what == "left" || what == "right") {
            bool l = what == "left";
            mouse.trigger(l ? GamePadAction::PRESS_LEFT : GamePadAction::PRESS_RIGHT);
            go(4);
            mouse.trigger(l ? GamePadAction::RELEASE_LEFT : GamePadAction::RELEASE_RIGHT);
            go(4);
        } else if (what == "key") {
            int key = 0;
            words >> std::hex >> key;
            v.keyboard.press(KeyCode(key));
            go(4);
            v.keyboard.release(KeyCode(key));
            go(4);
        } else if (what == "picture") {
            std::string name;
            int least = 0;
            words >> name >> least;
            int colours = picture(v, folder / (name + ".ppm"));
            std::cout << at / 50.0 << " s: " << name << ", " << colours << " colours, processor at $" << std::hex
                      << v.cpu.getInfo().pc0 << std::dec << std::endl;
            if (colours < least) {
                std::cout << "  too few, at least " << least << " were asked for; D0 to D7, A0 to A7:" << std::hex;
                auto cpu = v.cpu.getInfo();
                for (u32 d : cpu.d) std::cout << " " << d;
                for (u32 r : cpu.a) std::cout << " " << r;
                std::cout << std::dec << std::endl;
                faults++;
            }
        } else if (what == "disk") {
            std::string name;
            words >> name;
            if (player.inside > 1) std::filesystem::copy_file(player.disks[0], folder / name, std::filesystem::copy_options::overwrite_existing);
            else v.df0.writeToFile(folder / name);
        } else if (what == "disks") {
            for (std::string name; words >> name;) player.disks.push_back(folder / name);
        } else if (what == "hdf") {
            // With a hard disk image: keep the image as it is now (the saved games are on it).
            std::string name;
            words >> name;
            v.hd0.writeToFile(folder / name);
        } else if (what == "out") {
            v.df0.ejectDisk();
            player.inside = 0;
        } else if (what == "in") {
            std::string name, more;
            words >> name >> more;
            v.df0.insert(folder / name, more == "protected");
            if (!player.disks.empty()) player.disks[0] = folder / name;
            player.inside = 1;
        } else if (what == "out1") {
            v.df1.ejectDisk();
        } else if (what == "in1") {
            // Drive 1: the disk that the game can read there without a prompt.
            std::string name, more;
            words >> name >> more;
            v.df1.insert(folder / name, more == "protected");
        } else if (what == "reset") {
            if (player.there()) player.old = player.word(Player::PICTURES);
            if (!player.disks.empty()) player.put(1, plain);
            v.hardReset();
        } else if (what == "numbers") {
            player.numbers();
        } else if (what == "probe") {
            // What the game saw of the disk last (ami_machine::parts::seen, 12 words).
            std::cout << at / 50.0 << " s, probe:";
            for (int i = Player::SEEN; i < Player::SEEN + Player::SEEN_LEN; i++) std::cout << " " << player.word(i);
            std::cout << std::endl;
        } else if (what == "tasks") {
            player.tasks();
        } else if (what == "is") {
            player.is(words);
        } else if (what == "watch") {
            static std::string name;
            watching = bool(words >> name);
            if (!watching) {
                std::ofstream out(folder / name);
                out << std::hex << player.at << std::dec << "\n";
                for (auto [place, times] : places) out << std::hex << place << " " << std::dec << times << "\n";
            }
            places.clear();
        } else {
            int x = 0, y = 0;
            words >> x >> y;
            if (what == "lit") player.wait(line, x, [&] { return !(player.word(Player::FLAGS) & Player::DARK); });
            else if (what == "page") player.wait(line, y, [&] { return player.word(Player::PAGE) == x; });
            else if (what == "calm") player.calm(x);
            else if (what == "talking") {
                player.wait(line, 1500, [&] { return player.word(Player::FLAGS) & Player::SPEAKING; });
                go(x);
            } else if (what == "point") player.point(x, y);
            else if (what == "act") {
                int with = 0;
                words >> with;
                std::vector<std::pair<int, int>> dots;
                for (int dx, dy; words >> dx >> dy;) dots.push_back({dx, dy});
                player.act(x, y, with, dots);
            } else if (what == "choose") player.choose(x, y);
            else if (what == "row") {
                if (!player.row(x)) throw std::runtime_error("no such row");
            } else if (what == "lang") {
                if (int got = player.word(Player::LANGUAGE); got != x) throw std::runtime_error("the language is " + std::to_string(got) + ", not " + std::to_string(x));
            } else if (what == "go") {
                int sx = x - player.place(Player::CAMERA);
                for (int i = 0; i < 5 && (sx < 2 || sx > 317); i++) {
                    player.nearer(x);
                    go(50); // the camera comes after
                    sx = x - player.place(Player::CAMERA);
                }
                player.point(sx, y);
                player.click();
            } else throw std::runtime_error("unknown order");
        }
    } catch (std::exception &e) {
        // The rest would only go wrong too.
        std::cout << at / 50.0 << " s, `" << line << "`: " << e.what() << std::endl;
        if (player.there()) {
            std::cout << "  told:";
            for (int i = Player::PICTURES; i <= Player::START; i++) std::cout << " " << player.word(i);
            std::cout << std::endl;
            player.numbers();
        }
        picture(v, folder / "fault.ppm");
        faults++;
        break;
    }
    std::chrono::duration<double> took = std::chrono::steady_clock::now() - start;
    std::cout << at / 50.0 << " s of the Amiga in " << took.count() << " s, " << player.swaps << " changes of the disk" << std::endl;
    v.powerOff();
    return faults ? 1 : 0;
}

int main(int n, char **a) {
    if (n != 8 && n != 9) {
        std::cerr << "look <a500|aga> <rom> <extended rom> <fast KB> <disk> <orders> <folder> [hard disk image]" << std::endl;
        return 2;
    }
    try {
        return work(a);
    } catch (std::exception &e) {
        std::cerr << "fault: " << e.what() << std::endl;
        return 2;
    }
}
