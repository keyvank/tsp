import math
from cube import (Color, Vec3D, Triangle, Mesh, cube, view, perspective,
                  on_surface, rasterize, save_ppm)

bulb = Vec3D(-1, 2, 3)

def lit(tri, weights, distances):
    a, b, c = tri.points
    u, v, w = on_surface(weights, distances)
    point = a * u + b * v + c * w
    delta = bulb - point
    cosine = max(0, tri.normal.dot(delta.norm()))
    return tri.color * (0.12 + 8 * cosine / delta.dot(delta))

paint = Color(0.23, 0.8, 0.74)

def globe(n):
    def point(i, j):
        if i == 0:
            return Vec3D(0, -1, 0)
        if i == n:
            return Vec3D(0, 1, 0)
        latitude = math.pi * (i / n - 0.5)
        angle = math.pi * (j % (2 * n)) / n
        r = math.cos(latitude)
        return Vec3D(r * math.cos(angle), math.sin(latitude),
                     r * math.sin(angle))

    faces = []
    for i in range(n):
        for j in range(2 * n):
            a, b = point(i, j), point(i + 1, j)
            c, d = point(i + 1, j + 1), point(i, j + 1)
            if i + 1 < n:
                faces.append(Triangle(a, b, c, paint))
            if i > 0:
                faces.append(Triangle(a, c, d, paint))
    return Mesh(faces)

def round_cube(levels):
    faces = [tri.points for tri in cube.trigs]
    for _ in range(levels):
        smaller = []
        for a, b, c in faces:
            ab = (a + b) * 0.5
            bc = (b + c) * 0.5
            ca = (c + a) * 0.5
            smaller.extend([(a, ab, ca), (ab, b, bc),
                            (ca, bc, c), (ab, bc, ca)])
        faces = smaller
    return Mesh([Triangle(a.norm(), b.norm(), c.norm(), paint)
                 for a, b, c in faces])


portrait = perspective(0.45, 1, 1, 50) * view
balls = [globe(4), round_cube(1), round_cube(3)]
for i, ball in enumerate(balls):
    print(len(ball.trigs))
    rows = rasterize(ball, portrait, lit, 560, 560)
    save_ppm(rows, f"ball{i}.ppm")

def read_obj(lines):
    vertices = [None]
    faces = []
    for line in lines:
        words = line.split("#")[0].split()
        if not words:
            continue
        if words[0] == "v":
            x, y, z = map(float, words[1:])
            vertices.append(Vec3D(x, y, z))
        if words[0] == "f":
            i, j, k = [int(s.split("/")[0]) for s in words[1:]]
            if min(i, j, k) < 1:
                raise ValueError("Use positive vertex numbers!")
            faces.append(Triangle(vertices[i], vertices[j],
                                  vertices[k], paint))
    return Mesh(faces)


with open("pyramid.obj") as file:
    pyramid = read_obj(file)
save_ppm(rasterize(pyramid, portrait, lit, 560, 560), "pyramid.ppm")
