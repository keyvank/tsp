# The MIT License (MIT) Copyright (c) 2020 Andrej Karpathy

# Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

# The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

def f(x):
    return x * x

def deriv(f):
    eps = 1e-5
    def f_prime(x):
        return (f(x + eps) - f(x)) / eps
    return f_prime

f_prime = deriv(f)

print(f_prime(5))

def f(x):
    return x * x

def g(x):
    return 1 / x

def fog(x):
    return f(g(x))

fog_prime = deriv(fog)
print(fog_prime(5))

f_prime = deriv(f)
g_prime = deriv(g)
print(g_prime(5) * f_prime(g(5)))

def f(x, y, threshold):
    if x + y >= threshold:
        return 1
    else:
        return 0

import math

def sigmoid(x):
    if x < 0:
        return math.exp(x) / (1 + math.exp(x))
    return 1 / (1 + math.exp(-x))

def f(x, y, threshold):
    return sigmoid(x + y - threshold)

threshold = 2
for i in range(3):
    o = f(1, 1, threshold)
    print(round(o, 3), round((o - 1)**2, 3))
    threshold -= 0.5 * 2 * (o - 1) * (-o * (1 - o))

class Value:
    """ stores a single scalar value and its gradient """

    def __init__(self, data, _children=(), _op=''):
        self.data = data
        self.grad = 0
        # internal variables used for autograd graph construction
        self._backward = lambda: None
        self._prev = set(_children)
        self._op = _op # the op that produced this node

    def __add__(self, other):
        other = other if isinstance(other, Value) else Value(other)
        out = Value(self.data + other.data, (self, other), '+')

        def _backward():
            self.grad += out.grad
            other.grad += out.grad
        out._backward = _backward

        return out

    def __mul__(self, other):
        other = other if isinstance(other, Value) else Value(other)
        out = Value(self.data * other.data, (self, other), '*')

        def _backward():
            self.grad += other.data * out.grad
            other.grad += self.data * out.grad
        out._backward = _backward

        return out

    def __pow__(self, other):
        assert isinstance(other, (int, float)), "int/float powers only"
        out = Value(self.data**other, (self,), f'**{other}')

        def _backward():
            self.grad += (other * self.data**(other-1)) * out.grad
        out._backward = _backward

        return out

    def relu(self):
        out = Value(0 if self.data < 0 else self.data, (self,), 'ReLU')

        def _backward():
            self.grad += (out.data > 0) * out.grad
        out._backward = _backward

        return out

    def backward(self):

        # topological order all of the children in the graph
        topo = []
        visited = set()
        def build_topo(v):
            if v not in visited:
                visited.add(v)
                for child in v._prev:
                    build_topo(child)
                topo.append(v)
        build_topo(self)

        # go one variable at a time and apply the chain rule
        self.grad = 1
        for v in reversed(topo):
            v._backward()

    def __neg__(self): # -self
        return self * -1

    def __radd__(self, other): # other + self
        return self + other

    def __sub__(self, other): # self - other
        return self + (-other)

    def __rsub__(self, other): # other - self
        return other + (-self)

    def __rmul__(self, other): # other * self
        return self * other

    def __truediv__(self, other): # self / other
        return self * other**-1

    def __rtruediv__(self, other): # other / self
        return other * self**-1

    def __repr__(self):
        return f"Value(data={self.data}, grad={self.grad})"

a = 5
b = 6
c = a + b

a = Value(5)
b = Value(6)
c = a + b
d = c * c + a
d.backward()
print(d, c)
print(a, b)

def shape_size(shape):
    res = 1
    for d in shape:
        if not isinstance(d, int) or d < 1:
            raise ValueError("Invalid dimension")
        res *= d
    return res

