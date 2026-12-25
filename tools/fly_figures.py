"""Reproduce the circuit drawings, trajectories and traces in Fly!."""
import math
import os
from math import sin, pi

from plates import Plate, plot, INK, GRAY, LINE, ICE, SAND, RED, TEAL, WHITE, WASH
from manuscript import split_experiment
from examples import example_path
from render_boxes import manufacturing


def circuits():
    p = Plate(548, 220, field=True)
    p.part((80, 57), (80, 197), "cell")
    p.part((80, 57), (390, 57), "R")
    p.part((390, 57), (390, 197), "LED")
    p.line((80, 197), (390, 197))
    p.text(235, 21, "300 Ω", 21)
    p.text(235, 92, "3 V", 20, TEAL)
    p.text(38, 126, "5 V")
    p.text(51, 90, "+", 22, RED)
    p.text(51, 162, "−", 22, RED)
    p.text(471, 127, "2 V", 20, TEAL)
    p.text(355, 88, "+", 22, RED)
    p.text(355, 167, "−", 22, RED)
    p.arrow((155, 151), (247, 151))
    p.text(300, 151, "10 mA", 20)
    p.save("led")

    p = Plate(520, 268, field=True)
    a, b, top, bottom = (54, 134), (306, 134), (180, 22), (180, 246)
    for node in [a, b]:
        p.part(node, top, "D")
        p.part(bottom, node, "D")
        p.dot(*node, 6, TEAL)
    p.text(30, 134, "A", 24, TEAL)
    p.text(331, 134, "B", 24, TEAL)
    for node in [top, bottom]:
        p.line(node, (413, node[1]))
        p.dot(*node)
    p.part((413, 22), (413, 246), "R")
    p.text(452, 134, "R")
    p.text(445, 27, "+", 25, RED)
    p.text(445, 244, "−", 25, RED)
    p.arrow((380, 97), (380, 171))
    p.save("bridge")

    p = Plate(474, 216, field=True)
    p.part((85, 49), (358, 49), "R")
    p.part((85, 49), (85, 194), "cell")
    p.part((358, 49), (358, 194), "C")
    p.line((85, 194), (358, 194))
    p.text(220, 19, "1 kΩ")
    p.text(37, 122, "5 V")
    p.text(420, 122, "1 mF")
    p.dot(358, 49, 6, TEAL)
    p.text(382, 48, "A", 22, TEAL)
    p.text(62, 90, "+", 22, RED)
    p.text(62, 151, "−", 22, RED)
    p.save("rc")

    p = Plate(720, 374, field=True)
    p.line((78, 40), (642, 40))
    p.text(360, 15, "+5 V", 21, RED)
    for x, label in [(78, "470 Ω"), (242, "47 kΩ"), (478, "47 kΩ"), (642, "470 Ω")]:
        p.part((x, 40), (x, 164), "R")
        p.text(x-21, 100, label, 19, align="end")
        p.dot(x, 40)
    for x, b, s, index in [(78, 242, 1, 1), (642, 478, -1, 2)]:
        p.npn(x, 288, -s)
        p.line((x, 164), (x, 238))
        p.line((b, 164), (b, 288), (x+s*55, 288))
        p.part((x, 164), (b-s*25, 164), "C")
        p.text((x+b)/2, 204, "10 µF", 18)
        p.dot(x, 164)
        p.dot(b, 288)
        p.text(x-s*31, 164, f"o{index}", 20, TEAL, mono=True)
        p.text(b, 312, f"b{index}", 20, TEAL, mono=True)
    for b, s in [(242, 1), (478, -1)]:
        wire = [(b-s*25, 164), (b+s*25, 164), (720-b, 288)]
        p.line(*wire, width=10, color=WHITE)
        p.line(*wire, color=TEAL)
        p.dot(720-b, 288)
    p.line((78, 338), (642, 338))
    p.ground(360, 338)
    p.save("blinker")

    p = Plate(494, 256, field=True)
    p.line((100, 44), (397, 44))
    p.line((100, 215), (397, 215))
    p.line((100, 44), (100, 215))
    p.dot(100, 129, 31, WHITE, INK)
    p.arrow((100, 146), (100, 112))
    p.text(34, 128, "2 mA", 20)
    for x in [249, 397]:
        p.part((x, 44), (x, 215), "R")
        p.text(x+54, 129, "1 kΩ")
    p.dot(249, 44)
    p.dot(249, 215)
    p.text(249, 19, "V", 23, TEAL)
    p.ground(249, 215)
    p.save("nodes")

    p = Plate(708, 245, field=True)
    p.divide(354)
    for x, kind, title in [(51, "C", "High-pass"), (410, "L", "Low-pass")]:
        p.text(x+103, 23, title, 22, TEAL)
        p.part((x, 68), (x+208, 68), kind)
        p.part((x+208, 68), (x+208, 222), "R")
        p.line((x, 68), (x, 222), (x+208, 222))
        p.dot(x, 145, 28, WHITE, INK)
        p.line(*[(x-18+t, 145+10*sin(t*pi/18)) for t in range(37)])
        p.text(x+47, 145, "V")
        p.text(x+169, 146, "R")
        p.text(x+248, 146, "V₁", 21, RED)
        for y in [68, 222]:
            p.line((x+208, y), (x+248, y))
            p.dot(x+208, y)
            p.dot(x+248, y, 5, WHITE, RED)
    p.save("filters")

    p = Plate(672, 268, field=True)
    p.line((56, 22), (56, 78))
    p.line((34, 22), (56, 53), (78, 22))
    p.part((56, 78), (230, 78), "L")
    p.part((230, 78), (350, 78), "C")
    p.part((350, 78), (350, 229), "R")
    p.part((350, 78), (486, 78), "D")
    p.part((486, 78), (486, 229), "C")
    p.line((486, 78), (640, 78))
    p.line((350, 229), (640, 229))
    p.part((582, 78), (582, 229), "R")
    p.ground(486, 229)
    for x, y in [(350, 78), (486, 78), (486, 229), (582, 78), (582, 229)]:
        p.dot(x, y)
    p.text(210, 26, "Tuning", 22, TEAL)
    p.text(486, 26, "Detection", 22, TEAL)
    p.text(640, 149, "Out", 19, RED)
    for y in [78, 229]:
        p.dot(640, y, 5, WHITE, RED)
    p.save("detector")

    p = Plate(498, 321, field=True)
    p.npn(337, 227)
    p.part((337, 42), (337, 113), "R", scale=.83)
    p.part((337, 113), (337, 177), "LED")
    p.text(400, 145, "LED", 19, RED)
    p.line((337, 277), (337, 283))
    p.ground(337, 283)
    p.part((149, 227), (282, 227), "R")
    p.text(87, 226, "Detector", 21)
    p.text(337, 20, "+V", 22, RED)
    p.line((318, 42), (356, 42))
    p.text(396, 76, "R")
    p.text(216, 190, "Base resistor", 18)
    p.save("indicator")

    p = Plate(540, 313, field=True)
    p.npn(383, 183)
    p.line((192, 40), (383, 40))
    p.text(288, 17, "+V", 22, RED)
    p.part((383, 40), (383, 133), "R")
    p.line((383, 233), (383, 275), (192, 275))
    p.ground(288, 275)
    p.part((192, 40), (192, 183), "R")
    p.part((192, 183), (192, 275), "R")
    p.part((56, 183), (192, 183), "C")
    p.line((192, 183), (328, 183))
    p.dot(192, 183)
    p.dot(383, 133)
    p.text(26, 183, "In", 22, TEAL)
    p.line((383, 133), (463, 133))
    p.text(497, 133, "Out", 22, TEAL)
    p.save("bias")

    p = Plate(840, 220)
    for i, label in enumerate(["Tuned circuit", "Detector", "AC amplifier", "Speaker"]):
        x = 14+218*i
        p.panel(x, 19, 157, 59, ICE if i%2 == 0 else SAND, TEAL if i%2 == 0 else RED)
        p.text(x+78, 48, label, 20)
        if i < 3:
            p.arrow((x+167, 49), (x+206, 49))
        p.line((x, 151), (x+157, 151), width=1.5, color=LINE)

        def signal(t):
            low = sin(t*pi*3)
            if i == 0:
                return (28+18*low)*sin(2*pi*t*16)
            if i == 1:
                return 28+18*low-4*(t*16 % 1)
            return 45*low

        if i < 3:
            p.line(*[(x+157*j/400, 151-signal(j/400)) for j in range(401)],
                   color=TEAL if i != 1 else RED)
        else:
            p.poly((x+16, 136), (x+44, 136), (x+76, 107), (x+76, 195),
                   (x+44, 166), (x+16, 166), fill=ICE)
            for d in [20, 33, 46]:
                p.path(f"M{x+88} {151-d}q{d} {d} 0 {2*d}", TEAL)
    p.save("receiver")

    p = Plate(510, 180, field=True)
    p.line((16, 138), (68, 138))
    for x in [68, 178, 288]:
        p.part((x, 138), (x+110, 138), "L", scale=1.5)
        p.line((x+110, 138), (x+110, 68))
        p.dot(x+110, 138)
        p.dot(x+110, 68, 6, WHITE, TEAL)
    p.line((178, 68), (288, 21), (475, 21), color=RED)
    p.text(80, 57, "Switch", 22)
    p.save("taps")


