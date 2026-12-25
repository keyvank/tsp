"""Drawing primitives shared by the engineering plates in The Super Programmer.

All sizes are in drawing units. Text is outlined from the bundled IBM Plex
faces so an SVG looks the same in print and in a browser on another machine.
"""
from functools import cache
from html import escape
import json
from math import hypot, sin, cos, pi
from pathlib import Path

from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "src/assets"
PALETTE = json.loads((ASSETS.parent / "visuals.json").read_text())["palette"]
INK, TEAL, RED, WHITE = (PALETTE[k] for k in ("ink", "teal", "rust", "paper"))
GRAY, LINE, ICE, SAND = (PALETTE[k] for k in ("slate", "line", "tint", "sand"))
GRID, WASH, SIGNAL, COPPER = (PALETTE[k] for k in ("grid", "wash", "signal", "copper"))


@cache
def face(mono):
    family = "Mono" if mono else "Sans"
    font = TTFont(ROOT / f"fonts/IBMPlex{family}-SemiBold.otf")
    return font.getGlyphSet(), font.getBestCmap(), font["head"].unitsPerEm


@cache
def letter(ch, mono):
    glyphs, cmap, _ = face(mono)
    pen = SVGPathPen(glyphs)
    if ch == "ᵢ":
        glyph = glyphs[cmap[ord("i")]]
        glyph.draw(TransformPen(pen, (.75,0,0,.75,0,-140)))
        return int(glyph.width*.75), pen.getCommands()
    glyph = glyphs[cmap[ord(ch)]]
    glyph.draw(pen)
    return glyph.width, pen.getCommands()


def num(x):
    return f"{x:.2f}".rstrip("0").rstrip(".")


def xy(pt):
    return " ".join(map(num, pt))


class Plate:
    def __init__(self, width, height, *, field=False):
        self.width, self.height = width, height
        self.elements = []
        self.add = self.elements.append
        self.defs = {}
        if field:
            self.field()

    def field(self):
        """A low-contrast drafting grid behind assemblies, never behind plotted data."""
        self.add('<g>')
        self.rect(0, 0, self.width, self.height, WASH, "none", radius=7)
        dots = "".join(f"M{x} {y}h.1" for x in range(14, self.width-8, 24)
                       for y in range(14, self.height-8, 24))
        self.path(dots, LINE, 2)
        self.add('</g>')

    def divide(self, x, y=12, end=None):
        self.line((x, y), (x, end or self.height-y), color=LINE, width=1.6)

    def joint(self, x, y, color=TEAL, r=6):
        self.dot(x, y, r+2, WHITE)
        self.dot(x, y, r, color)

    def panel(self, x, y, w, h, fill=ICE, stroke=TEAL):
        """Functional block with a keyed edge, also distinguishable in grayscale."""
        self.rect(x, y, w, h, fill, stroke, width=1.7, radius=5)
        self.line((x+1, y+7), (x+1, y+h-7), color=stroke, width=4)

    def save(self, name):
        w, h = self.width, self.height
        defs = "".join(self.defs.values())
        svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}"'
               f' viewBox="0 0 {w} {h}" xmlns:xlink="http://www.w3.org/1999/xlink"'
               ' stroke-linejoin="round" stroke-linecap="round">',
               f"<defs>{defs}</defs>", *self.elements, "</svg>"]
        (ASSETS / (name + ".svg")).write_text("\n".join(svg) + "\n")

    def path(self, d, color=INK, width=2.7, fill="none", dash=""):
        dots = f' stroke-dasharray="{dash}"' if dash else ""
        self.add(f'<path d="{d}" stroke="{color}" stroke-width="{width}"'
                 f' fill="{fill}"{dots}/>')

    def line(self, *pts, **kwargs):
        self.path("M" + " ".join(map(xy, pts)), **kwargs)

    def poly(self, *pts, fill=ICE, **kwargs):
        self.path("M" + " ".join(map(xy, pts)) + "Z", fill=fill, **kwargs)

    def dot(self, x, y, r=4.5, fill=INK, color="none", width=2.5):
        self.add(f'<circle cx="{num(x)}" cy="{num(y)}" r="{num(r)}"'
                 f' fill="{fill}" stroke="{color}" stroke-width="{width}"/>')

    def rect(self, x, y, w, h, fill=WHITE, color=INK, width=2.5, radius=0):
        self.add(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{radius}"'
                 f' fill="{fill}" stroke="{color}" stroke-width="{width}"/>')

    def arrow(self, a, b, color=TEAL, width=2.7, tip=12, dash=""):
        x, y = b
        dx, dy = x - a[0], y - a[1]
        k = tip / hypot(dx, dy)
        dx, dy = dx * k, dy * k
        self.line(a, (x - dx * 0.6, y - dy * 0.6), color=color, width=width, dash=dash)
        self.poly(b, (x - dx - dy * 0.4, y - dy + dx * 0.4),
                  (x - dx + dy * 0.4, y - dy - dx * 0.4), color=color, width=1, fill=color)

    def text(self, x, y, s, size=21, color=INK, align="middle", mono=False):
        s = str(s)
        scale = size / face(mono)[2]
        letters = [letter(ch, mono) for ch in s]
        w = sum(pair[0] for pair in letters)
        x -= {"middle": 0.5, "start": 0, "end": 1}[align] * w * scale
        self.add(f'<g fill="{color}" aria-label="{escape(s)}"'
                 f' transform="translate({num(x)} {num(y + size * .35)}) scale({scale} -{scale})">')
        dx = 0
        for ch, (advance, d) in zip(s, letters):
            if d:
                key = f"g{int(mono)}-{ord(ch)}"
                self.defs[key] = f'<path id="{key}" d="{d}"/>'
                self.add(f'<use x="{dx}" xlink:href="#{key}"/>')
            dx += advance
        self.add("</g>")

    def part(self, a, b, kind, color=INK, scale=1):
        """A discrete part inserted into a straight wire, from a to b."""
        dx, dy = b[0] - a[0], b[1] - a[1]
        length = hypot(dx, dy)
        c, s = dx / length, dy / length

        def pt(x, y=0):
            return (a[0] + dx/2 + scale*(x*c - y*s),
                    a[1] + dy/2 + scale*(x*s + y*c))

        k = dict(color=color)
        side = {"R": 30, "L": 32, "C": 6, "cell": 6, "D": 13, "LED": 13}[kind]
        self.line(a, pt(-side), **k)
        self.line(pt(side), b, **k)
        # Preserve the wires as one continuous ink network. Use spot colour for
        # the component itself, never a tint change to indicate connectivity.
        if color == INK:
            color = RED if kind in ("cell", "D", "LED") else TEAL
        k = dict(color=color, width=3.5)
        if kind in ("C", "cell"):
            for x in [-side, side]:
                big = kind == "C" or x < 0
                h = 19 if big else 10
                self.line(pt(x, -h), pt(x, h), width=4 if big else 5, color=color)
        if kind == "R":
            self.line(pt(-30), *[pt(-25 + 10*i, 10*(-1)**i)
                                 for i in range(6)], pt(30), **k)
        if kind == "L":
            self.line(*[pt(-24+16*i-8*cos(pi*j/20), -12*sin(pi*j/20))
                        for i in range(4) for j in range(21)], **k)
        if kind in ("D", "LED"):
            self.poly(pt(-13, -15), pt(-13, 15), pt(13), fill=color, **k)
            self.line(pt(13, -15), pt(13, 15), **k)
            if kind == "LED":
                for x in (-7, 7):
                    self.arrow(pt(x, -20), pt(x-13, -35), RED, tip=8)

    def ground(self, x, y):
        self.line((x, y), (x, y+12))
        for i in range(3):
            w = 16 - i * 6
            self.line((x-w, y+12+i*6), (x+w, y+12+i*6))

    def npn(self, x, y, sign=1):
        """Base (x-55,y), collector (x,y-50), emitter (x,y+50)."""
        u = x - sign*31
        self.line((x-sign*55, y), (u, y))
        self.line((u, y-24), (u, y+24), width=5, color=TEAL)
        self.line((u, y-10), (x, y-32), (x, y-50))
        self.arrow((u, y+10), (x, y+32), color=INK)
        self.line((x, y+32), (x, y+50))


