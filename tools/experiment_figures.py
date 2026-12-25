"""Reproduce the standalone experiments without running them in the chapter demos."""
import contextlib
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile

from PIL import Image, ImageDraw, ImageFont, ImageOps

from examples import write
from comparisons import comparison
from plates import ASSETS, ROOT, GRAY, INK, LINE, RED, SAND, TEAL, WHITE, Plate


def graph(name, width, height, seconds, time_ticks, bins, frequency_ticks):
    """Label the actual PGM columns by window center and the rows by FFT bin."""
    sheet = Image.new("RGB", (width, height), WHITE)
    pen = ImageDraw.Draw(sheet)
    font = ImageFont.truetype(ROOT / "fonts/IBMPlexSans-SemiBold.otf", 40)
    left, top, right, bottom = 132, 32, width - 58, height - 76
    with Image.open(name + ".pgm") as raw:
        plot = raw.crop((0, raw.height - bins, raw.width, raw.height))
    start = (2047 / 2 - 512 / 2) / 44100
    x_scale = (right - left) / seconds
    size = round(plot.width * 512 / 44100 * x_scale), bottom - top
    plot = plot.resize(size, Image.Resampling.NEAREST)
    plot = ImageOps.colorize(plot, INK, WHITE, mid=TEAL, midpoint=80)
    sheet.paste(plot, (left + round(start * x_scale), top))
    pen.line((left, top, left, bottom, right, bottom), LINE, 3)
    for t in time_ticks:
        x = left + t * x_scale
        pen.line((x, bottom, x, bottom + 12), GRAY, 3)
        pen.text((x, bottom + 26), str(t), TEAL, font, anchor="mt")
    for hz in frequency_ticks:
        y = bottom - (hz * 2048 / 44100 + 0.5) * (bottom - top) / bins
        pen.line((left - 12, y, left, y), GRAY, 3)
        pen.text((left - 22, y), str(hz), GRAY, font, anchor="rm")
    return sheet


def sound():
    for name in ("twinkle", "synth"):
        with open(name + ".raw", "wb") as stream:
            subprocess.run([sys.executable, name + ".py"], stdout=stream, check=True)
    command = [sys.executable, "spectrogram.py"]
    subprocess.run([*command, "twinkle.raw", "synth.raw"], check=True)
    subprocess.run(command, check=True)
    song = graph("twinkle", 1920, 400, 7.5, [*range(8), 7.5], 56, [0, 440, 880, 1200])
    synth = graph("synth", 1920, 552, 12, range(13), 140, [0, 440, 880, 1320, 2200, 3000])
    pair = Image.new("RGB", (1920, 990), WHITE)
    pair.paste(song)
    pair.paste(synth, (0, 438))
    pair.save(ASSETS / "spectrogram.png")
    vowels = graph("vowels", 1440, 620, 2, [0, 0.5, 1, 1.5, 2], 140, range(0, 3001, 600))
    vowels.save(ASSETS / "vowels.png")


def postcards():
    original = runpy.run_path("postcard.py")["picture"]
    sheet = [Image.frombytes("L", (144, 96), b"".join(map(bytes, original)))]
    sizes = [len(original)*len(original[0])]
    for step in (20, 96):
        with Image.open(f"sun{step}.pgm") as copy:
            sheet.append(copy.copy())
            sizes.append(Path(f"sun{step}.sp1").stat().st_size)
    comparison("postcard", [im.resize((576, 384), Image.Resampling.NEAREST) for im in sheet],
               labels=[f"{size} B" for size in sizes])


def road():
    p = Plate(640, 216, field=True)
    a, b = 40, 600
    unit = (b - a) / 10
    p.rect(a + unit, 29, 4 * unit, 48, SAND, "none")
    for i in range(11):
        x = a + unit * i
        p.line((x, 30), (x, 177), color=LINE, dash="4 6", width=1.5)
        p.text(x, 201, str(i), 18, GRAY)
    for distance, y, source, direction, color in [
            (5, 37, a, 1, TEAL), (9, 69, b, -1, RED),
            (3, 153, a, 1, TEAL), (7, 153, b, -1, RED)]:
        target = source + direction * distance * unit
        p.arrow((source, y), (target, y), color=color, width=4)
        p.text((source + target) / 2, y + (19 if y == 69 else -21), str(distance), 20, color)
    for x, name in [(a, "A"), (b, "B")]:
        p.line((x, 30), (x, 161), width=3)
        p.text(x + (19 if x == b else -19), 99, name, 22)
    p.dot(a + 3 * unit, 153, 7, INK)
    p.save("pseudorange")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        write(root)
        with contextlib.chdir(root / "2"):
            sound()
        with contextlib.chdir(root / "3"):
            postcards()
    road()
