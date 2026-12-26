"""VICE as a test uses it: a cartridge runs without a window or a sound, the memory is read and written, pictures of the screen are taken,
and it can stand still at some addresses. Needs x64sc and xvfb-run. The ROMs of a C64 may not be passed on, so there is a stand-in for
them, see `roms`: enough for a cartridge that brings its own start.

    from vice import Vice, roms, symbols"""

import os
import signal
import socket
import struct
import subprocess
import time
import zlib


class Fault(Exception):
    pass


def roms(to):
    """What a cartridge needs of the KERNAL: interrupts save the registers and go on where $0314 and $0318 point to. The start is the
    cartridge's own. No letters and no BASIC at all."""
    kernal = bytearray(0x2000)

    def put(at, code):
        kernal[at - 0xE000 : at - 0xE000 + len(code)] = code

    put(0xFE43, bytes([0x78, 0x6C, 0x18, 0x03]))  # sei, jmp ($0318)
    # pha, txa, pha, tya, pha, tsx, lda $0104,x, and #$10, beq 3, jmp ($0316), jmp ($0314)
    put(0xFF48, bytes([0x48, 0x8A, 0x48, 0x98, 0x48, 0xBA, 0xBD, 0x04, 0x01, 0x29, 0x10, 0xF0, 3, 0x6C, 0x16, 0x03, 0x6C, 0x14, 0x03]))
    put(0xFFE0, bytes([0x4C, 0xE0, 0xFF]))
    put(0xFFFA, struct.pack("<HHH", 0xFE43, 0xFFE0, 0xFF48))
    for name, data in ("kernal", kernal), ("basic", bytes(0x2000)), ("chargen", bytes(0x1000)):
        (to / name).write_bytes(data)


def free_port():
    """A port that nothing listens on now: a VICE left running from an earlier game would answer on a fixed one."""
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]


