import math
from music import play
from notes import *

SONG = [C, D, E, F, G, A * 2, B * 2]

def f(t):
    note_index = int(t / 0.5) % len(SONG)
    f = SONG[note_index]
    return math.sin(t * 2 * math.pi * f) if f else 0

play(f, 3.5)

TWINKLE = [C, C, G, G, A * 2, A * 2, G, SILENCE, F, F, E, E, D, D, C]
SONG = TWINKLE
length = len(SONG) * 0.5

play(f, length)
