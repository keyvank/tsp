import math
from electronics import (Circuit, VoltageSource, Resistor, Capacitor,
                         Inductor, Diode)

fs = 2_000_000
song = [math.sin(2*math.pi*1000*n/fs) for n in range(fs//250)]

def supply(c, volts):
    source = VoltageSource(volts, c.gnd, c.new_var(), c.new_var())
    c.new_component(source)
    return source

def output(c, part):
    c.new_component(part)
    return part.b

class Amp(VoltageSource):
    def __init__(self, c, node, gain):
        super().__init__(0, c.gnd, c.new_var(), c.new_var())
        self.node, self.gain = node, gain

    def apply(self, s):
        super().apply(s)
        i, x = self.i.index, self.node
        s.add_func(i, lambda: -self.gain*x.value)
        s.add_deriv(i, x.index, lambda: -self.gain)

class Compare(VoltageSource):
    def __init__(self, c, plus, minus):
        super().__init__(0, c.gnd, c.new_var(), c.new_var())
        self.plus, self.minus = plus, minus

    def apply(self, s):
        super().apply(s)
        def drop():
            high = self.plus.old_value >= self.minus.old_value
            return -2 if high else 2
        s.add_func(self.i.index, drop)

class Contact(Resistor):
    def __init__(self, control, sign, a, b):
        self.a, self.b = a, b
        self.control, self.sign = control, sign

    @property
    def ohms(self):
        return 2 if self.sign*self.control.old_value > 0 else 1e8

def parts():
    c = Circuit()
    mic = supply(c, 0)
    h, v, e, x = [c.new_var() for _ in range(4)]
    q = output(c, Compare(c, h, v))
    c.new_component(Resistor(30000, q, h))
    c.new_component(Resistor(10000, h, c.gnd))
    c.new_component(Resistor(1000, mic.b, e))
    c.new_component(Resistor(1000, supply(c, 4).b, e))
    for sign in [1, -1]:
        a = output(c, Amp(c, e, sign))
        c.new_component(Contact(q, sign, a, x))
    return c, mic, h, v, q, x

def load(c, node):
    t = c.new_var()
    c.new_component(Resistor(50, node, t))
    c.new_component(Resistor(50, t, c.gnd))
    return t

def am_tx(cap=1e-9):
    c, mic, h, v, q, x = parts()
    c.new_component(Resistor(23000, q, v))
    c.new_component(Capacitor(cap, v, c.gnd))
    t = load(c, x)
    return c, mic, (h, v, q, x, t)

def run(board, samples):
    c, source, probes = board
    solver = c.solver(1/fs)
    traces = [[] for _ in probes]
    for value in samples:
        source.volts = value
        solver.step()
        for trace, node in zip(traces, probes):
            trace.append(node.value)
    return traces

def period(board, volts):
    h, v, q, x, t = run(board, [volts]*500)
    edges = [i for i in range(1, len(q)) if q[i-1] < 0 < q[i]]
    return edges[-1] - edges[-2]

def tuner():
    c = Circuit()
    source = supply(c, 0)
    a, u = c.new_var(), c.new_var()
    c.new_component(Inductor(0.001, source.b, a, c.new_var()))
    c.new_component(Capacitor(15.83e-9, a, u))
    c.new_component(Resistor(160, u, c.gnd))
    return c, source, u

def am_rx(cap=10e-9):
    c, source, u = tuner()
    d = c.new_var()
    c.new_component(Diode(32, 1e-7, u, d))
    c.new_component(Resistor(10000, d, c.gnd))
    c.new_component(Capacitor(cap, d, c.gnd))
    p = output(c, Amp(c, d, 1))
    return c, source, (u, d, p, audio(c, p, 7))

def fm_rx(cap=330e-12):
    c, source, u = tuner()
    z = output(c, Compare(c, u, c.gnd))
    d = c.new_var()
    c.new_component(Capacitor(cap, z, d))
    c.new_component(Resistor(10000, d, c.gnd))
    ref = supply(c, 1)
    p = output(c, Compare(c, d, ref.b))
    return c, source, (u, d, p, audio(c, p, 9))

def audio(c, p, gain):
    a, b, w = [c.new_var() for _ in range(3)]
    c.new_component(Resistor(1000, p, a))
    c.new_component(Capacitor(47e-9, a, c.gnd))
    c.new_component(Resistor(10000, a, b))
    c.new_component(Capacitor(4.7e-9, b, c.gnd))
    c.new_component(Capacitor(2.2e-9, b, w))
    c.new_component(Resistor(100000, w, c.gnd))
    out = output(c, Amp(c, w, gain))
    c.new_component(Resistor(8, out, c.gnd))
    return out

def fm_tx(cap=1e-9):
    c, mic, h, v, q, x = parts()
    c.new_component(Resistor(22000, x, v))
    c.new_component(Capacitor(cap, v, c.gnd))
    t = load(c, q)
    return c, mic, (h, v, q, x, t)

if __name__ == "__main__":
    n = fs//500
    for tx in [am_tx, fm_tx]:
        print(tx.__name__, [period(tx(), m) for m in (-1, 0, 1)])
        t = run(tx(), song)[-1]
        for rx in [am_rx, fm_rx]:
            out = run(rx(), t)[-1]
            pairs = zip(song[-n:], out[-n:])
            error = sum(abs(x-y) for x, y in pairs)/n
            print(tx.__name__, rx.__name__, round(error, 3))
