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

import cmath  # Math for complex numbers
import math


def fft(x):
    N = len(x)
    if N == 1:
        return x
    if N == 0 or N % 2:
        raise ValueError("Expected a power of two!")
    even = fft(x[0::2])
    odd = fft(x[1::2])
    T = [cmath.exp(-2j * math.pi * k / N) * odd[k]
         for k in range(N // 2)]
    return [even[k] + T[k] for k in range(N // 2)] + [
        even[k] - T[k] for k in range(N // 2)
    ]


def get_freqs(x):
    N = len(x)
    result = [abs(v) / N for v in fft(x)[:N // 2 + 1]]
    for i in range(1, N // 2):
        result[i] *= 2
    return result

def ifft(x):
    fft_conj = fft([n.conjugate() for n in x])
    return [n.conjugate() / len(x) for n in fft_conj]

from copy import deepcopy


def fft2(x, inv=False):
    res = deepcopy(x) # Better take a deepcopy to avoid overwrites

    func = ifft if inv else fft

    # FFT on rows
    for i in range(len(x)):
        res[i] = func(res[i])

    # FFT on columns
    for i in range(len(x[0])):
        col = [res[j][i] for j in range(len(x))]
        fft_col = func(col)
        for j in range(len(x)):
            res[j][i] = fft_col[j]

    return res

def ifft2(x):
    return fft2(x, True)

def disks(x, y, width, height):
    dx, dy = x - width / 2, y - height / 2
    return white if dx**2 + dy**2 < 90**2 else black

original = render(disks, 512, 256)
image = [[col.r for col in row] for row in original]
fft_image = fft2(image)

for y in range(256):
    for x in range(512):
        if min(x, 512 - x) > 20 or min(y, 256 - y) > 10:
            fft_image[y][x] = 0

reconstructed_image = ifft2(fft_image)
result = [[white * v.real for v in row] for row in reconstructed_image]
save_ppm(original + result, "filtered.ppm")

def interpolate(a: Color, b: Color, x: float) -> Color:
    return Color(a.r + (b.r - a.r) * x,
                 a.g + (b.g - a.g) * x,
                 a.b + (b.b - a.b) * x)

def color_of(x, y, width, height):
    return interpolate(Color(0, 0, 0.3), Color(1, 0.8, 0),
                       x / (width - 1))

save_ppm(render(color_of, 800, 120), "gradient.ppm")
