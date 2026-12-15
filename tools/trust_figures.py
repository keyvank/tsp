"""Rebuild the diagrams for Trust! with Pillow and DejaVu Sans."""
from math import sqrt
from pathlib import Path
import random
import re

from PIL import Image, ImageDraw, ImageFont


SRC = Path(__file__).resolve().parents[1] / "src"


def label(pen, xy, text, size=62):
    font = ImageFont.truetype("DejaVuSans.ttf", size)
    pen.text(xy, text, font=font, anchor="mm", fill=0)


def elliptic():
    page = Image.new("L", (1800, 1530), 255)
    pen = ImageDraw.Draw(page)

    def pos(x, y):
        return (750 + x * 325, 765 - y * 138)

    pen.line((40, 765, 1740, 765), fill=130, width=5)
    pen.line((750, 45, 750, 1480), fill=130, width=5)
    pen.polygon([(1740, 745), (1780, 765), (1740, 785)], fill=130)
    pen.polygon([(730, 50), (770, 50), (750, 10)], fill=130)
    label(pen, (1710, 833), "x")
    label(pen, (826, 50), "y")
    # Take smaller steps near the vertical tangent.
    xs = [-7**(1 / 3) + 5.3 * (i / 3000)**2 for i in range(3001)]
    for sign in (-1, 1):
        curve = [pos(x, sign * sqrt(max(0, x**3 + 7))) for x in xs]
        pen.line(curve, fill=0, width=10)
    x1 = -1.76
    slope = (sqrt(x1**3 + 7) - sqrt(7)) / x1

    def y(x):
        return x * slope + sqrt(7)

    x3 = slope**2 - x1
    pen.line((pos(-2.2, y(-2.2)), pos(3.1, y(3.1))), fill=60, width=6)
    for i in range(0, 40, 2):
        pen.line([pos(x3, y(x3) * (1 - j / 20)) for j in (i, i + 1)],
                 fill=0, width=6)
    for x, v, text, dx, dy in [
        (x1, y(x1), "P₁", 87, 67), (0, y(0), "P₂", -58, -94),
        (x3, y(x3), "P₃", 76, 93), (x3, -y(x3), "P₁ + P₂", -215, 83),
    ]:
        u, w = pos(x, v)
        pen.ellipse((u-19, w-19, u+19, w+19), fill=0)
        label(pen, (u+dx, w+dy), text, 71)
    page.save(SRC / "assets/elliptic.png")


def merkle():
    page = Image.new("L", (2000, 1210), 255)
    pen = ImageDraw.Draw(page)
    for level, names in enumerate([["Root"], ["parent(a, b)", "parent(c, d)"],
                                   list("abcd"), ["17", "91", "42", "301"]]):
        y = 130 + level * 320
        step = 2000 // len(names)
        for i, name in enumerate(names):
            x = step * i + step // 2
            width = 242 if level == 1 else 170
            shade = 214 if (level, name) in [(1, "parent(a, b)"), (2, "d")] else 255
            pen.rectangle((x-width, y-86, x+width, y+86),
                          fill=shade, outline=0, width=6)
            label(pen, (x, y), name, 64)
            if level:
                direction = 1 - 2 * (i % 2)
                target = x if level == 3 else x + direction * (step/2 - 90)
                length = ((target-x)**2 + 148**2)**0.5
                dx, dy = (target-x) / length, -148 / length
                a, b = target - 36*dx, y - 234 - 36*dy
                pen.line([(x, y-86), (a, b)], fill=0, width=6)
                pen.polygon([(target, y-234), (a+16*dy, b-16*dx),
                             (a-16*dy, b+16*dx)], fill=0)
    page.save(SRC / "assets/merkle.png")


def xor_picture():
    text = (SRC / "5-trust.md").read_text(encoding="utf-8")
    code = re.search(r"def xor\(a, b\):.*?(?=\n\n)", text, re.S)[0]
    ns = {}
    exec(code, ns)
    xor = ns["xor"]
    rng = random.Random(42)  # reproducible illustration, not a secret key
    key = bytes(255 * rng.randrange(2) for _ in range(72*72))
    a = Image.new("L", (72, 72), 255)
    b = a.copy()
    face = ImageDraw.Draw(a)
    face.ellipse((6, 6, 65, 65), outline=0, width=2)
    face.ellipse((23, 23, 26, 28), fill=0)
    face.ellipse((46, 23, 49, 28), fill=0)
    face.arc((17, 26, 54, 53), 15, 165, fill=0, width=2)
    body = ImageDraw.Draw(b)
    body.ellipse((27, 8, 45, 26), outline=0, width=2)
    body.line([(36, 26), (36, 48), (22, 65)], fill=0, width=2)
    body.line([(36, 48), (50, 65)], fill=0, width=2)
    body.line([(19, 26), (36, 36), (53, 26)], fill=0, width=2)
    m1, m2 = a.tobytes(), b.tobytes()
    c1, c2 = xor(m1, key), xor(m2, key)
    page = Image.new("L", (1890, 1530), 255)
    pen = ImageDraw.Draw(page)
    for col, items in enumerate([
        [("m₁", m1), ("k", key), ("M₁", c1)],
        [("m₂", m2), ("k", key), ("M₂", c2)],
        [("", None), ("", None), ("M₁ ⊕ M₂", xor(c1, c2))],
    ]):
        for row, (name, data) in enumerate(items):
            if data is None:
                continue
            x, y = 40 + 640*col, 20 + 500*row
            patch = Image.frombytes("L", (72, 72), data)
            page.paste(patch.resize((432, 432), Image.Resampling.NEAREST), (x+50, y))
            label(pen, (x+266, y+466), name)
    label(pen, (627, 1240), "⊕", 96)
    label(pen, (1267, 1240), "=", 96)
    page.save(SRC / "assets/cipheraddition.png")


if __name__ == "__main__":
    elliptic()
    merkle()
    xor_picture()
