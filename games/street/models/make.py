"""Makes the models of this folder. Everything in them is worked out here; nothing comes from anywhere else.

    python make.py

Metres, y up, the front looks to -z. Materials named paint... take the colour the game gives them.
"""
import math
import os

HERE = os.path.dirname(os.path.abspath(__file__))
COLOURS = {
    "paint": (1, 1, 1), "trim": (.16, .16, .18), "glass": (.20, .27, .34), "tyre": (.09, .09, .10), "hub": (.62, .64, .67),
    "lamp": (1, .97, .82), "brake": (.80, .10, .08), "plate": (.92, .92, .86), "grille": (.24, .25, .28),
    "skin": (.87, .68, .55), "hair": (.24, .16, .11), "trousers": (.23, .27, .40), "shoe": (.13, .11, .10),
    "bark": (.42, .31, .21), "leaf1": (.20, .44, .16), "leaf2": (.27, .54, .20), "leaf3": (.36, .63, .25),
    "iron": (.33, .36, .38), "bulb": (1, .95, .74), "dash": (.17, .17, .19), "dash2": (.27, .27, .30), "dial": (.86, .89, .85),
    "wheel": (.10, .10, .11), "frame": (.21, .21, .23),
}


class Model:
    def __init__(self):
        self.places, self.known, self.faces = [], {}, []

    def corner(self, p):
        p = tuple(round(v, 4) + 0.0 for v in p)
        if p not in self.known:
            self.known[p] = len(self.places) + 1
            self.places.append(p)
        return self.known[p]

    def face(self, material, *corners):
        """Counter-clockwise seen from outside."""
        at = []
        for c in corners:
            c = self.corner(c)
            if c not in at:
                at.append(c)
        if len(at) > 2:
            self.faces.append((material, at))

    def both(self, material, *corners):
        """This one, given for the right side (x > 0), and its mirror on the left."""
        self.face(material, *corners)
        self.face(material, *[(-x, y, z) for x, y, z in reversed(corners)])

    def box(self, material, low, high, top=(1, 1), skip="", lean=(0, 0)):
        """Its upper side may be smaller and may be shifted."""
        mx, mz = (low[0] + high[0]) / 2, (low[2] + high[2]) / 2
        a = [(x, low[1], z) for x, z in ((low[0], low[2]), (high[0], low[2]), (high[0], high[2]), (low[0], high[2]))]
        b = [(mx + (x - mx) * top[0] + lean[0], high[1], mz + (z - mz) * top[1] + lean[1]) for x, _, z in a]
        for i, name in enumerate(("front", "right", "back", "left")):
            j = (i + 1) % 4
            if name not in skip:
                self.face(material, a[j], a[i], b[i], b[j])
        if "top" not in skip:
            self.face(material, b[3], b[2], b[1], b[0])
        if "bottom" not in skip:
            self.face(material, *a)

    def write(self, name):
        with open(os.path.join(HERE, name + ".obj"), "w", newline="\n") as f:
            f.write("# made by make.py\nmtllib %s.mtl\n" % name)
            for p in self.places:
                f.write("v %g %g %g\n" % p)
            last = None
            for material, at in sorted(self.faces, key=lambda f: f[0]):
                if material != last:
                    f.write("usemtl %s\n" % material)
                    last = material
                f.write("f %s\n" % " ".join(map(str, at)))
        with open(os.path.join(HERE, name + ".mtl"), "w", newline="\n") as f:
            for material in sorted({m for m, _ in self.faces}):
                f.write("newmtl %s\nKd %g %g %g\n" % ((material,) + COLOURS[material]))
        print(name, len(self.places), "corners,", len(self.faces), "faces")


def mix(a, b, t):
    return tuple(p + (q - p) * t for p, q in zip(a, b))


