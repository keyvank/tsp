"""Static plates for the five LUTs, their routing and their serial configuration."""
from plates import Plate, GRAY, ICE, INK, LINE, RED, SAND, TEAL, WASH, WHITE
from manuscript import split_experiment


def board():
    p = Plate(824, 432, field=True)
    p.rect(251, 36, 319, 378, WHITE, INK, 2.5, 10)
    p.text(410, 64, "FPGA", 23)
    p.panel(344, 110, 132, 172)
    for i in range(3):
        for j in range(3):
            p.rect(360 + 35*i, 137 + 44*j, 30, 29, WHITE, TEAL, 1.8, 3)
    p.text(409, 308, "CLB", 19, TEAL)
    p.text(120, 25, "Switches", 21)
    p.text(689, 25, "LED", 21)
    for i, (name, high) in enumerate(zip("ABK", (1, 1, 0))):
        y = 110 + 96*i
        col = TEAL if high else RED
        p.text(34, y, name, 25, mono=True)
        p.text(82, y-24, "VIO", 17)
        p.line((106, y-24), (129, y-24))
        p.line((129, y+24), (92, y+24))
        p.ground(92, y+24)
        p.line((129, y+(-24 if high else 24)), (177, y), color=col, width=4)
        for k in (-24, 24):
            p.dot(129, y+k, 5, WHITE, INK, 2)
        p.dot(177, y, 5, col)
        p.line((177, y), (286, y), color=col, width=3)
        p.text(208, y-15, high, 20, col, mono=True)
        p.rect(238, y-12, 26, 24, SAND, INK, 1.7, 3)
        p.text(273, y-29, f"P{i+1}", 17, mono=True)
        p.poly((286, y-15), (286, y+15), (310, y), fill=WASH)
        end = (136, 196, 256)[i]
        p.line((310, y), (321, y), (321, end), color=col)
        p.arrow((321, end), (344, end), col, tip=9)
    for i, (name, high) in enumerate(zip("SC", (0, 1))):
        y = 137 + 118*i
        col = TEAL if high else RED
        p.line((476, y), (503, y), color=col)
        p.poly((503, y-15), (503, y+15), (527, y), fill=WASH)
        p.line((527, y), (610, y), color=col)
        p.rect(557, y-12, 26, 24, SAND, INK, 1.7, 3)
        p.text(548, y-29, f"P{i+4}", 17, mono=True)
        p.text(600, y-16, high, 20, col, mono=True)
        p.part((610, y), (687, y), "R", scale=.87)
        p.text(647, y-25, "R", 18)
        if high:
            p.dot(723, y, 32, ICE, TEAL, 1.3)
        p.part((687, y), (759, y), "LED", col, .9)
        p.ground(759, y)
        p.text(787, y, name, 25, mono=True)
        p.text(723, y+46, "On" if high else "Off", 19, col)
    p.panel(15, 349, 128, 54, WHITE, GRAY)
    p.text(79, 376, "Programmer", 18)
    p.panel(344, 340, 132, 61, SAND, RED)
    p.text(410, 370, "CFG", 21, mono=True)
    for name, y, x, color in [("DIN", 357, 364, TEAL), ("CCLK", 387, 456, RED)]:
        p.arrow((143, y), (344, y), color)
        p.text(196, y-13, name, 17, color, mono=True)
        p.rect(238, y-10, 26, 20, SAND, INK, 1.7, 3)
        p.arrow((x, 340), (x, 282), GRAY, tip=10)
    p.save("fpga-board")


