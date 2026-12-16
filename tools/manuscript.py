"""Use the printed examples themselves as the input to the illustrations."""
from pathlib import Path
import re


SRC = Path(__file__).resolve().parents[1] / "src"


def chapter(number):
    source, = SRC.glob(f"{number}-*.typ")
    return source.read_text(encoding="utf-8")


def listings(number):
    return re.findall(r"^```python\n(.*?)^```", chapter(number), re.M | re.S)


def fences(number, language):
    blocks = re.findall(r"^```([^\n]*)\n(.*?)^```$", chapter(number), re.M | re.S)
    return [body for tag, body in blocks if tag == language]


def pyramid_obj():
    return next(b for b in fences(3, "") if b.startswith("v "))
