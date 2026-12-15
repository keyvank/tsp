"""Reproduce the geometry and examples in Trust!."""
from math import sqrt
import random
import re
from PIL import Image, ImageDraw
from manuscript import chapter
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY


def elliptic():
    p = Plate(566, 416)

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
            p.rect(x-w,y-25,2*w,50,shade, "none",radius=5)
            p.text(x,y,name,21)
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


def locks():
    p = Plate(446, 232)
    p.poly((24,68),(85,15),(421,15),(360,68),fill=ICE)
    p.poly((360,68),(421,15),(421,159),(360,212),fill=LINE)
    p.rect(24,68,336,144)
    p.line((24,114),(360,114),(421,61))
    for x,t,color in [(119,"A",TEAL),(264,"B",RED)]:
        p.path(f"M{x-20} 133v-21a20 20 0 0 1 40 0v21",color,width=6)
        p.rect(x-37,125,74,60,color,"none",radius=6)
        p.text(x,155,t,23,WHITE)
    p.save("lock")
    p = Plate(856, 206)
    p.line((428,12),(428,190),color=LINE,dash="6 6")
    for i, labels in enumerate([["Browser"],["Client"],["Server"],["Website"]]):
        x = 68+i*240
        p.rect(x-62,78,124,56,ICE if i<2 else SAND,"none",radius=6)
        p.text(x,106,labels[0])
        if i<3:
            p.arrow((x+65,106),(x+175,106),INK,tip=9)
            p.arrow((x+175,106),(x+65,106),INK,tip=9)
            p.text(x+120,79,["SOCKS5","Protocol","TCP"][i],18,GRAY)
    p.text(200,167,"Limited world",20,TEAL)
    p.text(656,167,"Free world",20,RED)
    p.save("proxy")


if __name__ == "__main__":
    elliptic()
    merkle()
    xor_picture()
    locks()
