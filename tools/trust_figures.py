"""Reproduce the geometry and examples in Trust!."""
from math import sqrt
import random
import re
from PIL import Image, ImageDraw
from manuscript import chapter
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY


def elliptic():
    p = Plate(566, 416, field=True)

    def pos(x, y):
        return (224+x*98,208-y*34)

    p.arrow((12,208),(551,208), GRAY, width=1.5)
    p.arrow((224,403),(224,15), GRAY, width=1.5)
    p.text(539,231,"x")
    p.text(249,26,"y")
    xs = [-7**(1/3)+4.78*(i/500)**2 for i in range(501)]
    for sign in (-1, 1):
        p.line(*[pos(x,sign*sqrt(max(0,x**3+7))) for x in xs],color=TEAL)
    x1 = -1.76
    slope = (sqrt(x1**3+7)-sqrt(7))/x1
    x3 = slope**2-x1

    def y(x):
        return x*slope+sqrt(7)

    p.line(pos(-2.1,y(-2.1)),pos(3.1,y(3.1)),color=RED)
    p.line(pos(x3,y(x3)),pos(x3,-y(x3)),dash="6 6",color=GRAY,width=2)
    for x,v,text,dx,dy in [
            (x1,y(x1),"P₁",26,18), (0,y(0),"P₂",-21,-25),
            (x3,y(x3),"P₃",25,20), (x3,-y(x3),"P₁ + P₂",-67,18)]:
        u,w = pos(x,v)
        p.dot(u,w,6)
        p.text(u+dx,w+dy,text,22)
    p.save("elliptic")


def merkle():
    p = Plate(684, 376)
    for level, names in enumerate([["Root"],["parent(a, b)","parent(c, d)"],
                                   list("abcd"),["17","91","42","301"]]):
        y = 41+98*level
        step = 684/len(names)
        for i,name in enumerate(names):
            x = step*(i+.5)
            w = 88 if level==1 else 48
            shade = SAND if name in ["parent(a, b)","d"] else ICE
            if level == 0:
                p.rect(x-w,y-25,2*w,50,INK,"none",radius=5)
            else:
                p.panel(x-w,y-25,2*w,50,WHITE if level==3 else shade,
                        RED if shade==SAND else TEAL)
            p.text(x,y,name,21,INK if level else WHITE)
            if level:
                target = x if level==3 else x+(1-2*(i%2))*(step/2-26)
                p.arrow((x,y-29),(target,y-69),INK,width=2)
    p.save("merkle")


def xor_picture():
    ns = {}
    exec(re.search(r"def xor\(a, b\):.*?(?=\n\n)",chapter(5),re.S)[0],ns)
    xor = ns["xor"]
    rng = random.Random(42)
    key = bytes(255*rng.randrange(2) for _ in range(72*72))
    a = Image.new("L",(72,72),255)
    b = a.copy()
    face = ImageDraw.Draw(a)
    face.ellipse((6,6,65,65),outline=0,width=2)
    face.ellipse((23,23,26,28),fill=0)
    face.ellipse((46,23,49,28),fill=0)
    face.arc((17,26,54,53),15,165,fill=0,width=2)
    body = ImageDraw.Draw(b)
    body.ellipse((27,8,45,26),outline=0,width=2)
    body.line([(36,26),(36,48),(22,65)],fill=0,width=2)
    body.line([(36,48),(50,65)],fill=0,width=2)
    body.line([(19,26),(36,36),(53,26)],fill=0,width=2)
    m1,m2 = a.tobytes(),b.tobytes()
    c1,c2 = xor(m1,key),xor(m2,key)
    assert xor(c1,c2) == xor(m1,m2)
    p = Plate(684,586)
    for x in (24,254):
        p.rect(x,0,176,380,ICE,"none",radius=6)
    p.rect(484,385,176,190,SAND,"none",radius=6)
    for col,(first,second,third) in enumerate([(m1,key,c1),(m2,key,c2),(None,None,xor(c1,c2))]):
        for row, data in enumerate([first,second,third]):
            if data is None:
                continue
            x,y = 40+230*col,10+194*row
            p.rect(x,y,144,144,WHITE,LINE,1)
            # Adjacent black pixels form one horizontal run.
            runs = [f"M{x+2*m.start()} {y+2*j}h{2*len(m[0])}v2h-{2*len(m[0])}Z"
                    for j in range(72) for m in re.finditer(b"\0+",data[j*72:(j+1)*72])]
            p.path("".join(runs), "none", fill=INK if row!=1 else TEAL)
            name = [["m₁","k","M₁"],["m₂","k","M₂"],["","","M₁ XOR M₂"]][col][row]
            p.text(x+72,y+164,name)
    p.text(228,470,"XOR",19,RED)
    p.text(458,470,"=",26,RED)
    p.save("cipheraddition")


# Illustrative pigments, not a numerical model of reflection. The tabs and
# the letters on the samples keep both stories readable in monochrome.
YELLOW, BLUE, PINK = "#f6cf54", "#1775b0", "#b72856"
GREEN, ORANGE, BROWN = "#187456", "#dc6429", "#624333"


