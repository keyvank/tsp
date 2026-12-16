"""Assemble reader files from the printed listings, without executing them."""
import argparse
from pathlib import Path
import re
import textwrap

from manuscript import SRC, chapter, fences, listings, pyramid_obj


OUT = SRC.parent / "build" / "examples"
EXAMPLES = SRC.parent / "examples"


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

    c, h, s, t, k, f = [listings(n) for n in range(1, 7)]
    # Ordinals refer to Python fences only. Fail loudly on additions/deletions.
    if list(map(len, (c, h, s, t, k, f))) != [63, 55, 61, 47, 21, 34]:
        raise ValueError("Update the checkpoint boundaries in tools/examples.py")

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
    files["1/pad.gbr"] = next(b for b in fences(1, "") if b.startswith("%FSL"))
    save("1/wire.py", c[43])
    save("1/streams.py", c[44])
    # Let the hash experiment borrow these gates without running the earlier demos.
    search, demo = c[58].split("\nprint(", 1)
    grover, rounds = c[59].split("\nNUM_QUBITS = ", 1)
    save("1/quantum.py", c[45], main_block(c[46]), c[47], main_block(c[48]),
         *c[49:53], main_block(*c[53:55]), *c[55:57], main_block(c[57]),
         search, main_block("print(" + demo), grover,
         main_block("NUM_QUBITS = " + rounds))
    save("1/goofy.py", """from quantum import (QuantumState, zeros, identity, kronecker,
                     grover_oracle, hadamard_all, diffusion)""", *c[60:])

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
    save("2/mml.py", synth, h[39], h[40], main_block(play))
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
    save("2/modem.py", "from pathlib import Path\nfrom music import encode\nfrom listen import signal",
         'Path("music.raw").write_bytes(b"".join(encode(s) for s in signal))')
    # Audio device access is opt-in. The default prints the available commands.
    player, *commands = fences(2, "bash")
    cases = []
    for name, command in zip(("raw", "tone", "noise", "ls", "record", "fast"),
                             commands, strict=True):
        cases.append(f"    {name})\n{textwrap.indent(command, '        ')}        ;;")
    files["2/audio.sh"] = ("#!/usr/bin/env bash\nset -euo pipefail\n\n" + player +
                           '\ncase "${1:-}" in\n' + "\n".join(cases) +
                           '\n    *) echo "Use: bash audio.sh raw|tone|noise|ls|record|fast" ;;\nesac\n')

    # Retain geometry and constants, not expensive earlier renders.
    base = [s[0], s[1], s[2].split("\nrows =")[0], "import math", s[6],
            s[7].split("\nrows =")[0]]
    save("3/pictures.py", *s[:11])
    save("3/fractals.py", *base, *s[11:14])
    save("3/filtering.py", *base, fft, ifft, *s[14:17])
    save("3/movie.py", *base, s[9], s[10].split("\ndef color_of")[0], s[17])
    movie, = fences(3, "sh")
    files["3/movie.sh"] = "#!/bin/sh\nset -e\npython3 movie.py\n" + movie
    save("3/pi.py", s[39])
    save("3/triangle.py", *base, *s[43:46])
    for name, end in [("sphere", 32), ("floor", 33), ("reflection", 39),
                      ("shadow", 41), ("cube", 57)]:
        pieces = base.copy()
        for i in range(18, end):
            part = s[i]
            if i == 39:
                part = part.split("\ncnt =")[0]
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
    save("3/meshes.py", """import math
from cube import (Color, Vec3D, Triangle, Mesh, cube, view, perspective,
                  on_surface, rasterize, save_ppm)""", *s[57:])

    notice = chapter(4).split("#quote(block: true)[\n")[1].split("\n]")[0]
    credit = textwrap.indent(notice, "# ")
    save("4/gradients.py", credit, *t[:3], "print(f(1, 1, 2), f(1, 0, 2))", *t[3:8])
    save("4/lookup.py", t[31])
    for name, end in [("xor", 27), ("ball", 30), ("think", len(t))]:
        save(f"4/{name}.py", credit, joined(t[:end]))
    save("5/trust.py", *k[:10], *k[12:20])
    save("5/choose.py", k[10])
    save("5/reveal.py", k[10].split("\nname = input")[0], k[11])
    save("5/conversation.py", k[20])
    save("6/orbit.py", *f[:6])
    save("6/electronics.py", *f[6:20], *f[21:24], *f[25:28])
    save("6/plot.py", "from electronics import *", f[24])
    save("6/diode.py", credit, "import math", t[5], f[20])
    save("6/radio.py", f[28])
    save("6/lift.py", *f[29:31])
    save("6/boxes.py", *f[31:])
    # A new checkpoint must not silently drop part of a printed Python listing.
    # Ignore indentation (main guards) and the book's class insertion markers.
    for n, blocks in enumerate((c, h, s, t, k, f), 1):
        present = {line.strip() for path, text in files.items()
                   if path.startswith(f"{n}/") and path.endswith(".py")
                   for line in text.splitlines()}
        for index, block in enumerate(blocks):
            for line in block.splitlines():
                if line.strip() not in ("", "# ...") and line.strip() not in present:
                    raise ValueError(f"Missing from examples/{n} (listing {index}): {line}")
    return files


def write(directory):
    directory.mkdir(parents=True, exist_ok=True)
    if directory != EXAMPLES:
        (directory / "README.md").write_bytes((EXAMPLES / "README.md").read_bytes())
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
