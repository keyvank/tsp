class Color:
    def __init__(self, r, g, b):
        self.r = max(min(r, 1), 0)
        self.g = max(min(g, 1), 0)
        self.b = max(min(b, 1), 0)

    def __add__(self, other):
        return Color(self.r + other.r, self.g + other.g,
                     self.b + other.b)

    def __mul__(self, other):
        if type(other) is Color:
            return Color(self.r * other.r, self.g * other.g,
                         self.b * other.b)
        else:
            return Color(self.r * other, self.g * other, self.b * other)

import io

def save_ppm(rows, name="output.ppm"):
    with io.open(name, "wb") as f:
        f.write(f"P6 {len(rows[0])} {len(rows)} 255\n".encode("ascii"))
        for row in rows:
            for col in row:
                rgb = [col.r, col.g, col.b]
                f.write(bytes(int(v * 255) for v in rgb))

def color_of(x, y, width, height):
    return Color(1, 0, 0)  # Always return red


WIDTH = 800
HEIGHT = 600
def render(color_of, width=WIDTH, height=HEIGHT):
    rows = []
    for y in range(height):
        row = []
        for x in range(width):
            row.append(color_of(x, y, width, height))
        rows.append(row)
    return rows

import math

class Vec2D:
    def __init__(self, x: float, y: float):
        self.x = x
        self.y = y


class Line:
    def __init__(self, slope: float, offset: float):
        self.slope = slope
        self.offset = offset

    def get_y(self, x: float):
        return self.slope * x + self.offset

    @staticmethod
    def from_points(a: Vec2D, b: Vec2D) -> "Line":
        slope = (b.y - a.y) / (b.x - a.x)
        offset = -slope * b.x + b.y
        return Line(slope, offset)

black = Color(0, 0, 0)
white = Color(1, 1, 1)

def paper(w, h):
    return [[white for x in range(w)] for y in range(h)]

def draw_line(rows, a, b):
    steep = abs(b.y - a.y) > abs(b.x - a.x)
    if steep:
        a = Vec2D(a.y, a.x)
        b = Vec2D(b.y, b.x)
    if a.x > b.x:
        a, b = b, a
    if a.x != b.x:
        line = Line.from_points(a, b)
    for x in range(round(a.x), round(b.x) + 1):
        y = round(line.get_y(x)) if a.x != b.x else round(a.y)
        i, j = (y, x) if steep else (x, y)
        if 0 <= j < len(rows) and 0 <= i < len(rows[0]):
            rows[j][i] = black

class Triangle2D:
    def __init__(self, a: Vec2D, b: Vec2D, c: Vec2D):
        self.a = a
        self.b = b
        self.c = c

def side(a, b, p):
    return ((b.x - a.x) * (p.y - a.y)
            - (b.y - a.y) * (p.x - a.x))

def pixels(tri, width, height):
    a, b, c = tri.a, tri.b, tri.c
    area = side(a, b, c)
    if area == 0:
        return
    left = max(0, math.floor(min(a.x, b.x, c.x)))
    right = min(width, math.ceil(max(a.x, b.x, c.x)))
    top = max(0, math.floor(min(a.y, b.y, c.y)))
    bottom = min(height, math.ceil(max(a.y, b.y, c.y)))
    for y in range(top, bottom):
        for x in range(left, right):
            p = Vec2D(x + 0.5, y + 0.5)
            u = side(b, c, p) / area
            v = side(c, a, p) / area
            w = side(a, b, p) / area
            if min(u, v, w) >= 0:
                yield x, y, u, v, w


rows = paper(400, 300)
tri = Triangle2D(Vec2D(30, 30), Vec2D(370, 175), Vec2D(70, 265))
for x, y, u, v, w in pixels(tri, 400, 300):
    rows[y][x] = Color(0.1, 0.4, 0.8)
save_ppm(rows, "filled.ppm")

for x, y, u, v, w in pixels(tri, 400, 300):
    rows[y][x] = Color(u, v, w)
save_ppm(rows, "weights.ppm")