def car():
    m = Model()
    # Stations from the front to the back: z, then half the width and the height of four lines around the side.
    stations = [
        (-2.10, (.74, .34), (.80, .50), (.76, .66), (.70, .70)),
        (-1.95, (.82, .24), (.86, .50), (.84, .72), (.76, .77)),
        (-0.95, (.84, .22), (.89, .52), (.87, .84), (.78, .90)),
        (1.35, (.84, .22), (.89, .52), (.87, .88), (.78, .93)),
        (1.95, (.82, .26), (.87, .52), (.85, .87), (.77, .92)),
        (2.10, (.76, .36), (.82, .52), (.80, .82), (.74, .86)),
    ]
    at = lambda s, k: (s[k + 1][0], s[k + 1][1], s[0])
    for a, b in zip(stations, stations[1:]):
        for k, material in enumerate(("trim", "paint", "paint")):
            m.both(material, at(a, k), at(a, k + 1), at(b, k + 1), at(b, k))
        l = lambda p: (-p[0], p[1], p[2])
        m.face("paint", l(at(a, 3)), l(at(b, 3)), at(b, 3), at(a, 3))
    for s, material, lamp, sign in ((stations[0], "grille", "lamp", 1), (stations[-1], "paint", "brake", -1)):
        z = s[0]
        def cap(material, x0, x1, low, high):
            wide = lambda k, x: (x * s[k + 1][0], s[k + 1][1], z)
            q = [wide(low, x0), wide(high, x0), wide(high, x1), wide(low, x1)]
            m.face(material, *(q if sign > 0 else q[::-1]))
        cap("trim", -1, 1, 0, 1)
        for x0, x1, what in ((-1, -.62, lamp), (-.62, -.24, material), (-.24, .24, "plate" if sign < 0 else material), (.24, .62, material), (.62, 1, lamp)):
            cap(what, x0, x1, 1, 2)
        cap("paint", -1, 1, 2, 3)
    # The cabin: its lower ring lies on the body.
    low = {"f": (.76, .90, -.95), "b": (.76, .93, 1.50)}
    top = {"f": (.58, 1.40, -.18), "b": (.58, 1.38, .98)}
    sills = lambda u: mix(low["f"], low["b"], u)
    roofs = lambda u: mix(top["f"], top["b"], u)
    side = lambda u, v: mix(sills(u), roofs(u), v)
    for u0, u1, material in ((0, .07, "paint"), (.07, .46, "glass"), (.46, .53, "paint"), (.53, .90, "glass"), (.90, 1, "paint")):
        m.both(material, side(u0, 0), side(u0, .86), side(u1, .86), side(u1, 0))
    m.both("paint", side(0, .86), side(0, 1), side(1, 1), side(1, .86))
    for k, sign in (("f", 1), ("b", -1)):
        (x, y, z), (tx, ty, tz) = low[k], top[k]
        def pane(material, x0, x1, v0, v1):
            p = lambda s, v: (s * (x + (tx - x) * v), y + (ty - y) * v, z + (tz - z) * v)
            q = [p(x0, v0), p(x0, v1), p(x1, v1), p(x1, v0)]
            m.face(material, *(q if sign > 0 else q[::-1]))
        pane("paint", -1, -.9, 0, .9)
        pane("glass", -.9, .9, 0, .9)
        pane("paint", .9, 1, 0, .9)
        pane("paint", -1, 1, .9, 1)
    (x, y, z), (_, by, bz) = top["f"], top["b"]
    m.face("paint", (-x, y, z), (-x, by, bz), (x, by, bz), (x, y, z))
    for z in (-1.32, 1.30):
        ring = lambda r, x: [(x, .33 + r * math.cos(i * math.pi / 4 + math.pi / 8), z + r * math.sin(i * math.pi / 4 + math.pi / 8)) for i in range(8)]
        outer, inner, back = ring(.33, .92), ring(.19, .92), ring(.33, .70)
        for i in range(8):
            j = (i + 1) % 8
            m.both("tyre", outer[j], inner[j], inner[i], outer[i])
            # Of the tread only what shows below the body.
            if 1 <= i <= 5:
                m.both("tyre", back[j], outer[j], outer[i], back[i])
        m.both("hub", *inner)
    m.write("car")


def person(step, steps=4):
    m = Model()
    swing = math.sin(step * 2 * math.pi / steps)
    lift = math.cos(step * 2 * math.pi / steps)
    up = .02 * (1 - abs(swing))
    m.box("trousers", (-.16, .84 + up, -.10), (.16, .96 + up, .10), skip="top bottom")
    m.box("paint", (-.17, .94 + up, -.105), (.17, 1.44 + up, .105), top=(1.25, 1), skip="bottom")
    m.box("skin", (-.055, 1.42 + up, -.055), (.055, 1.52 + up, .055), skip="top bottom")
    m.box("skin", (-.085, 1.50 + up, -.11), (.085, 1.68 + up, .02), top=(1.05, 1), skip="bottom top back")
    m.box("hair", (-.10, 1.56 + up, -.02), (.10, 1.72 + up, .12), skip="bottom front")
    m.box("hair", (-.10, 1.68 + up, -.12), (.10, 1.77 + up, .12), top=(.7, .7), skip="bottom")
    for side in (-1, 1):
        s = swing * side
        # The leg that comes forward is lifted.
        high = max(0, lift * side) * .10
        hip, knee, foot = (side * .085, .88 + up), (.47 + high), (.09 + high)
        kz, fz = -.20 * s - high * .9, -.36 * s + high * .8
        def limb(material, x, y0, y1, z0, z1, wide, deep, top, skip="top bottom"):
            m.box(material, (x - wide, y0, z0 - deep), (x + wide, y1, z0 + deep), top=top, skip=skip, lean=(0, z1 - z0))
        limb("trousers", hip[0], knee, hip[1], kz, 0, .062, .070, (1.2, 1.25))
        limb("trousers", hip[0], foot, knee, fz, kz, .052, .055, (1.19, 1.27))
        m.box("shoe", (hip[0] - .055, foot - .09, fz - .19), (hip[0] + .055, foot, fz + .07), top=(.9, .75), lean=(0, .03))
        hand = .30 * s
        limb("paint", side * .255, 1.14 + up, 1.42 + up, hand * .4, 0, .048, .055, (1, 1), "bottom")
        limb("skin", side * .265, .84 + up, 1.14 + up, hand, hand * .4, .036, .042, (1.2, 1.2), "top")
    m.write("person%d" % (step + 1))


