"""Commutation, a simulated DC armature and the fields made by AC windings."""
from math import atan2, cos, sin, pi

from examples import example_path
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY, WASH, COPPER


def dc_motor():
    p = Plate(830, 438, field=True)
    for i, x in enumerate((208, 622)):
        p.rect(x-193, 13, 386, 411, WHITE, LINE, 1.6, 6)
        p.text(x, 37, "Half a turn later" if i else "Start", 20)
        p.dot(x, 154, 87, WASH, GRAY, 2)
        for side, pole, color, fill in [(-1, "N", RED, SAND), (1, "S", TEAL, ICE)]:
            p.rect(x+side*142-31, 83, 62, 142, fill, color, 2.5, 6)
            p.text(x+side*142, 154, pole, 25, color, mono=True)
        for y in (123, 186):
            p.arrow((x-110, y), (x+107, y), GRAY, 1.9, 10, "6 5")
        # Looking along the shaft: positive z current crossed with +x
        # gives an upward force. The physical wires exchange positions.
        p.line((x-67, 154), (x+67, 154), color=COPPER, width=6)
        p.dot(x, 154, 14, LINE, INK, 2)
        p.dot(x, 154, 4)
        p.path(f"M{x-34} 92 q34 -26 68 0", TEAL, 3)
        p.arrow((x+33, 91), (x+43, 101), TEAL, 3, 10)
        for side, letter in zip((-1, 1), "BA" if i else "AB"):
            u = x+side*65
            p.dot(u, 154, 14, WHITE, INK, 2.5)
            p.text(u-side*30, 154, letter, 20, mono=True)
            if side < 0:
                p.dot(u, 154, 5)
            else:
                for d in (-1, 1):
                    p.line((u-6, 154+d*6), (u+6, 154-d*6), width=3)
            p.arrow((u, 154+side*17), (u, 154+side*75), RED, 4, 12)
            p.text(u+side*19, 154+side*53, "F", 18, RED, mono=True)
        p.line((x, 241), (x, 281), color=LINE, dash="3 5")
        p.text(x, 265, "Commutator", 18, GRAY)
        # Split metal ring shown face on, with fixed brushes on either side.
        p.dot(x, 344, 18, LINE, GRAY, 1.6)
        for side, letter in zip((-1, 1), "BA" if i else "AB"):
            p.add(f'<g transform="translate({x} 344) scale({side} 1)">')
            p.path("M5 -49 A49 49 0 0 1 5 49 L5 26 A26 26 0 0 0 5 -26Z",
                   INK, 2, SAND if letter=="A" else ICE)
            p.rect(49, -10, 32, 20, GRAY, INK, 2, 2)
            p.line((81, 0), (134, 0))
            p.add("</g>")
            p.text(x+side*36, 344, letter, 19, mono=True)
            p.text(x+side*149, 344, "+" if side<0 else "−", 25, mono=True)
            p.text(x+side*94, 379, "Brush", 17, GRAY)
            p.line((x+side*67, 355), (x+side*76, 366), color=GRAY, width=1.5)
    p.save("motor-dc")


def load(dc):
    p = Plate(822, 526)
    p.rect(12, 8, 798, 146, WASH, "none", radius=7)
    p.line((85, 49), (85, 121), (572, 121), (572, 49))
    for x, name in [(85, "12 V"), (572, "0.1 ω")]:
        p.dot(x, 85, 23, WHITE, INK, 2.4)
        p.text(x, 76, "+", 17)
        p.text(x, 95, "−", 17)
        p.text(x-52, 86, name, 18)
    p.part((85, 49), (308, 49), "R")
    p.text(196, 24, "2 Ω", 18)
    p.part((308, 49), (484, 49), "L")
    p.text(392, 24, "20 mH", 18)
    p.arrow((484, 49), (566, 49), TEAL, 3)
    p.text(526, 27, "i", 19, TEAL, mono=True)
    p.line((566, 49), (572, 49))
    for x, name in [(85, "a"), (308, "b"), (572, "d")]:
        p.joint(x, 49, INK, 4)
        p.text(x, 27, name, 17, mono=True)
    p.line((600, 85), (643, 85), color=GRAY, dash="5 5")
    p.dot(675, 85, 31, ICE, TEAL, 2.5)
    p.text(675, 85, "ω", 28)
    p.arrow((777, 85), (711, 85), RED, 3)
    p.text(741, 57, "Brake", 18, RED)
    current, speed = zip(*dc())
    for i, (name, data, top, col) in enumerate([
        ("Current (A)", current, 6, TEAL), ("Speed (rad/s)", speed, 120, INK)
    ]):
        y = 206 + 145*i
        p.text(69, y-25, name, 19, col, align="start")
        p.rect(70, y, 717, 100, WASH, "none")
        for val in (0, top/2, top):
            v = y+100-val*100/top
            p.text(56, v, int(val), 17, GRAY, align="end")
            p.line((70, v), (787, v), width=1.3, color=LINE)
        for j in range(7):
            x = 70 + 717*j/6
            p.line((x, y), (x, y+100), width=2 if j==3 else 1.2,
                   color=RED if j==3 else LINE, dash="5 5")
            if i:
                p.text(x, 473, f"{j/2:g}", 17, GRAY)
        p.line(*[(70+717*k/3000, y+100-val*100/top)
                 for k, val in enumerate((0, *data))], color=col, width=3.5)
    p.text(428, 180, "Brake", 18, RED)
    p.text(428, 506, "Time (s)", 19, GRAY)
    p.save("motor-load")


