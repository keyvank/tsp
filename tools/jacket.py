"""The two covers and seven chapter engravings, drawn as curves and ruled surfaces."""
from math import cos, sin, tau, pi, exp, hypot
from pathlib import Path

from plates import Plate, TEAL, RED, LINE, WHITE


ART = Path(__file__).resolve().parents[1] / "src/art"
MIDNIGHT = "#102837"


def mix(a, b, t):
    a, b = bytes.fromhex(a[1:]), bytes.fromhex(b[1:])
    return "#" + "".join("%02x" % round(v+(w-v)*t) for v, w in zip(a, b))


def jacket():
    p = Plate(1250, 1100)

    def center(t):
        # A (2,3) torus knot. Positive z points towards the reader.
        r = 318 + 151*cos(3*t)
        a = 2*t+pi/2-.23
        return (r*cos(a), -r*sin(a), 185*sin(3*t))

    def circle(t):
        x, y, z = center(t)
        a, b, c = center(t+0.001)
        dx, dy, dz = a-x, b-y, c-z
        d = hypot(dx, dy)
        x1, y1 = dx/d, dy/d
        depth = dz/hypot(d, dz)
        r = 119 + 11*cos(6*t)
        return z, [(632+.95*(x+r*(-y1*cos(s)+depth*x1*sin(s))),
                    587+.95*(y+r*(x1*cos(s)+depth*y1*sin(s))))
                   for s in (tau*j/54 for j in range(55))]

    strands = []
    for i in range(288):
        t = i*tau/288
        z, ring = circle(t)
        color = mix("#40cfba", "#ffe4a0", .5+.5*cos(t-.65))
        if sin(t+1.6) > .49:
            color = mix(color, "#ff6d43", (sin(t+1.6)-.49)/.51)
        color = mix(MIDNIGHT, color, .77+.23*z/185)
        strands.append((z, ring, color))
    for z, ring, color in sorted(strands):
        p.poly(*ring, fill=MIDNIGHT, color=color, width=2.6)
    p.save("../art/knot")


def weave():
    """Five copper strands and eight green ones, interleaved at the far end."""
    p = Plate(1360, 496)
    copper, green = [], []
    # Distribute the five warm terminals among the eight cool ones.
    for warm, slots in [(True, (1, 3, 6, 9, 11)), (False, (0, 2, 4, 5, 7, 8, 10, 12))]:
        paths = copper if warm else green
        count = len(slots)
        for i, slot in enumerate(slots):
            u = i / (count - 1)
            d = u - .5
            start = (125 if warm else 345) + (i - (count-1)/2)*18
            end = 248 + 16*(slot-6)
            if warm:
                color = mix("#ff7046", "#ffcb79", u)
                a, b = 377+117*d, 98+114*d
                segments = (
                    f"M30 {start} H108 C{310-90*d} {start} {262-45*d} {a} 483 {a}",
                    f"M483 {a} C{720+80*d} {a} {608+72*d} {b} 826 {b}",
                    f"M826 {b} C{1064-85*d} {b} 1026 {end} 1252 {end} H1330",
                )
            else:
                color = mix("#9be8ba", "#28c7bb", u)
                a, b = 119+158*d, 370+158*d
                segments = (
                    f"M30 {start} H108 C{337+90*d} {start} {288+90*d} {a} 507 {a}",
                    f"M507 {a} C{743-110*d} {a} {657-110*d} {b} 880 {b}",
                    f"M880 {b} C{1040+75*d} {b} 1088 {end} 1252 {end} H1330",
                )
            paths.append((segments, color, start, end))
    # Alternate which bundle crosses on top. Only the ink overlaps at
    # the joins; a rounded under-stroke would nick the preceding curve.
    for i in range(3):
        back, front = (green, copper) if i == 1 else (copper, green)
        for segments, color, _, _ in back:
            p.path(segments[i], color, width=3.6)
        p.add('<g stroke-linecap="butt">')
        for segments, _, _, _ in front:
            p.path(segments[i], MIDNIGHT, width=11)
        p.add("</g>")
        for segments, color, _, _ in front:
            p.path(segments[i], color, width=3.6)
    for _, color, start, end in copper + green:
        for x, y in ((30, start), (1330, end)):
            p.dot(x, y, 5.3, MIDNIGHT, color, 3.4)
    p.save("../art/weave")


def chapter(n):
    p = Plate(1050, 250)
    if n == 0:
        for i in range(55):
            u = i/54
            p.line(*[(x, 125+(u-.5)*190*cos(x/116)+30*sin(x/86+u*5))
                     for x in range(12, 1040, 4)], color=RED if i == 28 else TEAL,
                   width=1.6 if i != 28 else 3.2)
    if n == 1:
        for i in range(25):
            x = 25+i*41
            for j in range(4):
                y = 33+j*57
                v = 13 if (i // 2**j)%2 else -13
                color = RED if j == 2 else TEAL
                if i < 24:
                    u = 13 if ((i+1) // 2**j)%2 else -13
                    p.line((x,y+v), (x+20,y+v), (x+20,y+u), (x+41,y+u), color=color)
                p.dot(x, y+v, 3.8, WHITE, color, 2)
    if n == 2:
        for i in range(33):
            p.line(*[(x,125+(17+94*(sin(x/240)**2))*sin(x/42+i/9*sin(x/206)))
                     for x in range(10, 1040, 2)], width=1.9,
                   color=RED if i in (0, 1) else TEAL)
    if n == 3:
        for j in reversed(range(36)):
            def f(x):
                r = hypot((x-540)/56, (j-17)/2.2)
                return 159-j*2.9-115*cos(r*.74)*exp(-r*r/43)
            pts = [(x, f(x)) for x in range(12,1040,4)]
            p.poly(*pts, (1036,249), (12,249), fill=WHITE, color="none")
            p.line(*pts, width=2, color=RED if j == 17 else TEAL)
    if n == 4:
        previous = []
        for i, count in enumerate([3,5,8,6,9,5,3]):
            nodes = [(27+166*i, 125+(j-(count-1)/2)*27) for j in range(count)]
            for j, a in enumerate(nodes):
                for k, b in enumerate(previous):
                    p.line(a, b, color=LINE, width=1.3)
            if previous:
                p.line(previous[i%len(previous)], nodes[(i+1)%count], color=RED, width=4)
            previous = nodes
        for i, count in enumerate([3,5,8,6,9,5,3]):
            for j in range(count):
                p.dot(27+166*i, 125+(j-(count-1)/2)*27, 8,
                      RED if j == (i+1)%count else WHITE, TEAL)
    if n == 5:
        for j in range(4):
            for i in range(59):
                points = []
                for v in [i, (i*(j+2)) % 59]:
                    points.append((152+j*249+107*cos(tau*v/59), 125+107*sin(tau*v/59)))
                p.line(*points, color=RED if i%13 == 3 else TEAL, width=1.8)
    if n == 6:
        for j in range(4):
            for i in range(16):
                a = (i-7.5)*.117
                p.line(*[(153+j*248+104*cos(t)*cos(a)-42*sin(t)*sin(a),
                          125+104*cos(t)*sin(a)+42*sin(t)*cos(a))
                         for t in (tau*k/100 for k in range(101))], width=1.6, color=TEAL)
            t = j*1.72-.8
            p.dot(153+j*248+104*cos(t), 125+42*sin(t), 13, RED, WHITE)
    p.save(f"../art/chapter-{n}")


if __name__ == "__main__":
    ART.mkdir(exist_ok=True)
    jacket()
    weave()
    for n in range(7):
        chapter(n)
