class Var:
    def __init__(self, index):
        self.index = index  # Keep track of the index of variable
        self.old_value = 0
        self.value = 0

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

c = 299792.458

def satellite(direction):
    length = math.hypot(*direction)
    return tuple(26560 * v / length for v in direction)

sky = [satellite(d) for d in [(6, 3, 2), (1, -1, 0),
                              (0, 1, 1), (1, 1, -1)]]

def receive(position, fast):
    return [math.dist(position, s) + c * fast for s in sky]

phone = (5460, 2730, 1820)
readings = receive(phone, 80e-6)
print(round(readings[0], 3))

def locate(satellites, readings):
    if len(satellites) != 4 or len(readings) != 4:
        raise ValueError("Four equations, please!")
    variables = [Var(i) for i in range(4)]
    xyz, bias = variables[:3], variables[3]
    solver = Solver(variables, dt=0)

    def observe(i, s, p):
        def distance():
            return math.dist([v.value for v in xyz], s)

        solver.add_func(i, lambda: distance() + bias.value - p)
        for j in range(3):
            solver.add_deriv(i, j, lambda j=j:
                             (xyz[j].value - s[j]) / distance())
        solver.add_deriv(i, 3, lambda: 1)

    for i, s in enumerate(satellites):
        observe(i, s, readings[i])
    solver.step()
    return tuple(v.value for v in xyz), bias.value / c

position, fast = locate(sky, readings)
print([round(v, 3) for v in position], round(fast * 1e6, 3))

late = readings.copy()
late[0] += c * 1e-6
wrong, clock = locate(sky, late)
print(round(1000 * math.dist(wrong, phone), 1))
