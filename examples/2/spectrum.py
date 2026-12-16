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

def sine(freq, t):
    return math.sin(2 * math.pi * freq * t)


def sampler(t):
    return (
        sine(440, t)
        + 5 * sine(1000, t)
        + 2 * sine(2000, t)
        + 0.5 * sine(9000, t)
        + 8 * sine(16000, t)
    )


samples = [sampler(t / 32768) for t in range(32768)]
freqs = get_freqs(samples)

import matplotlib.pyplot as plt

plt.plot(freqs)
plt.xlabel("Frequency (Hz)")
plt.ylabel("Amplitude")
plt.show()
