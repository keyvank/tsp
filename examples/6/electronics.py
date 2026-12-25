class Var:
    def __init__(self, index):
        self.index = index  # Keep track of the index of variable
        self.old_value = 0
        self.value = 0

class Circuit:
    def __init__(self):
        self.gnd = Var(None)
        self.vars = []
        self.components = []

    def new_var(self) -> Var:
        n = Var(len(self.vars))
        self.vars.append(n)
        return n

    def new_component(self, comp):
        self.components.append(comp)

    def solver(self, dt):
        solver = Solver(self.vars, dt)
        for comp in self.components:
            comp.apply(solver)
        return solver

import math

class ConvergenceError(Exception):
    pass


def solve(matrix, values):
    n = len(values)
    rows = [row + [v] for row, v in zip(matrix, values)]
    for i in range(n):
        # Pick an equation with a large coefficient for variable i
        k = max(range(i, n), key=lambda k: abs(rows[k][i]))
        rows[i], rows[k] = rows[k], rows[i]
        divisor = rows[i][i]
        if divisor == 0:
            raise ConvergenceError("Singular matrix")
        rows[i] = [v / divisor for v in rows[i]]
        for j in range(n):
            if j == i:
                continue
            factor = rows[j][i]
            if factor == 0:
                continue
            for h in range(i, n + 1):
                rows[j][h] -= factor * rows[i][h]
    return [row[-1] for row in rows]

class Solver:
    def __init__(self, variables, dt) -> None:
        self.variables = variables
        self.funcs = [list() for _ in range(len(variables))]
        self.derivs = [dict() for _ in range(len(variables))]
        self.dt = dt
        self.t = 0

    def add_func(self, ind, f):
        if ind is not None:
            self.funcs[ind].append(f)

    def add_deriv(self, ind, by_ind, f):
        if ind is not None and by_ind is not None:
            if by_ind not in self.derivs[ind]:
                self.derivs[ind][by_ind] = []
            self.derivs[ind][by_ind].append(f)

    def jacobian(self):
        res = []
        for f in range(len(self.funcs)):
            row = []
            for v in range(len(self.funcs)):
                row.append(self.eval_deriv(f, v))
            res.append(row)
        return res

    def eval(self, ind):
        res = 0
        for f in self.funcs[ind]:
            res += f()
        return res

    def eval_deriv(self, ind, by_ind):
        res = 0
        if by_ind in self.derivs[ind]:
            for f in self.derivs[ind][by_ind]:
                res += f()
        return res

    def is_solved(self):
        for i in range(len(self.funcs)):
            if not abs(self.eval(i)) < 1e-10:
                return False
        return True

    def step(self, max_iters=200, alpha=1):
        try:
            for _ in range(max_iters):
                f_x = [self.eval(v.index) for v in self.variables]
                change = solve(self.jacobian(), f_x)
                for v, d in zip(self.variables, change):
                    v.value -= alpha * d
                if self.is_solved():
                    for v in self.variables:
                        v.old_value = v.value
                    self.t += self.dt
                    return
        except (OverflowError, ConvergenceError):
            pass
        for v in self.variables:
            v.value = v.old_value
        raise ConvergenceError("Try a smaller step or another guess")

class Component:
    def __init__(self):
        pass

    def apply(self, solver: Solver):
        raise NotImplementedError()

class CurrentSource(Component):
    def __init__(self, amps, a: Var, b: Var):
        super().__init__()
        self.amps = amps
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.amps)
        solver.add_func(self.b.index, lambda: -self.amps)

class VoltageSource(Component):
    def __init__(self, volts, a: Var, b: Var, i: Var):
        super().__init__()
        self.volts = volts
        self.a = a
        self.b = b
        self.i = i

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.i.value)
        solver.add_func(self.b.index, lambda: -self.i.value)
        solver.add_func(self.i.index, lambda:
                        self.b.value - self.a.value - self.volts)

        solver.add_deriv(self.a.index, self.i.index, lambda: 1)
        solver.add_deriv(self.b.index, self.i.index, lambda: -1)
        solver.add_deriv(self.i.index, self.a.index, lambda: -1)
        solver.add_deriv(self.i.index, self.b.index, lambda: 1)

