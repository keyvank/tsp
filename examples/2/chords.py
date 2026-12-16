import math
from music import play
from notes import *

from twinkle import DURATION, WIDTH, TWINKLE

import sys

def next_octave(m):
    return [n * 2 for n in m]

C_MAJOR = [C, D, E, F, G, A * 2, B * 2]

def ratios(song):
    res = []
    curr = song[0]
    for i in range(1, len(song)):
        res.append(song[i] / curr)
        curr = song[i]
    return res

A_MAJOR = [A, B, C_SHARP, D, E, F_SHARP, G_SHARP]
C_MAJOR = [C, D, E, F, G, A * 2, B * 2]

for scale in [A_MAJOR, C_MAJOR]:
    print([round(r, 3) for r in ratios(scale)], file=sys.stderr)

HALF_STEP = math.pow(2, 1 / 12)
WHOLE_STEP = HALF_STEP * HALF_STEP

def apply_scale(starting_note, scale):
    result = [starting_note]
    for step in scale:
        result.append(result[-1] * step)
    return result


def minor(starting_note):
    return apply_scale(
        starting_note,
        [WHOLE_STEP, HALF_STEP, WHOLE_STEP,
         WHOLE_STEP, HALF_STEP, WHOLE_STEP]
    )


def major(starting_note):
    return apply_scale(
        starting_note,
        [WHOLE_STEP, WHOLE_STEP, HALF_STEP,
         WHOLE_STEP, WHOLE_STEP, WHOLE_STEP]
    )

def major_triad(root):
    return [root, root * (HALF_STEP ** 4), root * (HALF_STEP ** 7)]

def minor_triad(root):
    return [root, root * (HALF_STEP ** 3), root * (HALF_STEP ** 7)]

def diminished_triad(root):
    return [root, root * (HALF_STEP ** 3), root * (HALF_STEP ** 6)]

def augmented_triad(root):
    return [root, root * (HALF_STEP ** 4), root * (HALF_STEP ** 8)]

def triads(scale):
    # The scale is repeated twice to avoid overflows!
    notes = scale + next_octave(scale)
    res = []
    for i in range(7):
        res.append([notes[i], notes[i+2], notes[i+4]])
    return res

def triad_of(note, scale):
    i = next((j for j, f in enumerate(scale)
              if math.isclose(f, note, abs_tol=0.01)), None)
    if i is None:
        raise ValueError("Note outside this scale or octave")
    return triads(scale)[i]

def combo(t, freqs):
    return sum([
        math.sin(t * 2 * math.pi * f) for f in freqs
    ]) / len(freqs)

SONG = TWINKLE
length = len(SONG) * DURATION

def f(t):
    i = int(t / DURATION)
    local_time = t - i * DURATION
    note = SONG[i % len(SONG)]
    if note == SILENCE or local_time >= WIDTH * DURATION:
        return SILENCE
    return combo(local_time, triad_of(note, C_MAJOR))

play(f, length)
