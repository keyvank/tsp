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


def check_standalone(root, run):
    """Check the independent experiments and the comparisons made in print."""
    assert run("1/race").splitlines() == [
        b"AABB 10", b"ABAB 9", b"ABBA 9", b"BAAB 9", b"BABA 9", b"BBAA 10"]
    run("1/route", after="""
path = route(wire)
assert path[0] == (0, 2) and path[-1] == (4, 2) and len(path) == 9
assert not wire.intersection(path)
assert all(abs(x-u)+abs(y-v) == 1 for (x,y),(u,v) in zip(path, path[1:]))
assert route(wire | {(2, 0), (2, 4)}) is None
assert len(route(set())) == 5
""")
    run("2/again", after="""
for check, expected in [("nothing", "CCC"), ("pitch", "C"), ("number", "CC")]:
    assert concert(check) == ([(41, "C"), (41, "C"), (42, "C")], expected)
assert concert("number", forget=True)[1] == "CCC"
""")
    assert run("3/cache").splitlines() == [b"4", b"16"]
    assert run("5/crash", after="""
# Replay a duplicate, lose an incomplete tail and retry an older receipt.
log = [lunch + ("commit",)] * 2 + [(42, 0)]
assert restart(log) == ((8, 5, 2), {41: (2, 0, 3)})
assert not send(log, (42, 2, 0, 3))
assert send(log, (42, 0, 1, 2))
assert send(log, lunch) and not send(log, (41, 2, 1, 3))
assert restart(log)[0] == (6, 7, 2)
""").splitlines() == [
        b"[5, 5, 2] 12 False", b"[8, 5, 2] 15 False",
        b"before commit None (5, 5, 5) True (8, 5, 2)",
        b"before reply None (8, 5, 2) True (8, 5, 2)",
        b"after reply True (8, 5, 2) True (8, 5, 2)"]
    print("Schedules, shortest paths, lost replies, cache transfers and crash recovery OK")
    assert run("1/fpga", after="""
assert config[-2:] == [0b11, 0b01]
for a, b, k in product([0, 1], repeat=3):
    p, g, h, d, s, c = pins(a, b, k, config)
    assert d == g and 2*c + s == a + b + k
    assert pins(a, b, k, config[:-2] + [1, 2])[-2:] == (s, c)
    for r, j in product(range(4), repeat=2):
        *_, d, s, c = pins(a, b, k, config[:-2] + [r, j])
        assert d == (0, g, h if r in (1, 3) else g, 1)[j]
        assert c == (d | (h if r in (2, 3) else g))
assert pins(1, 1, 0, config) == (0, 1, 0, 1, 0, 1)
assert pins(1, 0, 1, config) == (1, 0, 1, 0, 0, 1)
""").splitlines() == [b"J = 01", b"J = 10", b"1 1 0 -> 0 0", b"1 1 1 -> 0 1"]
    print("FPGA full-adder, route selections and two lost carries OK")
    run("4/cnn", after="""
assert [round(responses([p], d)[0], 2) for p,d in zip(shift, private)] == [.26,.74,.26]
assert [round(v, 2) for v in responses(shift, shared)] == [.33,.02,.98]
assert [round(v, 2) for v in w.data] == [-1.11,1.52,-1.11]*3
assert round(b.data[0], 2) == -.7
# Same maximum after the shift; separating the bars defeats layer two.
assert [[round(v,2) for v in pause(s)[1]] for s in ['..X.X..','...X.X.','.X...X.']] == [
    [0,.82,0], [.14,0,.82], [.14,0,.14]]
assert windows([[1,2,3], [4,5,6], [7,8,9]], 2, 2)[-1] == [5,6,8,9]
""")
    print("Shared and private filters, shifted and separated bars OK")
    drawings = run("4/dit", after="""
assert sum(len(p.data) for p in weights) == 528
pixels = [list(range(i,i+6)) for i in range(0,36,6)]
assert rows(patches(pixels)) == pixels
frames = sample(0)
assert len(frames) == T+1 and frames[0].data == noise(random.Random(0)).data
for clean in [plus, cross]:
    assert mix(clean, frames[0], 0).data == clean.data
    assert mix(clean, frames[0], T).data == frames[0].data
assert bits(frames[-1]) == bits(cross) and bits(sample(5)[-1]) == bits(plus)
assert bits(sample(1)[-1]) not in (bits(plus), bits(cross))
g = Graph()
dit(g, frames[8], 8)
a, = [out.to_list() for op, _, out in g.ops if isinstance(op, Softmax)]
assert all(math.isclose(sum(row), 1) and min(row) > 0 for row in a)
assert [round(v, 2) for v in a[0]] == [.10, .36, .46, .08]
""").splitlines()
    assert drawings[-2:] == [b"(21, 37, 6)", b"(3, 0, 61)"]
    print("DiT patch round trip, noise endpoints, attention and 64 drawings OK")
    assert run("4/dit", args=["draw a small cross", "--seed", "0"], after="""
import xml.etree.ElementTree as ET
svg = ET.parse("drawing.svg").getroot()
assert svg.get("viewBox") == "0 0 6 6" and len(svg) == 36
assert [cell.get("fill") == "white" for cell in svg] == [
    v > 0 for row in rows(crop(cross)) for v in row]
assert sum(len(w.data) for w in weights + [dictionary]) == 568
persian = ["جمع بزرگ", "علامت جمع کوچک", "ضربدر بزرگ", "یک ضربدر کوچک بکش",
           "یک مربع بزرگ بکش", "مربع کوچک"]
for (en, target), fa in zip(lessons, persian, strict=True):
    assert encode_prompt(en).data == encode_prompt(fa).data
    for seed in range(8):
        frames = sample(seed, en if seed % 2 else fa)
        assert frames[0].data == noise(random.Random(seed)).data
        assert bits(frames[-1]) == bits(target)
for bad in ["small horse", "large plus cross", "small large", ""]:
    try:
        encode_prompt(bad)
    except ValueError:
        pass
    else:
        raise AssertionError(bad)
""").splitlines() == [b"......", b".X..X.", b"..XX..", b"..XX..", b".X..X.", b"......", b"drawing.svg"]
    print("DiT text conditioning, six prompts in two languages, saved SVG OK")
    assert run("6/stations", after="""
from itertools import groupby
assert period(am_tx(2e-9), 0) == 96
h, v, q, x, t = run(am_tx(), [0]*900)
assert abs(max(t) - 2*50/102) < 1e-6
assert all(abs(4*a-b) < 1e-9 for a,b in zip(h, q))
assert all(abs(2*a-b) < 1e-9 for a,b in zip(t, x))
assert min(v) < -.5 and max(v) > .5
carrier = run(fm_tx(), [0]*500)[-1]
for C, expected in [(330e-12,9), (680e-12,17)]:
    u, d, p, out = run(fm_rx(C), carrier)
    assert sum(v > 0 for v in p[-50:]) == expected
    runs = [(value,len(list(group))) for value,group in groupby(p)]
    widths = [length for value,length in runs[-12:-1] if value > 0]
    assert len(widths) >= 4 and set(widths) == {expected}
u, d, p, out = run(am_rx(), t)
assert .4 < min(d[-100:]) < max(d[-100:]) < max(u[-100:])
assert all(abs(a-b) < 1e-9 for a,b in zip(d,p))
""").splitlines() == [b"am_tx [50, 50, 50]", b"am_tx am_rx 0.09",
                      b"am_tx fm_rx 0.638", b"fm_tx [66, 50, 40]",
                      b"fm_tx am_rx 0.766", b"fm_tx fm_rx 0.077"]
    print("Four radio circuits, capacitor swaps, detector and speaker errors OK")
    run("6/crt", after="""
with open("beam.csv") as f:
    recording = [tuple(map(float, s.split(","))) for s in f]
assert len(recording) == 8640 and recording[-1] == (0, 0, 0)
assert photograph(96, 72, recording) == list(map(bytes, moon()))
assert [t for t, (_, _, b) in enumerate(scan(letter)) if b] == [
    0, 1, 2, 3, 4, 9, 16]
assert list(scan(letter))[5] == (2, .5, 0)
assert photograph(4, 1, [(3, 0, 120)]) == [bytes([0,40,40,40])]
assert photograph(3, 1, [(0, 0, 255), (0, 0, 5)]) == [bytes([255,0,0])]
""")
    good, bad = [(root / f"6/{name}.pgm").read_bytes() for name in ("tv", "oops")]
    assert good.startswith(b"P5 96 72 255\n") and len(good) == len(bad) == len(b"P5 96 72 255\n")+96*72
    assert good != bad and all(a <= b for a,b in zip(good, bad))
    print("CRT sample replay, flyback, beam travel and exposure OK")
    assert run("6/physics", after="""
import math
for n in (1, 4, 17, 100):
    x, v = slide(n)
    assert math.isclose(x, 3 + 1/n) and math.isclose(v, 2)
assert move(1, 2, -1, 2) == (3, 0)
assert move(1, 2, -1, 3) == (2.5, -1)
probe = Body(0, 0, 0)
probe.kick(3, 2)
probe.drift(.5)
assert probe.position == 3 and probe.velocity == 6
try:
    probe.push(1, 1)
except ValueError:
    pass
else:
    raise AssertionError("Dividing by a test particle's mass")
""").splitlines() == [b"1 4.0 2.0", b"2 3.5 2.0", b"10 3.1 2.0", b"100 3.01 2.0"]
    assert run("6/motors", after="""
assert max(range(len(history)), key=lambda n: history[n][0]) == 33
amps, speed = history[-1]
assert abs(12*amps - 2*amps**2 - (.001*speed+.18)*speed) < .01
for n in range(360):
    a, x, y = field(n/18000)
    b, u, v = field(n/18000, True)
    assert abs(sum(a)) < 1e-12 and b == [a[0], a[2], a[1]]
    assert abs(hypot(x, y)-1.5) < 1e-12
    assert abs(x-u) < 1e-12 and abs(y+v) < 1e-12
    assert round(degrees(atan2(y, x))) % 360 == n
""").splitlines()[:4] == [b"1 0.55 0.05", b"34 5.33 13.93",
                           b"1500 1.0 99.99", b"3000 2.5 70.0"]
    print("Sliding book, force and acceleration, DC power and AC phase reversal OK")
    assert run("6/landing", after="""
# Compare with the continuous motion and test both kinds of terminal event.
for dt in (.01, .037):
    trip = drop(dt=dt)
    assert all(abs(h-(200-49*t+3*t*t)) < 1e-8 for t,h,v,f in trip)
    assert abs(trip[-1][0]-8) < 1e-8 and abs(trip[-1][2]+1) < 1e-8
early = drop(1, off, h=210)[-1]
assert abs(early[1] - (210-49**2/12)) < 1e-8 and abs(early[2]) < 1e-8
assert round(drop(1, off, h=195.05, v=-50)[-1][2], 2) == -12.63
late = drop(h=80)
assert max(row[3] for row in late) == 20
assert late[-1][1] == 0 and late[-1][2] < -28
heavy = drop(1.1)
assert abs(heavy[-1][2] - drop(1.1, dt=.005)[-1][2]) < .001
assert round(heavy[100][3],2) == 17.90
assert all(12 <= f <= 20 for t,h,v,f in heavy[:-1])
with open("landing.csv", newline="") as f:
    data = csv.reader(f)
    assert next(data) == ["t", "h", "x", "u", "side"]
    path = [tuple(map(float, row)) for row in data]
assert len(path) == 801 and path[300][2] > 0 and path[300][4] > 0
assert math.isclose(steer(lateral, False)[300][4], -4)
assert abs(path[-1][2] - steer(lateral, dt=.005)[-1][2]) < .0001
for (_, h, x, u, side), (_, _, _, up) in zip(path, drop()):
    assert math.hypot(up, side) <= 20 and abs(side) <= up/4
""").splitlines() == [b"Plan 8.0 0 -1.0", b"Heavy 5.469 0 -24.14",
                      b"P 7.95 0 -1.8", b"PD 7.713 0 -2.72", b"PID 7.984 0 -1.08",
                      b"43.2 6.8 False", b"6.554 6.67 False", b"0.012 -0.004 True"]
    print("Landing, early stop, late braking, crosswind and thrust limits OK")
    for name in ("twinkle", "synth"):
        (root / f"2/{name}.raw").write_bytes(run("2/" + name))
    run("2/spectrogram", args=["twinkle.raw", "synth.raw"])
    run("2/spectrogram", after="""
draw(spectra([0] * 2048), "quiet.pgm")
assert Path("quiet.pgm").read_bytes() == b"P5 1 140 255\\n" + bytes([255]) * 140
""")

    def column(name, width, x):
        header, data = (root / f"2/{name}.pgm").read_bytes().split(b"\n", 1)
        assert header == f"P5 {width} 140 255".encode() and len(data) == width * 140
        return data[x::width][::-1]  # DC first

    for x, note in [(16, 523), (100, 784), (200, 880)]:
        bins = column("twinkle", 642, x)
        assert abs(bins.index(min(bins)) * 44100 / 2048 - note) < 11
    assert min(column("twinkle", 642, 320)) == 255  # rest
    sine, square, saw, triangle = [column("synth", 1030, x) for x in (120, 340, 630, 900)]
    assert sine[20] < 20 and sine[61] == 255
    assert square[61] < 60 and square[41] > 150 and saw[41] < 60
    assert triangle[0] < 60 and triangle[61] < 150
    start, end = [column("vowels", 169, x) for x in (4, 155)]
    assert start[33] < end[33] and start[106] > end[106]

    assert run("3/postcard", after="""
assert list(numbers("101000101")) == [0, 1, -2]
assert list(numbers("".join(map(code, range(-1024, 1025))))) == list(range(-1024, 1025))
block = [row[:8] for row in picture[:8]]
back = transform(transform(block), inverse=True)
assert max(abs(v-w) for a,b in zip(block, back) for v,w in zip(a,b)) < 1e-10
flat = [[128] * 144 for _ in range(96)]
assert len(pack(flat, 20)) == 1736 and unpack(pack(flat, 20)) == flat
for step in (20, 96):
    encoded = Path(f"sun{step}.sp1").read_bytes()
    assert encoded[:8] == b"SP1" + bytes([144, 0, 96, 0, step])
    decoded = unpack(encoded)
    assert len(decoded) == 96 and all(len(row) == 144 for row in decoded)
    assert Path(f"sun{step}.pgm").read_bytes() == b"P5 144 96 255\\n" + b"".join(map(bytes, decoded))
""").splitlines() == [b"20 2645 1.35", b"96 2016 4.9"]

    run("5/shares", after="""
for locker in range(P):
    envelopes = share(locker)
    assert all(recover(group) == locker for group in combinations(envelopes, 3))
for bad in (friends[:2], [friends[0]] * 3, [(0, 7), *friends[:2]]):
    try:
        recover(bad)
    except ValueError:
        pass
    else:
        raise AssertionError("Invalid group accepted")
""")
    assert run("6/gps", after="""
assert math.dist(position, phone) < 1e-8 and abs(fast - 80e-6) < 1e-12
same, later = locate(sky, [p + c * 1e-6 for p in readings])
assert math.dist(same, phone) < 1e-8 and abs(later - 81e-6) < 1e-12
assert max(abs(p - q) for p,q in zip(late, receive(wrong, clock))) < 1e-9
try:
    locate(sky[:3] + sky[:1], readings[:3] + readings[:1])
except ConvergenceError:
    pass
else:
    raise AssertionError("Duplicate equation should be singular")
""").splitlines() == [b"20213.983", b"[5460.0, 2730.0, 1820.0] 80.0", b"401.0"]
    print("Spectrograms, postcard codec, three-of-five shares and GPS fixes OK")

    assert (root / "3/teapot.json").read_bytes() == (root / "6/teapot.json").read_bytes()
    assert run("3/teapot", after="""
from patches import points
assert len(points) == 129 and len(nets) == 32
assert len(teapot(12).trigs) == 32*2*12**2 - 4*12
for net in nets:
    for u in (0, 1):
        for v in (0, 1):
            assert (patch(net, u, v) - net[3*v][3*u]).length() < 1e-10
""").splitlines() == [b"3 564", b"24 36768"]
    for n in (3, 24):
        head, pixels = (root / f"3/pot{n}.ppm").read_bytes().split(b"\n", 1)
        assert head == b"P6 960 600 255" and len(pixels) == 960*600*3
        assert pixels.count(255) < 0.8*len(pixels)
    assert run("6/mill", after="""
assert goal < finish < rough < roof < stock
assert (-37, 0, 24) in roof and not any((-37, y, 24) in finish for y in Y)
assert (3, 0, 4) in footprint(5)
for t in [i/16 for i in range(17)]:
    center, axis = shoulder(t)
    q = joints(t)
    assert math.dist(rotate(axis, *q[3:]), (0, 0, 1)) < 1e-10
    assert abs((center - patch(nets[4], .25+.55*t, .20+.58*t)*16).length() - 2) < 1e-9
for view, c in [(front, -math.pi/2), (back, math.pi/2)]:
    assert math.dist(rotate(Vec3D(1,2,3), math.pi/2, c), view(1,2,3)) < 1e-10
previous = joints(0)
for t, q in controller(32):
    assert all(abs(x-y)*1000 < v+1e-8 for x,y,v in zip(q, previous, limits))
    previous = q
assert q == joints(1) and t == 1
""").splitlines() == [
        b"453264 337690", b"146384 30810", b"128338 12764", b"117493 1919",
        b"1 1479 0.2763", b"8 1535 0.0093", b"32 1546 0.0006"]
    print("Utah teapot meshes, stock removal, handle clearance and five-axis motion OK")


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

    check_standalone(root, run)
    if "--standalone" in sys.argv:
        return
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
        recording = root / f"2/{song}.raw"
        pcm = recording.read_bytes() if song in ("twinkle", "synth") else run("2/" + song)
        assert len(pcm) == round(length * 44100) * 2 and any(pcm), song
        if song == "chords":
            # The hand-built bar in Hear! should match the companion arrangement.
            assert run("2/bar") == pcm[:2 * 44100 * 2]
            recording.write_bytes(pcm)
    assert run("2/ears").strip() == b"[3, 3, 10, 10, 12, 12, 10, None, 8, 8, 7, 7, 5, 5, 3]"
    run("2/late")
    run("2/ears", after="""
with open("late.raw", "rb") as song:
    assert [guess(song.read(44100)) for _ in range(8)] == [3, 3, 3, 10, 10, 12, 12, 10]
with open("chords.raw", "rb") as song:
    assert [guess(song.read(44100)) for _ in range(4)] == [7, 7, 14, 14]
""")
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
assert len(accepted) == 18 and has_ball([[0,0,0], [1,0,1], [0,1,0]])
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
for n, radius in [(200, 2.2011), (400, 1.9168), (800, 1.6074)]:
    assert travel(n, True) == radius and travel(n, False) == 1
assert [travel(n, False, True) for n in (200, 400, 800)] == [0.00049336, 0.00012336, 0.00003084]
# The printed distance rounds to the radius, but first contact precedes the final sample.
distances = [(r - m).length() for r, m in path]
assert round(min(distances), 8) == 0.09999625
assert next(i for i, d in enumerate(distances) if d < 0.1) == 9997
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
