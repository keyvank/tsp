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

red, green, blue = Color(1, 0, 0), Color(0, 1, 0), Color(0, 0, 1)
save_ppm([[red, green], [blue, Color(1, 1, 1)]], "four.ppm")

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


rows = render(color_of)
save_ppm(rows)

import math


def color_of(x, y, width, height):
    xx = x / width
    yy = y / height

    r = (math.sin(xx * 100) + 1) / 2
    g = (math.cos(xx * yy * 100) + 1) / 2
    b = (math.sin(yy * 100) + 1) / 2
    return Color(r, g, b)


save_ppm(render(color_of), "waves.ppm")

import os, shutil

shutil.copyfile("output.ppm", "noise.ppm")
with open("noise.ppm", "r+b") as screen:
    screen.readline()  # Our header fits on one line
    start = screen.tell()
    screen.write(os.urandom(WIDTH * HEIGHT * 3))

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


rows = paper(600, 600)
for i in range(0, 561, 14):
    draw_line(rows, Vec2D(20, 20 + i), Vec2D(20 + i, 580))
    draw_line(rows, Vec2D(580, 580 - i), Vec2D(580 - i, 20))
save_ppm(rows, "lines.ppm")

def stripe(n):
    def color_of(x, y, width, height):
        hits = 0
        for j in range(n):
            for i in range(n):
                xx = x + (i + 0.5) / n
                yy = y + (j + 0.5) / n
                if abs(yy - xx / 3 - 2) < 0.25:
                    hits += 1
        return white * (1 - hits / (n * n))
    return render(color_of, 48, 20)

save_ppm(stripe(1) + stripe(4), "stairs.ppm")

class Circle:
    def __init__(self, center: Vec2D, radius: float):
        self.center = center
        self.radius = radius

    def contains(self, point):
        dx = point.x - self.center.x
        dy = point.y - self.center.y
        return dx**2 + dy**2 <= self.radius**2

outer = Circle(Vec2D(300, 300), 260)
inner = Circle(Vec2D(345, 260), 210)

def color_of(x, y, width, height):
    p = Vec2D(x, y)
    if outer.contains(p) and not inner.contains(p):
        return black
    return white

save_ppm(render(color_of, 600, 600), "moon.ppm")
