"""Assemble reader files from the book and its companion, without executing them."""
import argparse
from contextlib import contextmanager
from pathlib import Path
import re
import sys
import tempfile
import textwrap

from manuscript import (PROGRAM, SRC, chapter, fences, listings, project,
                        pyramid_obj, python_blocks, split_experiment)


OUT = SRC.parent / "build" / "examples"
EXAMPLES = SRC.parent / "examples"


@contextmanager
def example_path(*names):
    """Make freshly assembled modules importable by a figure generator."""
    files = assemble()
    with tempfile.TemporaryDirectory() as folder:
        for name in names:
            (Path(folder) / Path(name).name).write_text(files[name], encoding="utf-8")
        sys.path.insert(0, folder)
        try:
            yield
        finally:
            sys.path.remove(folder)
            for name in names:
                sys.modules.pop(Path(name).stem, None)


def main_block(*pieces):
    """Keep the book's demo runnable without running it when importing a helper."""
    body = "\n\n".join(s.rstrip() for s in pieces)
    return 'if __name__ == "__main__":\n' + textwrap.indent(body, "    ")


def joined(blocks):
    """Insert '# ...' continuations before the end of the original class."""
    parts = []
    classes = {}
    for block in blocks:
        match = re.search(r"^class (\w+).*?:\n(?:[ \t].*\n|\n)+", block, re.M)
        if not match:
            parts.append(block)
            continue
        parts.append(block[:match.start()])
        name, body = match[1], match[0]
        if "\n    # ...\n" in body:
            parts[classes[name]] += "\n" + body.split("    # ...\n", 1)[1]
        else:
            classes[name] = len(parts)
            parts.append(body)
        parts.append(block[match.end():])
    return "\n\n".join(s.rstrip() for s in parts if s.strip()) + "\n"