class Resistor(Component):
    def __init__(self, ohms, a: Var, b: Var):
        super().__init__()
        self.ohms = ohms
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        def current():
            return (self.a.value - self.b.value) / self.ohms

        solver.add_func(self.a.index, current)
        solver.add_func(self.b.index, lambda: -current())

        a, b = self.a.index, self.b.index
        solver.add_deriv(a, a, lambda: 1 / self.ohms)
        solver.add_deriv(a, b, lambda: -1 / self.ohms)
        solver.add_deriv(b, a, lambda: -1 / self.ohms)
        solver.add_deriv(b, b, lambda: 1 / self.ohms)

class Capacitor(Component):
    def __init__(self, farads, a: Var, b: Var):
        super().__init__()
        self.farads = farads
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        a, b = self.a, self.b

        def current():
            old = a.old_value - b.old_value
            return self.farads * (a.value - b.value - old) / solver.dt

        solver.add_func(a.index, current)
        solver.add_func(b.index, lambda: -current())
        def slope():
            return self.farads / solver.dt

        solver.add_deriv(a.index, a.index, slope)
        solver.add_deriv(a.index, b.index, lambda: -slope())
        solver.add_deriv(b.index, a.index, lambda: -slope())
        solver.add_deriv(b.index, b.index, slope)

class Inductor(Component):
    def __init__(self, henries, a: Var, b: Var, i: Var):
        super().__init__()
        self.henries = henries
        self.a = a
        self.b = b
        self.i = i

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.i.value)
        solver.add_func(self.b.index, lambda: -self.i.value)
        solver.add_func(
            self.i.index,
            lambda: self.henries * (self.i.value - self.i.old_value)
            / solver.dt
            - (self.a.value - self.b.value),
        )

        solver.add_deriv(self.a.index, self.i.index, lambda: 1)
        solver.add_deriv(self.b.index, self.i.index, lambda: -1)
        solver.add_deriv(self.i.index, self.i.index,
                         lambda: self.henries / solver.dt)
        solver.add_deriv(self.i.index, self.a.index, lambda: -1)
        solver.add_deriv(self.i.index, self.b.index, lambda: 1)

class Diode(Component):
    def __init__(self, coeff_in, coeff_out, a: Var, b: Var):
        super().__init__()
        self.coeff_in = coeff_in
        self.coeff_out = coeff_out
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        a, b = self.a, self.b
        k = self.coeff_in

        def exp():
            return math.exp((a.value - b.value) * k)

        def current():
            return self.coeff_out * (exp() - 1)

        def derivative():
            return self.coeff_out * k * exp()

        solver.add_func(a.index, current)
        solver.add_func(b.index, lambda: -current())
        solver.add_deriv(a.index, a.index, derivative)
        solver.add_deriv(a.index, b.index, lambda: -derivative())
        solver.add_deriv(b.index, a.index, lambda: -derivative())
        solver.add_deriv(b.index, b.index, derivative)

class Bjt(Component):
    def __init__(
        self,
        coeff_in,
        coeff_out,
        beta_r,
        beta_f,
        base: Var,
        collector: Var,
        emitter: Var,
    ):
        super().__init__()
        self.coeff_in = coeff_in
        self.coeff_out = coeff_out
        self.base = base
        self.emitter = emitter
        self.collector = collector
        self.beta_r = beta_r
        self.beta_f = beta_f

    def apply(self, solver: Solver):
        b = self.base.index
        c = self.collector.index
        e = self.emitter.index
        k = self.coeff_in
        scale = self.coeff_out
        f, r = 1 / self.beta_f, 1 / self.beta_r

        def forward():
            return scale * (math.exp(k * (self.base.value
                                          - self.emitter.value)) - 1)

        def reverse():
            return scale * (math.exp(k * (self.base.value
                                          - self.collector.value)) - 1)

        def df():
            return k * (forward() + scale)

        def dr():
            return k * (reverse() + scale)

        solver.add_func(c, lambda: forward() - (1 + r) * reverse())
        solver.add_func(b, lambda: f * forward() + r * reverse())
        solver.add_func(e, lambda: reverse() - (1 + f) * forward())

        solver.add_deriv(c, c, lambda: (1 + r) * dr())
        solver.add_deriv(c, b, lambda: df() - (1 + r) * dr())
        solver.add_deriv(c, e, lambda: -df())

        solver.add_deriv(b, c, lambda: -r * dr())
        solver.add_deriv(b, b, lambda: f * df() + r * dr())
        solver.add_deriv(b, e, lambda: -f * df())

        solver.add_deriv(e, c, lambda: -dr())
        solver.add_deriv(e, b, lambda: dr() - (1 + f) * df())
        solver.add_deriv(e, e, lambda: (1 + f) * df())

