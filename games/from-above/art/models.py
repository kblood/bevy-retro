"""Original polygon models and a tiny orthographic, depth-tested sprite baker."""

from math import cos, sin, tau, sqrt

# These are indices in bake.py's fixed portion of the shared palette.
INK, TYRE, GLASS, GLINT = 2, 6, 8, 9
CREAM, RED, SKIN, HAIR, TROUSERS = 1, 7, 10, 11, 12
PAINT = (224, 225, 226, 227)


def loft(low, high, top, walls=None):
    """Close the top and sides of two horizontal, clockwise vertex rings."""
    count = len(low)
    if walls is None:
        walls = [top] * count
    faces = [(tuple(high), top)]
    for i, material in enumerate(walls):
        j = (i + 1) % count
        faces.append(((low[i], low[j], high[j], high[i]), material))
    return faces


def box(x, y, z, width, length, height, material):
    corners = [(-1, -1), (1, -1), (1, 1), (-1, 1)]
    base = [(x + a * width / 2, y + b * length / 2, z) for a, b in corners]
    return loft(base, [(u, v, w + height) for u, v, w in base], material)


def chamfer(width, length, z, corner, y=0):
    a, b = width / 2, length / 2
    return [(x, v + y, z) for x, v in [
        (-a+corner, -b), (a-corner, -b), (a, -b+corner), (a, b-corner),
        (a-corner, b), (-a+corner, b), (-a, b-corner), (-a, -b+corner),
    ]]


def car(compact=False):
    width, length = (0.43, 0.73) if compact else (0.50, 0.86)
    model = loft(chamfer(width*.91, length*.98, .04, .06),
                 chamfer(width, length, .22, .09), PAINT)
    glass = [GLASS, GLASS, GLINT, GLASS, GLASS, GLASS, GLASS, GLASS]
    model += loft(chamfer(width*.84, length*.58, .221, .07, .018),
                  chamfer(width*.70, length*.38, .36, .06, .033), PAINT, glass)
    for x in (-width*.43, width*.43):
        for y in (-length*.29, length*.29):
            model += box(x, y, .01, .095, .16, .15, TYRE)
        model += box(x*.77, -length*.45, .22, .095, .058, .012, CREAM)
        model += box(x*.83, length*.455, .22, .074, .052, .012, RED)
    model += box(0, -length*.473, .208, width*.51, .025, .02, INK)
    return model


def walker(pose):
    # Idle plus four gait phases, with opposing arm and leg motion.
    stride = (0, -.16, -.06, .16, .06)[pose]
    model = []
    for side in (-1, 1):
        foot_y = stride * side
        model += box(side*.052, foot_y, .021, .072, .105, .11, TROUSERS)
        model += box(side*.052, foot_y-.027, .004, .076, .097, .04, TYRE)
        model += box(side*.122, -foot_y*.77, .12, .060, .11, .13, PAINT)
        model += box(side*.122, -foot_y*.94-.039, .10, .052, .05, .06, SKIN)
    model += loft(chamfer(.18, .135, .12, .035),
                  chamfer(.244, .175, .27, .036), PAINT[3], [PAINT] * 8)
    model += loft(chamfer(.126, .125, .266, .036, -.024),
                  chamfer(.142, .14, .337, .041, -.029), SKIN)
    model += loft(chamfer(.14, .135, .327, .039, -.012),
                  chamfer(.124, .112, .366, .036, -.004), HAIR)
    return model


def edge(a, b, x, y):
    return (b[0] - a[0]) * (y - a[1]) - (b[1] - a[1]) * (x - a[0])


def shaded(material, points):
    if isinstance(material, int):
        return material
    a, b, c = points[:3]
    u = [q - p for p, q in zip(a, b)]
    v = [q - p for p, q in zip(a, c)]
    normal = [u[j]*v[k] - u[k]*v[j] for j, k in [(1, 2), (2, 0), (0, 1)]]
    lambert = sum(n*l for n, l in zip(normal, (-.44, -.41, .80))) / sqrt(sum(n*n for n in normal))
    return material[max(0, min(3, int((lambert + .55) * 2.8)))]


def raster(model, angle, pixels_per_tile, side):
    half = side / 2
    pixels = bytearray(side * side)
    depths = [float("-inf")] * len(pixels)
    # Shadow stays southeast under every heading.
    for y in range(side):
        for x in range(side):
            u = (x + .5 - half) / pixels_per_tile - .05
            v = (y + .5 - half) / pixels_per_tile - .07
            c, s = cos(angle), sin(angle)
            radius = .14 if side < pixels_per_tile / 2 else .25
            length = .15 if side < pixels_per_tile / 2 else .41
            if ((u*c + v*s) / radius)**2 + ((v*c - u*s) / length)**2 < 1:
                pixels[y*side+x] = INK

    def rotate(p):
        x, y, z = p
        return x*cos(angle) - y*sin(angle), x*sin(angle) + y*cos(angle), z

    person = side < pixels_per_tile / 2
    for face, material in model:
        points = list(map(rotate, face))
        ink = shaded(material, points)
        scale = pixels_per_tile * (1.10 if person else 1)
        projected = [(half + x*scale, half + (y + z*.32)*scale, z - y*.32) for x, y, z in points]
        a = projected[0]
        for b, c in zip(projected[1:], projected[2:]):
            area = edge(a, b, c[0], c[1])
            if abs(area) < 1e-8:
                continue
            x0, x1 = sorted([a[0], b[0], c[0]])[::2]
            y0, y1 = sorted([a[1], b[1], c[1]])[::2]
            for y in range(max(0, int(y0)), min(side, int(y1) + 1)):
                for x in range(max(0, int(x0)), min(side, int(x1) + 1)):
                    weights = [edge(p, q, x + .5, y + .5) / area for p, q in [(b, c), (c, a), (a, b)]]
                    if min(weights) < -1e-8:
                        continue
                    depth = sum(weight * p[2] for weight, p in zip(weights, (a, b, c)))
                    index = y*side+x
                    if depth > depths[index]:
                        pixels[index], depths[index] = ink, depth
    if person:
        # A one-pixel silhouette follows the actual projected mesh.
        for i, depth in enumerate(depths):
            if depth == float("-inf"):
                continue
            x, y = i % side, i // side
            for dx, dy in ((-1, 0), (1, 0), (0, -1), (0, 1)):
                a, b = x + dx, y + dy
                if 0 <= a < side and 0 <= b < side and pixels[b*side+a] == 0:
                    pixels[b*side+a] = INK
    return pixels


def sheet(models, directions, sizes, scales):
    return b"".join(
        raster(model, i*tau/directions, zoom, side)
        for side, zoom in zip(sizes, scales)
        for model in models
        for i in range(directions)
    )