class Tensor:
    def __init__(self, data, shape):
        if len(data) != shape_size(shape):
            raise ValueError("Wrong number of elements")
        self.data = data
        self.shape = shape


    @staticmethod
    def const(shape, val):
        return Tensor([val] * shape_size(shape), shape)

    @staticmethod
    def zeros(shape):
        return Tensor.const(shape, 0)

    @staticmethod
    def ones(shape):
        return Tensor.const(shape, 1)


    def sub_tensors(self):
        sub_tensors = []
        sub_shape = self.shape[1:]
        sub_size = shape_size(sub_shape)
        for i in range(self.shape[0]):
            sub_data = self.data[i * sub_size : (i + 1) * sub_size]
            sub_tensors.append(Tensor(sub_data, sub_shape))
        return sub_tensors

    def to_list(self):
        if self.shape == ():
            return self.data[0]
        else:
            return [t.to_list() for t in self.sub_tensors()]

    def __str__(self):
        return str(self.to_list())


    def __add__(self, other):
        shape = add_shapes(self.shape, other.shape)
        data = []
        for i in indices(shape):
            a = self.data[address(self.shape, i)]
            b = other.data[address(other.shape, i)]
            data.append(a + b)
        return Tensor(data, shape)

def add_shapes(s1, s2):
    while len(s1) < len(s2):
        s1 = (1,) + s1
    while len(s2) < len(s1):
        s2 = (1,) + s2
    res = []
    for i in range(len(s1)):
        if s1[i] != s2[i] and s1[i] != 1 and s2[i] != 1:
            raise ValueError("Incompatible shapes")
        else:
            res.append(max(s1[i], s2[i]))
    return tuple(res)

from itertools import product

def indices(shape):
    return product(*(range(d) for d in shape))

def address(shape, index):
    # Ignore the extra dimensions on the left
    index = index[len(index) - len(shape):]
    result = 0
    for d, i in zip(shape, index):
        if d == 1:
            i = 0
        result = result * d + i
    return result

a = Tensor([1, 2, 3, 4, 5, 6], (2, 3))
b = Tensor([10, 20, 30], (3,))
print(a + b)

from abc import ABC, abstractmethod
from typing import List

class Operator(ABC):
    def __init__(self):
        pass

    @abstractmethod
    def run(self, inps: List[Tensor]) -> Tensor:
        pass

    @abstractmethod
    def grad(self, inps: List[Tensor], out_grad: Tensor):
        pass

class Add(Operator):
    def run(self, inps: List[Tensor]) -> Tensor:
        return inps[0] + inps[1]

    def grad(self, inps: List[Tensor], out_grad: Tensor):
        result = []
        for x in inps:
            dx = Tensor.zeros(x.shape)
            for i, g in zip(indices(out_grad.shape), out_grad.data):
                dx.data[address(x.shape, i)] += g
            result.append(dx)
        return result

da, db = Add().grad([a, b], Tensor.ones((2, 3)))
print(da)
print(db)

def check(f, f_prime, x):
    eps = 1e-5
    g = (f(x + eps) - f(x - eps)) / (2 * eps)
    assert math.isclose(g, f_prime(x), abs_tol=1e-6, rel_tol=1e-5)

check(lambda x: x * x, lambda x: 2 * x, 5)

def gradient_check(op, *inps):
    out = op.run(inps)
    weights = [(i + 1) / 10 for i in range(len(out.data))]
    gradients = op.grad(inps, Tensor(weights, out.shape))
    for x, dx in zip(inps, gradients, strict=True):
        assert x.shape == dx.shape
        for i, old in enumerate(x.data):
            def f(value):
                x.data[i] = value
                y = op.run(inps)
                return sum(a * b for a, b in zip(y.data, weights))

            try:
                check(f, lambda v: dx.data[i], old)
            finally:
                x.data[i] = old

gradient_check(Add(), a, b)

def gate(x, y, w1, w2, b):
    return int(w1 * x + w2 * y + b >= 0)


for x in [0, 1]:
    for y in [0, 1]:
        a = gate(x, y, 1, 1, -0.5)
        b = gate(x, y, 1, 1, -1.5)
        print(x, y, gate(a, b, 1, -1, -0.5))