def blink():
    DT = 0.001
    VOLTAGE = 5
    R_COLLECTOR = 470
    R_BASE = 47000
    CAP = 0.000010

    c = Circuit()
    top = c.new_var()
    o1 = c.new_var()
    o2 = c.new_var()
    b1 = c.new_var()
    b2 = c.new_var()
    i = c.new_var()

    c.new_component(VoltageSource(VOLTAGE, c.gnd, top, i))
    c.new_component(Resistor(R_COLLECTOR, top, o1))
    c.new_component(Resistor(R_COLLECTOR, top, o2))
    c.new_component(Resistor(R_BASE, top, b1))
    c.new_component(Resistor(R_BASE, top, b2))
    c.new_component(Capacitor(CAP, o1, b2))
    c.new_component(Capacitor(CAP, o2, b1))
    c.new_component(Bjt(1 / 0.026, 1e-14, 10, 250, b1, o1, c.gnd))
    c.new_component(Bjt(1 / 0.026, 1e-14, 10, 250, b2, o2, c.gnd))

    solver = c.solver(DT)

    import random

    random.seed(42)
    o1.old_value = o1.value = 0.01
    duration = 3  # Seconds
    points = []
    other_points = []
    for j in range(round(duration / DT)):
        for attempt in range(100):
            try:
                solver.step(max_iters=75)
                break
            except ConvergenceError:
                for v in solver.variables:
                    v.value = random.random()
        else:
            raise ConvergenceError("I give up!")
        points.append(o1.value)
        other_points.append(o2.value)
    return DT, points, other_points

if __name__ == "__main__":
    c = Circuit()
    v = c.new_var()
    c.new_component(CurrentSource(0.002, c.gnd, v))
    c.new_component(Resistor(1000, v, c.gnd))
    c.new_component(Resistor(1000, v, c.gnd))
    solver = c.solver(0.001)
    solver.step()
    print(v.value)

    c = Circuit()
    top, a, i = c.new_var(), c.new_var(), c.new_var()
    c.new_component(VoltageSource(5, c.gnd, top, i))
    c.new_component(Resistor(1000, top, a))
    c.new_component(Capacitor(0.001, a, c.gnd))
    solver = c.solver(0.001)
    charging = []
    for j in range(5000):
        solver.step()
        charging.append((solver.t, a.value, i.value))
    print(round(charging[999][1], 3))

    DT, points, other_points = blink()

    import random

    def rlc(dt, resistance, inductance, capacitance, initial=0):
        c = Circuit()
        top, a, b = c.new_var(), c.new_var(), c.new_var()
        i = c.new_var()
        source = VoltageSource(0, c.gnd, top, c.new_var())
        c.new_component(source)
        c.new_component(Resistor(resistance, top, a))
        c.new_component(Inductor(inductance, a, b, i))
        c.new_component(Capacitor(capacitance, b, c.gnd))
        b.value = b.old_value = initial
        return c.solver(dt), source, i


    solver, source, i = rlc(DT, 1, 1, 0.01, 1)
    ring = []
    for j in range(4000):
        solver.step()
        ring.append(i.value)

    def antenna(signal):
        for v in signal:
            noise = random.uniform(-0.004, 0.004)
            yield (v - 2.5) * 0.02 + noise

    random.seed(42)
    received = list(antenna(points))

    def tune(frequency):
        L = 1
        C = 1 / ((2 * math.pi * frequency)**2 * L)
        solver, source, i = rlc(DT, 1, L, C)
        result = []
        for v in received:
            source.volts = v
            solver.step()
            result.append(i.value)
        return result

    right = tune(1 / 0.68)
    wrong = tune(2 / 0.68)
    for signal in [right, wrong]:
        print(round(max(abs(v) for v in signal[-1000:]), 4))
