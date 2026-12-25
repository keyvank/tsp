"""The two covers and seven chapter engravings. Run after the teaching plates."""
from math import cos, sin, tau, pi, exp, hypot
import xml.etree.ElementTree as ET

from compute_figures import latch
from plates import ASSETS, Plate, TEAL, RED, LINE, WHITE, xy


ART = ASSETS.parent / "art"
MIDNIGHT = "#102837"
MINT, SEA, COPPER = "#78f0ce", "#21c8b7", "#ff854e"


def mix(a, b, t):
    a, b = bytes.fromhex(a[1:]), bytes.fromhex(b[1:])
    return "#" + "".join("%02x" % round(v+(w-v)*t) for v, w in zip(a, b))


def knot():
    """Keep the original frontispiece available as a standalone engraving."""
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


def network(p, x, y, dx, dy, *, night=False):
    """Think! — show the same path through the same seven layers at both scales."""
    layers = [[(x+i*dx, y+(j-(count-1)/2)*dy) for j in range(count)]
              for i, count in enumerate([3,5,8,6,9,5,3])]
    active = COPPER if night else RED
    for i, (left, right) in enumerate(zip(layers, layers[1:]), 1):
        for a in right:
            for b in left:
                p.line(a, b, color="#35858a" if night else LINE, width=1.6 if night else 1.3)
        p.line(left[i%len(left)], right[(i+1)%len(right)], color=active, width=5 if night else 4)
    for i, layer in enumerate(layers):
        for j, point in enumerate(layer):
            fill = active if j == (i+1)%len(layer) else (MIDNIGHT if night else WHITE)
            p.dot(*point, 8, fill, MINT if night else TEAL, 3 if night else 2.5)


def chords(x, y, radius, factor, count=59, tilt=0):
    """Trust! — join each residue i to factor * i modulo count."""
    def point(v):
        t = tau*v/count + tilt
        return x + radius*cos(t), y + radius*sin(t)

    for i in range(count):
        yield point(i), point((i*factor) % count)


def traces(name):
    """Read the actual plotted samples, without axes, keys or outlined labels.

    Plate.line writes one M followed by coordinate pairs. Guides and key
    swatches have just two endpoints, and arrowheads are closed polygons.
    """
    svg = ET.parse(ASSETS / (name + ".svg")).getroot()
    for path in svg.findall("{*}path"):
        d = path.attrib["d"]
        if d.endswith("Z") or len(d.split()) <= 4:
            continue
        numbers = iter(map(float, d.removeprefix("M").split()))
        yield list(zip(numbers, numbers, strict=True))


def planet(p):
    # Five crosses and eight points of light, like the strands in weave.svg.
    for x, y, size in [(190,230,15), (351,115,10), (1316,72,13), (1047,401,10), (64,328,8)]:
        p.line((x-size,y), (x+size,y), color="#fff6db", width=3)
        p.line((x,y-size), (x,y+size), color="#fff6db", width=3)
    for x, y, r in [(102,143,3), (294,205,5), (449,65,4), (383,264,3),
                    (1286,347,5), (1025,68,4), (1170,395,3), (130,383,4)]:
        p.dot(x, y, r, MINT)

    # Project Fly!'s circular orbit into five tilted rings. The far halves
    # pass behind the planet; a dark under-stroke separates the near halves.
    orbit, = traces("orbit")
    cx, cy, radius = 706, 347, 292
    angle = -.342

    def project(pos, i=0):
        x, y = pos
        # Earth is at (223, 180) on the plate, orbital radius 150.
        u = (x-223)*(586+i*15)/150
        v = (y-180)*(130+i*6)/150
        return cx+u*cos(angle)-v*sin(angle), cy+u*sin(angle)+v*cos(angle)

    rings = []
    for i in range(-2,3):
        ring = [project(q, i) for q in orbit[::4]] + [project(orbit[0], i)]
        half = len(ring)//2
        color = mix("#ffb15e", "#fff6db", (i+2)/4)
        p.line(*ring[:half+1], color=color, width=2.6)
        rings.append((ring[half:], color))

    p.defs["sun"] = ('<linearGradient id="sun" x1="0" x2="0" y1="0" y2="1">'
                     '<stop stop-color="#ffce76"/><stop offset="1" stop-color="#f45133"/>'
                     '</linearGradient>')
    p.dot(cx, cy, radius, "url(#sun)")
    # Triple the resolution of the first disk in the chapter engraving:
    # every third chord is one of the original 59.
    for a, b in chords(cx, cy, radius, 2, count=3*59, tilt=-.44):
        p.line(a, b, color=MIDNIGHT, width=1.85)
    p.dot(cx, cy, radius, "none", "#ffce79", 2.4)
    for arc, _ in rings:
        p.line(*arc[12:-12], color=MIDNIGHT, width=10)
    for arc, color in rings:
        p.line(*arc, color=color, width=2.6)
    for phase, r, fill in [(.025,31,MINT), (.365,15,COPPER)]:
        p.dot(*project(orbit[round(phase*len(orbit))]), r, fill, MIDNIGHT, 5)


def profile(points):
    """A Catmull–Rom spline through the 5 nm measurements, as SVG cubics."""
    def handle(point, start, end):
        return tuple(v + (j-i)/6 for v,i,j in zip(point, start, end))

    curve = ["M" + xy(points[0])]
    padded = [points[0], *points, points[-1]]
    for a, b, c, d in zip(padded, padded[1:], padded[2:], padded[3:]):
        curve.append("C" + " ".join(map(xy, [handle(b,a,c), handle(c,d,b), c])))
    return "".join(curve)


