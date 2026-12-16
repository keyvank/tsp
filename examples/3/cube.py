class Color:
    def __init__(self, r, g, b):
        self.r = max(min(r, 1), 0)
        self.g = max(min(g, 1), 0)
        self.b = max(min(b, 1), 0)

    def __add__(self, other):
        return Color(self.r + other.r, self.g + other.g,
                     self.b + other.b)

    def __mul__(self, other):
        if type(other) is Color:
            return Color(self.r * other.r, self.g * other.g,
                         self.b * other.b)
        else:
            return Color(self.r * other, self.g * other, self.b * other)

import io

def save_ppm(rows, name="output.ppm"):
    with io.open(name, "wb") as f:
        f.write(f"P6 {len(rows[0])} {len(rows)} 255\n".encode("ascii"))
        for row in rows:
            for col in row:
                rgb = [col.r, col.g, col.b]
                f.write(bytes(int(v * 255) for v in rgb))

def color_of(x, y, width, height):
    return Color(1, 0, 0)  # Always return red


WIDTH = 800
HEIGHT = 600
def render(color_of, width=WIDTH, height=HEIGHT):
    rows = []
    for y in range(height):
        row = []
        for x in range(width):
            row.append(color_of(x, y, width, height))
        rows.append(row)
    return rows

import math

class Vec2D:
    def __init__(self, x: float, y: float):
        self.x = x
        self.y = y

class Line:
    def __init__(self, slope: float, offset: float):
        self.slope = slope
        self.offset = offset

    def get_y(self, x: float):
        return self.slope * x + self.offset

    @staticmethod
    def from_points(a: Vec2D, b: Vec2D) -> "Line":
        slope = (b.y - a.y) / (b.x - a.x)
        offset = -slope * b.x + b.y
        return Line(slope, offset)

black = Color(0, 0, 0)
white = Color(1, 1, 1)

def paper(w, h):
    return [[white for x in range(w)] for y in range(h)]

def draw_line(rows, a, b):
    steep = abs(b.y - a.y) > abs(b.x - a.x)
    if steep:
        a = Vec2D(a.y, a.x)
        b = Vec2D(b.y, b.x)
    if a.x > b.x:
        a, b = b, a
    if a.x != b.x:
        line = Line.from_points(a, b)
    for x in range(round(a.x), round(b.x) + 1):
        y = round(line.get_y(x)) if a.x != b.x else round(a.y)
        i, j = (y, x) if steep else (x, y)
        if 0 <= j < len(rows) and 0 <= i < len(rows[0]):
            rows[j][i] = black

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


    def reflect(self, towards_eye):
        along = self * self.dot(towards_eye)
        rest = towards_eye - along
        return along - rest

class Ray:
    def __init__(self, pos, dir):
        self.pos = pos
        self.dir = dir

class Environment:
    def __init__(self, objs, lights):
        self.objs = objs
        self.lights = lights

    def trace_ray(self, ray: Ray):
        return black


    def nearest_hit(self, ray):
        nearest = None
        nearest_dist = float("inf")
        for obj in self.objs:
            dist = obj.intersects(ray)
            if dist is not None and 0 < dist < nearest_dist:
                nearest = obj
                nearest_dist = dist
        return nearest, nearest_dist

    def trace_ray(self, ray):
        obj, dist = self.nearest_hit(ray)
        if obj is None:
            return black
        return obj.color_of(ray.pos + ray.dir * dist)




    mirror = 0.2

    def trace_ray(self, ray, depth=0):
        nearest, nearest_dist = self.nearest_hit(ray)

        if nearest:
            isect_point = ray.pos + ray.dir * nearest_dist
            norm = nearest.norm_at(isect_point)
            l = Color(0, 0, 0)

            for light in self.lights:
                l += light.apply(self, ray, isect_point, norm)

            col = nearest.color_of(isect_point) * l

            if self.mirror and depth < 3:
                refl_dir = norm.reflect(-ray.dir).norm()
                start = isect_point + refl_dir * EPSILON
                reflected = Ray(start, refl_dir)
                refl_col = self.trace_ray(reflected, depth + 1)
            else:
                refl_col = black

            return col * (1 - self.mirror) + refl_col * self.mirror
        else:
            return black

env = Environment([], [])

def color_of(x, y, width, height):
    p = ld + r * ((x + 0.5) / width)
    p = p + u * (1 - (y + 0.5) / height)
    direction = (p - e).norm()
    ray = Ray(e, direction)
    return env.trace_ray(ray)

