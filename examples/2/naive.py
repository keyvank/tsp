import math
from music import play

def siren(t):
    f1, f2 = 440, 880
    return f1 + (f2 - f1) * (math.sin(t) + 1) / 2

length = 8

def f(t):
    return math.sin(2 * math.pi * t * siren(t))

play(f, length)