PHASES = [("A", TEAL, ""), ("B", RED, "10 5"), ("C", INK, "2 6")]


def stator():
    p = Plate(838, 394, field=True)
    p.text(207, 27, "Stator", 22)
    p.text(621, 27, "Cage rotor", 22)
    p.divide(414, 14, 380)
    x, y = 206, 214
    p.dot(x, y, 149, LINE, INK, 2.5)
    p.dot(x, y, 128, WHITE, INK, 1.6)
    for i, (label, col, dash) in enumerate(PHASES):
        for sign in (-1, 1):
            p.add(f'<g transform="translate({x} {y}) rotate({-i*120}) scale({sign} 1)">')
            p.rect(84, -19, 49, 38, LINE, INK, 1.7)
            for dx in (87, 96, 105, 114, 123):
                p.rect(dx, -27, 7, 54, col, WHITE, .7, 3)
            p.rect(77, -32, 8, 64, LINE, INK, 1.7)
            p.add("</g>")
        a = i*2*pi/3
        p.arrow((x, y), (x+69*cos(a), y-69*sin(a)), col, 4, 12, dash)
        p.text(x+170*cos(a), y-170*sin(a), label, 22, col, mono=True)
    p.dot(x, y, 6)
    p.path("M231 214 A25 25 0 0 0 193.5 192.35", GRAY, 1.6)
    p.text(230, 172, "120°", 15, GRAY)

    def ring(u, v):
        p.add(f'<g transform="translate({u} {v}) scale(.52 1)">')
        p.dot(0, 0, 91, SAND, INK, 3)
        p.dot(0, 0, 73, WHITE, INK, 3)
        p.add("</g>")

    # The return path for current is the pair of conducting end rings.
    ring(722, 178)
    for i in range(12):
        a = 2*pi*i/12
        dx, dy = 42*cos(a), 82*sin(a)
        if i == 3:
            p.line((453, 256), (801, 153), color=INK, width=19)
            p.line((453, 256), (801, 153), color=LINE, width=14)
        p.line((532+dx, 234+dy), (722+dx, 178+dy), color=INK, width=10)
        p.line((532+dx, 234+dy), (722+dx, 178+dy), color=COPPER, width=6)
    ring(532, 234)
    p.line((453, 256), (532, 234), color=INK, width=19)
    p.line((453, 256), (532, 234), color=LINE, width=14)
    p.text(546, 88, "Bars", 19)
    p.line((567, 101), (596, 135), color=GRAY, width=1.8)
    p.text(609, 359, "End rings", 19)
    p.line((556, 352), (534, 327), color=GRAY, width=1.8)
    p.line((664, 352), (728, 275), color=GRAY, width=1.8)
    p.save("motor-stator")


def compass(p, x, y, angle, r=38):
    p.dot(x, y, r, WHITE, LINE, 1.6)
    for i in range(12):
        a = i*pi/6
        p.line((x+(r-4)*cos(a), y+(r-4)*sin(a)), (x+r*cos(a), y+r*sin(a)),
               width=1.5, color=GRAY if i%3==0 else LINE)
    p.arrow((x, y), (x+(r-7)*cos(angle), y-(r-7)*sin(angle)), TEAL, 4.5, 13)
    p.dot(x, y, 4.5, INK)


