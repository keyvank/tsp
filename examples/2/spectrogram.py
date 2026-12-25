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
import sys
from pathlib import Path

def spectra(samples, n=2048, hop=512, top=3000):
    window = [0.5 - 0.5 * math.cos(2 * math.pi * i / (n - 1))
              for i in range(n)]
    last = int(top * n / 44100)
    columns = []
    for start in range(0, len(samples) - n + 1, hop):
        frame = [samples[start + i] * w for i, w in enumerate(window)]
        columns.append(get_freqs(frame)[:last + 1])
    return columns

def draw(columns, name):
    if not columns:
        raise ValueError("Give me at least one full window!")
    width, height = len(columns), len(columns[0])
    peak = max(map(max, columns)) or 1

    def gray(a):
        db = 20 * math.log10(max(a / peak, 0.001))
        return round(-255 * db / 60)

    with open(name, "wb") as out:
        out.write(f"P5 {width} {height} 255\n".encode("ascii"))
        for k in reversed(range(height)):
            out.write(bytes(gray(col[k]) for col in columns))

for filename in sys.argv[1:]:
    path = Path(filename)
    if path.suffix != ".raw":
        raise ValueError("Expected mono, 44100 Hz, s16le .raw")
    raw = path.read_bytes()
    samples = [v for (v,) in struct.iter_unpack("<h", raw)]
    draw(spectra(samples), path.with_suffix(".pgm"))

def vowel(t):
    def strength(f):
        centers = [750 - 225 * t, 1100 + 650 * t]
        return sum(1 / (1 + ((f - c) / 80)**2) for c in centers)

    return sum(strength(f) * math.sin(2 * math.pi * f * t)
               for f in range(120, 3000, 120)) / 8

if len(sys.argv) == 1:
    voice = [vowel(i / 44100) for i in range(2 * 44100)]
    draw(spectra(voice), "vowels.pgm")
