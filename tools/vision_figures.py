"""Static plates for the visual pathway, shared filters and the tiny DiT."""
from contextlib import redirect_stdout
from io import StringIO
from math import cos, sin, pi
import random

from examples import example_path
from jacket import mix
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY, WASH, COPPER


def vision():
    # Separation is about 8 cm on the printed page. Keep the whole field blank.
    p = Plate(800, 148)
    p.rect(0, 0, 800, 148, WHITE, "none")
    p.line((170, 74), (210, 74), width=7)
    p.line((190, 54), (190, 94), width=7)
    p.dot(610, 74, 16)
    p.save("blind-spot")

    p = Plate(872, 325, field=True)
    # Simplified cross-section of the eye and a lateral view of the brain.
    p.dot(221, 150, 103, WHITE, INK, 3)
    p.path("M139 87 C85 90 85 210 139 213 Q114 150 139 87Z", INK, 2.5, ICE)
    p.path("M147 103 Q130 108 130 134 M147 197 Q130 192 130 166", TEAL, 8)
    p.path("M158 105 Q117 150 158 195 Q192 150 158 105Z", TEAL, 2.5, ICE)
    for y in (135, 150, 165):
        p.line((20, y), (104, y), (156, (150+y)/2), (312, 150), color=COPPER, width=1.9)
    p.arrow((23, 150), (84, 150), RED, 2.3)
    p.text(54, 116, "Light", 18, RED)
    p.line((99, 61), (114, 94), color=GRAY, width=1.6)
    p.text(81, 46, "Cornea", 18)
    p.text(159, 26, "Lens", 18)
    p.line((159, 42), (159, 101), color=GRAY, width=1.6)
    p.path("M201 58 A94 94 0 0 1 309 182 M299 202 A94 94 0 0 1 193 240", RED, 6)
    p.text(325, 29, "Retina", 18, RED)
    p.line((319, 46), (281, 77), color=RED, width=1.7)
    p.dot(315, 150, 5, RED)
    p.line((211, 294), (270, 232), (306, 192), color=GRAY, width=1.6)
    p.text(146, 294, "Optic disc", 19)
    p.path("M622 208 Q658 241 675 287 L708 282 Q683 248 704 215", INK, 2, LINE)
    p.path("M680 197 C756 174 811 196 791 237 C761 283 676 260 680 197Z",
           GRAY, 2, ICE)
    for i in range(5):
        p.path(f"M692 {207+i*8} q40 {29-i*2} {91-i*5} {5+i*2}", TEAL, 1.7)
    p.path("M524 186 C475 191 458 140 485 116 Q482 86 521 78 "
           "Q536 47 577 53 Q603 23 646 41 Q681 23 714 51 Q750 46 778 78 "
           "Q819 84 819 120 C864 168 817 213 774 201 Q743 216 710 201 "
           "C665 197 620 247 573 225 Q536 218 524 186Z", INK, 3, WHITE)
    p.path("M527 183 Q553 143 586 156 T654 134 M489 119 Q509 138 539 112 T581 100 "
           "M524 78 Q542 80 547 99 M578 54 Q606 71 590 109 T615 141 "
           "M648 41 Q608 79 645 100 L634 117 M670 64 Q651 90 683 118 "
           "M713 50 Q681 78 708 96 T724 142 M756 87 Q766 122 789 124 "
           "M576 224 Q592 196 621 198 M717 203 Q755 186 760 170",
           LINE, 3.2)
    p.path("M810 137 Q783 143 787 172 Q806 201 828 175 Q844 151 820 126",
           TEAL, 2, ICE)
    p.path("M306 192 C408 245 501 160 626 171", INK, 19)
    p.path("M306 192 C408 245 501 160 626 171", SAND, 14)
    p.path("M306 192 C408 245 501 160 626 171", RED, 2.6)
    p.arrow((419, 204), (447, 198), RED, 2.6)
    p.dot(306, 192, 7, SAND, RED, 2)
    p.text(404, 257, "Optic nerve", 19)
    p.line((404, 238), (404, 220), color=GRAY, width=1.6)
    p.dot(639, 171, 13, SAND, RED, 2.5)
    p.text(639, 146, "LGN", 17, RED)
    p.path("M652 171 Q713 110 801 157 M652 171 Q701 188 801 165", TEAL, 2.6)
    p.arrow((764, 163), (807, 161), TEAL, 3)
    p.text(782, 91, "V1", 19, TEAL)
    p.line((782, 104), (809, 142), color=TEAL, width=1.6)
    p.text(481, 297, "Thalamus", 18)
    p.line((537, 294), (624, 189), color=GRAY, width=1.6)
    p.text(772, 302, "Visual cortex", 18, TEAL)
    p.line((806, 284), (821, 190), color=TEAL, width=1.6)
    p.save("visual-path")

    p = Plate(818, 288)
    p.rect(10, 7, 235, 274, WASH, "none", radius=7)
    p.text(127, 32, "Receptive field", 20)
    p.dot(127, 148, 87, SAND, RED, 2)
    for i in range(8):
        a = i*pi/4
        p.text(127+61*cos(a), 148+61*sin(a), "−", 22, RED)
    p.dot(127, 148, 34, ICE, TEAL, 2.3)
    p.text(127, 148, "+", 29, TEAL)
    p.text(127, 258, "ON", 18, GRAY, mono=True)
    for i, label in enumerate(["Spot", "Vertical", "Horizontal"]):
        x = 349+182*i
        p.text(x, 32, label, 19)
        p.rect(x-80, 56, 160, 181, INK, "none", radius=5)
        if i == 0:
            p.dot(x, 146, 10, WHITE)
        else:
            u, v = (0, 67) if i == 1 else (67, 0)
            p.line((x-u, 146-v), (x+u, 146+v), color=WHITE, width=16)
        for j in range(3):
            y = 93+j*53
            p.dot(x, y, 24, "none", COPPER, 1.7)
            p.dot(x, y, 12, "none", ICE, 2.4)
            p.dot(x+30*(j-1), 258, 7, TEAL if i == 1 or j == 1 else WHITE, TEAL, 2)
    p.save("visual-fields")


