import math
from physics import Body as Planet

class Vec2D:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __add__(self, b):
        return Vec2D(self.x + b.x, self.y + b.y)

    def __sub__(self, b):
        return Vec2D(self.x - b.x, self.y - b.y)

    def __mul__(self, k):
        return Vec2D(self.x * k, self.y * k)

    def length(self):
        return math.sqrt(self.x**2 + self.y**2)

planets = [Planet(Vec2D(0, 0), Vec2D(0, 0), 1),
           Planet(Vec2D(1, 0), Vec2D(0, 1), 0.01)]
dt = 0.001
t = 0
for i in range(1000):
    for p in planets:
        p.drift(dt)
    t += dt
print(round(t, 3), round(planets[1].position.y, 3))

def accelerate(planets, dt):
    for p in planets:
        a = Vec2D(0, 0)
        for other in planets:
            if other is p or other.mass == 0:
                continue
            d = other.position - p.position
            r = d.length()
            direction = d * (1 / r)
            a += direction * (other.mass / r**2)
        p.kick(a, dt)

def step(planets, dt):
    accelerate(planets, dt / 2)
    for p in planets:
        p.drift(dt)
    accelerate(planets, dt / 2)

def earth():
    return Planet(Vec2D(0, 0), Vec2D(0, 0), 1)

satellite = Planet(Vec2D(1, 0), Vec2D(0, 1), 0)
planets = [earth(), satellite]
orbit = []
for i in range(10000):
    orbit.append(satellite.position)
    step(planets, 2 * math.pi / 10000)
print(round(satellite.position.x, 5), round(satellite.position.y, 5))

def travel(n, naive, measure_peak=False):
    p = Planet(Vec2D(1, 0), Vec2D(0, 1), 0)
    pair = [earth(), p]
    dt = 2 * math.pi / n
    peak = 0
    for i in range(10 * n):
        if naive:
            next_pos = p.position + p.velocity * dt
            accelerate(pair, dt)
            p.position = next_pos
        else:
            step(pair, dt)
        peak = max(peak, p.position.length() - 1)
    if measure_peak:
        return round(peak, 8)
    return round(p.position.length(), 4)

for n in [200, 400, 800]:
    peak = travel(n, False, measure_peak=True)
    print(n, travel(n, True), travel(n, False), f"{peak:.8f}")

class Rocket(Planet):
    def __init__(self, fuel):
        super().__init__(Vec2D(1, 0), Vec2D(0, 1), 0)
        self.fuel = fuel

    def change_velocity(self, change):
        cost = change.length()
        if cost > self.fuel:
            raise ValueError("Out of fuel!")
        self.fuel -= cost
        self.velocity += change


def flight(n):
    duration = math.pi * 2.5**1.5
    r = 4.1
    speed = 1 / math.sqrt(r)
    angle = math.pi - duration * speed / r
    x, y = math.cos(angle), math.sin(angle)
    moon = Planet(Vec2D(x, y) * r, Vec2D(-y, x) * speed, 0)
    rocket = Rocket(0.5)
    planets = [earth(), moon, rocket]

    rocket.change_velocity(Vec2D(0, math.sqrt(1.6) - 1))
    path = [(rocket.position, moon.position)]
    for i in range(n):
        step(planets, duration / n)
        path.append((rocket.position, moon.position))

    distance = (moon.position - rocket.position).length()
    print(round(distance, 5))
    if abs(distance - 0.1) < 0.0001:
        rocket.change_velocity(moon.velocity - rocket.velocity)
        print("Landed!", round(rocket.fuel, 4))
    return path


path = flight(10000)
