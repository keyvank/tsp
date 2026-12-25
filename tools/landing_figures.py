"""The return of a booster, then five plates from the landing.py experiment."""
import math

from examples import example_path
from plates import (Plate, INK, GRAY, LINE, ICE, TEAL, WASH, WHITE, SAND, RED,
                    COPPER)


def booster(p, x, y, scale=1, angle=0, *, legs=False, fins=True, fire=False):
    """Local origin at foot level. Nozzle, struts, interstage and grid fins."""
    p.add(f'<g transform="translate({x} {y}) rotate({angle}) scale({scale})">')
    if fire:
        p.path("M-6 -9 Q-9 4 0 29 Q9 4 6 -9Z", RED, 1.6, COPPER)
        p.path("M-3 -8 L0 16 L3 -8Z", SAND, 1.4, WHITE)
    for dx in (-6, 0, 6):
        p.poly((dx-1.6, -17), (dx+1.6, -17), (dx+3, -10),
               (dx-3, -10), fill=GRAY, width=1.2)
    p.rect(-9, -126, 18, 110, WHITE, INK, 2.4, 2)
    p.rect(3, -122, 5, 103, LINE, "none")
    p.rect(-9, -126, 18, 17, INK, INK, 1)
    p.rect(-9, -22, 18, 6, GRAY, INK, 1)
    for h in (-102, -65, -33):
        p.line((-8, h), (8, h), width=1.1, color=GRAY)
    p.line((-3, -91), (-3, -71), color=TEAL, width=3)
    for side in (-1, 1):
        p.add(f'<g transform="scale({side} 1)">')
        if fins:
            p.rect(9, -115, 16, 9, ICE, INK, 1.6, 1)
            for u in (13, 17, 21):
                p.line((u, -115), (u, -106), width=1)
            p.line((9, -110.5), (25, -110.5), width=1)
        if legs:
            p.line((8, -43), (30, -1), color=INK, width=2.8)
            p.poly((8, -23), (30, -1), (12, -9), (8, -15), fill=LINE, width=1.6)
            p.line((25, 0), (34, 0), width=3.5)
        else:
            p.poly((9, -52), (13, -20), (9, -17), fill=GRAY, width=1.5)
        p.add("</g>")
    p.add("</g>")


def ship(p, x, y, scale=1):
    p.add(f'<g transform="translate({x} {y}) scale({scale})">')
    p.poly((-90, 0), (90, 0), (74, 22), (-78, 22), fill=GRAY, width=2)
    p.line((-88, 2), (88, 2), color=INK, width=5)
    p.line((-32, 2), (32, 2), color=COPPER, width=3)
    for i in range(-5, 6):
        p.dot(i*13, 13, 2, WHITE)
    for sign in (-1, 1):
        p.rect(69*sign-7, -13, 14, 12, ICE, INK, 1.7)
        p.line((sign*69, -13), (sign*69, -27), width=1.8)
    p.add("</g>")