def matrix(state):
    p = Plate(824, 602, field=True)
    p.rect(69, 49, 686, 509, WHITE, INK, 2, 9)
    # A channel represents many tracks. Each little box can connect selected
    # segments, not all the segments meeting there.
    for x in (94, 303, 520, 730):
        for d in (-5, 5):
            p.line((x+d, 74), (x+d, 533), color=LINE, width=1.6)
    for y in (74, 226, 385, 533):
        for d in (-5, 5):
            p.line((94, y+d), (730, y+d), color=LINE, width=1.6)
        for x in (94, 303, 520, 730):
            p.rect(x-11, y-11, 22, 22, WASH, GRAY, 1.4, 3)
    for row, y in enumerate((147, 305, 463)):
        for col, x in enumerate((194, 412, 630)):
            n = row*3 + col
            active = n in (0, 2, 8)
            for side in (-1, 1):
                p.line((x+side*66, y+side*21), (x+side*94, y+side*21), color=LINE)
                p.line((x-side*30, y+side*47), (x-side*30, y+side*65), color=LINE)
            if active:
                p.panel(x-66, y-47, 132, 94)
            else:
                p.rect(x-66, y-47, 132, 94, WASH, LINE, 1.8, 5)
            p.text(x, y-21 if active else y, f"L{n}", 23, INK if active else GRAY, mono=True)
            if active:
                p.text(x, y+14, "OR" if n == 8 else "XOR  AND", 18, TEAL, mono=True)
    def signal(name, points, label):
        bit = state[name]
        color = TEAL if bit else RED
        p.line(*points, color=WHITE, width=8)
        p.line(*points, color=color, width=4.5, dash="" if bit else "7 6")
        p.arrow(points[-2], points[-1], color, 0, 12)
        if label:
            x, y = label
            p.rect(x-29, y-15, 58, 30, ICE if bit else SAND, color, 1.5, 5)
            p.text(x, y, f"{name} {bit}", 19, INK, mono=True)

    signal("A", [(38, 126), (128, 126)], (34, 126))
    for name, x in [("B", 224), ("K", 660)]:
        signal(name, [(x, 30), (x, 100)], (x, 21))
    signal("P", [(260, 126), (303, 126), (303, 74), (520, 74),
                 (520, 126), (564, 126)], (412, 74))
    signal("G", [(224, 194), (224, 226), (303, 226), (303, 385),
                 (497, 385)], (303, 305))
    signal("G", [(481, 385), (481, 442), (497, 442)], None)
    p.joint(481, 385, TEAL, 5)
    signal("H", [(660, 194), (660, 226), (520, 226), (520, 365)], (520, 305))
    signal("east", [(547, 385), (660, 385), (660, 416)], None)
    signal("south", [(520, 404), (520, 424)], None)
    signal("D", [(547, 442), (564, 442)], None)
    signal("S", [(696, 126), (759, 126)], (790, 126))
    signal("C", [(696, 442), (759, 442)], (790, 442))
    for box, y in (("R", 365), ("J", 424)):
        p.panel(497, y, 50, 40, SAND, RED)
        p.text(522, y+10, box, 16, mono=True)
        p.text(522, y+29, f"{state[box]:02b}", 17, RED, mono=True)
    p.text(555, 420, "D", 16, GRAY, mono=True)
    for x, bit, color in ((154, 1, TEAL), (342, 0, RED)):
        p.line((x, 580), (x+53, 580), width=4, color=color, dash="" if bit else "7 6")
        p.text(x+73, 580, bit, 19, color, mono=True)
    p.rect(535, 570, 20, 20, WASH, GRAY, 1.4, 3)
    p.text(573, 580, "Switch box", 18, GRAY, align="start")
    p.save("fpga-grid")