def slides():
    p = Plate(840, 209, field=True)
    for i, (tabs, color) in enumerate(zip(
        ("", "a", "ab", "b", ""), (YELLOW, GREEN, BROWN, ORANGE, YELLOW)
    )):
        x = 84 + 168*i
        if tabs:
            p.rect(x-81, 10, 162, 189, WHITE, LINE, 1.5, 6)
            p.text(x-47, 33, "Alice", 17)
            p.text(x+49, 33, "Bob", 17)
            left, right = (x-16, 33), (x+22, 33)
            start, end = (right, left) if i == 2 else (left, right)
            p.arrow(start, end, TEAL, 3, 10)
        else:
            p.text(x, 33, "Alice" if not i else "Bob", 21)
        for letter, dx, pigment in (("a", -25, BLUE), ("b", 25, PINK)):
            if letter in tabs:
                p.rect(x+dx-18, 54, 36, 41, pigment, INK, 2, 5)
                p.text(x+dx, 69, letter, 21, WHITE, mono=True)
        p.rect(x-59, 85, 118, 97, WHITE, INK, 2.5, 4)
        p.rect(x-48, 96, 96, 75, color, INK, 1.5, 2)
        p.line((x-39, 114), (x-39, 105), (x-30, 105), color=WHITE, width=3)
    p.save("color-slides")


def paint():
    p = Plate(832, 510, field=True)

    def drop(x, y, letter, pigment):
        p.path(f"M{x} {y-36} c-8 16 -26 30 -26 44 a26 26 0 0 0 52 0 "
               "c0 -14 -18 -28 -26 -44 Z", INK, 2.4, pigment)
        p.path(f"M{x-16} {y+11} q-2 -7 5 -16", WHITE, 3.6)
        p.text(x+2, y+7, letter, 24, INK if pigment == YELLOW else WHITE, mono=True)

    def cup(x, y, letter, pigment, level):
        # A graduated cup holds two measures on the way across, three at home.
        p.path(f"M{x-40} {y-31} h80 l-6 63 q-1 6 -7 6 h-54 q-6 0 -7 -6 Z",
               INK, 2.4, WHITE)
        h = 16*level
        p.path(f"M{x-31} {y+29} l{-h/10} -{h} q17 -5 {31+h/10} 0 "
               f"t{31+h/10} 0 l{-h/10} {h} q0 5 -6 5 h-50 q-6 0 -6 -5 Z",
               "none", 0, pigment)
        p.rect(x-44, y-36, 88, 8, LINE, INK, 2, 4)
        for i in range(1, 4):
            p.line((x-36-i, y+29-16*i), (x-25-i, y+29-16*i), width=2)
        p.text(x+1, y+19-4*level, letter, 23, INK if pigment == ORANGE else WHITE, mono=True)

    for x, name in [(156, "Alice"), (676, "Bob")]:
        p.rect(x-142, 12, 284, 486, WHITE, LINE, 1.8, 8)
        p.text(x, 38, name, 25)
    p.text(416, 38, "Public", 20, GRAY)
    drop(416, 103, "g", YELLOW)
    for x, side, private, col, sent, mixed in [
        (156, 1, "a", BLUE, "A", GREEN), (676, -1, "b", PINK, "B", ORANGE)
    ]:
        outer, inner = x-76*side, x+76*side
        p.arrow((416-39*side, 106), (inner+42*side, 106), GRAY, 2.5)
        drop(inner, 103, "g", YELLOW)
        for y in (103, 341):
            drop(outer, y, private, col)
            p.text(x, y+5, "+", 29, GRAY, mono=True)
            for dx in (-1, 1):
                p.arrow((x+dx*66, y+44), (x+dx*37, y+69), GRAY, 2.4, 10)
        p.line((outer, 152), (outer, 286), color=col, dash="4 7", width=2.4)
        cup(x, 218, sent, mixed, 2)
        cup(x, 451, "K", BROWN, 3)
    # Keep a visible break at the crossing: these samples trade places.
    p.text(416, 185, "Exchange", 21, GRAY)
    for start, end, col in [(210, 232, GREEN), (622, 600, ORANGE)]:
        side = 1 if col == GREEN else -1
        a, b = (416-123*side, 218), (416+123*side, 341)
        p.line(a, b, color=WHITE, width=13)
        p.line((start, 218), a, b, color=col, width=4.5)
        p.arrow(b, (832-end-54*side, 341), col, 4.5, 13)
    cup(232, 341, "B", ORANGE, 2)
    cup(600, 341, "A", GREEN, 2)
    p.text(416, 432, "=", 42, mono=True)
    p.text(416, 473, "Same color", 20, BROWN)
    p.save("paint-exchange")


def proxy():
    p = Plate(856, 206)
    p.line((428,12),(428,190),color=LINE,dash="6 6")
    for i, labels in enumerate([["Browser"],["Client"],["Server"],["Website"]]):
        x = 68+i*240
        p.panel(x-62,78,124,56,ICE if i<2 else SAND,TEAL if i<2 else RED)
        p.text(x,106,labels[0])
        if i<3:
            p.arrow((x+72,97),(x+168,97),INK,tip=9)
            p.arrow((x+168,115),(x+72,115),GRAY,tip=9)
            p.text(x+120,79,["SOCKS5","Protocol","TCP"][i],18,GRAY)
    p.text(200,167,"Limited world",20,TEAL)
    p.text(656,167,"Free world",20,RED)
    p.save("proxy")


if __name__ == "__main__":
    elliptic()
    merkle()
    xor_picture()
    slides()
    paint()
    proxy()
