"""Compute! — from a push button to the reversible Goofy hash."""
from math import cos, sin, tau
from plates import Plate, WHITE, LINE, ICE, INK, TEAL, RED, SAND, GRAY


def switches():
    p = Plate(820, 310)
    for y, row in [(86, ("PC", "Program", "Decoder")), (235, ("DP", "Data", "+1 or −1"))]:
        for x, name in zip([101,407,712], row):
            p.rect(x-81, y-31, 162, 62, ICE if x == 407 else WHITE, radius=5)
            p.text(x, y, name, 23)
        p.arrow((182,y),(326,y))
        p.text(254,y-18,"address",18)
        p.arrow((488,y),(631,y))
        p.text(559,y-18,"instruction" if y==86 else "byte",18)
    p.line((712,55),(712,16),(101,16),color=RED)
    p.arrow((101,16),(101,55),RED)
    p.text(407,36,"Jump target and control",18,RED)
    p.arrow((712,117),(712,204))
    p.text(730,162,"write",18,align="start")
    p.line((712,266),(712,294),(407,294),color=TEAL)
    p.arrow((407,294),(407,266))
    p.text(557,276,"new byte",18)
    p.line((650,117),(650,180),(101,180),color=TEAL)
    p.arrow((101,180),(101,204))
    p.text(303,161,"Forward or backward?",18)
    p.line((510,235),(510,133),(101,133),color=RED)
    p.dot(510,235,5,RED)
    p.arrow((101,133),(101,117),RED)
    p.text(253,114,"Zero?",18,RED)
    p.save("datapath")

    p = Plate(600, 117)
    p.line((65,61),(535,61),width=14.1,color=TEAL)
    for x in [65,535]:
        p.dot(x,61,35.25,TEAL)
    p.text(300,30,"10 mm",20)
    p.text(300,93,"0.3 mm",18)
    p.save("trace")

    p = Plate(650, 187)
    p.text(325, 20, "Mechanical input")
    p.arrow((325, 44), (325, 87), RED, width=4)
    p.line((266, 96), (384, 96), (325, 96), (325, 121), color=TEAL, width=6)
    p.line((233, 121), (417, 121), color=TEAL, width=7)
    for x, u, label in [(259, 1, "Electrical input"), (391, -1, "Electrical output")]:
        p.line((x-u*61, 155), (x, 155), width=4)
        p.dot(x, 155, 12, WHITE, INK, 4)
        p.text(x-u*163, 155, label)
    p.save("pushbutton")

    p = Plate(580, 304)
    p.poly((18, 123), (243, 123), (243, 165), (333, 165),
           (333, 174), (559, 174), (559, 202), (333, 202),
           (333, 296), (243, 296), (243, 202), (18, 202), fill=ICE, color="none")
    for x in [243,333]:
        p.line((x, 24), (x, 123), (18 if x == 243 else 559, 123))
        p.line((x, 296), (x, 202), (18 if x == 243 else 559, 202))
    p.line((243, 24), (333, 24))
    p.line(*[(288+30*sin(tau*i/30), 24+83*i/150) for i in range(151)])
    p.rect(243, 107, 90, 58, SAND)
    p.arrow((30, 163), (225, 163))
    p.arrow((288, 290), (288, 182))
    p.arrow((359, 187), (546, 187))
    p.text(130, 95, "Input")
    p.text(437, 95, "Output")
    p.text(218, 263, "Control", 20, TEAL, align="end")
    p.save("faucet")

    p = Plate(490, 269)
    p.line((30, 227), (460, 227))
    p.line((93, 32), (277, 32), dash="6 6", color=LINE)
    for i in range(5):
        p.dot(146, 32+45*i, 15, ICE if i < 4 else TEAL, TEAL)
    p.arrow((81, 32), (81, 227), RED)
    p.text(47, 131, "Δh", color=RED)
    p.text(349, 32, "h = 3 m")
    p.text(349, 245, "h = 0 m")
    p.text(317, 131, "ΔU = mgΔh", 25, TEAL)
    p.save("potential")

    p = Plate(650, 254)
    for i, (state, label) in enumerate(zip("Z01X", ["Free", "Low", "High", "Conflict"])):
        x = 81 + 162*i
        if i:
            p.rect(x-24, 67, 48, 82, ICE)
            p.rect(x-10, 58, 20, 9)
            p.text(x, 86, "+")
            p.text(x, 131, "−")
        if i == 0:
            p.path(f"M{x-31} 149c0 -57 62 -10 62 -91", TEAL, 4)
        if i == 1:
            p.path(f"M{x} 149c0 22 -41 12 -41 35", TEAL, 4)
        if i == 2:
            p.path(f"M{x} 58c0 -24 42 -12 42 -44", TEAL, 4)
        if i == 3:
            p.path(f"M{x} 58c0 -117 113 227 0 91", RED, 4)
        p.text(x, 205, state, 23, RED if i == 3 else TEAL, mono=True)
        p.text(x, 235, label, 19)
    p.save("wires")


