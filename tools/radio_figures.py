"""Static radio schematics and scope readings from the Chapter 6 circuits."""
import sys
import tempfile
from pathlib import Path

from examples import assemble
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY, WASH


def amp(p, x, y, gain):
    p.poly((x, y-24), (x, y+24), (x+50, y), fill=ICE)
    p.text(x+16, y, gain, 17)


def port(p, x, y, name, color=TEAL):
    p.dot(x, y, 5, WHITE, color, 3)
    p.text(x, y-23, name, 21, color, mono=True)


def comparator(p, x, y):
    p.poly((x, y-36), (x, y+36), (x+65, y), fill=SAND)
    p.text(x+13, y-14, "+", 19)
    p.text(x+13, y+14, "−", 19)


def transmitter(fm):
    p = Plate(832, 607, field=True)
    # Positive feedback sets the two trip levels at H. The long wire over
    # the top is the charging path; moving it changes what controls the rate.
    comparator(p, 322, 128)
    p.line((387, 128), (516, 128))
    p.line((440, 128), (440, 69))
    p.joint(440, 128)
    p.part((440, 69), (284, 69), "R")
    p.text(362, 42, "30 kΩ", 18)
    p.part((284, 69), (189, 69), "R")
    p.text(236, 42, "10 kΩ", 18)
    p.ground(189, 69)
    p.line((284, 69), (284, 114), (322, 114))
    p.joint(284, 69)
    p.text(260, 104, "H", 19, mono=True)
    p.line((621, 128), (656, 128), (656, 14), (93, 14), (93, 39))
    p.part((93, 39), (93, 142), "R")
    p.text(42, 87, "22 kΩ" if fm else "23 kΩ", 17)
    p.line((93, 142), (322, 142))
    p.joint(93, 142, RED)
    p.text(134, 121, "V", 21, RED, mono=True)
    p.part((93, 142), (93, 206), "C", scale=.82)
    p.text(143, 175, "1 nF", 18)
    p.ground(93, 206)
    p.text(490, 106, "Q", 21, mono=True)
    p.text(738, 72, "Feedback", 18, GRAY)
    p.arrow((610, 14), (545, 14), INK, 2.5, 11)

    # Both contacts are controlled by Q. Show them in the Q-positive state.
    port(p, 32, 277, "M")
    p.part((37, 277), (166, 277), "R")
    p.text(103, 250, "1 kΩ", 18)
    p.part((166, 277), (166, 356), "R")
    p.text(108, 318, "1 kΩ", 18)
    p.text(166, 374, "+4 V", 18)
    p.line((166, 277), (242, 277))
    p.joint(166, 277)
    p.text(202, 254, "E", 21, mono=True)
    p.text(404, 185, "Switches", 18, GRAY)
    for y, gain, control, offset in [(234, "1", "Q > 0", 0), (320, "−1", "Q < 0", 18)]:
        p.line((242, 277), (242, y), (286, y))
        amp(p, 286, y, gain)
        p.line((336, y), (382, y))
        p.line((382, y), (426, y+offset), color=TEAL, width=3)
        p.line((426, y), (476, y), (476, 277))
        for u in (382, 426):
            p.dot(u, y, 4, WHITE, INK, 2)
        p.text(404, y-18, control, 16, GRAY, mono=True)
    p.joint(242, 277)
    p.joint(476, 277)
    p.line((476, 277), (516, 277))
    p.text(490, 255, "X", 21, mono=True)
    for y, dest, col in [(128, 277 if fm else 128, RED),
                         (277, 128 if fm else 277, TEAL)]:
        p.line((516, y), (621, dest), color=WHITE, width=11)
        p.line((516, y), (621, dest), color=col, width=4)
        for u, v in ((516, y), (621, dest)):
            p.dot(u, v, 4, WHITE, col, 2)
    p.part((621, 277), (741, 277), "R")
    p.text(681, 248, "50 Ω", 18)
    p.line((741, 277), (802, 277))
    port(p, 802, 277, "T")
    p.part((741, 277), (741, 359), "R")
    p.joint(741, 277)
    p.text(789, 318, "50 Ω", 17)
    p.ground(741, 359)
    return p


