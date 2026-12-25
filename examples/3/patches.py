from cube import Vec3D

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