def sliding(physics):
    p = Plate(834, 300)
    for i, n in enumerate((1, 4)):
        x = 70+414*i
        p.text(x+150, 25, f"n = {n}", 20, mono=True)
        book = physics.Body(0, 0, 2)
        p.rect(x, 65, 300, 150, WASH, "none")
        for step in range(n):
            book.push(4, 1/n)
            u = x+150*step/n
            p.rect(u, 215-75*book.velocity, 150/n, 75*book.velocity, SAND, RED, 1.5)
        p.poly((x, 215), (x+150, 65), (x+300, 65), (x+300, 215),
               fill=ICE, color="none")
        for j in range(3):
            u, v = x+150*j, 215-75*j
            p.line((x, v), (x+300, v), color=LINE, width=1.2, dash="3 6")
            p.text(x-17, v, j, 17, GRAY)
            p.line((u, 65), (u, 215), color=LINE, width=1.4, dash="3 6")
            p.text(u, 234, j, 17, GRAY)
        p.line((x, 215), (x+150, 65), (x+300, 65), color=TEAL, width=4)
        p.line((x, 59), (x, 215), (x+305, 215), width=1.7)
        p.text(x-16, 29, "m/s", 17, GRAY)
        p.text(x+329, 234, "s", 17, GRAY)
        p.text(x+223, 142, "3 m", 22, TEAL)
        extra = physics.slide(n)[0] - 3
        p.rect(x+60, 256, 180, 36, SAND, "none", radius=4)
        p.text(x+150, 274, f"+{extra:g} m", 20, RED)
    p.divide(417)
    p.save("slide")