def receiver(fm):
    p = Plate(832, 534 if fm else 434, field=True)
    # T is the recorded voltage, replayed by an independent source.
    p.dot(52, 136, 23, WHITE, INK, 2.4)
    p.text(52, 127, "+", 17)
    p.text(52, 145, "−", 17)
    p.line((52, 113), (52, 84))
    p.ground(52, 159)
    p.text(52, 57, "T", 21, TEAL, mono=True)
    p.part((52, 84), (175, 84), "L")
    p.text(114, 48, "1 mH", 18)
    p.part((175, 84), (290, 84), "C")
    p.text(231, 43, "15.83 nF", 18)
    p.part((290, 84), (290, 176), "R")
    p.text(229, 132, "160 Ω", 18)
    p.ground(290, 176)
    p.joint(290, 84)
    p.text(309, 59, "U", 21, TEAL, mono=True)
    if fm:
        p.line((290, 84), (369, 84))
        comparator(p, 369, 98)
        p.line((369, 112), (343, 112), (343, 148))
        p.ground(343, 148)
        p.part((434, 98), (582, 98), "C")
        p.text(455, 73, "Z", 20, mono=True)
        p.text(515, 51, "330 pF", 18)
        p.text(456, 182, "Detector", 18, GRAY)
        p.part((582, 98), (582, 176), "R")
        p.text(528, 140, "10 kΩ", 18)
        p.ground(582, 176)
        p.joint(582, 98, RED)
        p.text(598, 71, "D", 21, RED, mono=True)
        p.line((582, 98), (669, 98))
        comparator(p, 669, 112)
        p.line((669, 126), (634, 126), (634, 161))
        p.text(634, 180, "+1 V", 17)
        p.line((734, 112), (794, 112))
        port(p, 794, 112, "P")
    else:
        p.part((290, 84), (460, 84), "D")
        p.line((460, 84), (683, 84))
        for x, kind, value in [(460, "C", "10 nF"), (597, "R", "10 kΩ")]:
            p.part((x, 84), (x, 176), kind)
            p.text(x+58, 130, value, 18)
            p.joint(x, 84, RED)
            p.ground(x, 176)
        p.text(495, 60, "D", 21, RED, mono=True)
        amp(p, 683, 84, "1")
        p.line((733, 84), (794, 84))
        port(p, 794, 84, "P")
    return p


def audio():
    p = Plate(832, 218, field=True)
    port(p, 39, 82, "P")
    for x, r, value in [(204, "1 kΩ", "47 nF"), (374, "10 kΩ", "4.7 nF"),
                        (544, "2.2 nF", "100 kΩ")]:
        high = x == 544
        p.part((44 if x == 204 else x-170, 82), (x, 82), "C" if high else "R")
        p.text(x-85, 40, r, 18)
        p.part((x, 82), (x, 173), "R" if high else "C")
        p.text(x-62, 127, value, 18)
        p.joint(x, 82)
        p.ground(x, 173)
    p.line((544, 82), (589, 82))
    amp(p, 589, 82, "G")
    p.line((639, 82), (733, 82))
    p.part((733, 82), (733, 173), "R")
    p.ground(733, 173)
    p.text(785, 127, "8 Ω", 18)
    p.text(733, 54, "Output", 19, TEAL)
    p.text(613, 144, "AM  G = 7", 17, GRAY, mono=True)
    p.text(613, 173, "FM  G = 9", 17, GRAY, mono=True)
    p.save("radio-audio")


