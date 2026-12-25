"""Train the network in Think! and draw both heads."""
from examples import assemble
from plates import Plate, WHITE, INK, TEAL, RED, ICE, LINE
from jacket import mix


def train():
    """Train with the same assembled Value and Tensor classes as readers."""
    namespace = {}
    exec(assemble()["4/think.py"], namespace)
    return namespace


def heads(model, sentence):
    graph = model["Graph"]()
    model["gpt"](graph, model["encode"](sentence))
    return [out.to_list() for op, _, out in graph.ops
            if isinstance(op, model["MaskedSoftmax"])]


def draw(weights, words):
    p = Plate(960, 426)
    p.divide(478, 10, 410)
    for h, matrix in enumerate(weights):
        x = h * 480 + 73
        p.line((x,21),(x+112,21),color=LINE,width=2)
        p.line((x+278,21),(x+390,21),color=LINE,width=2)
        p.text(x+195, 21, f"Head {h+1}",24,TEAL)
        for i, word in enumerate(words):
            p.text(x+i*65+32,63,word,20)
            p.text(x-12,112+i*54,word,20,align="end")
            for j in range(len(words)):
                a,b = x+j*65,85+i*54
                v = matrix[i][j]
                if j <= i:
                    shade = mix(WHITE,TEAL,0.07+v*0.93)
                    p.rect(a+1,b+1,63,52,shade,"none",radius=3)
                    p.text(a+32,b+23,f"{v:.2f}",19,WHITE if v>.68 else INK,mono=True)
                    if v:
                        p.rect(a+9,b+41,47*v,3,WHITE if v>.68 else TEAL,"none")
                else:
                    assert v == 0
                    p.line((a+22,b+37),(a+42,b+17),color=LINE,width=1.6)
    p.save("attention")


def gates(sigmoid):
    p = Plate(640, 275)
    p.rect(65,56,540,150,"#f2f7f6","none")
    for level in (0, .5, 1):
        y = 206 - 150 * level
        p.line((55, y), (615, y), color=LINE, width=1.6)
        p.text(42, y, f"{level:g}", 18, align="end")
    for x in range(-6, 7, 2):
        u = 335 + 45 * x
        p.line((u, 56), (u, 206), color=LINE, width=1.6, dash="2 6")
        p.text(u, 225, str(x).replace("-", "−"), 18)
    p.line((65, 206), (335, 206), color=RED, dash="8 5", width=3)
    p.line((335, 56), (605, 56), color=RED, dash="8 5", width=3)
    p.dot(335, 206, 5, WHITE, RED)
    p.dot(335, 56, 5, RED)
    p.line(*[(335 + 45*i/50, 206 - 150*sigmoid(i/50))
             for i in range(-300, 301)], color=TEAL, width=3)
    p.joint(335, 131)
    p.line((157, 21), (202, 21), color=RED, dash="8 5", width=3)
    p.text(215, 21, "Hard gate", 20, align="start")
    p.line((360, 21), (405, 21), color=TEAL, width=3)
    p.text(418, 21, "Sigmoid", 20, align="start")
    p.text(335, 257, "Input sum − threshold", 19)
    p.save("threshold")

    p = Plate(535,215, field=True)
    p.dot(285,91,83,WHITE,LINE,1.5)
    p.dot(285,91,76,ICE,TEAL)
    for j,x in enumerate(["x₀","x₁"]):
        y = 41+j*100
        p.text(51,y,x,25)
        p.arrow((82,y),(211,81+j*20),INK)
    p.text(285,91,"Σ xᵢ ≥ θ",25)
    p.arrow((361,91),(509,91))
    p.text(147,193,"OR   ·   θ = 1",21,TEAL)
    p.text(375,193,"AND   ·   θ = 2",21,RED)
    p.save("gpgate")
    p = Plate(600,288, field=True)
    p.dot(363,144,107,WHITE,LINE,1.5)
    p.dot(363,144,99,ICE,TEAL)
    p.text(363,144,"σ(Σ wᵢ xᵢ + b)",23)
    for i, idx in enumerate("₀₁₂₃₄"):
        y = 32+i*56
        p.text(40,y,"x"+idx,23)
        p.arrow((73,y),(264,144+(i-2)*12),INK)
        p.text(95,y+(2-i)*6-15,"w"+idx,19,RED)
    p.arrow((462,144),(576,144))
    p.save("neuron")


if __name__ == "__main__":
    model = train()
    gates(model["sigmoid"])
    sentence = "we run fast and I sing"
    draw(heads(model, sentence), sentence.split())