e = Vec3D(0, 50, 0)  # Eye/Camera
t = Vec3D(0, 0, 100)  # Target

ec = (t - e).norm()

c = e + ec  # Center of camera plane
r = ec.cross(Vec3D(0, 1, 0)).norm()
u = r.cross(ec).norm()
ld = c - r * 0.5 - u * 0.5 # Left-bottom of the plane

class Shape:
    def intersects(self, ray: Ray):
        raise NotImplementedError()

    def color_of(self, pos: Vec3D):
        raise NotImplementedError()

    def norm_at(self, pos: Vec3D):
        raise NotImplementedError()

class Sphere(Shape):
    def __init__(self, pos: Vec3D, radius, color):
        self.pos = pos
        self.radius = radius
        self.color = color

    def color_of(self, pos):
        return self.color

    def norm_at(self, pos):
        return (pos - self.pos).norm()

    def intersects(self, ray: Ray):
        delta = self.pos - ray.pos
        tca = delta.dot(ray.dir)
        d2 = delta.dot(delta) - tca * tca
        if d2 > self.radius**2:
            return None
        thc = math.sqrt(self.radius**2 - d2)
        for dist in [tca - thc, tca + thc]:
            if dist > 0:
                return dist
        return None

sphere = Sphere(Vec3D(0, 0, 100), 23, Color(1, 0, 0))
env = Environment([sphere], [])

ASPECT_RATIO = WIDTH / HEIGHT
r = ec.cross(Vec3D(0, 1, 0)).norm() * ASPECT_RATIO
ld = c - r * 0.5 - u * 0.5

class Checkerboard(Shape):
    def __init__(self, normal, intercept, col1, col2, size):
        self.normal = normal
        self.intercept = intercept
        self.col1 = col1
        self.col2 = col2
        self.size = size

    def norm_at(self, pos):
        return self.normal

    def color_of(self, pos):
        x = math.floor(pos.x / self.size)
        z = math.floor(pos.z / self.size)
        if (x + z) % 2:
            return self.col1
        else:
            return self.col2

    def intersects(self, ray: Ray):
        div = ray.dir.dot(self.normal)
        if div == 0:  # Plane and ray are parallel!
            return None
        t = -(ray.pos.dot(self.normal) + self.intercept) / div
        if t > 0:
            return t
        else:
            return None

floor = Checkerboard(Vec3D(0, 1, 0), 23, white, white * 0.25, 16)
objects = [sphere, floor]
env = Environment(objects, [])

class Light:
    def apply(self, env, ray, point, norm):
        raise NotImplementedError()

class AmbientLight(Light):
    def __init__(self, col: Color):
        self.col = col

    def apply(self, env, ray, point, norm):
        return self.col

class PointLight(Light):
    def __init__(self, pos: Vec3D, col: Color):
        self.pos = pos
        self.col = col

    def apply(self, env, ray, point, norm):
        direction = (self.pos - point).norm()
        intensity = max(norm.dot(direction), 0)
        return self.col * intensity

EPSILON = 0.0001

class ShadowLight(PointLight):
    def apply(self, env, ray, point, norm):
        delta = self.pos - point
        direction = delta.norm()
        intensity = max(norm.dot(direction), 0)
        if intensity == 0:
            return black
        ray_to_light = Ray(point + direction * EPSILON, direction)
        obj, dist = env.nearest_hit(ray_to_light)
        if dist < delta.length() - EPSILON:
            return black
        return self.col * intensity

lamp = ShadowLight(Vec3D(45, 70, 40), white * 0.8)
ambient = AmbientLight(white * 0.2)
env = Environment(objects, [ambient, lamp])
if __name__ == "__main__":
    texture = render(color_of)  # Keep the picture for later!

import random
import math


def is_in_circle(x, y):
    return math.sqrt(x**2 + y**2) <= 1


# Random number between (-1, 1)
def rand():
    return random.random() * 2 - 1

