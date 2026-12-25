"""A single spot, its three controls and three exposures from the printed CRT."""
from itertools import groupby

from manuscript import split_experiment
from plates import Plate, COPPER, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY, WASH


def tube():
    p = Plate(834, 362, field=True)
    p.path("M58 144 H326 C428 144 527 70 654 22 Q686 10 692 40 "
           "Q720 180 692 320 Q686 350 654 338 C527 290 428 216 326 216 H58 Z",
           INK, 3.2, WHITE)
    p.path("M679 35 Q707 180 679 325", TEAL, 11)
    p.path("M674 35 Q702 180 674 325", ICE, 4)
    p.text(760, 48, "Phosphor", 19)
    p.line((742, 65), (716, 85), (687, 85), color=GRAY, width=1.6)
    p.text(761, 232, "Glass", 19)
    p.line((744, 247), (723, 263), (701, 263), color=GRAY, width=1.6)
    p.text(584, 278, "Vacuum", 18, GRAY)

    # Heated cathode, apertures in the control grid and focusing electrodes.
    p.line((20, 167), (81, 167), (93, 193), (105, 167), (117, 193), (20, 193),
           color=RED, width=3)
    p.path("M111 157 H126 V203 H111", INK, 6)
    p.text(86, 102, "Cathode", 19)
    p.line((86, 118), (86, 130), (125, 154), color=GRAY, width=1.7)
    p.text(77, 260, "Heater", 19, RED)
    p.line((77, 240), (77, 221), (94, 194), color=RED, width=1.7)
    p.line((175, 240), (175, 194), color=RED, width=2)
    p.text(175, 260, "B", 22, RED, mono=True)
    p.text(175, 102, "Grid", 19)
    p.line((175, 119), (175, 166), color=GRAY, width=1.6)
    p.text(254, 102, "Anode", 19)
    p.line((254, 119), (254, 157), color=GRAY, width=1.6)
    for sign in (-1, 1):
        y = 180+18*sign
        p.line((175, y-9*sign), (175, y+7*sign), width=5)
        p.rect(223, y-5, 65, 10, LINE, INK, 2, 2)
        p.text(254, y+39*sign, "+", 22, RED)
        # A cut through the deflection yoke outside the glass.
        p.add(f'<g transform="translate(0 180) scale(1 {sign})">')
        p.poly((337, 40), (419, 58), (414, 83), (331, 64), fill=SAND, width=2)
        for i in range(7):
            x = 342 + 11*i
            p.line((x, 40+2.4*i), (x-6, 65+2.4*i), color=COPPER, width=6)
        p.add("</g>")
    p.text(378, 71, "Coils", 20)
    p.text(378, 294, "X   Y", 22, RED, mono=True)
    p.line((359, 277), (359, 250), color=RED, width=2)
    p.line((397, 277), (397, 258), color=RED, width=2)

    p.poly((131, 171), (232, 180), (131, 189), color="none", fill=ICE)
    for y in (173, 180, 187):
        p.line((131, y), (232, 180), color=TEAL, width=1.9)
    p.arrow((232, 180), (324, 180), TEAL, 3.4)
    for y in (180, 289):
        p.path(f"M325 180 Q390 180 446 {180+(y-180)*.2} L{693-(y-180)*.07} {y}",
               GRAY, 2, dash="6 6")
    p.path("M322 180 Q395 180 451 163 L689 107", TEAL, 4)
    p.arrow((512, 149), (554, 139), TEAL, 3.4, 14)
    p.text(552, 210, "Electron beam", 19, TEAL)
    p.line((488, 202), (469, 189), (469, 160), color=TEAL, width=1.6)
    p.dot(689, 107, 9, SAND, RED, 2.4)
    p.dot(689, 107, 4, WHITE)
    for dy in (-1, 0, 1):
        p.line((714, 107+dy*7), (734, 107+dy*19), color=COPPER, width=3)
    p.text(771, 148, "Light", 20, RED)
    p.save("crt-tube")