def globe(p, x, y, r):
    p.dot(x, y, r+4, WHITE, LINE, 1)
    p.dot(x, y, r, INK)
    p.add("<g>")
    for i in range(-2,3):
        half = r * math.sqrt(1-(i/3)**2)
        p.line((x-half, y+i*r/3), (x+half, y+i*r/3), color=TEAL, width=1.6)
    p.path(f"M{x} {y-r}a{r*.48} {r} 0 0 0 0 {2*r}", ICE, 1.4)
    p.path(f"M{x} {y-r}a{r*.48} {r} 0 0 1 0 {2*r}", ICE, 1.4)
    p.add("</g>")


def trajectories(ns):
    p = Plate(480, 358, field=True)
    p.dot(223,180,150,WHITE)
    for i in range(60):
        t = i * 2*pi / 60
        r = 164 if i%5 == 0 else 158
        p.line((223+154*math.cos(t),180+154*sin(t)),
               (223+r*math.cos(t),180+r*sin(t)), color=GRAY if i%5 == 0 else LINE, width=2)
    p.line(*[(223+150*v.x, 180-150*v.y) for v in ns["orbit"][::10]], color=TEAL)
    globe(p, 223, 180, 24)
    p.text(223, 226, "Earth", 21)
    p.line((253, 180), (373, 180), dash="6 6", color=GRAY, width=1.8)
    p.arrow((373, 180), (373, 19), color=RED, dash="6 6")
    p.joint(373, 180, RED, 7)
    p.text(414, 180, "Start", 21)
    p.arrow((337, 82), (320, 65))
    p.save("orbit")

    p = Plate(700, 500, field=True)
    p.dot(67,458,22,SAND,RED,1.3)
    p.line((67,458), (597,458), color=LINE, width=1.8, dash="5 6")
    for i, color in [(1, RED), (0, TEAL)]:
        seq = [(493+104*pair[i].x, 458-104*pair[i].y) for pair in ns["path"]]
        p.line(*seq[::10], color=color, dash="7 7" if i else "")
        for x, y in seq[::1000]:
            p.dot(x, y, 6.5 if i else 5, WHITE if i else color, color, 3)
    globe(p, 493, 458, 19)
    p.text(493, 411, "Earth", 21)
    p.text(587, 33, "Moon", 22, RED)
    p.text(635, 417, "Rocket", 22, TEAL)
    p.text(139, 482, "Landing", 20)
    p.save("flight")