class Vice:
    def __init__(self, crt, roms, port=None, more=("+sound", "-warp"), system="-pal"):
        port = port or free_port()
        self.log = open(f"vice-{port}.log", "w")
        args = ["xvfb-run", "-a", "x64sc", "-default", "-kernal", roms / "kernal", "-basic", roms / "basic", "-chargen", roms / "chargen"]
        args += ["-drive8type", "0", *more, system, "-binarymonitor", "-binarymonitoraddress", f"ip4://127.0.0.1:{port}"]
        # Its own process group: closing it ends xvfb-run and the emulator behind it, not only the wrapper.
        self.process = subprocess.Popen(
            [*map(str, args), "-cartcrt", str(crt)], stdout=self.log, stderr=self.log, start_new_session=os.name != "nt"
        )
        for _ in range(100):
            try:
                self.socket = socket.create_connection(("127.0.0.1", port), 30)
                break
            except OSError:
                time.sleep(0.2)
                if self.process.poll() is not None:
                    raise Fault("VICE does not start") from None
        else:
            raise Fault("VICE does not answer")
        self.socket.settimeout(60)
        self.socket.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        self.id = 0

    def close(self):
        if os.name != "nt":
            try:
                os.killpg(self.process.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
        self.process.kill()

    def read(self, n):
        out = b""
        while len(out) < n:
            # VICE sends an answer in pieces and waits 40 ms between them unless each is confirmed at once.
            if hasattr(socket, "TCP_QUICKACK"):
                self.socket.setsockopt(socket.IPPROTO_TCP, socket.TCP_QUICKACK, 1)
            part = self.socket.recv(n - len(out))
            if not part:
                raise Fault("VICE has ended")
            out += part
        return out

    def ask(self, command, body=b""):
        self.id += 1
        self.socket.sendall(struct.pack("<BBIIB", 2, 2, len(body), self.id, command) + body)
        while True:
            _, _, size, kind, error, of = struct.unpack("<BBIBBI", self.read(12))
            answer = self.read(size)
            if of == self.id:
                if error:
                    raise Fault(f"VICE: fault {error} of command {command}")
                return answer

    def peek(self, at, n):
        return self.ask(1, struct.pack("<BHHBH", 0, at, at + n - 1, 0, 0))[2:]

    def ram(self, at, n):
        """What is in the memory even where the program has something else in sight now."""
        if not hasattr(self, "ram_nr"):
            b, i, banks = self.ask(0x82), 2, {}
            while i < len(b):
                banks[b[i + 4 : i + 4 + b[i + 3]].decode()] = b[i + 1] | b[i + 2] << 8
                i += b[i] + 1
            self.ram_nr = banks["ram"]
        return self.ask(1, struct.pack("<BHHBH", 0, at, at + n - 1, 0, self.ram_nr))[2:]

    def poke(self, at, data):
        self.ask(2, struct.pack("<BHHBH", 0, at, at + len(data) - 1, 0, 0) + bytes(data))

    def go(self):
        self.ask(0xAA)

    def registers(self):
        b = self.ask(0x31, b"\0")
        found = {b[i + 1]: b[i + 2] | b[i + 3] << 8 for i in range(2, len(b) - 3, 4)}
        return "/".join(f"{found.get(n, 0):x}" for n in (3, 0, 1, 2, 4))

    def picture(self):
        """Width, rows of colour numbers, palette."""
        b = self.ask(0x84, bytes([1, 0]))
        head = struct.unpack("<IHHHHHHB", b[:17])
        dots = b[4 + head[0] + 4 :] if len(b) > 4 + head[0] + 4 else b[21:]
        wide, _, left, top, w, h = head[1:7]
        p = self.ask(0x91, bytes([1]))
        colours, at = [], 2
        for _ in range(struct.unpack("<H", p[:2])[0]):
            colours.append(tuple(p[at + 1 : at + 4]))
            at += p[at] + 1
        return w, [dots[(top + y) * wide + left : (top + y) * wide + left + w] for y in range(h)], colours


class Stops(Vice):
    """It can stand still at some addresses."""

    def __init__(self, *args, **more):
        super().__init__(*args, **more)
        self.nrs = []

    def stop_at(self, *addresses):
        for a in addresses:
            self.nrs.append(self.ask(0x12, struct.pack("<HHBBBB", a, a, 1, 1, 4, 0))[:4])

    def no_stop(self):
        for nr in self.nrs:
            self.ask(0x13, nr)
        self.nrs = []

    def next_stop(self):
        self.go()
        while True:
            _, _, size, kind, _, _ = struct.unpack("<BBIBBI", self.read(12))
            self.read(size)
            if kind == 0x62:
                # Where the program lies in memory, the cartridge has something else while it is seen.
                if self.peek(1, 1)[0] & 3 == 1:
                    return
                self.go()

    def clock(self):
        """Where it stands: address, line of the screen, and step in that line."""
        if not hasattr(self, "names"):
            b, i, self.names = self.ask(0x83, b"\0"), 2, {}
            while i < len(b):
                self.names[b[i + 4 : i + 4 + b[i + 3]].decode()] = b[i + 1]
                i += b[i] + 1
        b = self.ask(0x31, b"\0")
        found = {b[i + 1]: b[i + 2] | b[i + 3] << 8 for i in range(2, len(b) - 3, 4)}
        return tuple(found[self.names[n]] for n in ("PC", "LIN", "CYC"))


def dressed(v, xs, ys, on, pictures, colours, lowers, lower_colours, shared, changes):
    """What the chip makes of the sprites 1 to 6 of c64/run/sprites, whose dots lie from $C000 on: for the nearer figure and the other one
    the dots of the upper and the lower half, by place on the screen as a picture of VICE has it, with their colours. `changes`: line of the screen, register from $D000 on, colour."""
    out = []
    for i in range(2):
        halves = [{}, {}]
        for half, sprite in ((h, s) for h in (0, 1) if on >> (1 + i * 3) & 1 for s in (2, 1, 0)):
            n = i * 3 + sprite
            data = v.peek(0xC000 + (pictures, lowers)[half][n] * 64, 63)
            for row in range(21):
                line = ys[i] + 1 + half * 21 + row
                own = (colours, lower_colours)[half][n] & 15
                for at, register, colour in changes:
                    # Those of the upper half are over when the lower one gets its own.
                    if register == 0x28 + n and at <= line and at > ys[i] + half * 21:
                        own = colour & 15
                bits = int.from_bytes(data[row * 3 : row * 3 + 3], "big")
                for x in range(24):
                    if sprite == 0:
                        c = own if bits >> 23 - x & 1 else None
                    else:
                        c = (None, shared[0] & 15, own, shared[1] & 15)[bits >> 22 - x // 2 * 2 & 3]
                    if c is not None:
                        halves[half][xs[n] - 24 + x, line - 51] = c
        out.append(halves)
    return out


def grey_dots(wrong, heights):
    """Those of the wrong dots (place, line, colour ...) that the later kind of the chip makes itself: a single light grey one where it is
    drawing with a colour while that is changed, which for figures is at the waist."""
    spots = {q[:2] for q in wrong}
    waist = {line for y in heights for line in range(y - 31, y - 27)}
    return [q for q in wrong if q[2] == 15 and q[1] in waist and not {(q[0] - 1, q[1]), (q[0] + 1, q[1])} & spots]


def changes_of(v, address):
    """The changes of colour in a list of lines, kinds, registers and colours, eight of each: `nx` of c64/run/sprites from `line` on."""
    b = v.peek(address, 32)
    return [(b[i], b[16 + i], b[24 + i]) for i in range(list(b[8:16]).index(8)) if b[8 + i] & 127 == 10]


def png(w, rows, colours):
    part = lambda name, data: struct.pack(">I", len(data)) + name + data + struct.pack(">I", zlib.crc32(name + data))
    four = [bytes([0]) + bytes((a & 15) << 4 | (b & 15) for a, b in zip(r[::2], r[1::2])) for r in rows]
    head = struct.pack(">IIBBBBB", w, len(rows), 4, 3, 0, 0, 0)
    palette = b"".join(bytes(c) for c in colours[:16])
    return b"\x89PNG\r\n\x1a\n" + part(b"IHDR", head) + part(b"PLTE", palette) + part(b"IDAT", zlib.compress(b"".join(four), 9)) + part(b"IEND", b"")


def symbols(path):
    """The addresses that llvm-nm has written into a file."""
    with open(path) as f:
        return {p[2]: int(p[0], 16) & 0xFFFF for p in (line.split() for line in f) if len(p) == 3}
