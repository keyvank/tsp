"""Use the printed examples themselves as the input to the illustrations."""
from pathlib import Path
import re


SRC = Path(__file__).resolve().parents[1] / "src"


def chapter(number):
    source, = SRC.glob(f"{number}-*.typ")
    return source.read_text(encoding="utf-8")


def listings(number):
    return re.findall(r"^```python\n(.*?)^```", chapter(number), re.M | re.S)