def switches():
    p = Plate(780, 472, field=True)
    # There is one mux per destination. The columns in the small diagrams
    # below are routes, not shorts between the two incoming drivers.
    p.panel(24, 16, 732, 181, WHITE, LINE)
    for name, y, color in [("W", 60, TEAL), ("N", 153, RED)]:
        p.text(59, y, name, 23, mono=True)
        p.line((80, y), (185, y), color=color, width=4)
    for i, dest in enumerate(("E", "S")):
        y = 64 + 84*i
        p.poly((471, y-32), (555, y-17), (555, y+17), (471, y+32), fill=ICE)
        p.text(510, y, "Mux", 18)
        p.arrow((555, y), (680, y), INK)
        p.text(707, y, dest, 23, mono=True)
        p.text(446, y-15, "0", 16, TEAL, mono=True)
        p.text(446, y+15, "1", 16, RED, mono=True)
        p.rect(594, y-34, 52, 23, SAND, RED, 1.5, 3)
        p.text(620, y-23, dest+"?", 16, RED, mono=True)
        p.arrow((594, y-22), (529, y-22), RED, 2, 8)
    for pts, color in [
        ([(185, 60), (185, 49), (430, 49)], TEAL),
        ([(185, 153), (185, 163), (430, 163)], RED),
        ([(185, 153), (259, 153), (259, 79), (430, 79)], RED),
        ([(185, 60), (335, 60), (335, 133), (430, 133)], TEAL),
    ]:
        p.line(*pts, color=WHITE, width=9)
        p.line(*pts, color=color, width=3.5)
        p.arrow((460, pts[-1][1]), (471, pts[-1][1]), color, 3, 8)
    for y, color in ((60, TEAL), (153, RED)):
        p.joint(185, y, color)
    for i, (code, name) in enumerate([("01", "Cross"), ("10", "Turn"), ("11", "Branch")]):
        x, y = 136 + 254*i, 335
        p.rect(x-112, y-122, 224, 244, WHITE, LINE, 1.5, 7)
        p.text(x-74, y-101, code, 21, RED, mono=True)
        p.text(x+20, y-101, name, 19, INK)
        p.rect(x-51, y-46, 102, 102, WASH, LINE, 1.7, 5)
        p.text(x-89, y+4, "W", 19, mono=True)
        p.text(x, y-72, "N", 19, mono=True)
        p.text(x+89, y+4, "E", 19, mono=True)
        p.text(x, y+96, "S", 19, mono=True)
        w, n, e, s = (x-73, y+4), (x, y-57), (x+72, y+4), (x, y+77)
        mid = (x, y+4)
        if i == 0:
            p.arrow(w, e, TEAL, 4)
            p.line(n, s, color=WHITE, width=11)
            p.arrow(n, s, RED, 4, dash="7 5")
        elif i == 1:
            p.line(w, (x-19, y+4), (x, y+23), color=TEAL, width=4)
            p.arrow((x, y+23), s, TEAL, 4)
            p.line(n, (x, y-15), (x+19, y+4), color=RED, width=4, dash="7 5")
            p.arrow((x+19, y+4), e, RED, 4, dash="7 5")
        else:
            p.line(w, (x-31, y+4), color=TEAL, width=4)
            p.dot(x-31, y+4, 4.5, WHITE, TEAL, 2)
            p.arrow(n, s, RED, 4, dash="7 5")
            p.arrow(mid, e, RED, 4, dash="7 5")
            p.joint(*mid, RED)
    p.save("fpga-switch")


def junction():
    p = Plate(778, 336, field=True)
    p.panel(484, 42, 256, 246)
    p.text(610, 68, "L8", 23, mono=True)
    p.panel(149, 17, 263, 302, WHITE, GRAY)
    p.text(177, 42, "J", 23, mono=True)
    p.poly((256, 60), (333, 95), (333, 214), (256, 248), fill=SAND, color=RED)
    p.text(293, 119, "Mux", 19)
    for i, name in enumerate(["0", "G", "H", "1"]):
        y = 88 + 44*i
        p.text(197, y-12, f"{i:02b}", 17, GRAY, mono=True)
        if name in "01":
            p.text(171, y, name, 20, mono=True)
            p.line((184, y), (256, y))
        else:
            p.text(38, y, name, 22, mono=True)
            p.line((62, y), (256, y), color=TEAL if i == 1 else RED,
                   width=4, dash="" if i == 1 else "7 6")
        p.dot(256, y, 5, TEAL if i == 1 else WHITE, INK, 1.5)
    p.line((260, 132), (329, 155), color=TEAL, width=4)
    p.line((99, 176), (99, 329), (455, 329), (455, 105),
           (611, 105), color=RED, width=3.5, dash="7 6")
    p.joint(99, 176, RED)
    p.arrow((611, 105), (611, 135), RED, 3.5, 11, "7 6")
    p.text(539, 89, "H = 0", 18, RED, mono=True)
    p.line((444, 155), (466, 155), color=WHITE, width=10)
    p.arrow((333, 155), (551, 155), TEAL, 4)
    p.text(370, 135, "D = 1", 18, TEAL, mono=True)
    p.panel(551, 135, 120, 79, WHITE, TEAL)
    p.text(611, 159, "OR", 22, mono=True)
    p.text(611, 190, "0xEEEE", 19, GRAY, mono=True)
    p.arrow((671, 174), (757, 174), TEAL, 4)
    p.text(710, 151, "C = 1", 18, TEAL, mono=True)
    p.text(612, 251, "1 OR 0 = 1", 20, mono=True)
    for i, bit in enumerate((0, 1)):
        x = 278+33*i
        p.rect(x-15, 267, 30, 34, SAND, RED, 1.5, 3)
        p.text(x, 284, bit, 20, mono=True)
        p.arrow((x, 267), (x, 239-i*15), RED, 2.5, 8)
    p.text(203, 284, "CFG", 19, GRAY, mono=True)
    p.save("fpga-junction")


