"""Rebuild the Compute! diagrams. Requires pycairo and DejaVu Sans."""

import math
from pathlib import Path

import cairo


ASSETS = Path(__file__).resolve().parents[1] / "src" / "assets"


def drawing(width, height):
    surface = cairo.ImageSurface(cairo.FORMAT_RGB24, width * 3, height * 3)
    ctx = cairo.Context(surface)
    ctx.scale(3, 3)
    ctx.set_source_rgb(1, 1, 1)
    ctx.paint()
    ctx.set_source_rgb(0, 0, 0)
    ctx.set_line_width(2)
    ctx.set_line_join(cairo.LINE_JOIN_ROUND)
    ctx.select_font_face("DejaVu Sans")
    return ctx


def label(ctx, x, y, value, size=17):
    ctx.set_font_size(size)
    left, top, width, height, _, _ = ctx.text_extents(value)
    ctx.move_to(x - width / 2 - left, y - height / 2 - top)
    ctx.show_text(value)
    ctx.new_path()


def wire(ctx, *points):
    ctx.move_to(*points[0])
    for point in points[1:]:
        ctx.line_to(*point)
    ctx.stroke()


def circle(ctx, x, y, filled=False):
    ctx.arc(x, y, 3 if filled else 5, 0, 2 * math.pi)
    if filled:
        ctx.fill()
    else:
        ctx.stroke()


def box(ctx, x, y, width, height, title):
    ctx.rectangle(x, y, width, height)
    ctx.stroke()
    label(ctx, x + width / 2, y + height / 2, title)


def latch():
    ctx = drawing(360, 232)
    for y, dy, inp in [(55, 1, "R"), (177, -1, "S")]:
        label(ctx, 22, y - dy * 15, inp)
        wire(ctx, (38, y - dy * 15), (133, y - dy * 15))
        ctx.move_to(122, y - 32)
        ctx.curve_to(177, y - 32, 192, y - 30, 218, y)
        ctx.curve_to(192, y + 30, 177, y + 32, 122, y + 32)
        ctx.curve_to(140, y + 8, 140, y - 8, 122, y - 32)
        ctx.stroke()
        circle(ctx, 223, y)
        wire(ctx, (228, y), (316, y))
        label(ctx, 335, y, "Q")
        if dy == -1:
            wire(ctx, (328, y - 11), (342, y - 11))
        circle(ctx, 260, y, True)
        wire(ctx, (260, y), (260, y + 25 * dy),
             (90, y + 83 * dy), (90, y + 107 * dy), (133, y + 107 * dy))
    ctx.get_target().write_to_png(str(ASSETS / "srlatch.png"))


def flip_flop():
    ctx = drawing(490, 180)
    for x in (74, 300):
        box(ctx, x, 12, 118, 102, "D latch")
        label(ctx, x + 17, 34, "D", 14)
        label(ctx, x + 100, 34, "Q", 14)
        label(ctx, x + 21, 94, "clk", 14)
    label(ctx, 21, 34, "D")
    label(ctx, 468, 34, "Q")
    wire(ctx, (39, 34), (74, 34))
    wire(ctx, (192, 34), (300, 34))
    wire(ctx, (418, 34), (450, 34))
    label(ctx, 21, 149, "clk")
    wire(ctx, (39, 149), (180, 149))
    circle(ctx, 57, 149, True)
    wire(ctx, (57, 149), (57, 94), (74, 94))
    wire(ctx, (180, 129), (220, 149), (180, 169), (180, 129))
    circle(ctx, 225, 149)
    wire(ctx, (230, 149), (275, 149), (275, 94), (300, 94))
    ctx.get_target().write_to_png(str(ASSETS / "dflipflop.png"))


def configurable():
    ctx = drawing(540, 180)
    box(ctx, 70, 18, 120, 144, "LUT")
    box(ctx, 250, 18, 100, 72, "Flip-flop")
    for i, caption in enumerate("ABCD"):
        y = 36 + i * 36
        label(ctx, 19, y, caption)
        wire(ctx, (35, y), (70, y))
    wire(ctx, (190, 90), (218, 90), (218, 54), (250, 54))
    wire(ctx, (350, 54), (395, 54))
    circle(ctx, 218, 90, True)
    wire(ctx, (218, 90), (218, 125), (395, 125))
    wire(ctx, (395, 24), (450, 60), (450, 120), (395, 156), (395, 24))
    label(ctx, 420, 90, "Mux", 14)
    wire(ctx, (450, 90), (482, 90))
    label(ctx, 510, 90, "Out")
    ctx.get_target().write_to_png(str(ASSETS / "configurablegate.png"))


def bitstreams():
    ctx = drawing(760, 174)
    a = "00101000011001100000"
    b = "10110001110100011001"
    result = "".join(str(int(x) & int(y)) for x, y in zip(a, b))
    for j, (name, bits) in enumerate([("A", a), ("B", b), ("A AND B", result)]):
        y = 28 + j * 57
        label(ctx, 49, y, name)
        for i, bit in enumerate(bits):
            x = 112 + i * 28
            ctx.set_source_rgb(*([0.85] * 3 if bit == "1" else [1] * 3))
            ctx.rectangle(x - 14, y - 18, 28, 36)
            ctx.fill_preserve()
            ctx.set_source_rgb(0, 0, 0)
            ctx.set_line_width(1)
            ctx.stroke()
            label(ctx, x, y, bit, 19)
        label(ctx, 707, y, f"{bits.count('1')} / 20", 18)
    ctx.get_target().write_to_png(str(ASSETS / "andstreams.png"))


if __name__ == "__main__":
    latch()
    flip_flop()
    configurable()
    bitstreams()
