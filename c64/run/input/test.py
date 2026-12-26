#!/usr/bin/env python3
"""Runs build/input-test.prg in VICE: what a mouse and a stick would show is written to $CF00-$CF03, and what the routine makes of
it is read back. No real mouse is involved: that is for a person with build/input-demo.prg on a machine."""
import os, socket, struct, subprocess, sys, time

with socket.socket() as p:
    p.bind(("127.0.0.1", 0))
    PORT = p.getsockname()[1]
here = os.path.dirname(os.path.abspath(__file__))
os.chdir(here)
ROMS = os.environ.get("VICE_ROMS")          # a folder with kernal, basic and chargen, if VICE has none of its own
roms = [] if not ROMS else ["-kernal", ROMS + "/kernal-901227-03.bin", "-basic", ROMS + "/basic-901226-01.bin",
                            "-chargen", ROMS + "/chargen-901225-01.bin"]
labels = {name.lstrip("."): int(addr, 16) for _, addr, name in (line.split() for line in open("build/input-test.lbl"))}

DISPLAY = ":96"
xvfb = subprocess.Popen(["Xvfb", DISPLAY, "-screen", "0", "1024x768x24"], stderr=subprocess.DEVNULL)
time.sleep(1)
env = {**os.environ, "DISPLAY": DISPLAY, "GDK_BACKEND": "x11"}
env.pop("WAYLAND_DISPLAY", None)
vice = subprocess.Popen(["x64sc", "-default", "-sounddev", "dummy", *roms, "-autostartprgmode", "1",
    "-binarymonitor", "-binarymonitoraddress", f"ip4://127.0.0.1:{PORT}", "-autostart", "build/input-test.prg"],
    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, env=env, start_new_session=True)

def connect():
    for _ in range(100):
        try:
            return socket.create_connection(("127.0.0.1", PORT), timeout=10)
        except OSError:
            time.sleep(0.2)
    raise SystemExit("no connection to VICE")

def recv(n):
    b = b""
    while len(b) < n:
        c = s.recv(n - len(b))
        if not c:
            raise SystemExit("VICE closed the connection")
        b += c
    return b

rid = 0
def cmd(code, body=b""):
    global rid
    rid += 1
    s.sendall(struct.pack("<BBIIB", 2, 2, len(body), rid, code) + body)
    while True:
        _, _, ln, _, err, r = struct.unpack("<BBIBBI", recv(12))
        data = recv(ln)
        if r == rid:
            if err:
                raise SystemExit(f"monitor error {err} for command {code:#x}")
            return data

def peek(a, n=1):
    return cmd(0x01, struct.pack("<BHHBH", 0, a, a + n - 1, 0, 0))[2:]

def poke(a, *v):
    cmd(0x02, struct.pack("<BHHBH", 0, a, a + len(v) - 1, 0, 0) + bytes(v))

def run(secs=0.3):
    cmd(0xAA)
    time.sleep(secs)

X, Y = labels["_ri_x"], labels["_ri_y"]
def x(): return struct.unpack("<H", peek(X, 2))[0]
def y(): return peek(Y)[0]
def at(px, py): poke(X, px & 0xFF, px >> 8); poke(Y, py)
def pot(px, py): poke(0xCF00, px, py); run()
def clicks(row): return int("".join(chr(c) for c in peek(0x0400 + row * 40 + 14, 3)).strip() or 0)

failed = []
def check(name, got, want):
    print(("ok   " if got == want else "FAIL ") + name, "" if got == want else f"got {got}, want {want}")
    if got != want:
        failed.append(name)

try:
    s = connect()
    run(8)                                              # load and start
    poke(0xCF02, 0xFF, 0xFF)                            # stick and buttons at rest
    pot(0x40, 0x40); at(160, 100); run()
    pot(0x54, 0x40);  check("right: half of 20", (x(), y()), (170, 100))
    pot(0x7E, 0x40);  at(160, 100)
    pot(0x02, 0x40);  check("counter goes round upwards", x(), 162)
    pot(0x7E, 0x40);  check("counter goes round downwards", x(), 160)
    pot(0x7F, 0x40);  pot(0x7E, 0x40);  pot(0x7D, 0x40)
    check("one step is noise", x(), 160)
    pot(0x6A, 0x40);  check("left: half of 20", x(), 150)
    pot(0x40, 0x40);  at(160, 100)
    pot(0x40, 0x54);  check("mouse up moves the pointer up", (x(), y()), (160, 90))
    pot(0x40, 0x40);  check("mouse down moves it down", y(), 100)
    at(250, 100); pot(0x54, 0x40); check("past 255", x(), 260)
    at(315, 100); pot(0x68, 0x40); check("right edge", x(), 319)
    at(3, 100);   pot(0x40, 0x40); check("left edge", x(), 0)
    at(100, 3);   pot(0x40, 0x68); check("top edge", y(), 0)
    at(100, 195); pot(0x40, 0x40); check("bottom edge", y(), 199)
    check("port 1 is left chosen", peek(0xDC00)[0] & 0xC0, 0x40)
    before = clicks(4)
    poke(0xCF03, 0xEF); run(0.6)
    check("left button held", peek(labels["_ri_buttons"])[0], 0x10)
    check("a held button clicks once", clicks(4) - before, 1)
    poke(0xCF03, 0xFF); run()
    before = clicks(5)
    poke(0xCF03, 0xFE); run(); poke(0xCF03, 0xFF); run()
    check("right button clicks", clicks(5) - before, 1)
    at(100, 100)
    poke(0xCF02, 0xF7); run(0.3); poke(0xCF02, 0xFF); run()
    check("stick to the right", x() > 100 and y() == 100, True)
finally:
    os.killpg(vice.pid, 9)
    xvfb.kill()
print(f"{len(failed)} failed")
sys.exit(1 if failed else 0)
