import math
import random
import sys
from tensors import (Tensor, Graph, MatMul, Add, Transpose, Softmax,
                     LayerNorm, ReLU, Error, random_tensor)

def patches(rows):
    data = []
    for y in (0, 3):
        for x in (0, 3):
            for row in rows[y:y+3]:
                data.extend(row[x:x+3])
    return Tensor(data, (4, 9))

def rows(image):
    a, b, c, d = image.to_list()
    return [u[i:i+3] + v[i:i+3] for u, v in [(a, b), (c, d)]
            for i in (0, 3, 6)]

def picture(rule):
    return patches([[1 if rule(x, y) else -1 for x in range(6)]
                    for y in range(6)])

plus = picture(lambda x, y: x in (2, 3) or y in (2, 3))
cross = picture(lambda x, y: x == y or x + y == 5)

T = 16

def levels(t):
    return math.sqrt(1 - t/T), math.sqrt(t/T)

def noise(rng):
    return Tensor([rng.gauss(0, 1) for _ in range(36)], (4, 9))

def mix(clean, z, t):
    a, b = levels(t)
    data = [a*x + b*n for x, n in zip(clean.data, z.data)]
    return Tensor(data, (4, 9))

random.seed(42)
weights = []

def weight(n, m):
    w = random_tensor((n, m), 1/math.sqrt(n))
    weights.append(w)
    return w

k = 8
read = weight(9, k)
place = weight(4, k)
clock = weight(2, k)
query, key = weight(k, 1), weight(k, 1)
value = weight(k, k)
wide, narrow = weight(k, 16), weight(16, k)
write = weight(k, 9)

def dit(g, image, t, prompt=None):
    def dot(x, w):
        return g.apply(MatMul(), x, w)

    time = Tensor(list(levels(t)), (1, 2))
    x = g.apply(Add(), dot(image, read), place)
    x = g.apply(Add(), x, dot(time, clock))
    if prompt is not None:
        words = encode_prompt(prompt)
        x = g.apply(Add(), x, dot(words, dictionary))

    y = g.apply(LayerNorm(), x)
    q, keys, v = dot(y, query), dot(y, key), dot(y, value)
    scores = dot(q, g.apply(Transpose(), keys))
    attention = g.apply(Softmax(), scores)
    x = g.apply(Add(), x, dot(attention, v))

    y = g.apply(LayerNorm(), x)
    y = g.apply(ReLU(), dot(y, wide))
    x = g.apply(Add(), x, dot(y, narrow))
    return dot(g.apply(LayerNorm(), x), write)

def learn(steps=4000, pairs=None):
    params = weights
    if pairs is None:
        pairs = [(None, plus), (None, cross)]
    else:
        params = weights + [dictionary]
    rng = random.Random(7)
    for i in range(steps):
        prompt, clean = rng.choice(pairs)
        t = rng.randint(1, T)
        image = mix(clean, noise(rng), t)
        g = Graph()
        guess = dit(g, image, t, prompt)
        error = g.apply(Error(clean), guess)
        g.step(error, params, 0.004 * (1 - i/steps))

def sample(seed, prompt=None):
    image = noise(random.Random(seed))
    frames = [image]
    for t in range(T, 0, -1):
        guess = dit(Graph(), image, t, prompt)
        a, b = levels(t)
        z = [(v - a*x)/b for v, x in zip(image.data, guess.data)]
        image = mix(guess, Tensor(z, (4, 9)), t-1)
        frames.append(image)
    return frames

def display(image):
    for row in rows(image):
        print("".join("X" if x > 0 else "." for x in row))

if __name__ == "__main__" and len(sys.argv) == 1:
    learn()
    for seed in (0, 5, 1):
        print("Seed", seed)
        display(sample(seed)[-1])

def bits(image):
    return [x > 0 for x in image.data]

def exam():
    results = [bits(sample(s)[-1]) for s in range(64)]
    a = results.count(bits(plus))
    b = results.count(bits(cross))
    return a, b, len(results) - a - b

if __name__ == "__main__" and len(sys.argv) == 1:
    print(exam())
    old = value.data
    value.data = [0] * len(old)
    print(exam())
    value.data = old

vocabulary = ["small", "large", "plus", "cross", "square"]
aliases = {"کوچک": "small", "بزرگ": "large", "جمع": "plus",
           "ضربدر": "cross", "مربع": "square", "big": "large",
           "+": "plus", "x": "cross", "بعلاوه": "plus"}
dictionary = random_tensor((5, k), 0.5)

def encode_prompt(prompt):
    prompt = prompt.replace("ي", "ی").replace("ك", "ک")
    words = prompt.lower().strip(".! ").split()
    terms = {aliases.get(w, w) for w in words}
    terms -= {"draw", "a", "please", "sign", "یک", "علامت", "بکش"}
    data = [int(w in terms) for w in vocabulary]
    if len(terms) != 2 or sum(data[:2]) != 1 or sum(data[2:]) != 1:
        raise ValueError("Use small/large and plus/cross/square")
    return Tensor(data, (1, 5))

def crop(image):
    pixels = rows(image)
    return picture(lambda x, y: 1 <= x <= 4 and 1 <= y <= 4
                   and pixels[y][x] > 0)

def square(lo, hi):
    def edge(x, y):
        inside = lo <= x <= hi and lo <= y <= hi
        return inside and (x in (lo, hi) or y in (lo, hi))
    return picture(edge)

lessons = [("large plus", plus), ("small plus", crop(plus)),
           ("large cross", cross), ("small cross", crop(cross)),
           ("large square", square(0, 5)),
           ("small square", square(1, 4))]

def save(image):
    with open("drawing.svg", "w") as f:
        print('<svg xmlns="http://www.w3.org/2000/svg"', file=f)
        print('width="300" height="300" viewBox="0 0 6 6">', file=f)
        for y, row in enumerate(rows(image)):
            for x, v in enumerate(row):
                color = "white" if v > 0 else "black"
                print(f'<rect x="{x}" y="{y}" width="1" height="1"',
                      f'fill="{color}"/>', file=f)
        print('</svg>', file=f)

if __name__ == "__main__" and len(sys.argv) > 1:
    import argparse
    parser = argparse.ArgumentParser(description=
        "Draw a small or large plus, cross or square.")
    parser.add_argument("prompt", nargs="+")
    parser.add_argument("--seed", type=int, default=0)
    args = parser.parse_args()
    prompt = " ".join(args.prompt)
    try:
        encode_prompt(prompt)
    except ValueError as e:
        parser.error(str(e))
    learn(6000, lessons)
    image = sample(args.seed, prompt)[-1]
    display(image)
    save(image)
    print("drawing.svg")
