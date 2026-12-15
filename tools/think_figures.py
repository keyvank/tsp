"""Train the network in Think! and draw both heads. Pillow and DejaVu Sans."""
from pathlib import Path
import re

from PIL import Image, ImageDraw, ImageFont


SRC = Path(__file__).resolve().parents[1] / "src"


def train():
    """Run the chapter in order, inserting the # ... methods in Tensor."""
    source = (SRC / "4-think.md").read_text(encoding="utf-8")
    snippets = re.findall(r"^```python=\n(.*?)^```", source, re.M | re.S)
    namespace = {}
    for block in snippets:
        if block.startswith("class Tensor:\n    # ..."):
            tensor = namespace["Tensor"]
            exec(block, namespace)
            for name, value in vars(namespace["Tensor"]).items():
                if name not in ("__dict__", "__weakref__", "__module__", "__doc__"):
                    setattr(tensor, name, value)
            namespace["Tensor"] = tensor
        else:
            exec(block, namespace)
    return namespace


def heads(model, sentence):
    graph = model["Graph"]()
    model["gpt"](graph, model["encode"](sentence))
    return [out.to_list() for op, _, out in graph.ops
            if isinstance(op, model["MaskedSoftmax"])]


def draw(weights, words):
    image = Image.new("L", (2400, 1150), "white")
    pen = ImageDraw.Draw(image)
    font = ImageFont.truetype("DejaVuSans.ttf", 50)
    bold = ImageFont.truetype("DejaVuSans-Bold.ttf", 56)
    for h, matrix in enumerate(weights):
        x = h * 1200 + 175
        pen.text((x + 495, 60), f"Head {h + 1}", fill=0, font=bold, anchor="mm")
        for i, word in enumerate(words):
            pen.text((x + i*165 + 82, 180), word, fill=0, font=font, anchor="mm")
            pen.text((x - 24, 305 + i*150), word, fill=0, font=font, anchor="rm")
            for j in range(len(words)):
                a, b = x + j*165, 230 + i*150
                p = matrix[i][j]
                shade = round((1 - p) * 255)
                pen.rectangle((a, b, a + 165, b + 150), fill=shade,
                              outline=0, width=2)
                if j <= i:
                    pen.text((a + 82, b + 75), f"{p:.2f}", font=font,
                             anchor="mm", fill=0 if shade > 120 else 255)
                else:
                    assert p == 0
    image.save(SRC / "assets" / "attention.png")


if __name__ == "__main__":
    sentence = "we run fast and I sing"
    draw(heads(train(), sentence), sentence.split())