def pixels(p, x, y, data, size, gray=False):
    p.rect(x, y, len(data[0])*size, len(data)*size, INK, INK, 2)
    for j, row in enumerate(data):
        for i, v in enumerate(row):
            if gray:
                light = round(255*min(1, max(0, (v+1)/2)))
                fill = "#" + f"{light:02x}" * 3
            else:
                fill = WHITE if v > 0 else INK
            p.rect(x+i*size, y+j*size, size, size, fill, GRAY, .7)


def cells(p, cx, cy, values, width=64, height=39, color=TEAL):
    for i, v in enumerate(values):
        x = cx + width*(i-(len(values)-1)/2)
        p.rect(x-width/2+1, cy-height/2, width-2, height, mix(WASH, color, v),
               LINE, 1, 3)
        p.text(x, cy, f"{v:.2f}", 18, WHITE if v>.62 else INK, mono=True)


def filters(m):
    p = Plate(806, 332, field=True)
    for i, patch in enumerate(m.original):
        x = 139+264*i
        p.rect(x-125, 12, 250, 308, WHITE, LINE, 1.5, 6)
        pixels(p, x-90, 34, m.bars("..X.."), 36)
        u = x-90+36*i
        p.rect(u-1, 33, 110, 110, "none", COPPER, 4)
        p.dot(x, 52, 5, RED)
        for side in (-1, 1):
            p.line((u+54+55*side, 146), (x+45*side, 179), color=GRAY, width=1.5, dash="4 4")
        pixels(p, x-45, 181, [patch[k:k+3] for k in (0,3,6)], 30)
        p.dot(x+30*(1-i), 196, 5, RED)
        p.text(x, 296, m.labels[i], 22, TEAL if i==1 else GRAY, mono=True)
    p.save("cnn-windows")

    p = Plate(864, 310)
    p.text(126, 28, "Shared filter", 20)
    for j in range(3):
        for i in range(3):
            x, y = 54+72*i, 89+51*j
            v = m.shared[0].data[3*j+i]
            fill, col = (ICE, TEAL) if v > 0 else (SAND, RED)
            p.rect(x-35, y-24, 70, 48, fill, "none", radius=3)
            p.text(x, y, f"{v:+.2f}".replace("-", "−"), 18, col, mono=True)
    p.text(126, 260, f"b = {m.shared[1].data[0]:.2f}".replace("-", "−"), 19, GRAY, mono=True)
    p.divide(260)
    for j, line in enumerate(["..X..", "...X."]):
        x = 423+283*j
        p.text(x, 28, "Shifted" if j else "Training", 20)
        pixels(p, x-85, 56, m.bars(line), 34)
        patches = m.windows(m.bars(line))
        each = [m.responses([part], d)[0] for part, d in zip(patches, m.private)]
        for i, (label, values, color) in enumerate([
            ("Private", each, RED), ("Shared", m.responses(patches, m.shared), TEAL)
        ]):
            y = 201+68*i
            p.text(x-96, y, label, 17, color)
            cells(p, x+36, y, values, 62, 42, color)
    p.save("cnn-transfer")

    p = Plate(872, 309)
    for x, label in [(140, "Pixels"), (461, "First layer"), (753, "Second layer")]:
        p.text(x, 21, label, 20)
    for i, line in enumerate(["..X.X..", "...X.X.", ".X...X."]):
        y = 79+88*i
        first, second = m.pause(line)
        pixels(p, 63, y-33, m.bars(line), 22)
        p.arrow((233, y), (284, y), GRAY, 2)
        cells(p, 461, y, first, 62)
        p.arrow((627, y), (654, y), GRAY, 2)
        cells(p, 753, y, second, 56)
        if i < 2:
            for x, w, h in [(140+i*22, 111, 69), (461+i*62, 186, 47), (753+i*56, 57, 47)]:
                p.rect(x-w/2, y-h/2, w, h, "none", COPPER, 3, 3)
    p.save("cnn-pause")