def sweep(letter, samples):
    p = Plate(828, 506, field=True)
    p.rect(15, 13, 798, 175, WHITE, LINE, 1.6, 6)
    p.text(195, 36, "Beam path", 20)
    p.text(639, 36, "Screen", 20)
    p.arrow((361, 114), (454, 114), GRAY, 2.4)
    p.rect(496, 56, 286, 115, INK, INK, 2, 6)
    for row, values in enumerate(letter):
        y = 76+38*row
        p.arrow((80, y), (310, y), TEAL, 3, 10)
        p.arrow((311, y), (79, 76+38*((row+1) % 3)), RED, 2, 9, "5 5")
        for col, value in enumerate(values):
            p.dot(79+58*col, y, 5, TEAL if value else WHITE, TEAL, 2)
            p.rect(502+56*col, y-14, 50, 28, WHITE if value else GRAY, "none", radius=3)
    p.dot(195, 95, 6, SAND, RED, 2)
    p.text(211, 81, "5", 16, RED, mono=True)
    p.rect(15, 202, 798, 290, WHITE, LINE, 1.6, 6)
    for j in (5, 12, 19):
        p.rect(80+34*j, 213, 68, 238, SAND, "none")
    for n in range(len(samples)):
        x = 97+34*n
        p.line((x, 218), (x, 451), color=RED if n==5 else LINE,
               width=1.4, dash="2 5")
        p.text(x, 471, n, 16, RED if n==5 else GRAY, mono=True)
    p.text(47, 470, "Tick", 16, GRAY)
    for j, (name, top) in enumerate(zip("XYB", (4, 2, 255))):
        y = 272+83*j
        p.text(34, y-25, name, 23, mono=True)
        p.text(74, y-47, top, 15, GRAY, align="end", mono=True)
        p.text(74, y, "0", 15, GRAY, align="end", mono=True)
        p.line((84, y), (793, y), color=LINE, width=1.6)
        points = []
        for n, state in enumerate(samples):
            u, v = 97+34*n, y-47*state[j]/top
            if j == 2:
                points.extend([(u-17, v), (u+17, v)])
            else:
                points.append((u, v))
        p.line(*points, color=TEAL, width=3.1)
        for n, state in enumerate(samples):
            p.dot(97+34*n, y-47*state[j]/top, 4.5, RED if n==5 else INK, WHITE, 1.2)
    p.save("crt-sweep")


def moon(env):
    picture = env["moon"]()
    scan, camera = env["scan"], env["photograph"]
    ticks = list(scan(picture))
    frames = [ticks[:len(ticks)//2], ticks, scan(picture, False)]
    p = Plate(840, 252, field=True)
    for i, (name, signals) in enumerate(zip(["Half a frame", "Full frame", "Beam left on"], frames)):
        x = 20 + i*280
        p.text(x+120, 26, name, 21)
        p.rect(x-6, 48, 252, 192, GRAY, INK, 2, 7)
        # Preserve the sample values exactly. Combine runs of equal gray to
        # avoid hairlines between neighboring pixels when printing the SVG.
        paths = {}
        for y, row in enumerate(camera(96, 72, signals)):
            u = 0
            for value, group in groupby(row):
                length = len(list(group))
                paths.setdefault(value, []).append(f"M{u} {y}h{length}v1h-{length}Z")
                u += length
        p.add(f'<g transform="translate({x} 54) scale(2.5)" shape-rendering="crispEdges">')
        for value, runs in paths.items():
            p.path("".join(runs), "none", 0, "#"+f"{value:02x}"*3)
        p.add("</g>")
    p.save("crt-moon")


if __name__ == "__main__":
    _, blocks = split_experiment(6, "crt-tv")
    env = {"__name__": "diagram"}
    exec("\n".join(blocks), env)
    tube()
    sweep(env["letter"], list(env["scan"](env["letter"])))
    moon(env)