def traces(ns):
    panels = []
    for label, tau in [("50 µs", .00005), ("20 ms", .02), ("500 ms", .5)]:
        original, output = zip(*ns["listen"](tau)[:3201])
        panels.append(([-2, -1, 0, 1], [(label, output, TEAL, ""),
                                         ("Song", original, RED, "3 6")]))
    plot("envelope", panels, [0, 50, 100, 150, 200], 200, "Time (ms)", 117)
    sine = [5*sin(i*pi/200) for i in range(1201)]
    inputs = [sine, [max(v, 0) for v in sine], [min(v, 0) for v in sine],
              [abs(v) for v in sine]]
    plot("rectify", [([-5, 0, 5], [(s, vals, TEAL if i else INK, "")])
                     for i, (s, vals) in enumerate(zip(
                         ["AC (V)", "Forward (V)", "Reversed (V)", "Bridge (V)"], inputs))],
         [0, 1, 2, 3], 3, "Cycles", 92)
    voltage = [0]
    for v in inputs[-1][1:]:
        # 50 Hz, 400 steps per cycle, 1000 ohms and 47 microfarads
        voltage.append(max(v, voltage[-1]*math.exp(-0.02/400/0.047)))
    plot("smoothing", [([0, 1, 2, 3, 4, 5],
                        [("Without (V)", inputs[-1], RED, "2 6"),
                         ("With 47 µF (V)", voltage, TEAL, "")])], range(0, 61, 10), 60, "Time (ms)")
    _, vs, amps = zip(*ns["charging"])
    plot("charging", [([0, 1, 2, 3, 4, 5], [
        ("Voltage (V)", [0, *vs], TEAL, ""),
        ("Current (mA)", [5, *[1000*a for a in amps]], RED, "9 7")])], range(6), 5)
    plot("astable", [([0, 1, 2, 3, 4, 5], [
        ("o1 (V)", [0.01]+ns["points"], TEAL, ""),
        ("o2 (V)", [0]+ns["other_points"], RED, "10 6")])], [i/2 for i in range(7)], 3)
    plot("rlc", [([-100, -50, 0, 50, 100], [
        ("Current (mA)", [0]+[v*1000 for v in ns["ring"]], TEAL, "")])], range(5), 4)
    plot("tuning", [([-60, 0, 60], [
        (label, [0]+[v*1000 for v in ns[key]], color, "")])
        for key, label, color in [("received", "Antenna (mV)", GRAY),
                                  ("right", "Tuned (mA)", TEAL),
                                  ("wrong", "Detuned (mA)", RED)]],
         [0, .5, 1, 1.5, 2, 2.5, 3], 3, height=119)
    plot("pid", [([0, 5, 10, 15, 20], [
        ("P · height", [0]+ns["p"], GRAY, "2 6"), ("PD", [0]+ns["pd"], RED, "9 6"),
        ("PID", [0]+ns["pid"], TEAL, "")]),
        ([9.6, 9.8, 10, 10.2, 10.4], [
        ("PD from 5 s", [None]*500+ns["pd"][499:], RED, "9 6"),
        ("PID from 5 s", [None]*500+ns["pid"][499:], TEAL, "")])],
         range(0, 31, 5), 30, height=158)


if __name__ == "__main__":
    os.environ["MPLBACKEND"] = "Agg"
    namespace = {}
    blocks, *_ = split_experiment(6, "physics-engine", "four-radio-circuits", "crt-tv", "gps",
                                  "electric-motors", "landing-a-rocket", "five-axis-milling")
    with example_path("6/physics.py"):
        import physics
        sliding(physics)
        for block in blocks:
            if not block.startswith(("import matplotlib", "def exponential(")):
                exec(block, namespace)
    circuits()
    trajectories(namespace)
    traces(namespace)
    manufacturing()
