"""Hear! — the plotted samples come from the synthesizer in the book."""
from math import sin, cos, tau

from manuscript import listings
from plates import Plate, plot, INK, TEAL, RED, WHITE, LINE, ICE, GRAY, SAND, WASH


def sounds():
    scope = {"sample_rate": 44100}
    blocks = listings(2)

    def example(start):
        source = next(b for b in blocks if b.startswith(start))
        exec(source.split("import matplotlib")[0], scope)

    def wave(name, sampler, title, low=-1):
        samples = [sampler(i/2400) for i in range(2401)]
        ticks = [0,.5,1] if low == 0 else [-1,0,1]
        plot(name, [(ticks, [(title, samples, TEAL, "")])], [i/5 for i in range(6)], 1,
             height=175)

    for osc in ["Sine", "Square", "Sawtooth", "Triangle"]:
        example(("import math\n\n" if osc in ("Sine", "Square") else "") + "def " + osc)
        name = "triangular" if osc == "Triangle" else osc.lower()
        wave(name + "wave", scope[osc](3), osc+" · 3 Hz", 0 if osc == "Triangle" else -1)
    wave("sine", scope["Sine"](5), "Sine · 5 Hz")
    example("def Adsr")
    wave("adsr", scope["Adsr"](lambda t: 1, .1, .3, .5, .1, 1, .5), "Amplitude", 0)
    example("def siren")
    rate = scope["sample_rate"]
    naive, integrated = [], []
    cycles = 0
    for n in range(rate*scope["length"]+1):
        u = n/rate
        hz = scope["siren"](u)
        if n % 441 == 0:
            naive.append(u*hz)
            integrated.append(cycles)
        cycles += hz/rate
    plot("fm", [(range(0,8001,2000), [
        ("Adding up cycles",integrated,TEAL,""),
        ("Time × current frequency",naive,RED,"9 6")])],range(9),8)
    example("import cmath")
    example("def sine(freq, t)")
    # Draw only the nonzero peaks, retaining the actual FFT bin positions.
    peaks = [(i,v) for i,v in enumerate(scope["freqs"]) if v > .00001]
    assert len(peaks) == 5
    p = Plate(780, 372)
    p.rect(55, 50, 690, 232, WASH, "none")
    for v in range(0,9,2):
        y = 282-29*v
        p.line((55,y),(745,y),color=LINE,width=1.5)
        p.text(30,y,v,19)
    for x in range(0,16001,4000):
        p.text(55+x/24,307,x,18,GRAY)
        p.line((55+x/24,282),(55+x/24,288),color=GRAY,width=2)
    for f, v in peaks:
        x = 55+f/24
        p.line((x,282),(x,282-v*29),color=TEAL,width=4)
        p.joint(x,282-v*29,RED)
        # Separate the three low-frequency labels without shifting their stems.
        dx = {440: -6, 1000: 41, 2000: 42, 9000: 0, 16000: -47}[f]
        p.text(x+dx,263-v*29,f,17,INK,mono=True)
    p.text(55,20,"Amplitude",color=TEAL,align="start")
    p.text(400,346,"Frequency (Hz)",20)
    p.save("fft")
    sine = scope["sine"]
    p = Plate(780, 300)
    p.rect(60,73,340,155,WASH,"none")
    p.rect(430,73,330,155,"#fcf6ef","none")
    p.divide(415,15,262)
    for level in (0, .5, 1):
        y = 228 - 155 * level
        p.text(47, y, f"{level:g}", 18, align="end")
        p.line((60, y), (760, y), color=LINE, width=1.6)
    p.text(60, 25, "Amplitude", 20, align="start")
    p.text(399, 282, "Frequency (Hz)", 19, GRAY)
    for i, (pitch, color) in enumerate([(440, TEAL), (440.5, RED)]):
        freqs = scope["get_freqs"]([sine(pitch, n/32768) for n in range(32768)])
        p.text(310+314*i, 25, f"{pitch} Hz", 22, color)
        for k in range(437, 445):
            x = 98 + (k-437)*42 + i*370
            y = 228 - 155*freqs[k]
            p.line((x,228), (x,y), color=color, width=3)
            p.joint(x, y, color, 5.5)
            p.text(x, 250, k, 17)
    p.save("leakage")
    t = [j/2048 for j in range(2049)]
    plot("nyquist", [([-1,0,1], [
        ("6 Hz",[sine(6,u) for u in t],TEAL,""),
        ("Inverted 2 Hz",[-sine(2,u) for u in t],RED,"9 6")])],
         [i/4 for i in range(5)],1,samples=[(i/8,sine(6,i/8)) for i in range(9)])