def scope(p, fs, traces):
    """Same time base for all boards; split the three FM detector probes."""
    split = len(traces) == 3
    top = p.height - (317 if split else 217)
    for col, sign in enumerate(("+", "−")):
        x = 16 + 408*col
        mid = (13+2*col)*fs//4000  # 3.25 and 3.75 ms
        span = fs//8000
        start = mid - span//2
        p.rect(x, top, 392, p.height-top-12, WHITE, LINE, 1.6, 6)
        p.text(x+80, top+23, "M ≈ "+sign+"1 V", 18)
        p.text(x+201, top+23, "25 µs/div", 16, GRAY)
        p.text(x+329, top+23, "125 µs", 18, GRAY)
        for i in range(6):
            u = x+48+65*i
            p.line((u, top+47), (u, p.height-28), color=LINE, width=1.3, dash="3 5")
        for k, (name, samples, scale) in enumerate(traces):
            color = (TEAL, RED, INK)[k]
            y = top + (82 + k*88 if split else 124)
            if split or not k:
                p.line((x+48, y), (x+373, y), color=GRAY, width=1.3)
            p.text(x+23, y if split else y+20-40*k, name, 18, color, mono=True)
            series = samples[start:start+span+1]
            pts = []
            for i, v in enumerate(series):
                u = x+48 + 325*i/span
                if name in ("P", "T") and i and abs(v-series[i-1]) > 1:
                    pts.append((u, pts[-1][1]))
                pts.append((u, y-scale*v))
            p.line(*pts, color=color, width=2.8, dash="6 4" if k and not split else "")


def recovered(fs, song, outputs):
    p = Plate(830, 464)
    for x, label, col, dash in [(164, "Input", RED, "3 5"), (491, "Output", TEAL, "")]:
        p.line((x, 20), (x+44, 20), color=col, width=3, dash=dash)
        p.text(x+100, 20, label, 19, col)
    for i, (tx, rx, out) in enumerate(outputs):
        x, y = 55 + i%2*405, 146 + i//2*187
        p.text(x+171, y-89, f"{tx}  →  {rx}", 21)
        p.rect(x, y-68, 342, 136, WASH, "none", radius=4)
        for v in (-1, 0, 1):
            p.text(x-11, y-55*v, str(v).replace("-", "−"), 16, GRAY, align="end")
            p.line((x, y-55*v), (x+342, y-55*v), color=LINE if v else GRAY, width=1.4)
        for j in (0, 1, 2):
            u = x+171*j
            p.line((u, y-68), (u, y+68), color=LINE, width=1.5)
            if i>=2:
                p.text(u, y+87, 2+j, 16, GRAY)
        n = fs//500
        for series, col, dash in [(out, TEAL, ""), (song, RED, "3 5")]:
            points = []
            for j in range(342):
                a, b = len(series)-n+j*n//342, len(series)-n+(j+1)*n//342
                indices = range(a, b)
                for k in sorted([min(indices, key=series.__getitem__), max(indices, key=series.__getitem__)]):
                    points.append((x+342*(k-len(series)+n)/n, y-55*series[k]))
            p.line(*points, color=col, dash=dash, width=2.7)
    p.text(415, 449, "Time (ms)", 18, GRAY)
    p.save("radio-test")


def draw(lab):
    outputs = []
    for tx, sender in [("AM", lab.am_tx), ("FM", lab.fm_tx)]:
        _, v, _, _, t = lab.run(sender(), lab.song)
        p = transmitter(tx == "FM")
        scope(p, lab.fs, [("T", t, 52), ("V", v, 52)])
        p.save(tx.lower()+"-tx")
        for rx, listener in [("AM", lab.am_rx), ("FM", lab.fm_rx)]:
            u, d, pulses, out = lab.run(listener(), t)
            outputs.append((tx, rx, out))
            if rx == tx:
                p = receiver(rx == "FM")
                if rx == "AM":
                    scope(p, lab.fs, [("U", u, 52), ("D", d, 52)])
                else:
                    scope(p, lab.fs, [("U", u, 33), ("D", d, 10), ("P", pulses, 16)])
                p.save(rx.lower()+"-rx")
    audio()
    recovered(lab.fs, lab.song, outputs)


if __name__ == "__main__":
    # Assemble both modules from the manuscript, even before update-examples.
    files = assemble()
    with tempfile.TemporaryDirectory() as folder:
        for file in ("electronics.py", "stations.py"):
            (Path(folder)/file).write_text(files["6/"+file])
        sys.path.insert(0, folder)
        import stations
        draw(stations)
