import cmath  # Math for complex numbers
import math


def fft(x):
    N = len(x)
    if N == 1:
        return x
    if N == 0 or N % 2:
        raise ValueError("Expected a power of two!")
    even = fft(x[0::2])
    odd = fft(x[1::2])
    T = [cmath.exp(-2j * math.pi * k / N) * odd[k]
         for k in range(N // 2)]
    return [even[k] + T[k] for k in range(N // 2)] + [
        even[k] - T[k] for k in range(N // 2)
    ]


def get_freqs(x):
    N = len(x)
    result = [abs(v) / N for v in fft(x)[:N // 2 + 1]]
    for i in range(1, N // 2):
        result[i] *= 2
    return result

import struct

def guess(slot):
    samples = struct.unpack("<16384h", slot[:32768])
    spectrum = get_freqs(samples)
    if max(spectrum) == 0:
        return None
    k = spectrum.index(max(spectrum))
    hz = k * 44100 / len(samples)
    return round(12 * math.log2(hz / 440))

with open("twinkle.raw", "rb") as song:
    print([guess(song.read(2 * 22050)) for _ in range(15)])
