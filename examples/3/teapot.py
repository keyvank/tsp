from cube import (Color, Triangle, Mesh, look_at, perspective,
                  on_surface, rasterize, save_ppm)
from patches import Vec3D, nets, patch

def teapot(n):
    faces = []
    glaze = Color(0.06, 0.62, 0.58)
    for net in nets:
        grid = [[patch(net, i/n, j/n) for i in range(n+1)]
                for j in range(n+1)]
        for upper, lower in zip(grid, grid[1:]):
            for i in range(n):
                a, b = upper[i:i+2]
                d, c = lower[i:i+2]
                for p, q, r in [(a, b, c), (a, c, d)]:
                    if (q-p).cross(r-p).length() > 1e-10:
                        faces.append(Triangle(p, q, r, glaze))
    return Mesh(faces)

eye = Vec3D(3, -11, 5)
camera = look_at(eye, Vec3D(0.2, 0, 1.5), Vec3D(0, 0, 1))
matrix = perspective(0.38, 1.6, 1, 50) * camera
light = Vec3D(-3, -4, 6).norm()

def shiny(tri, weights, distances):
    u, v, w = on_surface(weights, distances)
    a, b, c = tri.points
    point = a*u + b*v + c*w
    halfway = (light + (eye - point).norm()).norm()
    diffuse = max(0, tri.normal.dot(light))
    shine = max(0, tri.normal.dot(halfway))**64 if diffuse else 0
    return tri.color * (0.18 + diffuse) + Color(1, 1, 1) * shine

for n in [3, 24]:
    pot = teapot(n)
    print(n, len(pot.trigs))
    save_ppm(rasterize(pot, matrix, shiny, 960, 600), f"pot{n}.ppm")