def transistor(p, x, y, label, inverted=False):
    p.line((x, y-44), (x, y-22), (x-28, y-22), (x-28, y+22),
           (x, y+22), (x, y+44))
    p.line((x-35,y-23), (x-35,y+23), width=3)
    p.line((x-76,y), (x-35,y), color=TEAL)
    if inverted:
        p.dot(x-42, y, 6, WHITE, INK)
    if label:
        p.text(x-98, y, label, color=TEAL)


def gates():
    p = Plate(410, 292)
    transistor(p, 228, 86, "", True)
    transistor(p, 228, 204, "")
    p.line((152, 86), (152, 204), color=TEAL)
    p.line((83, 145), (152, 145), color=TEAL)
    p.dot(152, 145, fill=TEAL)
    p.text(56, 145, "In", color=TEAL)
    p.line((228,130), (228,160))
    p.line((228,145), (303,145))
    p.dot(228,145)
    p.text(345,145,"Out")
    p.ground(228,248)
    p.text(228,20,"+V", color=RED)
    p.save("not")

    p = Plate(504, 409)
    for x, name in [(201, "A"), (359, "B")]:
        transistor(p, x, 92, name, True)
        p.line((x,48), (x,34), (280,34))
        p.line((x,136), (x,150), (280,150))
    p.text(280, 14, "+V", color=RED)
    p.line((280,150), (280,191))
    p.line((280,173), (351,173))
    p.dot(280,173)
    p.text(420,173,"A NAND B")
    for y, name in [(235,"A"),(323,"B")]:
        transistor(p,280,y,name)
    p.ground(280,367)
    p.save("nand")

    p = Plate(660, 193)
    for x in [40, 390]:
        p.line((x+87, 50), (x, 50), (x, 153), (x+227, 153),
               (x+227, 50), (x+166, 50))
        invert(p, x+87, 50)
        if x == 390:
            invert(p, x+166, 153, -1)
    p.save("notloops")

    p = Plate(596, 244)
    latch(p, 251, 57)
    p.text(50,41,"R")
    p.text(50,203,"S")
    p.line((73,41),(262,41),color=TEAL)
    p.line((73,203),(262,203),color=TEAL)
    p.save("srlatch")

    p = Plate(818, 270)
    latch(p, 480, 70)
    for y in (54,216):
        and_gate(p, 268, y)
        p.line((358,y), (491,y))
    p.line((45,232), (268,232), color=TEAL)
    p.text(23,232,"D",color=TEAL)
    p.dot(78,232,fill=TEAL)
    p.line((78,232),(78,38),(121,38),color=TEAL)
    invert(p,121,38)
    p.line((200,38),(268,38),color=TEAL)
    p.line((177,70),(268,70),color=RED)
    p.line((177,70),(177,200),(268,200),color=RED)
    p.line((140,135),(177,135),color=RED)
    p.dot(177,135,fill=RED)
    p.text(116,135,"clk",color=RED)
    p.save("dlatch")

    p = Plate(700, 318)
    for i in range(4):
        x = 92+139*i
        p.line((x,70), (x+35,70), (x+35,24), (x+104,24), (x+104,70),
               (x+139,70), color=TEAL)
        p.line((x,149), (x+35,149), (x+35,103), (x+43,103), (x+43,149),
               (x+139,149), color=RED)
    for y, label in [(48,"In"),(126,"Out"),(246,"In"),(230,"Out")]:
        p.text(46 if label=="In" or y==126 else 662, y, label)
    p.line((68,246), (103,246), (103,214), (509,214))
    p.dot(103,246)
    p.line((103,246), (103,268), (509,268), (509,246))
    for x in [149,278,407]:
        invert(p, x, 268)
    and_gate(p, 509,230)
    p.line((599,230),(628,230))
    p.save("edgedetector")

    p = Plate(688, 228)
    for x in [97, 424]:
        p.rect(x,16,167,134,ICE)
        p.text(x+83,83,"D latch")
        for offset, y, label in [(21,42,"D"),(146,42,"Q"),(25,126,"clk")]:
            p.text(x+offset,y,label,18)
    p.text(28,42,"D")
    p.text(656,42,"Q")
    p.text(28,187,"clk")
    p.line((50,42),(97,42))
    p.arrow((264,42),(424,42))
    p.arrow((591,42),(632,42))
    p.line((52,187),(273,187))
    p.dot(75,187)
    p.line((75,187),(75,126),(97,126))
    invert(p,273,187)
    p.line((352,187),(395,187),(395,126),(424,126))
    p.save("dflipflop")


