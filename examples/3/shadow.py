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

import random
import math


def is_in_circle(x, y):
    return math.sqrt(x**2 + y**2) <= 1


# Random number between (-1, 1)
def rand():
    return random.random() * 2 - 1

class SquareLight(PointLight):
    def apply(self, env, ray, point, norm):
        result = black
        count = 12
        for i in range(count):
            offset = Vec3D(rand() * 25, 0, rand() * 25)
            light = ShadowLight(self.pos + offset, self.col)
            sample = light.apply(env, ray, point, norm)
            result += sample * (1 / count)
        return result

random.seed(42)
square = SquareLight(lamp.pos, lamp.col)
env = Environment(objects, [ambient, square])
save_ppm(render(color_of, 480, 360), "soft.ppm")
