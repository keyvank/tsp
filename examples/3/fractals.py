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

def middle(a, b):
    return Vec2D((a.x + b.x) / 2, (a.y + b.y) / 2)

def sierpinski(rows, a, b, c, n):
    if n == 0:
        draw_line(rows, a, b)
        draw_line(rows, b, c)
        draw_line(rows, c, a)
        return
    ab = middle(a, b)
    bc = middle(b, c)
    ca = middle(c, a)
    sierpinski(rows, a, ab, ca, n - 1)
    sierpinski(rows, ab, b, bc, n - 1)
    sierpinski(rows, ca, bc, c, n - 1)


rows = paper(960, 840)
sierpinski(rows, Vec2D(480, 20), Vec2D(20, 817),
           Vec2D(940, 817), 6)
save_ppm(rows, "triangle.ppm")

def point(z):
    return Vec2D(z.real, z.imag)

def koch(rows, a, b, n):
    if n == 0:
        draw_line(rows, point(a), point(b))
        return
    step = (b - a) / 3
    p = a + step
    q = b - step
    angle = -math.pi / 3
    tip = p + step * (math.cos(angle) + 1j * math.sin(angle))
    koch(rows, a, p, n - 1)
    koch(rows, p, tip, n - 1)
    koch(rows, tip, q, n - 1)
    koch(rows, q, b, n - 1)


rows = paper(960, 960)
a = 480 + 64j
b = a + 360 + 360j * math.sqrt(3)
c = b - 720
koch(rows, a, b, 4)
koch(rows, b, c, 4)
koch(rows, c, a, 4)
save_ppm(rows, "snow.ppm")

def escape_step(c, max_iters):
    z = 0
    for i in range(max_iters):
        z = z ** 2 + c
        if abs(z) > 2:
            return i + 1
    return None

center_x = -0.1528
center_y = 1.0397
size = 0.000001
max_iters = 100

def color_of(x, y, width, height):
    step = size / width
    x = center_x + (x - width / 2) * step
    y = center_y - (y - height / 2) * step
    count = escape_step(x + y * 1j, max_iters)
    if count is None:
        return black
    return white * ((count % 20 + 1) / 20)

save_ppm(render(color_of), "mandelbrot.ppm")
