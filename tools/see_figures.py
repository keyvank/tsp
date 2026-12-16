"""Render See! from its own Python examples."""
import argparse
import contextlib
import math
from math import cos, radians, sin
from pathlib import Path
import re
import tempfile

from PIL import Image
from manuscript import SRC, chapter, listings, pyramid_obj
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY, plot


def assemble():
    """Append methods where a listing reopens a class with '# ...'."""
    namespace = {}
    for block in listings(2):
        if block.startswith("import cmath"):
            exec(block, namespace)
        if block.startswith("def ifft("):
            exec(block.split("\n\n\nres =")[0], namespace)
    for block in listings(3):
        if block.startswith("for i in range(20):"):
            continue  # The FFmpeg frames are not illustrations.
        extension = re.search(r"^class (\w+)(?:\(\w+\))?:\n    # \.\.\.\n",
                              block, re.M)
        if extension:
            name = extension[1]
            original = namespace[name]
            start = extension.start()
            body = re.match(r"class .+?:\n(?:[ \t].*\n|\n)+", block[start:])
            end = start + body.end()
            exec(block[:end], namespace)
            for key, value in vars(namespace[name]).items():
                if key not in {"__module__", "__doc__", "__dict__", "__weakref__"}:
                    setattr(original, key, value)
            namespace[name] = original
            exec(block[end:], namespace)
        else:
            exec(block, namespace)
        yield block, namespace


def print_samples(block, env):
    """Re-sample continuous scenes at print resolution with the same functions.

    The filtered pixels, line drawings and intentionally small test images
    are discrete results, so those stay exactly as the examples wrote them.
    """
    render, save = env.get("render"), env.get("save_ppm")
    if '"pyramid.ppm"' in block:
        lines = pyramid_obj().splitlines()
        lines[4] = "v 0.8 1 0"
        moved = env["read_obj"](lines)
        save(env["rasterize"](moved, env["portrait"], env["lit"], 560, 560),
             "moved.ppm")
    if '"reflection.ppm"' in block:
        # Compare the same camera and light with two features switched off.
        original = env["env"]
        lamp = env["lamp"]
        for key, name in [("PointLight", "diffuse"), ("ShadowLight", "shadow")]:
            light = env[key](lamp.pos, lamp.col)
            scene = env["Environment"](env["objects"], [env["ambient"], light])
            scene.mirror = 0
            env["env"] = scene
            save(render(env["color_of"]), name + ".ppm")
        env["env"] = original
    for name in ("waves", "mandelbrot", "gradient", "checker", "reflection", "soft"):
        if f'"{name}.ppm"' in block:
            w, h = {"gradient": (1600,240), "soft": (960,720)}.get(name, (1200,900))
            if name == "soft":
                env["random"].seed(42)
            save(render(env["color_of"], w, h), name+".ppm")
    if '"textured.ppm"' in block:
        rows = env["rasterize"](env["cube"],env["matrix"],env["textured"],1200,900)
        save(rows, "textured.ppm")
        # Compare interpolation on exactly the same projected face.
        original = env["textured"]

        def affine(tri, weights, distances):
            return original(tri, weights, [1, 1, 1])

        pair = Image.new("RGB", (1610, 600), "white")
        for i, paint in enumerate([affine, original]):
            save(env["rasterize"](env["cube"], env["matrix"], paint), "view.ppm")
            with Image.open("view.ppm") as im:
                pair.paste(im, (810*i, 0))
        pair.save(SRC / "assets" / "perspective.png")
    if '"mandelbrot.ppm"' in block:
        # Keep the location of the zoom from the manuscript.
        x, y = env["center_x"], env["center_y"]
        env.update(center_x=-0.5, center_y=0, size=3.5)
        save(render(env["color_of"], 800, 600), "whole.ppm")
        from PIL import ImageDraw
        pair = Image.new("RGB", (1610, 600), "white")
        with Image.open("whole.ppm") as im:
            pair.paste(im)
        with Image.open("mandelbrot.ppm") as im:
            pair.paste(im.resize((800,600)), (810,0))
        cx, cy = 400 + (x+.5)*800/3.5, 300-y*800/3.5
        pen = ImageDraw.Draw(pair)
        for radius, color in [(18, "white"), (14, "black"), (10, "white")]:
            pen.ellipse((cx-radius, cy-radius, cx+radius, cy+radius), outline=color, width=4)
        pair.save(SRC / "assets" / "whole-set.png")
        env.update(center_x=x, center_y=y, size=.000001)