def invert(p, x, y, sign=1):
    p.poly((x,y-28),(x+65*sign,y),(x,y+28))
    p.dot(x+72*sign, y, 7, WHITE, INK)


def and_gate(p, x, y):
    p.path(f"M{x} {y-33}h57a33 33 0 0 1 0 66h-57Z",fill=ICE)


def latch(p, x, y):
    for k in (0,1):
        z, d = y+130*k, 1-2*k
        p.path(f"M{x} {z-34}q75 -2 105 34q-30 36 -105 34q30 -34 0 -68Z",fill=ICE)
        p.dot(x+112,z,7,WHITE,INK)
        p.line((x+119,z),(x+245,z))
        p.text(x+275,z,"Q")
        if k:
            p.line((x+266,z-12),(x+284,z-12))
        p.dot(x+151,z)
        wire = [(x+151,z), (x+151,z+32*d), (x-52,z+98*d),
                (x-52,z+114*d), (x+12,z+114*d)]
        p.line(*wire[1:3], color=WHITE, width=9)
        p.line(*wire)


def computing():
    p = Plate(882, 283)
    for offset, width in [(0, 6),(449, 2.4)]:
        for x, w, text in [(18,103,"State"),(261,150,"Manipulator")]:
            p.rect(x+offset,105,w,70,ICE)
            p.text(x+offset+w/2,140,text,19)
        p.arrow((121+offset,140),(261+offset,140),width=width)
        p.line((336+offset,105),(336+offset,60),(70+offset,60),
               color=TEAL, width=width)
        p.arrow((70+offset,60),(70+offset,105),width=width)
    p.text(210,30,"Updated state")
    p.text(660,30,"Updated value")
    p.text(191,112,"Entire state",18)
    p.text(640,112,"Value",18)
    p.line((785,175),(785,221),(519,221),color=RED)
    p.arrow((519,221),(519,175),RED)
    p.text(660,250,"Address",20,RED)
    p.save("addressable")

    p = Plate(580, 363)
    for j in range(8):
        p.text(50+53*j,22,j,17,GRAY)
    for i, (label, bits) in enumerate(zip(["FWD","BWD","INC","DEC","PRNT","JNZ"],
            ["0000****","0100****","0010****","0110****","0001****","1abcdefg"])):
        y = 67+i*52
        for j, v in enumerate(bits):
            x = 50+53*j
            p.rect(x-25,y-24,50,48,ICE if v in "01" else WHITE, LINE, 1)
            p.text(x,y,v if i<5 or j==0 else f"a{j-1}",21,INK if v in "01" else GRAY,mono=True)
        p.text(512,y,label,22,TEAL,mono=True)
    p.save("decoder")

    p = Plate(677, 242)
    for x,y,w,h,t in [(91,28,140,188,"LUT"),(314,28,139,92,"Flip-flop")]:
        p.rect(x,y,w,h,ICE)
        p.text(x+w/2,y+h/2,t,22)
    for i, key in enumerate("ABCD"):
        y = 47 + i*50
        p.text(24,y,key)
        p.line((47,y),(91,y))
    p.line((231,122),(272,122),(272,74),(314,74))
    p.dot(272,122)
    p.line((272,122),(272,178),(496,178))
    p.line((453,74),(496,74))
    p.poly((496,27),(571,73),(571,171),(496,217),fill=SAND)
    p.text(530,122,"Mux",18)
    p.arrow((571,122),(616,122))
    p.text(642,122,"Out")
    p.save("configurablegate")

    p = Plate(380, 350)
    p.rect(106,91,168,168,ICE)
    p.text(190,175,"CLB",34)
    for i in range(4):
        theta = i*tau/4
        for label, x, sign in [("i",39,1),("o",-39,-1)]:
            def at(u,v):
                return (190+u*cos(theta)-v*sin(theta),175+u*sin(theta)+v*cos(theta))
            p.arrow(at(x,-122-38*sign),at(x,-122+38*sign),TEAL if sign>0 else INK)
            p.text(*at(x+20*sign,-122),label+str(i+1),18)
    p.save("clb")

    p = Plate(922, 210)
    a, b = "00101000011001100000", "10110001110100011001"
    result = "".join(str(int(x)&int(y)) for x,y in zip(a,b))
    for i, (label, bits) in enumerate([("A",a),("B",b),("A AND B",result)]):
        y = 42+i*62
        p.text(108,y,label,20,align="end")
        for j, v in enumerate(bits):
            x = 143+34*j
            p.rect(x-16,y-21,32,42,(TEAL if i<2 else RED) if v=="1" else ICE,"none")
            p.text(x,y,v,21,WHITE if v=="1" else INK,mono=True)
        p.text(863,y,f"{bits.count('1')} / 20",20)
    p.save("andstreams")


