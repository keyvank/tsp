"""Render See! from the Markdown examples. Requires Pillow and DejaVu Sans."""
import argparse
import contextlib
from math import cos, radians, sin
from pathlib import Path
import re
import tempfile

from PIL import Image, ImageDraw, ImageFont


SRC = Path(__file__).resolve().parents[1] / "src"


def snippets(name):
    source = (SRC / name).read_text(encoding="utf-8")
    return re.findall(r"^```python=\n(.*?)^```", source, re.S | re.M)


def assemble():
    """Append methods where a listing reopens a class with '# ...'."""
    namespace = {}
    for block in snippets("2-hear.md"):
        if block.startswith("import cmath"):
            exec(block, namespace)
        if block.startswith("def ifft("):
            exec(block.split("\n\n\nres =")[0], namespace)
    for block in snippets("3-see.md"):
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


def diagrams():
    """Make monochrome geometry sketches at four times the printed size."""
    for kind in ("barycentric", "lambertian"):
        page = Image.new("RGB", (1920, 1000), "white")
        pen = ImageDraw.Draw(page)
        font = ImageFont.truetype("DejaVuSans.ttf", 78)

        def line(*points):
            pen.line(points, fill="black", width=7, joint="curve")

        def text(x, y, value):
            pen.text((x, y), value, anchor="mm", fill="black", font=font)

        if kind == "barycentric":
            a, b, c, p = (930, 110), (120, 860), (1770, 860), (1010, 610)
            for corner, other, shade, label in [
                (b, c, 235, "u"), (c, a, 195, "v"), (a, b, 255, "w")
            ]:
                pen.polygon([corner, other, p], fill=(shade,) * 3)
                x, y = zip(corner, other, p)
                text(sum(x) / 3, sum(y) / 3, label)
            line(a, b, c, a)
            for corner in [a, b, c]:
                line(corner, p)
            text(930, 52, "A")
            text(80, 915, "B")
            text(1820, 915, "C")
            text(1010, 675, "P")
        else:
            line((100, 800), (1820, 800))
            pen.ellipse((230, 60, 350, 180), outline="black", width=8)
            for angle in range(0, 360, 45):
                dx, dy = cos(radians(angle)), sin(radians(angle))
                line((290 + 78 * dx, 120 + 78 * dy),
                     (290 + 107 * dx, 120 + 107 * dy))
            for x, label in [(545, "Brighter"), (1460, "Darker")]:
                line((x, 800), (x, 310))
                line((x - 20, 350), (x, 310), (x + 20, 350))
                text(x + 54, 410, "n")
                for i in range(0, 90, 3):
                    line(*[(x + (290 - x) * j / 100, 800 - 6.8 * j)
                           for j in (i, i + 1.5)])
                text(x, 900, label)
        page.save(SRC / "assets" / f"{kind}.png")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", nargs="+", help="PPM stems to save as PNG")
    args = parser.parse_args()
    diagrams()
    with tempfile.TemporaryDirectory() as working_dir:
        with contextlib.chdir(working_dir):
            for block, _ in assemble():
                if block.startswith("def color_of") and "Always return red" in block:
                    assert Path("output.ppm").stat().st_size == 1440015
            pair = Image.new("RGB", (1610, 600), "white")
            for x, name in [(0, "skewed"), (810, "sphere")]:
                with Image.open(name + ".ppm") as im:
                    pair.paste(im, (x, 0))
            if not args.only or "aspect" in args.only:
                pair.save(SRC / "assets/aspect.png")
            if not args.only or "cubes" in args.only:
                pair = Image.new("RGB", (1610, 600), "white")
                with Image.open("traced.ppm") as im:
                    pair.paste(im.resize((800, 600)), (0, 0))
                with Image.open("cube.ppm") as im:
                    pair.paste(im, (810, 0))
                pair.save(SRC / "assets/cubes.png")
            for path in sorted(Path(".").glob("*.ppm")):
                stem = {"triangle": "sierpinski", "snow": "koch"}.get(
                    path.stem, path.stem
                )
                if args.only and stem not in args.only:
                    continue
                if f"assets/{stem}.png" in (SRC / "3-see.md").read_text():
                    with Image.open(path) as im:
                        print(stem, im.size)
                        im.save(SRC / "assets" / f"{stem}.png")


if __name__ == "__main__":
    main()