class Triangle(Shape):
    def __init__(self, a, b, c, color):
        self.points = [a, b, c]
        self.normal = (b - a).cross(c - a).norm()
        self.color = color

    def color_of(self, pos):
        return self.color

    def norm_at(self, pos):
        return self.normal

    def intersects(self, ray):
        a, b, c = self.points
        div = ray.dir.dot(self.normal)
        if div == 0:
            return None
        t = (a - ray.pos).dot(self.normal) / div
        if t <= 0:
            return None
        p = ray.pos + ray.dir * t
        for start, end in [(a, b), (b, c), (c, a)]:
            cross = (end - start).cross(p - start)
            if cross.dot(self.normal) < 0:
                return None
        return t

class MeshEnvironment(Environment):
    def __init__(self, triangles, lights):
        super().__init__(triangles, lights)
        points = [p for tri in triangles for p in tri.points]
        center = Vec3D(0, 0, 0)
        for p in points:
            center += p
        center = center * (1 / len(points))
        radius = max((p - center).length() for p in points)
        self.bound = Sphere(center, radius + EPSILON, black)

        if len(triangles) > 2:
            def center_x(tri):
                return sum(p.x for p in tri.points) / 3

            ordered = sorted(triangles, key=center_x)
            mid = len(ordered) // 2
            self.left = MeshEnvironment(ordered[:mid], lights)
            self.right = MeshEnvironment(ordered[mid:], lights)

    def nearest_hit(self, ray):
        if self.bound.intersects(ray) is None:
            return None, float("inf")
        if len(self.objs) <= 2:
            return super().nearest_hit(ray)
        a = self.left.nearest_hit(ray)
        b = self.right.nearest_hit(ray)
        return a if a[1] <= b[1] else b

class Triangle2D:
    def __init__(self, a: Vec2D, b: Vec2D, c: Vec2D):
        self.a = a
        self.b = b
        self.c = c

def side(a, b, p):
    return ((b.x - a.x) * (p.y - a.y)
            - (b.y - a.y) * (p.x - a.x))

def pixels(tri, width, height):
    a, b, c = tri.a, tri.b, tri.c
    area = side(a, b, c)
    if area == 0:
        return
    left = max(0, math.floor(min(a.x, b.x, c.x)))
    right = min(width, math.ceil(max(a.x, b.x, c.x)))
    top = max(0, math.floor(min(a.y, b.y, c.y)))
    bottom = min(height, math.ceil(max(a.y, b.y, c.y)))
    for y in range(top, bottom):
        for x in range(left, right):
            p = Vec2D(x + 0.5, y + 0.5)
            u = side(b, c, p) / area
            v = side(c, a, p) / area
            w = side(a, b, p) / area
            if min(u, v, w) >= 0:
                yield x, y, u, v, w

class Matrix4x4:
    def __init__(self, rows):
        self.rows = rows

    @staticmethod
    def translate(offset: Vec3D):
        return Matrix4x4([
            [1, 0, 0, offset.x],
            [0, 1, 0, offset.y],
            [0, 0, 1, offset.z],
            [0, 0, 0, 1]
        ])

    def apply(self, vec: Vec3D):
        values = [vec.x, vec.y, vec.z, 1]
        result = []
        for row in self.rows:
            result.append(sum(row[i] * values[i] for i in range(4)))
        return result

    def __mul__(self, other):
        rows = []
        for i in range(4):
            row = []
            for j in range(4):
                v = 0
                for k in range(4):
                    v += self.rows[i][k] * other.rows[k][j]
                row.append(v)
            rows.append(row)
        return Matrix4x4(rows)

def rotate(axis, angle):
    a, b = {"x": (1, 2), "y": (2, 0), "z": (0, 1)}[axis]
    m = Matrix4x4.translate(Vec3D(0, 0, 0))
    m.rows[a][a] = m.rows[b][b] = math.cos(angle)
    m.rows[a][b] = -math.sin(angle)
    m.rows[b][a] = math.sin(angle)
    return m

def look_at(pos, target, up):
    f = (target - pos).norm()
    r = f.cross(up).norm()
    u = r.cross(f)
    orientation = Matrix4x4([
        [r.x, r.y, r.z, 0],
        [u.x, u.y, u.z, 0],
        [-f.x, -f.y, -f.z, 0],
        [0, 0, 0, 1]
    ])
    return orientation * Matrix4x4.translate(-pos)

def perspective(fov, aspect, near, far):
    scale = 1 / math.tan(fov / 2)
    a = -(far + near) / (far - near)
    b = -2 * far * near / (far - near)
    return Matrix4x4([
        [scale / aspect, 0, 0, 0],
        [0, scale, 0, 0],
        [0, 0, a, b],
        [0, 0, -1, 0]
    ])