def diagrams():
    p = Plate(640, 320)
    p.dot(389,140,125,ICE,TEAL)
    p.arrow((46,215),(609,215),INK)
    p.line((289,215),(389,140),(389,215),color=RED)
    p.line((389,201),(375,201),(375,215),color=RED)
    p.dot(389,140,5)
    p.text(389,113,"Center")
    p.text(324,151,"5",21,RED)
    p.text(409,176,"3",21,RED)
    for x in [46,289,389,489]:
        p.dot(x,215,5)
    p.text(46,189,"Eye")
    p.text(339,237,"4")
    p.text(439,237,"4")
    p.line((46,233),(46,275),(389,275),(389,258),color=GRAY)
    p.text(218,297,"tca",22,mono=True)
    p.save("chord")

    # Capture the segments from the same functions, not a tracing of the PNG.
    # Single-pixel edges in the two fractals were too faint on paper.
    blocks = listings(3)
    scope = dict(math=math, save_ppm=lambda *_: None)
    for prefix in ("class Color:", "class Vec2D:", "black = Color"):
        block = next(b for b in blocks if b.startswith(prefix))
        exec(block.split("\nrows = paper")[0], scope)
    for prefix, name, width, height, stroke in [
            ("black = Color", "lines", 600, 600, 2.4),
            ("def middle(", "sierpinski", 960, 840, 1.8),
            ("def point(z)", "koch", 960, 960, 3.2)]:
        page = Plate(width, height)

        def segment(rows, a, b):
            page.line((a.x, a.y), (b.x, b.y), width=stroke, color=INK)

        scope["draw_line"] = segment
        code = next(b for b in blocks if b.startswith(prefix))
        if name == "lines":
            code = code[code.index("rows = paper"):]
        exec(code, scope)
        page.save(name)

    p = Plate(520, 325)
    a, b, c, point = (251, 45), (34, 282), (486, 282), (277, 207)
    for left, right, shade, label in [
            (b, c, ICE, "u"), (c, a, SAND, "v"), (a, b, WHITE, "w")]:
        p.poly(left, right, point, fill=shade)
        xs, ys = zip(left, right, point)
        p.text(sum(xs)/3, sum(ys)/3, label, 23)
    for (x,y), label, dy in [(a,"A",-25), (b,"B",23), (c,"C",23), (point,"P",23)]:
        p.dot(x, y, 5, TEAL)
        p.text(x, y+dy, label, 21, TEAL)
    p.save("barycentric")

    p = Plate(600, 310)
    p.line((20, 256), (580, 256))
    for x, label in [(165, "Brighter"), (505, "Darker")]:
        p.arrow((x, 256), (x, 85))
        p.text(x+20, 112, "n", color=TEAL)
        p.line((x, 256), (80, 50), dash="6 6", color=RED)
        p.text(x, 285, label)
    p.dot(80, 50, 20, SAND, RED)
    for angle in range(0, 360, 45):
        dx, dy = cos(radians(angle)), sin(radians(angle))
        p.line((80+26*dx, 50+26*dy), (80+36*dx, 50+36*dy), color=RED)
    p.save("lambertian")

    p = Plate(500, 324)
    p.arrow((35, 162), (468, 162), GRAY, width=1.6)
    p.arrow((250, 300), (250, 21), GRAY, width=1.6)
    for i, t in enumerate(["1","i","−1","−i"]):
        x, y = cos(radians(i*90)), -sin(radians(i*90))
        p.dot(250+119*x, 162+119*y, 6, TEAL)
        p.text(250+139*x-21, 162+120*y+20*x, t, 22)
        p.path(f"M{250+97*x} {162+97*y}a97 97 0 0 0 {97*(y-x)} {-97*(x+y)}",
               RED, width=1.7)
        p.arrow((250+97*y+20*x,162-97*x+20*y),(250+97*y,162-97*x),RED)
    p.save("imagrotate")

    p = Plate(590, 325)
    p.dot(128, 150, 88, ICE, TEAL)
    p.text(125, 151, "Object")
    for x, y in [(41, 301), (128, 238), (203, 196), (216, 147), (239, 18)]:
        p.arrow((537, 261), (x,y), RED if x in (41,239) else INK,
                dash="4 6" if x in (41,239) else "")
    p.line((374, 299), (424, 124), width=5, color=TEAL)
    p.text(468, 116, "Image", color=TEAL)
    p.dot(537, 261, 10, INK)
    p.text(538, 298, "Eye")
    p.save("rtc")

    p = Plate(570, 360)
    def pos(x, y):
        return (68+42*x+11*y, 290-38*y)
    for i in range(7):
        p.line(pos(0,i), pos(6,i), color=LINE, width=2)
        p.line(pos(i,0), pos(i,6), color=LINE, width=2)
    p.arrow(pos(0,0), pos(6,0))
    p.arrow(pos(0,0), pos(0,6))
    p.text(197, 316, "R", color=TEAL)
    p.text(72, 179, "U", color=TEAL)
    p.text(50, 314, "LD")
    p.dot(*pos(.5,.5), 6, RED)
    p.text(143, 251, "Pixel", 18, RED)
    p.arrow((484,301), pos(3,3), INK)
    p.dot(484,301,7)
    p.text(518, 301, "E")
    p.text(198, 162, "C")
    p.arrow(pos(3,3), (227, 26), GRAY, dash="5 6")
    p.text(275, 29, "Up")
    p.arrow(pos(3,3), (451,176), GRAY, dash="5 6")
    p.text(504, 176, "EC × Up", 19)
    p.save("eye")

    # Stockman & Sharpe 2° fundamentals, every fifth row. See tools/data.
    data = (Path(__file__).parent / "data/cones.csv").read_text().splitlines()[1:]
    nm, l, m, s = zip(*(map(float,row.split(",")) for row in data))
    plot("trichromacy", [([0, .25, .5, .75, 1], [
        ("S", s, "#315aa2", "3 5"), ("M", m, TEAL, "8 5"), ("L", l, RED, "")])],
         range(400, 731, 50), nm[-1], "Wavelength (nm)", start=nm[0])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", nargs="+", help="PPM stems to save as PNG")
    args = parser.parse_args()
    diagrams()
    if args.only == ["diagrams"]:
        return
    with tempfile.TemporaryDirectory() as working_dir:
        with contextlib.chdir(working_dir):
            Path("pyramid.obj").write_text(pyramid_obj())
            for block, env in assemble():
                if block.startswith("def color_of") and "Always return red" in block:
                    assert Path("output.ppm").stat().st_size == 1440015
                print_samples(block, env)
            pair = Image.new("RGB", (1610, 600), "white")
            for x, name in [(0, "skewed"), (810, "sphere")]:
                with Image.open(name + ".ppm") as im:
                    pair.paste(im, (x, 0))
            if not args.only or "aspect" in args.only:
                pair.save(SRC / "assets/aspect.png")
            if not args.only or "lighting" in args.only:
                sheet = Image.new("RGB", (2040, 360), "white")
                for i, stage in enumerate(("checker", "diffuse", "shadow", "reflection", "soft")):
                    with Image.open(stage + ".ppm") as im:
                        crop = im.resize((800, 600)).crop((178, 160, 578, 520))
                        sheet.paste(crop, (410 * i, 0))
                sheet.save(SRC / "assets/lighting.png")
            if not args.only or "cubes" in args.only:
                pair = Image.new("RGB", (1610, 600), "white")
                with Image.open("traced.ppm") as im:
                    pair.paste(im.resize((800, 600)), (0, 0))
                with Image.open("cube.ppm") as im:
                    pair.paste(im, (810, 0))
                pair.save(SRC / "assets/cubes.png")
            for name, stems in [("filled", ("filled", "weights")),
                                ("balls", ("ball0", "ball1", "ball2")),
                                ("pyramids", ("pyramid", "moved"))]:
                if args.only and name not in args.only:
                    continue
                with Image.open(stems[0] + ".ppm") as im:
                    w, h = im.size
                strip = Image.new("RGB", (len(stems)*w, h), "white")
                for i, stem in enumerate(stems):
                    with Image.open(stem + ".ppm") as im:
                        strip.paste(im, (w*i, 0))
                strip.save(SRC / "assets" / f"{name}.png")
            for path in sorted(Path(".").glob("*.ppm")):
                if path.stem == "filled":
                    continue  # This is now half of a comparison.
                stem = {"triangle": "sierpinski", "snow": "koch"}.get(
                    path.stem, path.stem
                )
                if args.only and stem not in args.only:
                    continue
                if f'"{stem}.png"' in chapter(3):
                    with Image.open(path) as im:
                        print(stem, im.size)
                        if stem == "stairs":
                            im = im.resize((1152, 960), Image.Resampling.NEAREST)
                        im.save(SRC / "assets" / f"{stem}.png")


if __name__ == "__main__":
    main()