def routes(pins, config):
    """Keep the geometry and switch inputs fixed. Only R and J change."""
    p = Plate(824, 330, field=True)
    for i, (r, j) in enumerate(((3, 1), (3, 2), (1, 2))):
        x = 14 + i*270
        _, g, h, d, _, c = pins(1, 1, 0, config[:-2] + [r, j])
        east = h if r & 2 else g
        assert (g, h, c) == (1, 0, int(i != 1))

        def wire(bit, *pts, tip=False):
            pts = [(x+u, v) for u, v in pts]
            col = TEAL if bit else RED
            p.line(*pts, color=col, width=4, dash="" if bit else "7 5")
            if tip:
                p.arrow(pts[-2], pts[-1], col, 0, 10)

        p.rect(x, 12, 256, 306, WHITE, LINE, 1.6, 6)
        p.text(x+128, 37, f"R = {r:02b}   J = {j:02b}", 21, mono=True)
        p.line((x+15, 58), (x+241, 58), color=LINE, width=1.5)
        for name, y in (("R", 134), ("J", 229)):
            p.rect(x+71, y-28, 58, 56, WASH, GRAY, 1.7, 4)
            p.text(x+82, y-16, name, 16, GRAY, mono=True)
        p.text(x+100, 79, "H 0", 18, RED, mono=True)
        p.text(x+33, 115, "G 1", 18, TEAL, mono=True)
        wire(h, (100, 94), (100, 201), tip=True)
        wire(g, (14, 134), (71, 134), tip=True)
        wire(g, (40, 134), (40, 229), (71, 229), tip=True)
        p.joint(x+40, 134, TEAL, 4.5)
        if r == 3:
            wire(g, (71, 134), (85, 134))
            p.dot(x+85, 134, 4, WHITE, TEAL, 2)
            wire(h, (100, 134), (129, 134))
            p.joint(x+100, 134, RED, 4.5)
        else:
            p.line((x+87, 134), (x+113, 134), color=WASH, width=10)
            wire(g, (71, 134), (129, 134))
        wire(east, (129, 134), (201, 134), (201, 201), tip=True)
        p.text(x+181, 115, "G 1" if east else "H 0", 18, TEAL if east else RED, mono=True)
        if j == 1:
            wire(h, (100, 201), (100, 215))
            p.dot(x+100, 215, 4, WHITE, RED, 2)
            wire(g, (71, 229), (129, 229))
        else:
            wire(g, (71, 229), (85, 229))
            p.dot(x+85, 229, 4, WHITE, TEAL, 2)
            wire(h, (100, 201), (100, 217), (112, 229), (129, 229))
        wire(d, (129, 229), (166, 229), tip=True)
        p.text(x+147, 212, "D", 17, GRAY, mono=True)
        p.panel(x+166, 201, 70, 56)
        p.text(x+201, 229, "OR", 22, mono=True)
        wire(c, (201, 257), (201, 277), tip=True)
        p.dot(x+201, 291, 13, TEAL if c else WHITE, INK, 2)
        p.text(x+131, 291, f"C = {c}", 20, mono=True)
        p.text(x+43, 291, "On" if c else "Off", 19, TEAL if c else RED)
    p.save("fpga-routes")


