"""Train the network in Think! and draw both heads."""
from manuscript import listings
from plates import Plate, WHITE, INK, TEAL, RED, ICE, LINE
from jacket import mix


def train():
    """Run the chapter in order, inserting the # ... methods in Tensor."""
    namespace = {}
    for block in listings(4):
        if block.startswith("class Tensor:\n    # ..."):
            tensor = namespace["Tensor"]
            exec(block, namespace)
            for name, value in vars(namespace["Tensor"]).items():
                if name not in ("__dict__", "__weakref__", "__module__", "__doc__"):
                    setattr(tensor, name, value)
            namespace["Tensor"] = tensor
        else:
            exec(block, namespace)
    return namespace


def heads(model, sentence):
    graph = model["Graph"]()
    model["gpt"](graph, model["encode"](sentence))
    return [out.to_list() for op, _, out in graph.ops
            if isinstance(op, model["MaskedSoftmax"])]


def draw(weights, words):
    p = Plate(960, 418)
    for h, matrix in enumerate(weights):
        x = h * 480 + 73
        p.text(x+195, 21, f"Head {h+1}",24,TEAL)
        for i, word in enumerate(words):
            p.text(x+i*65+32,63,word,20)
            p.text(x-12,112+i*54,word,20,align="end")
            for j in range(len(words)):
                a,b = x+j*65,85+i*54
                v = matrix[i][j]
                p.rect(a,b,65,54,mix(WHITE,TEAL,v),LINE,1)
                if j <= i:
                    p.text(a+32,b+27,f"{v:.2f}",19,WHITE if v>.71 else INK,mono=True)
                else:
                    assert v == 0
    p.save("attention")


def gates():
    p = Plate(535,215)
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
    p = Plate(600,288)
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
    gates()
    sentence = "we run fast and I sing"
    draw(heads(train(), sentence), sentence.split())
