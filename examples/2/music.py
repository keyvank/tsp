import sys
import struct
import math


def encode(x):
    x = max(-1, min(1, x))
    return struct.pack("<h", round(x * 32767))


def put(x):
    sys.stdout.buffer.write(encode(x))


sample_rate = 44100  # Rate per second
length = 5  # Seconds
freq = 440


def f(t):
    return 0.1 * math.sin(t * 2 * math.pi * freq)


def play(sampler, seconds):
    for n in range(round(sample_rate * seconds)):
        put(sampler(n / sample_rate))

if __name__ == "__main__":
    play(f, length)