def transpose(x):
    rows, cols = x.shape
    data = []
    for j in range(cols):
        for i in range(rows):
            data.append(x.data[i * cols + j])
    return Tensor(data, (cols, rows))


def matmul(a, b):
    m, n = a.shape
    k, p = b.shape
    assert n == k
    out = Tensor.zeros((m, p))
    for i in range(m):
        for j in range(p):
            for h in range(n):
                x = a.data[i * n + h]
                y = b.data[h * p + j]
                out.data[i * p + j] += x * y
    return out

class MatMul(Operator):
    def run(self, inps):
        return matmul(*inps)

    def grad(self, inps, out_grad):
        x, w = inps
        dx = matmul(out_grad, transpose(w))
        dw = matmul(transpose(x), out_grad)
        return [dx, dw]

class Sigmoid(Operator):
    def run(self, inps):
        x, = inps
        return Tensor([sigmoid(v) for v in x.data], x.shape)

    def grad(self, inps, out_grad):
        y = self.run(inps)
        pairs = zip(out_grad.data, y.data)
        data = [g * v * (1 - v) for g, v in pairs]
        return [Tensor(data, y.shape)]


test = Tensor([1, 2, 3, 4, 5, 6], (2, 3))
gradient_check(MatMul(), test, Tensor.ones((3, 2)))
gradient_check(Sigmoid(), test)

class Graph:
    def __init__(self):
        self.ops = []

    def apply(self, op, *inps):
        out = op.run(inps)
        self.ops.append((op, inps, out))
        return out

    def backward(self, error):
        assert error.shape == ()
        grads = {error: Tensor.ones(())}
        for op, inps, out in reversed(self.ops):
            if out not in grads:
                continue
            parts = op.grad(inps, grads[out])
            for x, dx in zip(inps, parts, strict=True):
                if x in grads:
                    grads[x] = grads[x] + dx
                else:
                    grads[x] = dx
        return grads

    def step(self, error, parameters, rate):
        grads = self.backward(error)
        for p in parameters:
            for i, g in enumerate(grads[p].data):
                p.data[i] -= rate * g

class Error(Operator):
    def __init__(self, expected):
        self.expected = expected

    def run(self, inps):
        x, = inps
        assert x.shape == self.expected.shape
        pairs = zip(x.data, self.expected.data)
        return Tensor([sum((v - t)**2 for v, t in pairs)], ())

    def grad(self, inps, out_grad):
        x, = inps
        g = out_grad.data[0]
        pairs = zip(x.data, self.expected.data)
        return [Tensor([2 * (v - t) * g for v, t in pairs], x.shape)]

import random

def random_tensor(shape, scale=1):
    n = shape_size(shape)
    data = [random.uniform(-scale, scale) for i in range(n)]
    return Tensor(data, shape)

def layer(graph, x, w, b):
    y = graph.apply(MatMul(), x, w)
    y = graph.apply(Add(), y, b)
    return graph.apply(Sigmoid(), y)


random.seed(42)
inputs = Tensor([0, 0, 0, 1, 1, 0, 1, 1], (4, 2))
expected = Tensor([0, 1, 1, 0], (4, 1))
w1 = random_tensor((2, 2))
b1 = random_tensor((2,))
w2 = random_tensor((2, 1))
b2 = random_tensor((1,))

for i in range(5001):
    graph = Graph()
    hidden = layer(graph, inputs, w1, b1)
    outputs = layer(graph, hidden, w2, b2)
    error = graph.apply(Error(expected), outputs)
    if i % 2500 == 0:
        print(i, round(error.data[0], 4))
        print([round(x, 2) for x in outputs.data])
    graph.step(error, [w1, b1, w2, b2], 0.5)

for row in hidden.to_list():
    print([round(x) for x in row])

ball = [0,1,0, 1,1,1, 0,1,0]
other = [1,0,1, 0,1,0, 1,0,1]
pictures = Tensor(ball + other, (2, 9))
answers = Tensor([1, 0], (2, 1))
filter_w = Tensor.zeros((9, 1))
filter_b = Tensor.zeros((1,))

