"""Use the printed examples themselves as the input to the illustrations."""
from pathlib import Path
import re


SRC = Path(__file__).resolve().parents[1] / "src"
PROGRAM = re.compile(r"^// program: ([a-z_]+\.py)\n```python\n(.*?)^```$", re.M | re.S)


def chapter(number):
    source, = SRC.glob(f"{number}-*.typ")
    return source.read_text(encoding="utf-8")


def project(label):
    """A level-two companion workshop, including its subsections."""
    source = (SRC / "projects.typ").read_text(encoding="utf-8")
    _, rest = source.split(f"<{label}>\n")
    return rest.partition("\n== ")[0]


def expanded(number):
    """Put companion listings back at their assembly points, not in the book."""
    return re.sub(r"^// example: ([a-z0-9-]+)$", lambda m: project(m[1]), chapter(number), flags=re.M)


def python_blocks(source):
    return re.findall(r"^```python\n(.*?)^```", source, re.M | re.S)


def listings(number):
    return python_blocks(expanded(number))


def split_experiment(number, *labels):
    """Extract whole level-two lessons, including subsections and the final lesson."""
    # Named, standalone programs don't change the checkpoint positions.
    source = PROGRAM.sub("", expanded(number))
    lessons = []
    for label in labels:
        before, tail = source.split(f"<{label}>\n")
        section, _, after = tail.partition("\n== ")
        lessons.append(python_blocks(section))
        source = before + after
    return python_blocks(source), *lessons


def fences(number, language):
    blocks = re.findall(r"^```([^\n]*)\n(.*?)^```$", expanded(number), re.M | re.S)
    return [body for tag, body in blocks if tag == language]


def pyramid_obj():
    return next(b for b in fences(3, "") if b.startswith("v "))