def project(matrix, p, width, height):
    x, y, z, w = matrix.apply(p)
    if w <= 0 or not -w <= z <= w:
        return None
    screen = Vec2D(width * (1 + x / w) / 2,
                   height * (1 - y / w) / 2)
    return screen, z / w, w

if __name__ == "__main__":
    eye = Vec3D(0, 0, 0)
    forward = Vec3D(0, 0, 1)
    up = Vec3D(0, 1, 0)
    camera = look_at(eye, forward, up)
    lens = perspective(math.pi / 2, 1, 1, 3)
    for x in [0, 1]:
        dot = Vec3D(x, 0, 2)
        screen, depth, distance = project(lens * camera, dot, 100, 100)
        print(round(screen.x), round(screen.y))

class Mesh:
    def __init__(self, trigs):
        self.trigs = trigs

    @staticmethod
    def cube(pos: Vec3D, size: Vec3D):
        x = Vec3D(size.x, 0, 0)
        y = Vec3D(0, size.y, 0)
        z = Vec3D(0, 0, size.z)
        corners = [pos, pos + x, pos + x + y, pos + y]
        corners += [p + z for p in corners]

        faces = [
            (4, 5, 6, 7, Color(1, 0.3, 0.1)),
            (1, 0, 3, 2, Color(0.1, 0.7, 0.4)),
            (0, 4, 7, 3, Color(0.7, 0.1, 0.6)),
            (5, 1, 2, 6, Color(0.1, 0.2, 0.5)),
            (7, 6, 2, 3, Color(1, 0.9, 0.4)),
            (0, 1, 5, 4, Color(0.5, 0.2, 0.1))
        ]
        trigs = []
        for i, j, k, l, color in faces:
            a, b, c, d = [corners[n] for n in (i, j, k, l)]
            trigs.append(Triangle(a, b, c, color))
            trigs.append(Triangle(a, c, d, color))
        return Mesh(trigs)

cube = Mesh.cube(Vec3D(-1, -1, -1), Vec3D(2, 2, 2))

e = Vec3D(3, 2, 4)
t = Vec3D(0, 0, 0)
up = Vec3D(0, 1, 0)
ec = (t - e).norm()
r = ec.cross(up).norm()
u = r.cross(ec)
r = r * ASPECT_RATIO
ld = e + ec - r * 0.5 - u * 0.5
env = MeshEnvironment(cube.trigs, [ambient, lamp])
if __name__ == "__main__":
    save_ppm(render(color_of, 400, 300), "traced.ppm")

def rasterize(mesh, matrix, paint, width=800, height=600):
    rows = paper(width, height)
    depth = [[float("inf")] * width for _ in range(height)]
    for tri in mesh.trigs:
        corners = [project(matrix, p, width, height)
                   for p in tri.points]
        if None in corners:
            continue
        screen = Triangle2D(*[p[0] for p in corners])
        z = [p[1] for p in corners]
        distances = [p[2] for p in corners]
        for x, y, u, v, w in pixels(screen, width, height):
            d = u * z[0] + v * z[1] + w * z[2]
            if d < depth[y][x]:
                depth[y][x] = d
                rows[y][x] = paint(tri, [u, v, w], distances)
    return rows

def flat(tri, weights, distances):
    return tri.color


view = look_at(e, t, up)
projection = perspective(2 * math.atan(0.5), ASPECT_RATIO, 1, 50)
matrix = projection * view
if __name__ == "__main__":
    save_ppm(rasterize(cube, matrix, flat), "cube.ppm")

def on_surface(weights, distances):
    coeffs = [a / d for a, d in zip(weights, distances)]
    total = sum(coeffs)
    return [c / total for c in coeffs]

for i, tri in enumerate(cube.trigs):
    if i % 2 == 0:
        tri.uv = [(0, 1), (1, 1), (1, 0)]
    else:
        tri.uv = [(0, 1), (1, 0), (0, 0)]

def textured(tri, weights, distances):
    coeffs = on_surface(weights, distances)
    x = y = 0
    for coeff, (s, t) in zip(coeffs, tri.uv):
        x += s * coeff
        y += t * coeff
    row = texture[round(y * (len(texture) - 1))]
    return row[round(x * (len(row) - 1))]

if __name__ == "__main__":
    save_ppm(rasterize(cube, matrix, textured), "textured.ppm")