for i in range(500):
    graph = Graph()
    result = layer(graph, pictures, filter_w, filter_b)
    error = graph.apply(Error(answers), result)
    graph.step(error, [filter_w, filter_b], 0.5)

for i in [0, 3, 6]:
    print([round(x, 2) for x in filter_w.data[i:i+3]])

def opinion(rows, x, y):
    patch = []
    for row in rows[y:y+3]:
        patch.extend(row[x:x+3])
    image = Tensor(patch, (1, 9))
    return layer(Graph(), image, filter_w, filter_b).data[0]

moved = [[0,0,1,0], [0,1,1,1], [0,0,1,0]]
print([round(opinion(moved, x, 0), 2) for x in [0, 1]])

def has_ball(rows):
    for y in range(len(rows) - 2):
        for x in range(len(rows[0]) - 2):
            if opinion(rows, x, y) > 0.9:
                return True
    return False

print(has_ball(moved))
print(has_ball([[0,1,0], [1,0,1], [0,1,0]]))

from itertools import product

accepted = []
for pattern in product([0, 1], repeat=9):
    rows = [pattern[i:i+3] for i in (0, 3, 6)]
    if has_ball(rows):
        accepted.append(rows)
print(len(accepted))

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

words = ("I you we they go run walk say sing jump think "
         "poem and or read today now book fast song").split()

def encode(sentence):
    ids = [words.index(w) for w in sentence.split()]
    return Tensor(ids, (len(ids),))

class Embedding(Operator):
    def __init__(self, ids):
        self.ids = ids.data

    def run(self, inps):
        table, = inps
        rows, k = table.shape
        data = []
        for i in self.ids:
            assert 0 <= i < rows
            data.extend(table.data[i * k : (i + 1) * k])
        return Tensor(data, (len(self.ids), k))

    def grad(self, inps, out_grad):
        table, = inps
        dt = Tensor.zeros(table.shape)
        k = table.shape[1]
        for row, i in enumerate(self.ids):
            for j in range(k):
                dt.data[i * k + j] += out_grad.data[row * k + j]
        return [dt]

ids = encode("we run and we run")
print(ids)
gradient_check(Embedding(ids), random_tensor((len(words), 3)))

import math

database = [
    ([0.52, 0.78, 0.69], [0.29, 0.51, 0.17]),
    ([0.45, 0.54, 0.12], [0.63, 0.49, 0.91]),
    ([0.14, 0.59, 0.53], [0.52, 0.46, 0.25]),
    ([0.79, 0.96, 0.91], [0.32, 0.32, 0.17]),
    ([0.01, 0.73, 0.69], [0.68, 0.73, 0.75]),
]

keys = [k for k, _ in database]
values = [v for _, v in database]


def closeness(a, b):
    eps = 1e-5
    ret = 0
    for x, y in zip(a, b):
        ret += (x - y) ** 2
    return 1 / math.sqrt(ret + eps)


def softmax(inp):
    max_x = max(inp)
    e_x = [math.exp(x - max_x) for x in inp]
    sum_e_x = sum(e_x)
    return [x / sum_e_x for x in e_x]


to_find = [0.79, 0.96, 0.91]
dists = softmax([closeness(k, to_find) for k in keys])

res = [0, 0, 0]
for k, v in zip(dists, values):
    for i in range(3):
        res[i] += k * v[i]

print(res)

class ReLU(Operator):
    def run(self, inps):
        x, = inps
        return Tensor([max(v, 0) for v in x.data], x.shape)

    def grad(self, inps, out_grad):
        x, = inps
        pairs = zip(x.data, out_grad.data)
        return [Tensor([g if v > 0 else 0 for v, g in pairs], x.shape)]

def mean(row):
    return sum(row) / len(row)

def normalize(row):
    m = mean(row)
    centered = [v - m for v in row]
    s = math.sqrt(mean([v * v for v in centered]) + 1e-5)
    return [v / s for v in centered], s