def recovery():
    p = Plate(840, 458, field=True)
    # Schematic trajectories, not a reconstruction of a particular launch.
    p.path("M0 400 Q82 391 157 414 H840 V458 H0Z", "none", 0, ICE)
    for row in range(3):
        y = 418 + 14*row
        p.path(f"M115 {y} q11 -6 22 0" + "t22 0"*32, TEAL, 1.4)
    p.poly((0, 391), (115, 391), (163, 413), (185, 458), (0, 458),
           fill=LINE, color=GRAY, width=1.6)
    p.path("M73 379 C69 291 104 205 219 141 Q320 84 430 55 T780 22",
           GRAY, 2, dash="6 6")
    p.path("M219 141 C410 31 615 147 688 257 Q735 325 735 390",
           TEAL, 3.5)
    p.arrow((126, 222), (148, 198), GRAY, tip=12)
    p.arrow((551, 29), (591, 25), GRAY, tip=13)
    p.arrow((431, 102), (464, 110), TEAL, tip=13)
    p.arrow((704, 281), (718, 307), TEAL, tip=12)
    p.joint(219, 141, RED)
    p.text(135, 120, "Separation", 20)
    p.line((188, 120), (212, 137), color=GRAY, width=1.6)
    for y in (390, 385):
        p.line((34, y), (117, y), width=4)
    booster(p, 73, 337, .63, 5, fins=False, fire=True)
    p.poly((74, 258), (77, 228), (83, 215), (88, 228), (85, 259), fill=WHITE, width=2)
    p.line((78, 243), (86, 244), width=3)
    p.text(90, 430, "Launch", 19)
    p.add('<g transform="translate(345 77) rotate(-17)">')
    p.poly((0, -6), (38, -6), (53, 0), (38, 6), (0, 6), fill=WHITE, width=2)
    p.line((33, -5), (33, 5), width=4)
    p.poly((0, -4), (-7, -6), (-7, 6), (0, 4), fill=GRAY, width=1.4)
    p.poly((-8, -4), (-37, 0), (-8, 4), fill=SAND, color=RED, width=1.6)
    p.add("</g>")
    p.text(326, 26, "Second stage", 20, GRAY)
    booster(p, 378, 97, .58, -89, fins=False)
    p.text(323, 148, "First stage", 20, TEAL)
    booster(p, 583, 170, .65, -53, fire=True)
    p.text(568, 74, "Entry burn", 20)
    p.line((562, 91), (558, 129), color=GRAY, width=1.6)
    booster(p, 687, 255, .76, -26, fire=True)
    p.text(737, 140, "Grid fins", 19)
    p.line((707, 155), (668, 179), color=GRAY, width=1.6)
    p.text(552, 252, "Landing burn", 20)
    p.line((624, 252), (674, 242), color=GRAY, width=1.6)
    ship(p, 735, 391)
    booster(p, 735, 390, .75, legs=True)
    p.text(595, 350, "Legs", 19)
    p.line((622, 350), (718, 377), color=GRAY, width=1.6)
    p.text(567, 394, "Drone ship", 20)
    p.line((624, 394), (645, 394), color=GRAY, width=1.6)

    # A magnified fin makes its lattice visible even in the printed edition.
    p.rect(199, 205, 224, 172, WHITE, LINE, 1.7, 6)
    p.text(311, 229, "Grid fin", 19, TEAL)
    p.add('<g transform="translate(236 268) skewY(-9)">')
    p.poly((0, 0), (16, -9), (163, -9), (147, 0), fill=LINE, width=1.8)
    p.poly((147, 0), (163, -9), (163, 75), (147, 84), fill=GRAY, width=1.8)
    p.rect(0, 0, 147, 84, WASH, INK, 3)
    for i in range(1, 7):
        p.line((21*i, 0), (21*i, 84), color=TEAL, width=2.6)
    for y in (21, 42, 63):
        p.line((0, y), (147, y), color=TEAL, width=2.6)
    p.line((-23, 42), (0, 42), width=8)
    p.add("</g>")
    p.save("booster-return")


def burn(lab):
    p = Plate(836, 416, field=True)
    path = lab["drop"]()
    p.line((38, 332), (793, 332), color=GRAY, width=2)
    p.text(100, 26, "Height (m)", 18, GRAY)
    p.text(687, 26, "Time (s)", 18, GRAY)
    p.arrow((749, 26), (803, 26), GRAY, 2, 10)
    pts = [(86+t*81, 332-h) for t, h, v, thrust in path]
    p.line(*pts, color=TEAL, width=2.6, dash="6 5")
    for time in range(0, 9, 2):
        t, h, v, thrust = min(path, key=lambda row: abs(row[0]-time))
        x, y = 86+81*time, 332-h
        if thrust:
            p.line((x, y), (x, 332), color=LINE, width=1.6, dash="4 5")
        else:
            ship(p, x, y, .83)
        booster(p, x, y, .64, legs=True, fire=bool(thrust))
        p.text(x-39, y-1 if thrust else y-22, round(h), 19, TEAL, align="end", mono=True)
        p.line((x-34, y), (x-23, y), color=TEAL, width=2)
        p.text(x+29, y-66, f"{abs(v):.0f} m/s", 18, RED, align="start")
        p.arrow((x+44, y-43), (x+44, y-43+max(8, abs(v)*1.5)), RED, 3.4, 8)
        p.dot(x, 382, 18, ICE, TEAL, 1.8)
        p.text(x, 382, time, 19, mono=True)
    p.save("booster-burn")