def waves(p, curves, ticks, box):
    left, top, w, h = box
    p.rect(left, top, w, h, WASH, "none")
    for val in (-1, -.5, 0, .5, 1):
        y = top+h*(1-val)/2
        p.text(left-13, y, f"{val:g}".replace("-", "−"), 16, GRAY, align="end")
        p.line((left, y), (left+w, y), color=GRAY if not val else LINE, width=1.3)
    for i in range(ticks+1):
        x = left+w*i/ticks
        p.line((x, top), (x, top+h), color=GRAY, width=1.4, dash="3 5")
    for values, col, dash in curves:
        p.line(*[(left+w*i/(len(values)-1), top+h*(1-v)/2) for i, v in enumerate(values)],
               color=col, width=3.7, dash=dash)
        for i in range(ticks+1):
            value = values[(len(values)-1)*i//ticks]
            p.dot(left+w*i/ticks, top+h*(1-value)/2, 4.7, col, WHITE, 1.4)


def phases(field):
    p = Plate(848, 456)
    p.text(128, 24, "Current (A)", 19)
    readings = [field(n/18000) for n in range(361)]
    curves = []
    for i, (label, col, dash) in enumerate(PHASES):
        x = 404+133*i
        p.line((x, 24), (x+50, 24), color=col, width=3.5, dash=dash)
        p.text(x+71, 24, label, 21, col, mono=True)
        curves.append(([a[i] for a, _, _ in readings], col, dash))
    waves(p, curves, 6, (87, 59, 696, 191))
    for i in range(7):
        x = 87+116*i
        p.text(x, 279, f"{i*60}°", 18)
        p.text(x, 304, f"{i*20/6:.2f}", 16, GRAY)
        p.line((x, 319), (x, 339), color=LINE, width=1.7)
        _, u, v = readings[i*60]
        compass(p, x, 378, atan2(v, u))
    p.text(26, 304, "ms", 16, GRAY)
    p.text(435, 440, "Rotating field", 19, TEAL)
    p.save("motor-phases")


def start():
    p = Plate(814, 414, field=True)
    p.rect(12, 13, 294, 388, WHITE, LINE, 1.5, 6)
    p.text(159, 44, "Single phase", 21)
    p.line((54, 199), (54, 95), (258, 95))
    p.line((54, 247), (54, 347), (258, 347))
    p.dot(54, 223, 24, WHITE, INK, 2.4)
    p.path("M38 223 q8 -21 16 0 t16 0", TEAL, 3)
    p.text(54, 273, "AC", 17)
    for x, title, col in [(143, "X", TEAL), (258, "Y", RED)]:
        p.text(x, 73, title, 20, col, mono=True)
        p.arrow((x, 95), (x, 129), col, 3.4, 10)
        if title == "Y":
            p.part((x, 129), (x, 203), "C")
            p.text(x-37, 166, "C", 18)
        else:
            p.line((x, 129), (x, 203))
        p.part((x, 203), (x, 310), "L")
        p.line((x, 310), (x, 347))
    for y in (95, 347):
        p.joint(143, y, INK, 4)
    p.text(143, 375, "Main", 17, TEAL)
    p.text(258, 375, "Auxiliary", 17, RED)
    p.rect(319, 13, 483, 388, WHITE, LINE, 1.5, 6)
    p.text(428, 44, "Current (A)", 18)
    for i, (letter, col, dash) in enumerate([("X", TEAL, ""), ("Y", RED, "8 5")]):
        x = 565+111*i
        p.line((x, 44), (x+44, 44), color=col, width=3.5, dash=dash)
        p.text(x+60, 44, letter, 19, col, mono=True)
    theta = [i*pi/180 for i in range(361)]
    waves(p, [([sin(a) for a in theta], TEAL, ""),
              ([cos(a) for a in theta], RED, "8 5")], 4, (390, 82, 370, 152))
    for i in range(5):
        x = 390+92.5*i
        p.text(x, 259, i*5, 17)
        compass(p, x, 341, pi/2-i*pi/2, 33)
    p.text(348, 259, "ms", 16, GRAY)
    p.text(576, 290, "Rotating field", 18, TEAL)
    p.save("motor-start")


if __name__ == "__main__":
    with example_path("6/physics.py", "6/electronics.py", "6/motors.py"):
        import motors
        dc_motor()
        load(motors.dc)
        stator()
        phases(motors.field)
        start()
