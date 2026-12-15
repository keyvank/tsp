"""Use the rasterizer in See! to display the little cubes in Fly!."""
import ast
import io
import math
from pathlib import Path
import re
import tempfile


SRC = Path(__file__).resolve().parents[1] / "src"


def listings(chapter):
    source, = SRC.glob(f"{chapter}-*.md")
    return re.findall(r"^```python=\n(.*?)^```", source.read_text(), re.M | re.S)


def renderer():
    """Keep the original definitions, joining the '# ...' continuations."""
    wanted = set("""Color Vec2D Vec3D Ray Shape Triangle Triangle2D Matrix4x4
                    Mesh save_ppm paper side pixels look_at perspective project
                    rasterize""".split())
    code = ast.Module(body=[], type_ignores=[])
    classes = {}
    for block in listings(3):
        for node in ast.parse(block).body:
            if not isinstance(node, (ast.ClassDef, ast.FunctionDef)):
                continue
            if node.name not in wanted:
                continue
            if node.name in classes:
                classes[node.name].body.extend(node.body)
            else:
                code.body.append(node)
                if isinstance(node, ast.ClassDef):
                    classes[node.name] = node
    lib = dict(io=io, math=math)
    exec(compile(code, "See!", "exec"), lib)
    lib["white"] = lib["Color"](1, 1, 1)
    return lib


def render(boxes, r, name, size=640):
    lib = renderer()
    Vec, Mesh, Color = lib["Vec3D"], lib["Mesh"], lib["Color"]
    surface = []
    for x, y, z in sorted(boxes):
        corner = Vec(x - 0.5, y - 0.5, z - 0.5)
        cube = Mesh.cube(corner, Vec(1, 1, 1))
        for triangle in cube.trigs:
            n = triangle.normal
            if (x + n.x, y + n.y, z + n.z) not in boxes:
                surface.append(triangle)

    eye = Vec(3, -5, 3) * r
    view = lib["look_at"](eye, Vec(0, 0, 0), Vec(0, 0, 1))
    projection = lib["perspective"](0.52, 1, 0.1, 20 * r)
    light = Vec(-0.2, -0.5, 1).norm()

    def paint(triangle, weights, distances):
        brightness = 0.38 + 0.62 * max(0, light.dot(triangle.normal))
        return Color(0.28, 0.72, 0.72) * brightness

    rows = lib["rasterize"](Mesh(surface), projection * view, paint, size, size)
    lib["save_ppm"](rows, name)


def manufacturing():
    from PIL import Image

    lib = {}
    for block in listings(6):
        if block.startswith(("class RenderingLibrary", "def simulate(",
                             "import math\n\ndef gcode")):
            exec(block, lib)
    r = lib["r"]
    scenes = []
    for printing in [True, False]:
        commands = lib["gcode"](r, printing)
        assert lib["simulate"](commands, r, printing).boxes == lib["target"].boxes
        # Stop between complete moves.
        half = commands[:2 * (len(commands) // 4)]
        scenes.append(lib["simulate"](half, r, printing))
    scenes.append(lib["target"])
    sheet = Image.new("RGB", (1920, 640), "white")
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder) / "boxes.ppm"
        for i, scene in enumerate(scenes):
            render(scene.boxes, r, path)
            with Image.open(path) as im:
                sheet.paste(im, (640 * i, 0))
    sheet.save(SRC / "assets/manufacturing.png")


if __name__ == "__main__":
    manufacturing()