def loop(lab):
    p = Plate(838, 339, field=True)
    flight = lab["drop"](1.1)
    t, h, v, up = flight[100]
    goal, speed = lab["target"](t)
    kp, ki, kd = lab["pid"]
    contributions = (kp*(goal-h), ki*sum((lab["target"](t0)[0]-h0)*(t1-t0)
                     for (t0, h0, *_), (t1, *_) in zip(flight[:100], flight[1:])),
                     kd*(speed-v))
    assert math.isclose(16+sum(contributions), up)
    for y, title, a, b in [(20, "Plan", goal, speed), (223, "Measured", h, v)]:
        p.panel(16, y, 191, 95, WHITE, TEAL)
        p.text(111, y+20, title, 19, TEAL)
        p.text(111, y+48, f"{a:.2f} m", 18, mono=True)
        p.text(111, y+74, f"{b:.2f} m/s", 18, mono=True)
    p.arrow((111, 115), (111, 146), INK, 2.4, 9)
    p.arrow((111, 223), (111, 193), INK, 2.4, 9)
    p.dot(111, 169, 23, WHITE, INK, 2)
    p.text(111, 169, "−", 28)
    p.line((134, 169), (245, 169))
    p.text(190, 149, "Errors", 18)
    p.line((245, 84), (245, 254))
    p.joint(245, 169, INK, 4)
    for i, val in enumerate(contributions):
        y = 84+85*i
        p.arrow((245, y), (281, y), INK, 2.4, 10)
        p.panel(281, y-23, 155, 46)
        p.text(358, y, f"{'PID'[i]}  {val:.2f} kN", 19, mono=True)
        p.line((436, y), (469, y), (469, 169), color=TEAL)
    p.joint(469, 169, TEAL, 4)
    p.arrow((469, 169), (510, 169))
    p.panel(481, 23, 104, 49, SAND, RED)
    p.text(533, 47, "16 kN", 19, mono=True)
    p.arrow((533, 72), (533, 145), RED)
    p.dot(533, 169, 23, WHITE, INK, 2.3)
    p.text(533, 169, "+", 25)
    p.arrow((556, 169), (700, 169), INK, 3)
    p.text(627, 145, f"{up:.2f} kN", 20, RED, mono=True)
    booster(p, 748, 209, 1, fire=True, legs=True)
    p.text(749, 53, "1.1 t", 19, mono=True)
    p.line((748, 253), (748, 296), (253, 296), color=GRAY, width=2.5)
    p.arrow((253, 296), (207, 296), GRAY)
    p.text(494, 317, "Feedback", 18, GRAY)
    p.save("booster-loop")


def legend(p, x, y, text, col, dash):
    p.line((x, y), (x+47, y), color=col, width=3.5, dash=dash)
    p.text(x+61, y, text, 19, col, align="start")


def axes(p, box, xticks, yticks):
    x, y, w, h = box
    p.rect(x, y, w, h, WASH, "none")

    def point(a, b):
        return (x+w*(a-xticks[0])/(xticks[-1]-xticks[0]),
                y+h*(yticks[-1]-b)/(yticks[-1]-yticks[0]))

    for a in xticks:
        u, _ = point(a, 0)
        p.line((u, y), (u, y+h), color=LINE, width=1.3, dash="3 5")
        p.text(u, y+h+21, a, 17, GRAY)
    for b in yticks:
        _, v = point(0, b)
        p.line((x, v), (x+w, v), color=GRAY if b == 0 else LINE, width=1.4)
        p.text(x-12, v, b, 17, GRAY, align="end")
    return point


def comparison(lab):
    p = Plate(822, 488)
    p.text(134, 24, "Height error (m)", 20)
    p.text(116, 255, "Thrust (kN)", 20)
    ticks = range(0, 9)
    height = axes(p, (66, 50, 727, 142), ticks, [-.3, 0, .3, .6, .9, 1.2])
    force = axes(p, (66, 279, 727, 144), ticks, [15, 16, 17, 18, 19, 20])
    p.line(force(0, 17.6), force(8, 17.6), color=GRAY, dash="12 5", width=1.7)
    legend(p, 609, 255, "17.6 kN", GRAY, "12 5")
    for i, (name, gains, col, dash) in enumerate([
        ("P", (3, 0, 0), RED, "3 5"), ("PD", lab["pd"], INK, "10 6"),
        ("PID", lab["pid"], TEAL, "")
    ]):
        legend(p, 380+138*i, 24, name, col, dash)
        path = lab["drop"](1.1, gains)
        for points in [
            [height(t, lab["target"](t)[0]-h) for t, h, v, u in path],
            [force(t, u) for t, h, v, u in path[:-1]]
        ]:
            p.line(*points, color=col, width=3.3, dash=dash)
            p.dot(*points[-1], 5, col, WHITE, 1.5)
    p.text(429, 472, "Time (s)", 19)
    p.save("booster-pid")