def diffusion(d):
    p = Plate(828, 330)
    z = d.noise(random.Random(0))
    for i, t in enumerate(range(0, d.T+1, 4)):
        x = 19+165*i
        p.text(x+66, 20, f"t = {t}", 20, GRAY, mono=True)
        for j, pattern in enumerate((d.plus, d.cross)):
            pixels(p, x, 47+145*j, d.rows(d.mix(pattern, z, t)), 22, True)
    p.save("dit-noise")

    d.learn()
    samples = [d.sample(i) for i in (0, 5, 1)]
    image = samples[0][8]
    g = d.Graph()
    d.dit(g, image, 8)
    attention, = [out.to_list() for op, _, out in g.ops if isinstance(op, d.Softmax)]
    p = Plate(906, 324)
    for x, name in [(129, "Image"), (412, "Patches"), (751, "Attention")]:
        p.text(x, 24, name, 21)
    pixels(p, 33, 81, d.rows(image), 32, True)
    for i, (patch, weights) in enumerate(zip(image.to_list(), attention)):
        label = "ABCD"[i]
        x, y = 81+96*(i%2), 129+96*(i//2)
        p.rect(x-48, y-48, 96, 96, "none", COPPER, 3)
        p.dot(x, y, 16, WHITE, RED, 2)
        p.text(x, y, label, 19, RED, mono=True)
        v = 96+54*i
        p.text(306, v, label, 20, RED, mono=True)
        pixels(p, 329, v-11, [patch], 22, True)
        p.text(650+67*i, 56, label, 18, mono=True)
        p.text(591, v, label, 18, mono=True)
        cells(p, 750.5, v, weights, 67, 50)
    p.arrow((245, 177), (281, 177), GRAY)
    p.divide(553, 43, 307)
    p.text(416, 300, "4 × 9", 19, GRAY)
    p.text(751, 300, "4 × 4", 19, GRAY)
    p.save("dit-patches")

    p = Plate(897, 451)
    p.text(46, 22, "Seed", 18)
    for j, t in enumerate([16, 12, 8, 4, 0, None]):
        x = 97+133*j + (10 if t is None else 0)
        p.text(x+60, 22, "Output" if t is None else f"t = {t}", 18,
               TEAL if t is None else GRAY)
        for i, (seed, frames) in enumerate(zip([0,5,1], samples)):
            y = 51+135*i
            if not j:
                p.text(46, y+60, seed, 24, mono=True)
            pixels(p, x, y, d.rows(frames[d.T-t if t is not None else -1]), 20, t is not None)
    p.divide(754, 8, 442)
    p.save("dit-samples")


def prompts(d):
    p = Plate(858, 492)
    d.learn(6000, d.lessons)
    p.text(105, 26, "Prompt", 20)
    for i, t in enumerate((16, 12, 8, 4, 0, None)):
        x = 221 + 109*i
        p.text(x+30, 26, "Output" if t is None else f"t = {t}", 18,
               TEAL if t is None else GRAY)
    p.divide(742, 8, 477)
    for i, prompt in enumerate(("small cross", "large cross", "large plus",
                                "small plus", "small square", "large square")):
        y = 52 + i*72
        p.text(105, y+30, prompt, 20)
        frames = d.sample(0, prompt)
        for j, t in enumerate((16, 12, 8, 4, 0, None)):
            pixels(p, 221+109*j, y, d.rows(frames[d.T-t if t is not None else -1]),
                   10, t is not None)
    p.save("dit-prompts")


if __name__ == "__main__":
    vision()
    with example_path("4/tensors.py", "4/cnn.py", "4/dit.py"):
        with redirect_stdout(StringIO()):
            import cnn
        import dit
        filters(cnn)
        diffusion(dit)
    # Both experiments in the book start with the same untrained network.
    with example_path("4/tensors.py", "4/dit.py"):
        import dit
        prompts(dit)
