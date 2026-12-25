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

if __name__ == "__main__":
    play(f, length)