def plot(name, traces, ticks, end, unit="Time (s)", height=218, start=0, samples=()):
    """Make aligned plots: each panel has its own vertical scale and key."""
    w, head = 760, 48
    dy = height + head + 24
    plate = Plate(w, dy * len(traces) + 60)
    for i, (ys, curves) in enumerate(traces):
        top = head + i*dy

        def X(v):
            return 65 + (v-start) / (end-start) * (w - 92)

        def Y(v):
            return top + height * (ys[-1] - v) / (ys[-1] - ys[0])

        plate.rect(X(start), top, X(end) - X(start), height, WASH, "none")
        for y in ys:
            plate.line((X(start), Y(y)), (X(end), Y(y)), width=1.5,
                       color=GRAY if y == 0 else LINE)
            plate.text(52, Y(y), f"{y:g}".replace("-", "−"), 17.5, GRAY, align="end")
        for x in ticks:
            plate.line((X(x), top), (X(x), top + height), width=1.4, color=LINE, dash="2 6")
            plate.line((X(x), top + height), (X(x), top + height+6), width=1.5, color=GRAY)
            if i == len(traces) - 1:
                plate.text(X(x), top + height + 26, f"{x:g}", 18, GRAY)
        key = 65
        for label, series, color, dash in curves:
            style = dict(color=color, width=3.8, dash=dash)
            plate.line((key, top - 24), (key + 38, top - 24), **style)
            plate.text(key+51, top-24, label, 21, color, align="start")
            key += 89 + sum(letter(ch, False)[0] for ch in label)*21/1000
            values = list(series)
            points = [(X(start+(end-start)*j/(len(values)-1)), Y(v))
                      for j, v in enumerate(values) if v is not None]
            if len(curves) == 1 and ys[0] <= 0 <= ys[-1]:
                plate.poly((points[0][0], Y(0)), *points, (points[-1][0], Y(0)),
                           fill=ICE, color="none")
            plate.line(*points, **style)
        for x, y in samples:
            plate.dot(X(x), Y(y), 6.5, INK, WHITE, 2.2)
    plate.text(w/2, plate.height - 19, unit, 20, INK)
    plate.save(name)
