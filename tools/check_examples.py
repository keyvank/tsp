"""Exercise a clean copy of the checked-in reader files, including intentional failures."""
import importlib.util
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import wave

from examples import EXAMPLES, check_current


def check(root):
    for name in check_current():
        (root / name).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(EXAMPLES / name, root / name)

    def run(name, stdin=b"", after="", args=()):
        script = root / (name + ".py")
        command = [sys.executable, script.name, *args]
        if after:
            command = [sys.executable, "-c", script.read_text() + "\n" + after, *args]
        return subprocess.run(command, cwd=script.parent, input=stdin, check=True,
                              env=dict(os.environ, MPLBACKEND="Agg"),
                              stdout=subprocess.PIPE).stdout

    assert run("1/not").strip() == b"1"
    assert run("1/transistors").splitlines() == [b"0 -> 1", b"1 -> 0"]
    assert b"didn't stabilize" in run("1/stuck")
    counts = run("1/counter", after="""
c = Circuit()
w = c.new_wire()
w.assume(0)
Not(c, w, w)
c.stabilize()
assert w.get() == 'X'
""")
    assert counts.splitlines()[1:] == [f"Value: {i // 2}".encode() for i in range(10)]
    assert run("1/cpu").splitlines()[1:] == [b"1", b"2", b"3", b"5", b"8", b"13"]
    trace = run("1/trace").splitlines()
    assert b"8 8 2 [0, 2, 4]" in trace and trace[-1] == b"18 8 0 [0, 3, 0]"
    assert run("1/memory").splitlines() == [b"[5, 5, 99, 6, 6, 6, 99, 99, 99]"] * 2
    run("1/multiply", after="""
for x in range(16):
    for y in range(16):
        c = Circuit()
        answer = Multiply4(c, num_to_wires(c, x), num_to_wires(c, y))
        c.stabilize()
        assert wires_to_num(answer) == x * y
""")
    assert run("1/interpreter") == b"Hello World!\n"
    assert run("1/interpreter", args=["brainfuck/hello.bf"]) == b"HELLO WORLD"
    (root / "1/generated.bf").write_bytes(run("1/copy_cells"))
    for name, cells in [("store", [5, 7]), ("move", [0, 3]), ("copy", [3, 3]),
                        ("add", [0, 7]), ("clear", [0, 3]), ("sum", [0, 0]),
                        ("generated", [3, 3])]:
        path = "generated.bf" if name == "generated" else f"brainfuck/{name}.bf"
        run("1/interpreter", args=[path], after=f"assert memory[:3] == {cells + [0]}")
    source = run("1/bf2c", run("1/generate"))
    assert b"while(mem" in source
    if shutil.which("gcc"):
        binary = root / "five"
        subprocess.run(["gcc", "-x", "c", "-", "-o", binary], input=source, check=True)
        assert subprocess.check_output([binary]) == b"AAAAA"
    assert run("1/wire").endswith(b"M02*\n")
    run("1/streams")
    run("1/quantum", after="""
for matrix in ([[1, 0]], [[1, 0], [1]]):
    try:
        QuantumState(1).apply(matrix)
    except ValueError:
        pass
    else:
        raise AssertionError("Accepted a malformed gate")
assert [round(abs(a)**2, 6) for a in pair.values] == [.5, 0, 0, .5]
for n, p in enumerate([1/8, 25/32, 121/128, 169/512]):
    state = grover_search(oracle, 3, n)
    assert state.is_normalized() and math.isclose(abs(state.values[5])**2, p)
""")
    run("1/goofy", after="""
import math
from quantum import matmul
gate = goofy_gate()
assert matmul(gate, gate) == identity(64)
assert [goofy(x) for x in range(8)] == [0, 2, 6, 4, 4, 7, 2, 1]
for wanted in range(8):
    state = find_input(wanted)
    assert state.is_normalized()
    assert all(abs(v) < 1e-12 for i, v in enumerate(state.values) if i % 8)
    hits = [x for x in range(8) if goofy(x) == wanted]
    for x, v in enumerate(state.values[::8]):
        expected = [(1/8, 1/8), (1/32, 25/32), (0, 1/2)]
        p = expected[len(hits)][x in hits]
        assert math.isclose(abs(v)**2, p, abs_tol=1e-12)
""")
    print("Computer, language tools, quantum states and all eight Goofy targets OK")
    sound = run("2/music")
    assert len(sound) == 441000
    (root / "2/music.raw").write_bytes(sound)
    run("2/save")
    with wave.open(str(root / "2/music.wav")) as audio:
        assert audio.getnframes() == 220500
        assert (audio.getframerate(), audio.getnchannels(), audio.getsampwidth()) == (44100, 1, 2)
        assert audio.readframes(220500) == sound
    assert len(run("2/filter", sound)) == len(sound) // 2
    assert len(run("2/faster", sound)) == len(sound) * 2 // 3
    for song, length in [("two_tones", 5), ("octaves", 4), ("notes", 1.4),
                         ("loop", 11), ("twinkle", 7.5), ("triads", 4), ("scales", 35),
                         ("chords", 7.5), ("synth", 12), ("effects", 19), ("mml", 4),
                         ("naive", 8), ("siren", 8), ("walls", 1), ("ringtone", 3.5)]:
        pcm = run("2/" + song)
        assert len(pcm) == round(length * 44100) * 2 and any(pcm), song
        if song == "twinkle":
            (root / "2/twinkle.raw").write_bytes(pcm)
    assert run("2/ears").strip() == b"[3, 3, 10, 10, 12, 12, 10, None, 8, 8, 7, 7, 5, 5, 3]"
    run("2/chords", after="""
assert all(abs(a - b) < 0.01 for a, b in zip(triad_of(D, major(C)), [D, F, 880], strict=True))
""")
    steps = run("2/ringtone", args=["steps.rtttl"],
                after="assert notes[4] == (1479.98, 0.375)")
    assert len(steps) == 220500
    run("2/mml", after="""
assert ComposeMML("t120 o5 l4 c c g g a a g2 & t60 o3 l2 v9 c e f c", simple_instrument)[1] == 8
""")
    run("2/echo", after="assert convolve([1, -1]*10, [0.5, 0.5])[1:-1] == [0]*19")
    run("2/listen", after="""
from itertools import product
for x in ([1, 0, -1, 0], [2, -3, 0, 5, 7, 1, 1, -2]):
    n = len(x)
    for k, actual in enumerate(fft(x)):
        expected = sum(a * cmath.exp(-2j*math.pi*k*i/n) for i, a in enumerate(x))
        assert abs(actual - expected) < 1e-10
for word in product((0, 1), repeat=4):
    bits = demodulate(modulate(protect(*word)))
    for i in range(7):
        damaged = bits.copy()
        damaged[i] ^= 1
        assert complaints(damaged) == i+1 and repair(damaged) == list(word)
assert demodulate([s / 4 for s in signal]) == []
""")
    run("2/modem")
    assert (root / "2/music.raw").stat().st_size == 20480
    print("PCM, songs, convolution, FFT and 112 single errors OK")
    run("3/pictures")
    assert (root / "3/output.ppm").stat().st_size == 1440015
    assert (root / "3/four.ppm").read_bytes().endswith(bytes.fromhex("ff0000 00ff00 0000ff ffffff"))
    run("3/filtering")
    run("3/triangle", after="""
for x, y, u, v, w in pixels(tri, 400, 300):
    assert math.isclose(u + v + w, 1)
    assert math.isclose(30*u + 370*v + 70*w, x + .5)
    assert math.isclose(30*u + 175*v + 265*w, y + .5)
assert rows[40][40].r > .9 and rows[175][350].g > .9 and rows[250][70].b > .9
""")
    assert run("3/meshes", after="""
from cube import project
assert len(pyramid.trigs) == 6
for shape in balls + [pyramid]:
    for face in shape.trigs:
        assert face.normal.dot(face.points[0]) > 0
        if shape in balls:
            assert all(math.isclose(p.length(), 1) for p in face.points)
face = pyramid.trigs[0]
a, b, c = face.points
points = [project(portrait, p, 560, 560) for p in face.points]
u, v, w = on_surface([.2, .5, .3], [p[2] for p in points])
q = project(portrait, a*u + b*v + c*w, 560, 560)[0]
for axis in ("x", "y"):
    x, y, z = [getattr(p[0], axis) for p in points]
    assert math.isclose(getattr(q, axis), .2*x + .5*y + .3*z)
""").splitlines() == [b"48", b"48", b"768"]
    assert 3 < float(run("3/pi")) < 3.3
    assert b"Value(data=126, grad=1)" in run("4/gradients")
    assert run("4/lookup").strip() == b"[0.32, 0.32, 0.17]"
    assert b"[0.02, 0.98, 0.98, 0.02]" in run("4/xor")
    run("4/ball", after="""
assert [round(opinion(moved, x, 0), 2) for x in [0, 1]] == [0.26, 0.98]
assert has_ball(moved) and has_ball([[0,1,0], [1,0,1], [0,1,0]])
a = Value(2)
c = a*a
y = c*c
y.backward()
assert a.grad == 32
y.backward()
assert a.grad == 96
""")
    assert run("4/think").splitlines()[-4:] == [
        b"(14, 14, 0.033)", b"we read book and I -> run",
        b"you run fast and I -> sing", b"we sing -> run"]
    checks = run("5/trust", after="""
assert all(pow(pow(x, 7, 143), 103, 143) == x for x in range(143))
try:
    change(book, [("Charlie", "Alice", 3), ("Alice", "David", 9)])
except ValueError:
    assert book == old
else:
    raise AssertionError("Overdraft accepted")
for a in range(19):
    for b in range(19):
        for c in range(19):
            valid = all(difference(a, b, c, x) == 0 for x in (1, 2, 3))
            assert valid == (a <= 1 and b <= 1 and c == a * b)
""")
    assert checks.splitlines()[-3:] == [b"True"] * 3 and b"invalid!" not in checks
    def choose(name, move):
        result = run("5/choose", name + b"\n" + move + b"\n")
        salt, commit = re.findall(rb"[0-9a-f]{32,64}", result)
        return commit, move + b"\n" + salt
    ac, a = choose(b"Alice", b"P")
    bc, b = choose(b"Bob", b"R")
    assert b"Alice wins!" in run("5/reveal", b"\n".join([ac, bc, a, b]))
    assert b"Success? True" in run("5/conversation")
    print("Pixels, classifier, GPT, balances, arithmetic, game and local conversation OK")
    assert b"Landed! 0.0575" in run("6/orbit", after="""
for n, delta in [(1000, -0.0003735), (2000, -0.00009365), (4000, -0.00002343)]:
    rocket, moon = flight(n)[-1]
    assert abs((rocket - moon).length() - .1 - delta) < 1e-7
""")
    assert b"0.0458\n0.0033" in run("6/electronics", after="""
assert round(max(map(abs, tune(3 / .68)[-1000:])), 4) == .012
""")
    assert b"0.01941 -0.01941" in run("6/diode")
    assert run("6/radio").splitlines() == [b"5e-05 1.352", b"0.02 0.046", b"0.5 0.62"]
    assert b"17.8 10.06\n11.32 10.0" in run("6/lift", after="""
assert [round(max(x), 2) for x in (pd, pid)] == [11.32, 12.94]
assert max(i for i, h in enumerate(pid) if abs(h - 10) > .1) == 893
""")
    run("6/boxes", after="""
assert len(simulate(["G0 X2 Y0 Z0", "G1 X-2"], 2, True).boxes) == 5
for commands in (["G1 X-2"], ["G0 Y1 X0 Z0"], ["G99"], ["G0 X-1 Y0 Z0", "G1 Y2"]):
    try:
        simulate(commands, 2, True)
    except ValueError:
        pass
    else:
        raise AssertionError(commands)
target.clear()
for r in range(12):
    target.draw_sphere(r)
    for printing in [True, False]:
        assert simulate(gcode(r, printing), r, printing).boxes == target.boxes
    target.clear()
""")
    print("Motion, circuits, radio, controller and both virtual machines OK")
    if "--full" in sys.argv:
        if importlib.util.find_spec("matplotlib"):
            run("2/spectrum")
            run("6/plot")
        else:
            print("Matplotlib unavailable: skipping the two interactive plots")
        run("1/adder")
        if shutil.which("ffmpeg") and shutil.which("sh"):
            subprocess.run(["sh", "movie.sh"], cwd=root / "3", check=True)
            assert (root / "3/output.mp4").stat().st_size > 0
        else:
            run("3/movie")
        for script in ("fractals", "sphere", "floor", "reflection", "shadow"):
            run("3/" + script)
        assert (root / "3/skewed.ppm").read_bytes() != (root / "3/sphere.ppm").read_bytes()
        assert run("3/cube", after="""
a, b, c, d = [Vec2D(*p) for p in [(0, 0), (4, 0), (4, 4), (0, 4)]]
first, second = [{(x, y) for x, y, *_ in pixels(t, 4, 4)}
                 for t in (Triangle2D(a, b, c), Triangle2D(a, c, d))]
assert (len(first), len(second), len(first & second), len(first | second)) == (10, 10, 4, 16)
""").splitlines() == [b"50 50", b"25 50"]
        assert len(list((root / "3").glob("out[0-9]*.ppm"))) == 20
        assert (root / "3/textured.ppm").stat().st_size == 1440015
        print("Exhaustive byte addition and full rendering OK")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as folder:
        check(Path(folder))
