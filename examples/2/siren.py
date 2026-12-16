import math
from music import play

from music import sample_rate

def siren(t):
    f1, f2 = 440, 880
    return f1 + (f2 - f1) * (math.sin(t) + 1) / 2

length = 8

def FM(frequency, seconds):
    cycles = 0
    samples = []
    for n in range(round(sample_rate * seconds)):
        samples.append(math.sin(2 * math.pi * cycles))
        cycles += frequency(n / sample_rate) / sample_rate

    def out(t):
        i = round(t * sample_rate)
        if 0 <= i < len(samples):
            return samples[i]
        return 0
    return out

f = FM(siren, length)

play(f, length)
