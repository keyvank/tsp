import math
from music import play
from notes import A, B, C, D, E, F, G
from twinkle import DURATION, WIDTH

scale = [C, D, E, F, G, A * 2, B * 2, C * 2, D * 2]

def triad(i):
    return scale[i], scale[i + 2], scale[i + 4]

bar = [triad(0), triad(0), triad(4), triad(4)]

def f(t):
    i = int(t / DURATION)
    local_time = t - i * DURATION
    if local_time >= WIDTH * DURATION:
        return 0
    voices = bar[i]
    return sum(math.sin(local_time * 2 * math.pi * note)
               for note in voices) / len(voices)

play(f, len(bar) * DURATION)