def morse():
    codes = [
        ".-", "-...", "-.-.", "-..", ".", "..-.", "--.", "....", "..",
        ".---", "-.-", ".-..", "--", "-.", "---", ".--.", "--.-", ".-.",
        "...", "-", "..-", "...-", ".--", "-..-", "-.--", "--..",
        ".----", "..---", "...--", "....-", ".....", "-....", "--...",
        "---..", "----.", "-----",
    ]
    p = Plate(750, 470)
    for x in (250,500):
        p.divide(x)
    for i in range(0,12,2):
        for x in (4,254,504):
            p.rect(x,7+38*i,242,36,WASH,"none",radius=3)
    for i, (letter, code) in enumerate(zip(
            "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890", codes, strict=True)):
        x, y = 250*(i//12)+25, 25+38*(i%12)
        p.text(x,y,letter,22,TEAL,mono=True)
        x += 32
        for symbol in code:
            if symbol == ".":
                p.dot(x+5,y,5,TEAL)
                x += 20
            else:
                p.rect(x,y-5,30,10,INK,"none",radius=3)
                x += 40
    p.save("morse")

    p = Plate(780, 305)
    for j in (0,3):
        p.rect(122+126*j,10,126,287,WASH,"none")
    for j in range(11):
        x = 122+63*j
        p.line((x,21),(x,247),color=LINE,width=1.3,dash="4 5")
    for row,(label,bits,color) in enumerate([
        ("Clock","0101010101",GRAY),("Enable","0011110011",TEAL),("Data","0011000000",RED)
    ]):
        y = 68+89*row
        p.text(59,y-24,label,color=color)
        p.line(*[(122+63*(j+v),y-int(bit)*48)
                 for j,bit in enumerate(bits) for v in (0,1)],color=color,width=3.8)
    for i,label in enumerate(["Idle","1","0","Idle","0"]):
        p.text(185+126*i,280,label,22)
    p.save("modulation")


def coil(p,x,y):
    p.line(*[(x+i*.45+8*cos(tau*i/20), y+25*sin(tau*i/20)) for i in range(241)],
           color=TEAL,width=2)
    for u in [x+8,x+116]:
        p.line((u,y),(u,y+59))


def transducers():
    p = Plate(780, 238, field=True)
    for x in (260,520):
        p.divide(x)
    for i, label in enumerate(["−3 V","0 V","+3 V"]):
        x = 28+i*260
        coil(p,x,94)
        p.ground(x+116,153)
        p.text(x+8,177,label,19)
        a = x+177+19*(i-1)
        p.line((x+177,15),(a,44),(a,150),(x+177,192),color=INK,width=3)
        p.rect(a-10,44,20,106,SAND,INK)
        if i!=1:
            p.arrow((x+177,213),(x+177+39*(i-1),213),RED)
            p.text(x-3,48,"N" if i==0 else "S",18)
            p.text(x+110,48,"S" if i==0 else "N",18)
        p.text(a,96,"N",15)
    p.save("speaker")

    p = Plate(760, 213, field=True)
    coil(p,119,82)
    coil(p,517,82)
    for x, label in [(85,"Voice"),(675,"Sound")]:
        p.rect(x-8,20,16,128,SAND,INK)
        p.text(x,186,label)
        for i in [0,1,2]:
            u = (1 if x==85 else -1)
            p.path(f"M{x-u*(31+13*i)} {59-i*7}q{u*23} {25+i*7} 0 {50+i*14}",RED)
    p.line((235,141),(316,141))
    p.line((451,141),(525,141))
    for x in [127,633]:
        p.ground(x,141)
    p.panel(316,113,135,56)
    p.text(383,141,"Amplifier")
    p.save("telephone")

    p = Plate(760,180)
    for i,(name,shade) in enumerate(zip("CDEFGAB",[
            "#ad3325","#cf5723","#eba523","#1a8071","#005c85","#504596","#862f65"])):
        x = 67+i*104
        p.dot(x,64,45,WHITE,shade,2)
        p.dot(x,64,38,shade)
        p.text(x,141,name,24,mono=True)
    p.save("pallete")


if __name__ == "__main__":
    sounds()
    morse()
    transducers()