def contents(words):
    p = Plate(808, 255, field=True)
    p.text(83, 38, "Address", 19, GRAY)
    for i in range(16):
        x = 180+39*i
        p.text(x, 38, i, 18, mono=True)
        for j, (name, word) in enumerate(zip(("XOR", "AND", "OR"), words)):
            y = 87 + j*49
            bit = (word >> i) & 1
            p.rect(x-18, y-20, 36, 40, ICE if bit else WHITE, LINE, 1.4, 4)
            p.text(x, y, bit, 22, TEAL if bit else GRAY, mono=True)
            if i == 0:
                p.text(39, y, name, 18, mono=True)
                p.text(108, y, f"0x{word:04X}", 17, GRAY, mono=True)
    for i in (0, 4, 8):
        p.divide(160.5+39*(i+4), 18, 211)
    p.rect(274, 16, 46, 194, "none", RED, 3, 5)
    p.arrow((297, 244), (297, 216), RED)
    p.text(316, 233, "1 + 2 × 1 = 3", 18, RED, align="start", mono=True)
    p.save("fpga-luts")


def shifts(target):
    """One snapshot after each rising edge, including the initial state."""
    cells = "0"*len(target)
    yield cells
    for bit in reversed(target):
        cells = bit + cells[:-1]
        yield cells
    assert cells == target


def serial(target):
    p = Plate(824, 472, field=True)
    rows = list(shifts(target))
    assert rows == ["0000", "1000", "0100", "1010", "1101"]
    # On a rising edge all four D inputs are sampled together. Each Q output
    # also goes up to a selector; the serial path does not go through a mux.
    p.rect(152, 14, 656, 208, WHITE, INK, 2.2, 8)
    p.text(202, 48, "FPGA", 21)
    p.panel(14, 98, 102, 117, WHITE, GRAY)
    p.text(71, 75, "Programmer", 18)
    p.text(65, 129, "DIN", 21, TEAL, mono=True)
    p.text(65, 193, "CCLK", 21, RED, mono=True)
    p.arrow((116, 129), (185, 129), TEAL, 3)
    p.line((116, 193), (690, 193), color=RED, width=3)
    for y in (129, 193):
        p.rect(142, y-10, 20, 20, SAND, INK, 1.7, 3)
    for x, box, bits in [(365, "R", target[:2]), (673, "J", target[2:])]:
        p.panel(x-112, 27, 224, 41, SAND, RED)
        p.text(x, 47, f"{box} = {bits}", 21, mono=True)
    for i, bit in enumerate(target):
        x = 228+154*i
        p.rect(x-43, 99, 86, 62, ICE, TEAL, 2, 4)
        p.text(x-29, 129, "D", 16, GRAY, mono=True)
        p.text(x+29, 129, "Q", 16, GRAY, mono=True)
        p.text(x, 129, bit, 27, mono=True)
        p.line((x-9, 161), (x, 151), (x+9, 161), color=RED, width=2)
        p.line((x, 161), (x, 193), color=RED)
        p.joint(x, 193, RED, 4)
        if i < 3:
            p.arrow((x+43, 129), (x+111, 129), TEAL, 3.2)
        else:
            p.line((x+43, 129), (x+60, 129), color=TEAL, width=3.2)
        p.arrow((x+60, 129), (x+60, 68), INK, 2.5, 10)
        p.joint(x+60, 129, TEAL, 4.5)
        p.text(x+60, 47, ("E?", "S?", "J[1]", "J[0]")[i], 17, RED, mono=True)

    # A continuous DIN plateau deliberately spans the last two clock edges.
    p.rect(16, 236, 792, 219, WHITE, LINE, 1.5, 6)
    p.text(65, 295, "DIN", 21, TEAL, mono=True)
    p.text(65, 355, "CCLK", 21, RED, mono=True)
    p.text(65, 417, "State", 18)
    data = [(115, 278)]
    clock = [(115, 372)]
    samples = []
    for i, (bit, state) in enumerate(zip(reversed(target), rows[1:])):
        x = 198 + 170*i
        y = 278 if bit == "1" else 310
        if y != data[-1][1]:
            data.extend([(x-65, data[-1][1]), (x-65, y)])
        clock.extend([(x, 372), (x, 339), (x+65, 339), (x+65, 372)])
        p.line((x, 272), (x, 390), color=GRAY, width=1.6, dash="3 5")
        p.text(x, 254, bit, 21, TEAL, mono=True)
        samples.append((x, y))
        for n, value in enumerate(state):
            u = x+(n-1.5)*34
            p.rect(u-14, 400, 28, 34, SAND if n == i else WASH, GRAY, 1.4, 3)
            p.text(u, 417, value, 21, mono=True)
            if n == i:
                p.rect(u-17, 396, 34, 42, "none", RED, 2.4, 5)
    p.line(*data, (786, data[-1][1]), color=TEAL, width=3.5)
    p.line(*clock, (786, 372), color=RED, width=3.5)
    for x, y in samples:
        p.dot(x, y, 7, INK, WHITE, 2)
    p.save("fpga-shift")


