import math
from music import play

length = 4

def f(t):
    if t < 1:
        return math.sin(t * 2 * math.pi * 440)
    elif t < 2:
        return math.sin(t * 2 * math.pi * 440 * 2) # 880Hz
    elif t < 3:
        return math.sin(t * 2 * math.pi * 440 * 2 * 2) # 1760Hz
    else:
        return math.sin(t * 2 * math.pi * 440 * 2 * 2 * 2) # 3520Hz

play(f, length)
