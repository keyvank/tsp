from tensors import Tensor, Graph, Error, layer

def windows(rows, h=3, w=3):
    patches = []
    for y in range(len(rows) - h + 1):
        for x in range(len(rows[0]) - w + 1):
            patch = []
            for row in rows[y:y+h]:
                patch.extend(row[x:x+w])
            patches.append(patch)
    return patches

def bars(line):
    return [[int(c == "X") for c in line] for _ in range(3)]

original = windows(bars("..X.."))
shift = windows(bars("...X."))
labels = [0, 1, 0]

def patch_table(patches):
    data = [v for patch in patches for v in patch]
    return Tensor(data, (len(patches), len(patches[0])))

def fit(patches, labels):
    x = patch_table(patches)
    target = Tensor(labels, (len(labels), 1))
    w = Tensor.zeros((x.shape[1], 1))
    b = Tensor.zeros((1,))
    for i in range(500):
        graph = Graph()
        y = layer(graph, x, w, b)
        error = graph.apply(Error(target), y)
        graph.step(error, [w, b], 0.5)
    return w, b

def responses(patches, detector):
    return layer(Graph(), patch_table(patches), *detector).data

def show(values):
    print([round(v, 2) for v in values])

private = [fit([p], [t]) for p, t in zip(original, labels)]
shared = fit(original, labels)
for patches in [original, shift]:
    show([responses([p], d)[0] for p, d in zip(patches, private)])
    show(responses(patches, shared))

w, b = shared
for i in [0, 3, 6]:
    show(w.data[i:i+3])
show(b.data)
show(responses(windows([[0]*3, [1]*3, [0]*3]), shared))

def stripes(line):
    return responses(windows(bars(line)), shared)

examples = [".X.X.", ".X...", "...X.", "..X..", "....."]
pair = fit([stripes(s) for s in examples], [1, 0, 0, 0, 0])

def pause(line):
    first = stripes(line)
    second = responses(windows([first], 1, 3), pair)
    return first, second

for line in ["..X.X..", "...X.X.", ".X...X."]:
    first, second = pause(line)
    show(first)
    show(second)
