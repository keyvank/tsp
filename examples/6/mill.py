import math
from itertools import product
from patches import Vec3D, nets, patch

def solid(n):
    half = {}
    for net in nets:
        for i in range(n + 1):
            for j in range(n + 1):
                p = patch(net, i/n, j/n) * 16
                x, y, z = [round(round(v, 8)) for v in (p.x, p.y, p.z)]
                half[x, z] = max(half.get((x, z), 0), abs(y))
    return {(x, y, z) for (x, z), d in half.items()
            for y in range(-d, d + 1)}

X, Y, Z = range(-54, 60), range(-35, 36), range(56)
stock = set(product(X, Y, Z))
goal = solid(80)
assert goal <= stock

def footprint(r):
    offsets = []
    for i in range(-r, r+1):
        for j in range(-r, r+1):
            d = r*r - i*i - j*j
            if d > 0:
                offsets.append((i, j, math.ceil(math.sqrt(d))))
    return offsets

def heights(points, view):
    result = {}
    for p in points:
        u, v, w = view(*p)
        result[u, v] = max(result.get((u, v), -math.inf), w)
    return result

def cut(stock, goal, view, r, leave):
    cap = footprint(r)
    protect = heights(goal, view)
    left = heights(stock, view)
    for u, v in left:
        stop = max(protect.get((u+i, v+j), -math.inf) + h
                   for i, j, h in cap) + leave
        for i, j, h in cap:
            cell = u+i, v+j
            if cell in left:
                left[cell] = min(left[cell], stop - h)

    def survives(p):
        u, v, w = view(*p)
        return w <= left[u, v]
    return {p for p in stock if survives(p)}

def above(x, y, z):
    return x, y, z

def front(x, y, z):
    return z, -x, -y

def back(x, y, z):
    return z, x, y

def photo(part, name):
    depth = heights(part, front)
    with open(name, "wb") as file:
        file.write(f"P5 {len(X)} {len(Z)} 255\n".encode())
        for z in reversed(Z):
            file.write(bytes(110 + 3*depth.get((z, -x), -35)
                             for x in X))

roof = cut(stock, goal, above, 5, 2)
rough = cut(cut(roof, goal, front, 5, 2), goal, back, 5, 2)
finish = cut(cut(rough, goal, front, 2, 0), goal, back, 2, 0)
for part in [stock, roof, rough, finish]:
    print(len(part), len(part - goal))
    assert goal <= part
photo(rough, "rough.pgm")
photo(finish, "finish.pgm")

def shoulder(t):
    u, v = 0.25 + 0.55*t, 0.20 + 0.58*t
    net = nets[4]
    p = patch(net, u, v)
    du = patch(net, u + 0.0001, v) - p
    dv = patch(net, u, v + 0.0001) - p
    normal = du.cross(dv).norm()
    center = p * 16 + normal * 2
    axis = (normal + du.norm() * 0.25).norm()
    return center, axis

def rotate(p, b, c):
    x = p.x * math.cos(c) - p.y * math.sin(c)
    y = p.x * math.sin(c) + p.y * math.cos(c)
    return (x * math.cos(b) + p.z * math.sin(b), y,
            -x * math.sin(b) + p.z * math.cos(b))

def joints(t):
    center, a = shoulder(t)
    b = math.atan2(math.hypot(a.x, a.y), a.z)
    c = math.atan2(a.y, -a.x)
    return (*rotate(center, b, c), b, c)

limits = (40, 40, 40, 0.5, 0.6)

def controller(n):
    q = joints(0)
    for i in range(n):
        end = joints((i+1)/n)
        delta = [y-x for x, y in zip(q, end)]
        p, _ = shoulder(i/n)
        r, _ = shoulder((i+1)/n)
        times = [abs(d)/s for d, s in zip(delta, limits)]
        seconds = max((r-p).length()/20, *times)
        ticks = max(1, math.ceil(seconds * 1000))
        for j in range(ticks):
            f = j/ticks
            yield (i+f)/n, [x + f*d for x, d in zip(q, delta)]
        q = end
    yield 1, q

for n in [1, 8, 32]:
    worst = 0
    for tick, (t, q) in enumerate(controller(n)):
        center, _ = shoulder(t)
        wanted = rotate(center, q[3], q[4])
        worst = max(worst, math.dist(wanted, q[:3]))
    print(n, tick, round(worst, 4))