class LayerNorm(Operator):
    def run(self, inps):
        x, = inps
        data = []
        for row in x.to_list():
            y, s = normalize(row)
            data.extend(y)
        return Tensor(data, x.shape)

    def grad(self, inps, out_grad):
        x, = inps
        data = []
        for row, g in zip(x.to_list(), out_grad.to_list()):
            y, s = normalize(row)
            a = mean(g)
            b = mean([v * d for v, d in zip(y, g)])
            for v, d in zip(y, g):
                data.append((d - a - v * b) / s)
        return [Tensor(data, x.shape)]

test = Tensor([2, -1, 3, 5, 2, 1], (2, 3))
gradient_check(ReLU(), test)
gradient_check(LayerNorm(), test)

class Softmax(Operator):
    def run(self, inps):
        x, = inps
        data = []
        for row in x.to_list():
            data.extend(softmax(row))
        return Tensor(data, x.shape)

    def grad(self, inps, out_grad):
        y = self.run(inps)
        data = []
        for row, g in zip(y.to_list(), out_grad.to_list()):
            total = sum(v * d for v, d in zip(row, g))
            for v, d in zip(row, g):
                data.append(v * (d - total))
        return [Tensor(data, y.shape)]

gradient_check(Softmax(), test)

class Mask(Operator):
    def __init__(self, head_size):
        self.scale = math.sqrt(head_size)

    def masked(self, x, fill):
        n, m = x.shape
        assert n == m
        data = []
        for i in range(n):
            for j in range(n):
                if j > i:
                    data.append(fill)
                else:
                    data.append(x.data[i * n + j] / self.scale)
        return Tensor(data, x.shape)

    def run(self, inps):
        return self.masked(inps[0], -math.inf)

    def grad(self, inps, out_grad):
        return [self.masked(out_grad, 0)]

scores = Mask(4).run([Tensor.zeros((3, 3))])
print(Softmax().run([scores]))

class CrossEntropy(Operator):
    def __init__(self, targets):
        self.targets = targets.data

    def run(self, inps):
        x, = inps
        assert x.shape[0] == len(self.targets)
        errors = []
        for row, t in zip(x.to_list(), self.targets):
            m = max(row)
            total = sum(math.exp(v - m) for v in row)
            errors.append(math.log(total) - (row[t] - m))
        return Tensor([mean(errors)], ())

    def grad(self, inps, out_grad):
        x, = inps
        data = []
        g = out_grad.data[0] / len(self.targets)
        for row, t in zip(x.to_list(), self.targets):
            p = softmax(row)
            p[t] -= 1
            data.extend([v * g for v in p])
        return [Tensor(data, x.shape)]

gradient_check(CrossEntropy(Tensor([2, 0], (2,))), test)

class Transpose(Operator):
    def run(self, inps):
        return transpose(inps[0])

    def grad(self, inps, out_grad):
        return [transpose(out_grad)]

class Join(Operator):
    def run(self, inps):
        a, b = inps
        assert a.shape == b.shape
        n, k = a.shape
        data = []
        for left, right in zip(a.to_list(), b.to_list()):
            data.extend(left + right)
        return Tensor(data, (n, 2 * k))

    def grad(self, inps, out_grad):
        shape = inps[0].shape
        k = shape[1]
        left, right = [], []
        for row in out_grad.to_list():
            left.extend(row[:k])
            right.extend(row[k:])
        return [Tensor(left, shape), Tensor(right, shape)]

class MaskedSoftmax(Operator):
    def __init__(self, head_size):
        self.mask = Mask(head_size)
        self.softmax = Softmax()

    def run(self, inps):
        scores = self.mask.run(inps)
        return self.softmax.run([scores])

    def grad(self, inps, out_grad):
        scores = self.mask.run(inps)
        g, = self.softmax.grad([scores], out_grad)
        return self.mask.grad(inps, g)