def assemble():
    files = {}

    def save(name, *pieces):
        source = "\n\n".join(s.rstrip() for s in pieces) + "\n"
        compile(source, name, "exec")
        files[name] = source

    for n in range(1, 7):
        standalone = {}
        for name, block in PROGRAM.findall(chapter(n)):
            standalone.setdefault(name, []).append(block)
        for name, blocks in standalone.items():
            save(f"{n}/{name}", *blocks)

    c, fpga = split_experiment(1, "one-circuit-to-rule-them-all")
    t, cnn = split_experiment(4, "convolutional-networks")
    dit = python_blocks(project("diffusion-transformer"))
    h, spectrogram = split_experiment(2, "spectrogram")
    s, postcard, pot = split_experiment(3, "little-jpeg", "utah-teapot")
    k, shares = split_experiment(5, "secret-sharing")
    f, physics, stations, crt, gps, motors, landing, mill = split_experiment(
        6, "physics-engine", "four-radio-circuits", "crt-tv", "gps", "electric-motors",
        "landing-a-rocket", "five-axis-milling")
    # Ordinals below refer to the remaining Python fences only.
    if list(map(len, (c, h, s, t, k, f))) != [62, 56, 63, 48, 19, 33]:
        raise ValueError("Update the checkpoint boundaries in tools/examples.py")

    # Apply the one-word edit in the counter lesson. Keep the original in stuck.py.
    c.insert(20, c[17].replace("DLatch(", "DFlipFlop("))
    # Value continues with the optional convenience methods in the companion.
    t[5:7] = [t[5] + "\n" + t[6]]
    pi = s.pop(40)
    instrument = h.pop(39)

    # Keep the working definitions in the module and the earlier versions in
    # the programs that exercise them. In particular, stuck.py needs the latch.
    save("1/not.py", *c[:5])
    save("1/transistors.py", "from circuit import Circuit, NTransistor, PTransistor", c[5],
         """c = Circuit()
for inp in [c.zero(), c.one()]:
    out = c.new_wire()
    Not(c, inp, out)
    c.stabilize()
    print(inp.get(), "->", out.get())""")
    library = [b.split('\nif __name__')[0] for i, b in enumerate(c[:35])
               if i not in (3, 4, 5, 17, 27)]
    save("1/circuit.py", *library)
    use_circuit = "from circuit import *"
    save("1/stuck.py", use_circuit, c[17], c[18])
    for name, i in [("adder", 14), ("counter", 18), ("multiply", 24)]:
        save(f"1/{name}.py", use_circuit, "if __name__" + c[i].split("\nif __name__", 1)[1])
    save("1/memory.py", use_circuit, c[27])
    save("1/cpu.py", c[35])
    save("1/fpga.py", *fpga)
    save("1/trace.py", use_circuit, """def trace(program, cycles):
    c = Circuit()
    clk = c.new_wire()
    out = [c.new_wire() for _ in range(8)]
    cpu = CPU(c, clk, compile(program), c.new_wire(), out)
    print(program)
    print("Cycle PC DP RAM[:3]")
    for step in range(2 * cycles + 1):
        clk.put("clock", step % 2)
        c.stabilize()
        if step % 2 == 0:
            print(step // 2, cpu.inst_pointer.snapshot(),
                  cpu.data_pointer.snapshot(), cpu.ram.snapshot()[:3])

trace(">++>++++", 8)
trace("+++[->+<]", 18)""")
    # Accept a file as well as the embedded Hello World program. Keep stdin
    # available for the ',' instruction and binary output separate from diagnostics.
    before, run = c[36].split("pairs = find_pairs(code)")
    save("1/interpreter.py", before, """if len(sys.argv) > 1:
    with open(sys.argv[1], encoding="utf-8") as file:
        code = file.read()""", "pairs = find_pairs(code)" + run,
         """if "--cells" in sys.argv[2:]:
    print(memory[:8], file=sys.stderr)""")
    save("1/brackets.py", "def find_pairs" + c[36].split("def find_pairs")[1].split("pairs = find_pairs")[0])
    save("1/bf2c.py", c[37])
    copy, example = c[40].split("\nbf = ", 1)
    save("1/generate.py", *c[38:40], copy, c[41], main_block(c[42]))
    save("1/copy_cells.py", "from generate import BrainfuckGenerator, fill, copy",
         "bf = " + example)
    programs = [b for b in fences(1, "") if b.startswith(("+++", ">>>>>["))]
    for stem, code in zip(("store", "move", "copy", "add", "clear", "hello", "sum"),
                          programs, strict=True):
        files[f"1/brainfuck/{stem}.bf"] = code
    save("1/wire.py", c[43])
    save("1/streams.py", c[44])
    # Let the hash experiment borrow these gates without running the earlier demos.
    search, demo = c[56].split("\nprint(", 1)
    grover, rounds = c[57].split("\nNUM_QUBITS = ", 1)
    save("1/quantum.py", c[45], main_block(c[46]), c[47], main_block(c[48]),
         *c[49:53], main_block(*c[61:]), *c[53:55], main_block(c[55]),
         search, main_block("print(" + demo), grover,
         main_block("NUM_QUBITS = " + rounds))
    save("1/goofy.py", """from quantum import (QuantumState, zeros, identity, kronecker,
                     grover_oracle, hadamard_all, diffusion)""", *c[58:61])

    # The manuscript repeatedly replaces f before play(f, length). A single
    # concatenated script would only ever let the reader hear the last version.
    music, play = h[0].rsplit("\nplay(", 1)
    play = "play(" + play.strip()
    save("2/music.py", music, main_block(play))
    save("2/save.py", h[1])
    audio = "import math\nfrom music import play"
    notes = audio + "\nfrom notes import *"
    save("2/two_tones.py", audio, h[2], "play(f, 5)")
    save("2/octaves.py", audio, h[3], play)
    save("2/notes.py", audio, h[4], main_block(h[5], "play(f, 1.4)"))
    save("2/loop.py", notes, h[6], "play(f, 3.5)", h[7], play)
    save("2/twinkle.py", notes, h[7], h[8], main_block(play))
    save("2/triads.py", notes, h[9], "play(f, 2)", h[10], "play(f, 2)")
    # play_song looks up SONG in its defining module, so keep these together.
    save("2/scales.py", notes, h[7], h[8], *(b + "\n" + play for b in h[11:15]))
    timing = "from twinkle import DURATION, WIDTH, TWINKLE"
    save("2/chords.py", notes, timing, "import sys", h[13].split("\nSONG =")[0],
         *h[15:22], play)
    files["2/steps.rtttl"] = next(b for b in fences(2, "") if b.startswith("Steps:"))
    first, rest = h[23].split("\n", 1)
    save("2/ringtone.py", notes, timing, "import sys", h[22], first,
         """if len(sys.argv) > 1:
    with open(sys.argv[1], encoding="utf-8") as file:
        notes = parse_rtttl(file.read().strip())""", rest, play)
    adsr, envelope = h[38].split("\nlength = ", 1)
    save("2/synth.py", h[24], *h[26:30], h[31], *h[33:35], h[36], adsr,
         main_block("from music import play", h[25], play,
                    "for wave in [Square, Sawtooth, Triangle]:\n    play(wave(440), length)"))
    synth = "from music import play\nfrom synth import *"
    save("2/effects.py", synth, "length = 3", h[30], play, h[32], play, h[35], play,
         h[37], play, "length = " + envelope, play)
    save("2/mml.py", synth, instrument, h[39], h[40], main_block(play))
    save("2/naive.py", audio, h[41], play)
    save("2/siren.py", audio, "from music import sample_rate", h[41].split("\ndef f(t)")[0],
         h[42], play)
    save("2/walls.py", synth, "from mml import simple_instrument", h[43], play)
    save("2/echo.py", h[44])
    save("2/filter.py", h[45])
    save("2/faster.py", h[45].split("\nwhile True:")[0], h[46])
    fft = h[47]
    ifft = h[50].split("\nres =")[0]
    save("2/spectrum.py", fft, h[48])
    save("2/listen.py", fft, h[48].split("import matplotlib")[0], *h[49:51], *h[52:])
    save("2/ears.py", fft, h[51])
    delay, *windows = spectrogram
    save("2/late.py", delay)
    save("2/spectrogram.py", fft, *windows)
    save("2/modem.py", "from pathlib import Path\nfrom music import encode\nfrom listen import signal",
         'Path("music.raw").write_bytes(b"".join(encode(s) for s in signal))')
    # Audio device access is opt-in. The default prints the available commands.
    raw, player, *commands = fences(2, "bash")
    cases = []
    for name, command in zip(("raw", "tone", "record", "fast"),
                             [raw, *commands], strict=True):
        cases.append(f"    {name})\n{textwrap.indent(command, '        ')}        ;;")
    files["2/audio.sh"] = ("#!/usr/bin/env bash\nset -euo pipefail\n\n" + player +
                           '\ncase "${1:-}" in\n' + "\n".join(cases) +
                           '\n    *) echo "Use: bash audio.sh raw|tone|record|fast" ;;\nesac\n')

    # Retain geometry and constants, not expensive earlier renders.
    base = [s[0], s[1], s[3].split("\nrows =")[0], "import math", s[6],
            s[7].split("\nrows =")[0]]
    save("3/pictures.py", *s[:11])
    save("3/fractals.py", *base, *s[11:14])
    save("3/filtering.py", *base, fft, ifft, *s[14:17])
    save("3/postcard.py", *postcard)
    save("3/movie.py", *base, s[9], s[10].split("\ndef color_of")[0], s[17])
    movie, = fences(3, "sh")
    files["3/movie.sh"] = "#!/bin/sh\nset -e\npython3 movie.py\n" + movie
    save("3/pi.py", s[39], pi)
    save("3/triangle.py", *base, *s[43:46])
    for name, end in [("sphere", 32), ("floor", 33), ("reflection", 39),
                      ("shadow", 41), ("cube", 57)]:
        pieces = base.copy()
        for i in range(18, end):
            part = s[i]
            if name == "cube" and i in (40, 45):
                continue
            if i == 44:
                part = part.split("\nrows = paper")[0]
            if i == 50:
                part = main_block(part)
            if i in (30, 31, 32, 38) and i != end - 1 and name != "sphere":
                part = re.sub(r"^save_ppm\(.*\)$", "", part, flags=re.M)
            if i == 38 and name == "shadow":
                part = part.split("\ntexture =")[0]
            if name == "cube":
                # Import the rasterizer without calculating a reflection first.
                part = re.sub(r"^(?:save_ppm\(|texture = render\().*$",
                              lambda match: main_block(match[0]), part, flags=re.M)
            pieces.append(part)
        save(f"3/{name}.py", joined(pieces))
    files["3/pyramid.obj"] = pyramid_obj()
    # Share the model and evaluator, but keep both chapter folders portable.
    for folder in ("3", "6"):
        files[folder + "/teapot.json"] = (SRC.parent / "tools/data/teapot.json").read_text()
    save("3/patches.py", "from cube import Vec3D", *pot[:2])
    save("3/teapot.py", *pot[2:])
    save("3/meshes.py", """import math
from cube import (Color, Vec3D, Triangle, Mesh, cube, view, perspective,
                  on_surface, rasterize, save_ppm)""", *s[57:])

    notice = chapter(4).split("#quote(block: true)[\n")[1].split("\n]")[0]
    credit = textwrap.indent(notice, "# ")
    save("4/gradients.py", credit, *t[:3], "print(f(1, 1, 2), f(1, 0, 2))", *t[3:8])
    save("4/lookup.py", t[31])
    for name, end in [("xor", 27), ("ball", 30)]:
        save(f"4/{name}.py", credit, joined(t[:end]))
    save("4/think.py", credit, joined(t[:30] + cnn + t[30:]))
    # Keep the functions and operators, but don't train GPT on import.
    softmax = "def softmax(inp):" + t[31].split("def softmax(inp):")[1].split("\nto_find =")[0]
    save("4/tensors.py", joined([
        t[3].split("\ndef f(")[0], *t[8:14], t[15], t[16], t[21],
        t[22].split("\ntest =")[0], t[23], t[24], t[25].split("\nrandom.seed(")[0],
        softmax, t[32], t[33], t[34].split("\ntest =")[0],
        t[35].split("\ngradient_check")[0], t[38].split("\nclass Join")[0]]))
    save("4/cnn.py", "from tensors import Tensor, Graph, Error, layer", *cnn)
    save("4/dit.py", *dit)
    save("5/trust.py", *k[:8], *k[10:18])
    save("5/shares.py", *shares)
    save("5/choose.py", k[8])
    save("5/reveal.py", k[8].split("\nname = input")[0], k[9])
    save("5/conversation.py", k[18])
    save("6/physics.py", *physics)
    save("6/orbit.py", *f[:6])
    # Import the simulator in stations.py without running the earlier labs.
    blink = "def blink():\n" + textwrap.indent("\n".join(f[21:23]), "    ")
    blink += "    return DT, points, other_points"
    setup = "DT, points, other_points = blink()"
    save("6/electronics.py", *f[6:14], f[15], *f[17:19], f[20], blink,
         main_block(f[14], f[16], setup, "import random", *f[24:27]))
    save("6/plot.py", "from electronics import blink", setup, f[23])
    save("6/diode.py", credit, "import math", t[5], f[19])
    save("6/radio.py", f[27])
    save("6/stations.py", *stations)
    save("6/crt.py", *crt)
    save("6/gps.py", f[6], f[8], f[9], *gps)
    save("6/motors.py", *motors)
    save("6/lift.py", *f[28:30])
    save("6/landing.py", *landing)
    save("6/boxes.py", *f[30:])
    save("6/patches.py", "import math", joined(s[18:24]), *pot[:2])
    save("6/mill.py", *mill)
    # A new checkpoint must not silently drop part of a printed Python listing.
    # Ignore indentation (main guards) and the book's class insertion markers.
    for n in range(1, 7):
        present = {line.strip() for path, text in files.items()
                   if path.startswith(f"{n}/") and path.endswith(".py")
                   for line in text.splitlines()}
        blocks = listings(n)
        if n == 4:
            blocks += dit
        for index, block in enumerate(blocks):
            for line in block.splitlines():
                if line.strip() not in ("", "# ...") and line.strip() not in present:
                    raise ValueError(f"Missing from examples/{n} (listing {index}): {line}")
    return files


def write(directory):
    directory.mkdir(parents=True, exist_ok=True)
    if directory != EXAMPLES:
        for guide in ("README.md", "README.fa.md"):
            (directory / guide).write_bytes((EXAMPLES / guide).read_bytes())
    for name, contents in assemble().items():
        path = directory / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(contents, encoding="utf-8")


def check_current():
    files = assemble()
    stale = [name for name, text in files.items()
             if not (EXAMPLES / name).is_file()
             or (EXAMPLES / name).read_text(encoding="utf-8") != text]
    if stale:
        raise SystemExit("Run make update-examples. Missing or stale: " + ", ".join(stale))
    print(f"examples/: {len(files)} source files match the manuscript")
    return files


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--update", action="store_true", help="refresh the checked-in examples/")
    mode.add_argument("--check", action="store_true", help="check examples/ without writing")
    args = parser.parse_args()
    if args.check:
        check_current()
    else:
        directory = EXAMPLES if args.update else OUT
        write(directory)
        print(f"Start at {directory / 'README.md'}")
