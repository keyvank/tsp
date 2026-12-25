import math
from music import play
from notes import *

TWINKLE = [C, C, G, G, A * 2, A * 2, G, SILENCE, F, F, E, E, D, D, C]
SONG = TWINKLE
length = len(SONG) * 0.5

DURATION = 0.5  # Seconds
WIDTH = 0.8  # 80% of the note is filled with sound, the rest is silence
length = len(SONG) * DURATION

def f(t):
    i = int(t / DURATION)
    local_time = t - i * DURATION

    if local_time >= DURATION * WIDTH:
        return SILENCE

    freq = SONG[i % len(SONG)]
    return math.sin(local_time * 2 * math.pi * freq)

play_song = f  # Let's keep this one for later!

A_MAJOR = [A, B, C_SHARP, D, E, F_SHARP, G_SHARP]
A_MINOR = [A, B, C, D, E, F, G]
f = play_song
SONG = A_MAJOR + [A * 2, SILENCE] + A_MINOR + [A * 2]
length = len(SONG) * DURATION

play(f, length)

A_MINOR_HARMONIC = [A, B, C, D, E, F, G_SHARP]
A_MINOR_MELODIC = [A, B, C, D, E, F_SHARP, G_SHARP]
SONG = A_MINOR_HARMONIC + [A * 2, SILENCE] + A_MINOR_MELODIC + [A * 2]
length = len(SONG) * DURATION

play(f, length)

def next_octave(m):
    return [n * 2 for n in m]


SONG = A_MINOR_MELODIC.copy()
SONG += next_octave(A_MINOR_MELODIC)
SONG += next_octave(next_octave(A_MINOR_MELODIC))
length = len(SONG) * DURATION

play(f, length)

A_MINOR = [A, B, C, D, E, F, G]
SONG = A_MINOR.copy()
SONG += next_octave(A_MINOR)
SONG += next_octave(next_octave(A_MINOR))
SONG = SONG[2:17]
length = len(SONG) * DURATION

play(f, length)