gradient_check(Transpose(), test)
gradient_check(Join(), test, random_tensor(test.shape))
gradient_check(MaskedSoftmax(4), random_tensor((3, 3)))

random.seed(42)
parameters = []

def matrix(rows, cols):
    m = random_tensor((rows, cols), 1 / math.sqrt(rows))
    parameters.append(m)
    return m


N = 6
head_size = 4
k = 2 * head_size
vocab_size = len(words)

word_table = matrix(vocab_size, k)
position_table = matrix(N, k)

def new_head():
    return [matrix(k, head_size) for i in range(3)]

first = new_head()
second = new_head()
project = matrix(k, k)
expand = matrix(k, 4 * k)
shrink = matrix(4 * k, k)
predict = matrix(k, vocab_size)

print(sum(len(p.data) for p in parameters))

def attention(graph, x, head):
    wq, wk, wv = head
    q = graph.apply(MatMul(), x, wq)
    k = graph.apply(MatMul(), x, wk)
    v = graph.apply(MatMul(), x, wv)
    kt = graph.apply(Transpose(), k)
    scores = graph.apply(MatMul(), q, kt)
    weights = graph.apply(MaskedSoftmax(head_size), scores)
    return graph.apply(MatMul(), weights, v)

def gpt(graph, ids):
    n = len(ids.data)
    assert 1 <= n <= N
    positions = Tensor(list(range(n)), (n,))
    w = graph.apply(Embedding(ids), word_table)
    p = graph.apply(Embedding(positions), position_table)
    x = graph.apply(Add(), w, p)

    y = graph.apply(LayerNorm(), x)
    a = attention(graph, y, first)
    b = attention(graph, y, second)
    y = graph.apply(Join(), a, b)
    y = graph.apply(MatMul(), y, project)
    x = graph.apply(Add(), x, y)

    y = graph.apply(LayerNorm(), x)
    y = graph.apply(MatMul(), y, expand)
    y = graph.apply(ReLU(), y)
    y = graph.apply(MatMul(), y, shrink)
    x = graph.apply(Add(), x, y)

    y = graph.apply(LayerNorm(), x)
    return graph.apply(MatMul(), y, predict)

short = gpt(Graph(), encode("we run"))
long = gpt(Graph(), encode("we run fast and I sing"))
assert short.to_list() == long.to_list()[:2]

sentences = [
    "I run fast",
    "we run fast and I sing song",
    "you read book and I run fast",
]

def train(sentence):
    ids = encode(sentence).data
    n = len(ids) - 1
    x = Tensor(ids[:-1], (n,))
    targets = Tensor(ids[1:], (n,))
    graph = Graph()
    result = gpt(graph, x)
    error = graph.apply(CrossEntropy(targets), result)
    graph.step(error, parameters, 0.05)
    return error.data[0]


for i in range(301):
    errors = [train(s) for s in sentences]
    if i % 100 == 0:
        print(i, round(mean(errors), 4))

def complete(sentence, count):
    for i in range(count):
        result = gpt(Graph(), encode(sentence))
        probabilities = softmax(result.to_list()[-1])
        word = random.choices(words, weights=probabilities)[0]
        sentence += " " + word
    return sentence


print(complete("we", 6))
print(complete("you", 6))

def exam(lines):
    correct = total = 0
    cost = 0
    for line in lines:
        ids = encode(line).data
        n = len(ids) - 1
        x = Tensor(ids[:-1], (n,))
        targets = Tensor(ids[1:], (n,))
        scores = gpt(Graph(), x)
        cost += n * CrossEntropy(targets).run([scores]).data[0]
        for row, answer in zip(scores.to_list(), ids[1:]):
            correct += row.index(max(row)) == answer
        total += n
    return correct, total, round(cost / total, 4)

print(exam(sentences))
for start in ["we read book and I", "you run fast and I", "we sing"]:
    row = gpt(Graph(), encode(start)).to_list()[-1]
    print(start, "->", words[row.index(max(row))])
