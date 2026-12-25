import math

class Vec3D:
    def __init__(self, x, y, z):
        self.x = x
        self.y = y
        self.z = z


    def __add__(self, other):
        return Vec3D(self.x + other.x, self.y + other.y,
                     self.z + other.z)

    def __neg__(self):
        return Vec3D(-self.x, -self.y, -self.z)

    def __sub__(self, other):
        return self + (-other)


    def dot(self, other):
        return self.x * other.x + self.y * other.y + self.z * other.z

    def cross(self, other):
        return Vec3D(
            self.y * other.z - self.z * other.y,
            self.z * other.x - self.x * other.z,
            self.x * other.y - self.y * other.x,
        )


    def length(self):
        return math.sqrt(self.dot(self))


    def __mul__(self, other):
        return Vec3D(
            self.x * other,
            self.y * other,
            self.z * other,
        )


    def norm(self):
        length = self.length()
        if length == 0:
            raise ValueError("Which direction?!")
        len_inv = 1 / length
        return self * len_inv

import json
from pathlib import Path

def curve(points, t):
    a, b, c, d = points
    s = 1 - t
    return (a * s**3 + b * (3*s*s*t) +
            c * (3*s*t*t) + d * t**3)

def patch(net, u, v):
    return curve([curve(row, u) for row in net], v)

data = json.loads(Path(__file__).with_name("teapot.json").read_text())
points = [Vec3D(*p) for p in data["points"]]
nets = []
for k, indices in enumerate(data["patches"]):
    net = [[points[i] for i in indices[j:j+4]]
           for j in range(0, 16, 4)]
    if k < 6:
        for _ in range(4):
            nets.append(net)
            net = [[Vec3D(-p.y, p.x, p.z) for p in row]
                   for row in net]
    else:
        nets.append(net)
        nets.append([[Vec3D(p.x, -p.y, p.z) for p in reversed(row)]
                     for row in net])
