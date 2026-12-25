"""Use the two portable reader programs to make the teapot and machining plates."""
import contextlib
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile

from PIL import Image, ImageDraw

from examples import write
from comparisons import comparison
from plates import ASSETS, GRAY, ICE, INK, LINE, RED, SAND, TEAL, WHITE, Plate


def pots(directory):
    subprocess.run([sys.executable, "teapot.py"], cwd=directory, check=True)
    with Image.open(directory / "pot3.ppm") as a, Image.open(directory / "pot24.ppm") as b:
        comparison("utah", [a, b], labels=["n = 3", "n = 24"])


def stock_view(part):
    """Parallel projection of the surviving cells; only paint exposed faces."""
    sheet = Image.new("RGB", (2160, 1320), WHITE)
    pen = ImageDraw.Draw(sheet)

    def project(x, y, z):
        return (1040 + 15*x + 4*y, 1070 + x - 4*y - 15*z)

    # Look towards the origin from +X, -Y, +Z. One unit step towards the
    # viewer increases x-y+z by one, so draw the faces in this order.
    faces = []
    for x, y, z in part:
        for side, neighbor in enumerate(((x+1, y, z), (x, y-1, z), (x, y, z+1))):
            if neighbor not in part:
                faces.append((x-y+z, x, y, z, side))
    for _, x, y, z, side in sorted(faces):
        base = project(x, y, z)
        a = project(x+1, y, z)
        b = project(x+1, y, z+1)
        c = project(x+1, y+1, z+1)
        d = project(x, y, z+1)
        if side == 0:
            pen.polygon([a, project(x+1, y+1, z), c, b], "#164854")
        elif side == 1:
            pen.polygon([base, a, b, d], "#39878a")
        else:
            pen.polygon([d, b, c, project(x, y+1, z+1)], "#9bd5c8")
    return sheet.resize((1080, 660), Image.Resampling.LANCZOS)


def carving(directory):
    with contextlib.chdir(directory):
        sys.path.insert(0, str(directory))
        try:
            mill = runpy.run_path("mill.py")
        finally:
            sys.path.pop(0)
    stages = [mill[k] for k in ("stock", "roof", "rough", "finish")]
    comparison("machining", list(map(stock_view, stages)), 2, [str(len(s)) for s in stages])


def trunnion():
    p = Plate(780, 286, field=True)

    def cutter(x, y):
        p.rect(x-28, 8, 56, 32, INK)
        p.poly((x-21, 40), (x+21, 40), (x+14, 58), (x-14, 58), fill=GRAY)
        p.path(f"M{x-9} 58V{y}a9 9 0 0 0 18 0V58", TEAL, 2, ICE)
        p.line((x, 61), (x, 254), color=RED, dash="5 6", width=2)

    # Schematic hole in a lug: the left panel is a face view, the right
    # a section through its bore, with the work held on the tilted table.
    p.rect(48, 239, 248, 19, GRAY)
    p.rect(79, 217, 186, 22, ICE, TEAL)
    p.path("M110 217V164a62 62 0 0 1 124 0V217Z", INK, 3, SAND)
    p.dot(172, 164, 37, WHITE, INK, 3)
    cutter(172, 93)
    p.dot(172, 102, 4, RED)
    p.path("M104 265Q158 293 241 267", TEAL)
    p.arrow((232, 270), (248, 265), TEAL, tip=10)
    p.text(264, 267, "C", 20, TEAL)
    p.path("M327 172A62 62 0 0 1 389 110", TEAL, 3)
    p.arrow((389, 110), (405, 110), TEAL)
    p.text(366, 153, "B", 24, TEAL)
    p.text(366, 182, "90°", 19, GRAY)
    p.rect(468, 32, 19, 232, GRAY)
    p.rect(487, 54, 22, 188, ICE, TEAL)
    p.rect(509, 99, 33, 99, SAND)
    p.rect(616, 99, 25, 99, SAND)
    cutter(579, 193)
    p.line((542, 211), (542, 247), color=GRAY, width=1.6)
    p.line((616, 211), (616, 247), color=GRAY, width=1.6)
    p.arrow((575, 234), (542, 234), GRAY, tip=9)
    p.arrow((583, 234), (616, 234), GRAY, tip=9)
    p.arrow((706, 91), (706, 199), TEAL)
    p.text(706, 67, "−Z", 20, TEAL)
    p.save("trunnion")


def ball_tool():
    p = Plate(750, 236, field=True)
    p.path("M22 208H305V144H156V191H22Z", INK, 2, SAND)
    p.path("M28 13V80a80 80 0 0 0 160 0V13", TEAL, 3, ICE)
    p.line((108, 13), (108, 198), color=GRAY, dash="5 5", width=1.8)
    p.line((108, 80), (156, 80), (156, 144), (108, 80), color=INK)
    p.line((146, 80), (146, 90), (156, 90), width=1.6)
    p.text(132, 60, 3)
    p.text(172, 108, 4)
    p.text(113, 120, 5)
    p.dot(108, 80, 5, WHITE, TEAL)
    p.dot(156, 144, 5, RED)
    p.line((342, 22), (342, 212), color=LINE, width=1.5)
    p.path("M375 180Q375 180 385 180H723V211H375Z", INK, 2, SAND)
    p.path("M485 180A100 100 0 0 0 545 160A100 100 0 0 0 605 180",
           RED, 2.8, SAND)
    for x in (485, 605):
        p.path(f"M{x-100} 80a100 100 0 0 0 200 0", TEAL, 2.5, dash="6 4")
        p.line((x, 28), (x, 80), (545, 160), color=GRAY, width=2)
        p.dot(x, 80, 5, WHITE, TEAL)
    p.arrow((529, 38), (485, 38), INK, tip=9)
    p.arrow((561, 38), (605, 38), INK, tip=9)
    p.text(545, 38, "s")
    p.text(495, 121, "R")
    p.line((545, 80), (545, 180), color=RED, width=1.8, dash="3 4")
    p.dot(545, 160, 4, RED)
    p.text(545, 204, "h", 21, RED)
    p.save("ball-tool")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        write(root)
        pots(root / "3")
        carving(root / "6")
    trunnion()
    ball_tool()