def thrust():
    p = Plate(820, 373, field=True)
    p.divide(402, 25, 348)
    booster(p, 218, 278, 1.86, legs=True)
    # Nozzle and reaction lie on the same line, with opposite directions.
    p.poly((206, 259), (231, 259), (240, 351), fill=SAND, color=COPPER, width=2)
    p.arrow((218, 261), (238, 341), RED, 3, 11)
    p.text(304, 332, "Exhaust", 18, RED)
    p.dot(218, 154, 7, WHITE, INK, 2.3)
    p.line((169, 154), (64, 154), color=GRAY, width=1.8)
    p.line((174, 154), (209, 154), color=GRAY, width=1.8)
    p.text(95, 134, "Center of mass", 18, GRAY)
    p.arrow((218, 260), (162, 36), TEAL, 4, 14)
    p.text(93, 57, "Thrust", 20, TEAL)
    p.line((218, 164), (218, 230), color=WHITE, width=7)
    p.arrow((218, 162), (218, 233), INK, 3.4)
    p.text(317, 207, "Weight", 19)
    p.text(317, 233, "10 kN", 17, GRAY, mono=True)
    p.line((226, 205), (270, 205), color=GRAY, width=1.6, dash="3 4")
    p.rect(590, 59, 15, 15, WHITE, GRAY, 1.6)
    p.arrow((605, 299), (605, 59), INK, 3)
    p.arrow((605, 59), (545, 59), INK, 3)
    p.arrow((605, 299), (545, 59), TEAL, 4, 14)
    p.dot(605, 299, 5, INK)
    p.text(575, 32, "4 kN", 19, mono=True)
    p.text(670, 180, "16 kN", 20, mono=True)
    p.text(499, 180, "16.49 kN", 19, TEAL, mono=True)
    p.text(603, 336, "Thrust components", 20)
    p.save("booster-thrust")


def wind(lab):
    p = Plate(832, 537)
    tracks = []
    for x, name, col, dash, gains, guard in [
        (40, "No steering", GRAY, "3 6", lab["off"], True),
        (289, "Windup", RED, "10 6", lab["lateral"], False),
        (551, "With guard", TEAL, "", lab["lateral"], True)
    ]:
        legend(p, x, 22, name, col, dash)
        tracks.append((lab["steer"](gains, guard), col, dash))
    p.text(115, 61, "Height (m)", 18)
    pos = axes(p, (64, 80, 728, 231), [-15, -10, -5, 0, 5, 10, 15, 20, 25, 30, 35, 40, 45],
               [0, 50, 100, 150, 200])
    p.line(pos(0, 0), pos(0, 200), color=INK, width=2, dash="4 6")
    p.line(pos(-1, 0), pos(1, 0), color=INK, width=7)
    p.line(pos(-15, 80), pos(45, 80), color=GRAY, width=1.4, dash="3 6")
    p.text(*pos(41, 90), "3 s", 17, GRAY, mono=True)
    p.text(686, 351, "Sideways position (m)", 18, GRAY)
    p.text(151, 370, "Sideways thrust (kN)", 18)
    force = axes(p, (64, 391, 728, 91), range(9), [-4, 0, 4])
    for path, col, dash in tracks:
        p.line(*(pos(x, h) for t, h, x, u, s in path), color=col, width=3.5, dash=dash)
        for j in (0, 200, 300, 400, 600, len(path)-1):
            t, h, x, u, s = path[j]
            p.dot(*pos(x, h), 5, col, WHITE, 1.5)
        p.line(*(force(t, s) for t, h, x, u, s in path[:-1]), color=col, width=3, dash=dash)
        p.dot(*force(3, path[300][-1]), 5.5, col, WHITE, 1.6)
    p.text(429, 524, "Time (s)", 18)
    p.save("booster-wind")


if __name__ == "__main__":
    with example_path("6/physics.py", "6/landing.py"):
        import landing
    env = vars(landing)
    recovery()
    burn(env)
    loop(env)
    comparison(env)
    thrust()
    wind(env)