def landscape(p):
    # The three cone-response plots in See! become overlapping ridgelines.
    # x=65..733 spans 390..730 nm; y=266..48 spans sensitivity 0..1.
    peaks = [(274, "#559abe"), (247, "#37c7bf"), (189, "#b0e5a5")]
    for j, (samples, (height, color)) in enumerate(zip(traces("trichromacy"), peaks, strict=True)):
        ridge = [(-258+(x-65)*2840/668, (266-y)/218) for x,y in samples]
        for i in range(21):
            t = i/21
            base = 696 - j*6 + i*8
            d = profile([(x, base-height*(1-.34*t)*v) for x,v in ridge if x < p.width+90])
            if not i:
                p.path(d + f"V{p.height}H-270Z", color="none", fill=MIDNIGHT)
            p.path(d, mix(color,MIDNIGHT,t*.82), width=3.4 if not i else 2.45)

    # Thirteen strands run across the foreground.
    for j in range(13):
        t = j/12
        wave = [(x, 696+111*t+(100-34*t)*sin(x*.0058+3.1*t+.32))
                for x in range(-4, p.width+5, 4)]
        if not j:
            p.poly(*wave, (p.width+4,p.height), (-4,p.height), fill=MIDNIGHT, color="none")
        p.line(*wave, color=mix("#aef3b6", SEA, t), width=3.2)


def signal(p):
    # Compute! — take the thread from Q, leaving its complement separate.
    y = 1004
    p.add(f'<g transform="translate(260 {y}) scale(.84)">')
    latch(p, 0, -65, ink=MINT, face="#126261", paper=MIDNIGHT, weight=1.5, labels=False)
    for v in [-81,81]:
        p.line((-178,v), (11,v), color=SEA, width=4.5)
        p.dot(-178, v, 8, MIDNIGHT, SEA, 4.5)
    p.dot(245, 65, 8, MIDNIGHT, MINT, 4.5)
    p.path("M245 -65 C280 -65 263 0 298 0", COPPER, 5)
    p.add("</g>")

    # Hear! — the 6 Hz and inverted 2 Hz curves agree at *every* sample.
    fast, slow = traces("nyquist")
    def scale(point):
        x, v = point
        return 510+420*(x-65)/668, y+.61*(v-157)

    samples = [scale(q) for q in fast[::256]]
    p.line(samples[0], samples[-1], color="#50827f", width=1.6)
    for x, v in samples[1::2]:
        p.line((x,y), (x,v), color="#50827f", width=2)
    p.line(*(scale(q) for q in fast[::4]), color=SEA, width=4.5)
    p.line(*(scale(q) for q in slow[::4]), color=COPPER, width=4.5)
    p.line(samples[-1], (980,y), color=COPPER, width=4.5)
    for q in samples:
        p.dot(*q, 7, "#fff6db", MIDNIGHT, 2.5)
    network(p, 980, y, 58, 24, night=True)


def horizon():
    p = Plate(1440, 1120)
    p.rect(0, 0, p.width, p.height, MIDNIGHT, "none")
    planet(p)
    landscape(p)
    signal(p)
    p.save("../art/horizon")


def bits_to_orbits():
    """One trace, from a digital pulse to sound to the orbit in Fly!"""
    p = Plate(1440, 550)
    p.rect(0, 0, p.width, p.height, MIDNIGHT, "none")
    for x, y, size in [(196,117,13), (672,181,9)]:
        p.line((x-size,y), (x+size,y), color="#fff6db", width=3)
        p.line((x,y-size), (x,y+size), color="#fff6db", width=3)
    for x, y in [(401,162), (566,70), (1301,379)]:
        p.dot(x, y, 4, MINT)

    cx, cy, r = 984, 272, 207
    angle = -.39
    orbit, = traces("orbit")

    def project(x, y):
        u, v = (x-223)*385/150, (y-180)*104/150
        return cx+u*cos(angle)-v*sin(angle), cy+u*sin(angle)+v*cos(angle)

    points = [project(x,y) for x,y in orbit[::4]]
    p.line(*points[:len(points)//4], color=MINT, width=6)
    p.defs["copper"] = ('<linearGradient id="copper" x1="0" x2="0" y1="0" y2="1">'
                        '<stop stop-color="#ffce76"/><stop offset="1" stop-color="#f45133"/>'
                        '</linearGradient>')
    p.dot(cx, cy, r, "url(#copper)")
    for i in range(8):
        y = cy + 40 + i*22
        p.line((cx-r,y), (cx+r,y), color=MIDNIGHT, width=2+i*1.6)

    # Join the wave at the bottom of the ellipse, where its tangent is horizontal.
    arc = points[max(range(len(points)), key=lambda i: points[i][1]):] + points[:1]
    x, y = arc[0]
    d = ("M0 339 H74 V243 H132 V339 H190 V243 H306 V339 H324 "
         "C360 339 365 249 405 249 S445 388 493 388 S534 212 583 212 "
         f"C636 212 {x-73:.2f} {y:.2f} {xy(arc[0])}")
    p.line(*arc, color=MIDNIGHT, width=17)
    p.path(d + "L" + " ".join(map(xy, arc[1:])), MINT, 6)
    p.dot(*points[8], 22, "#fff6db", MIDNIGHT, 6)
    p.save("../art/bits-to-orbits")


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
        network(p, 27, 125, 166, 27)
    if n == 5:
        for j in range(4):
            for i, (a, b) in enumerate(chords(152+j*249, 125, 107, j+2)):
                p.line(a, b, color=RED if i%13 == 3 else TEAL, width=1.8)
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
    knot()
    horizon()
    weave()
    bits_to_orbits()
    for n in range(7):
        chapter(n)