def particles():
    for hidden, name in [(False,"entangled"),(True,"bellsinequality")]:
        p = Plate(786, 249)
        p.dot(393,125,35,ICE,TEAL)
        p.dot(383,125,7,TEAL)
        p.dot(403,125,7,RED)
        for i in range(2):
            x, d = (90,1) if i == 0 else (696,-1)
            p.rect(x-67,53,134,162,WHITE,INK,radius=14)
            p.rect(x-48,70,96,81,ICE,"none",radius=5)
            down = i == 1 or hidden
            p.arrow((x,87 if down else 135),(x,135 if down else 87),INK,width=4)
            for j in range(3):
                chosen = hidden and j == 1+i
                p.dot(x+(j-1)*38,181,15,TEAL if chosen else WHITE,TEAL,2)
                p.text(x+(j-1)*38,181,j+1,17,WHITE if chosen else TEAL)
            p.arrow((393-52*d,125),(x+94*d,125),GRAY,dash="6 8")
            a = x+169*d
            p.dot(a,125,13,RED if i else TEAL,WHITE)
            if hidden:
                for j, direction in enumerate(([1,-1,1],[-1,1,-1])[i]):
                    u = a+(j-1)*36
                    p.arrow((u,52+16*direction),(u,52-16*direction),INK,tip=9)
                    p.text(u,89,j+1,16,GRAY)
            else:
                p.text(a,66,"?",30,GRAY)
        p.save(name)


def goofy():
    p = Plate(680, 280)
    y = [28, 68, 108, 172, 212, 252]
    for row, start, end in zip(y, "abc000", ("a", "b", "c", "a XOR b", "b XOR c", "a AND c")):
        p.text(24, row, start, 21, align="middle", mono=True)
        p.line((52, row), (538, row), color=INK, width=2)
        p.text(558, row, end, 21, align="start", mono=True)
    p.line((6, 140), (671, 140), color=LINE, dash="6 6", width=1.5)
    # Each solid dot controls a NOT on the circled target.
    for x, controls, target in [(105, [0], 3), (175, [1], 3), (258, [1], 4),
                                (328, [2], 4), (441, [0, 2], 5)]:
        color = RED if len(controls) == 2 else TEAL
        p.line((x, y[controls[0]]), (x, y[target]), color=color, width=3)
        for i in controls:
            p.dot(x, y[i], 6.5, color)
        h = y[target]
        p.dot(x, h, 13, WHITE, color, 3)
        p.line((x, h-13), (x, h+13), color=color)
        p.line((x-13, h), (x+13, h), color=color)
    p.save("goofy")


if __name__ == "__main__":
    switches()
    gates()
    computing()
    particles()
    goofy()