def bitstream(target):
    rows = list(shifts(target))
    p = Plate(854, 298, field=True)
    p.rect(10, 12, 834, 198, WHITE, LINE, 1.5, 6)

    def pos(index):
        return 101 + 8*index + 7*(index//16) + (18 if index >= 80 else 0)

    p.text(47, 33, "Pulse", 18, GRAY)
    p.text(121, 33, "DIN", 18, TEAL, mono=True)
    p.arrow((148, 33), (514, 33), TEAL, 2.3, 10)
    for x, bit in ((598, 0), (684, 1)):
        p.rect(x, 24, 9, 18, TEAL if bit else WHITE, GRAY, 1.2, 1)
        p.text(x+27, 33, bit, 18, mono=True)
    p.text(806, 33, "R J", 18, RED, mono=True)
    for edge, y in ((4, 73), (44, 124), (84, 175)):
        p.text(47, y, edge, 22, mono=True)
        p.arrow((69, y), (92, y), TEAL, tip=9)
        for k, bit in enumerate(rows[edge]):
            p.rect(pos(k)-3, y-12, 6, 24, TEAL if bit == "1" else WHITE, GRAY, 1, 1)
        assert rows[edge][edge-4:edge] == "1101"
        p.rect(pos(edge-4)-6, y-17, 36, 34, "none", RED, 3, 4)
    for k, (tile, gate, net) in enumerate([
        ("L0", "XOR", "P"), ("L0", "AND", "G"), ("L2", "XOR", "S"),
        ("L2", "AND", "H"), ("L8", "OR", "C")
    ]):
        x = pos(16*k)+60
        p.arrow((x, 191), (x, 222), GRAY, 2, 9)
        p.panel(x-61, 222, 122, 64)
        p.text(x, 241, f"{tile} · {net}", 19, mono=True)
        p.text(x, 267, f"{gate} {int(target[16*k:16*k+16], 2):04X}", 18, TEAL, mono=True)
    p.arrow((pos(80)+12, 194), (pos(80)+12, 222), RED, 2, 9)
    p.panel(769, 222, 74, 64, SAND, RED)
    p.text(806, 241, "R "+target[80:82], 19, mono=True)
    p.text(806, 267, "J "+target[82:], 19, mono=True)
    p.save("fpga-bitstream")


def draw():
    _, blocks = split_experiment(1, "one-circuit-to-rule-them-all")
    env = {"__name__": "diagram"}
    exec("\n".join(blocks), env)
    config = env["config"]
    p, g, h, d, s, c = env["pins"](1, 1, 0, config)
    board()
    matrix(dict(A=1, B=1, K=0, P=p, G=g, H=h, D=d, S=s, C=c,
                east=h, south=h, R=config[-2], J=config[-1]))
    switches()
    junction()
    routes(env["pins"], config)
    contents((config[0], config[1], config[4]))
    target = "".join(f"{word:016b}" for word in config[:5]) + f"{config[5]:02b}{config[6]:02b}"
    serial(target[-4:])
    bitstream(target)


if __name__ == "__main__":
    draw()