def tree():
    m = Model()
    ring = lambda r, y, n, turn=0: [(r * math.sin((i + turn) * 2 * math.pi / n), y, r * math.cos((i + turn) * 2 * math.pi / n)) for i in range(n)]
    a, b = ring(.19, 0, 5), ring(.12, 2.1, 5)
    for i in range(5):
        j = (i + 1) % 5
        m.face("bark", a[i], a[j], b[j], b[i])
    def blob(middle, r, high, turn):
        rows = [ring(r * .72, -.62, 6, turn), ring(r, .02, 6, turn + .5), ring(r * .66, .62, 6, turn)]
        place = lambda p: (p[0] + middle[0], p[1] * high + middle[1], p[2] + middle[2])
        low, top = place((0, -.95, 0)), place((.1 * r, 1, 0))
        for i in range(6):
            j = (i + 1) % 6
            p = [[place(row[k]) for k in (i, j)] for row in rows]
            m.face("leaf1", low, p[0][1], p[0][0])
            m.face(("leaf1", "leaf2")[i % 2], p[0][0], p[0][1], p[1][0])
            m.face("leaf2", p[0][1], p[1][1], p[1][0])
            m.face(("leaf2", "leaf3")[i % 2], p[1][0], p[1][1], p[2][1])
            m.face("leaf2", p[1][0], p[2][1], p[2][0])
            m.face("leaf3", p[2][0], p[2][1], top)
    blob((0, 3.3, 0), 1.45, 1.35, 0)
    blob((.55, 4.35, .3), .95, .95, .3)
    blob((-.65, 4.0, -.35), .85, .80, .7)
    m.write("tree")


def post():
    m = Model()
    m.box("iron", (-.13, 0, -.13), (.13, .5, .13), top=(.55, .55), skip="bottom")
    m.box("iron", (-.06, .5, -.06), (.06, 3.9, .06), top=(.8, .8), skip="bottom top")
    m.box("bulb", (-.10, 3.9, -.10), (.10, 4.3, .10), top=(1.8, 1.8), skip="top")
    m.box("iron", (-.22, 4.3, -.22), (.22, 4.45, .22), top=(.3, .3))
    m.write("post")


def cockpit():
    """What the driver sees of the car, in its own metres; the eye is at (-0.34, 1.16, 0.12)."""
    m = Model()
    # The bonnet.
    for x0, x1, h in ((-.78, -.40, -.03), (-.40, .40, 0), (.40, .78, -.03)):
        o = -.03 if x0 < -.5 else 0
        p = -.03 if x1 > .5 else 0
        m.face("paint", (x0, .915 + o, -.88), (x1, .915 + p, -.88), (x1 * .97, .87 + p, -1.55), (x0 * .97, .87 + o, -1.55))
        m.face("paint", (x0 * .97, .87 + o, -1.55), (x1 * .97, .87 + p, -1.55), (x1 * .92, .78 + p, -2.02), (x0 * .92, .78 + o, -2.02))
    # The dashboard, with a hood over the dials.
    m.face("dash2", (-.80, .885, -.50), (.80, .885, -.50), (.78, .90, -.86), (-.78, .90, -.86))
    m.face("dash", (-.80, .40, -.42), (.80, .40, -.42), (.80, .885, -.50), (-.80, .885, -.50))
    m.box("dash", (-.56, .86, -.60), (-.12, .955, -.44), top=(.86, .8), skip="bottom")
    for x in (-.45, -.23):
        r = [(x + .062 * math.sin(i * math.pi / 4), .885 + .05 * math.cos(i * math.pi / 4), -.425) for i in range(8)]
        m.face("dial", *r[::-1])
    # The frame of the windscreen.
    m.both("frame", (.70, .90, -.78), (.80, .90, -.72), (.66, 1.42, -.12), (.56, 1.42, -.20))
    m.face("frame", (-.70, 1.385, -.24), (.70, 1.385, -.24), (.70, 1.60, -.10), (-.70, 1.60, -.10))
    # The steering wheel, leaning.
    n, middle, r = 16, (-.34, .80, -.36), .185
    def on(angle, r, out):
        x, y = r * math.sin(angle), r * math.cos(angle)
        return (middle[0] + x, middle[1] + y * .92 + out * .39, middle[2] - y * .39 + out * .92)
    for i in range(n):
        a, b = i * 2 * math.pi / n, (i + 1) * 2 * math.pi / n
        m.face("wheel", on(a, r - .022, .0), on(b, r - .022, 0), on(b, r, .008), on(a, r, .008))
    for a in (math.pi / 2, -math.pi / 2):
        m.face("wheel", on(a - .12, .03, -.004), on(a - .12, r, -.004), on(a + .12, r, -.004), on(a + .12, .03, -.004))
        m.face("wheel", on(a + .12, .03, -.004), on(a + .12, r, -.004), on(a - .12, r, -.004), on(a - .12, .03, -.004))
    m.write("cockpit")


car()
for step in range(4):
    person(step)
tree()
post()
cockpit()
