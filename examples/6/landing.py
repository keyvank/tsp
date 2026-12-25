import math

from physics import move

def target(t):
    r = 8 - t
    return r + 3*r*r, -1 - 6*r

off = (0, 0, 0)
pd = (3, 0, 3)
pid = (3, 1, 3)

class Controller:
    def __init__(self, gains, guard=True):
        self.p, self.i, self.d = gains
        self.guard = guard
        self.total = 0

    def push(self, error, rate, base, low, high, dt):
        wanted = base + self.p*error + self.d*rate
        wanted += self.i*self.total
        force = min(high, max(low, wanted))
        if not self.guard or (wanted - force)*error <= 0:
            self.total += error*dt
        return force

def drop(mass=1, gains=pid, h=200, v=-49, dt=0.01):
    assert mass > 0 and h > 0 and v < 0 and dt > 0
    motor = Controller(gains)
    path = []
    for k in range(math.ceil(15/dt)):
        t = k*dt
        goal, speed = target(t)
        up = motor.push(goal-h, speed-v, 16, 12, 20, dt)
        path.append((t, h, v, up))
        a = up/mass - 10
        step = min(dt, -v/a) if a > 0 else dt
        height, velocity = move(h, v, a, step)
        if height <= 0:
            velocity = -math.sqrt(max(0, v*v - 2*a*h))
            step = 2*h / (-v - velocity)
            height = 0
        h, v = height, velocity
        if h == 0 or v >= -1e-9:
            path.append((t+step, h, v, 0))
            return path
    raise ValueError("Still falling")

if __name__ == "__main__":
    for name, mass, gains in [
        ("Plan", 1, off), ("Heavy", 1.1, off),
        ("P", 1.1, (3, 0, 0)),
        ("PD", 1.1, pd), ("PID", 1.1, pid)
    ]:
        t, h, v, _ = drop(mass, gains)[-1]
        print(name, round(t, 3), round(h, 2), round(v, 2))

def steer(gains, guard=True, wind=0.6, dt=0.01):
    motor = Controller(gains, guard)
    x, u = 8, 2
    path = []
    flight = drop(dt=dt)
    for here, there in zip(flight, flight[1:]):
        t, h, v, up = here
        step = there[0] - t
        limit = min(up/4, math.sqrt(20**2 - up**2))
        side = motor.push(-x, -u, 0, -limit, limit, step)
        path.append((t, h, x, u, side))
        x, u = move(x, u, side + wind, step)
    path.append((flight[-1][0], flight[-1][1], x, u, 0))
    return path

lateral = (4, 2, 3)

if __name__ == "__main__":
    for gains, guard in [(off, True), (lateral, False),
                         (lateral, True)]:
        path = steer(gains, guard)
        t, h, x, u, _ = path[-1]
        ok = h == 0 and abs(x) < 1 and abs(u) < 0.5
        print(round(x, 3), round(u, 3), ok)

    import csv
    with open("landing.csv", "w", newline="") as f:
        log = csv.writer(f)
        log.writerow(["t", "h", "x", "u", "side"])
        log.writerows(path)
