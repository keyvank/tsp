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

N = 256
piece = samples[:N]
fft_result = fft(piece)

res = [0 for _ in range(N)]
for freq, val in enumerate(fft_result):
    phase = cmath.phase(val)
    magn = abs(val)
    for i in range(N):
        angle = 2 * math.pi * freq * i / N + phase
        res[i] += magn * math.cos(angle) / N

assert max(abs(a - b) for a, b in zip(piece, res)) < 0.000001

def ifft(x):
    fft_conj = fft([n.conjugate() for n in x])
    return [n.conjugate() / len(x) for n in fft_conj]


res = ifft(fft(samples))
assert max(abs(a - b) for a, b in zip(samples, res)) < 0.000001

rate = 44100
size = 2048
enable = 32
data = 64

def modulate(bits):
    samples = []
    for bit in bits:
        for i in range(size):
            x = 0
            if bit is not None:
                x = 0.4 * sine(enable * rate / size, i / rate)
                if bit == 1:
                    x += 0.4 * sine(data * rate / size, i / rate)
            samples.append(x)
    return samples

def demodulate(samples):
    bits = []
    for start in range(0, len(samples) - size + 1, size):
        freqs = get_freqs(samples[start:start + size])
        if freqs[enable] > 0.2:
            bits.append(1 if freqs[data] > 0.2 else 0)
    return bits

signal = modulate([None, 1, 0, None, 0])
print(demodulate(signal))  # [1, 0, 0]

def checksum(bits):
    return sum(bits) % 2

message = [1, 0, 1, 0, 0]
packet = message + [checksum(message)]

for attempt in range(2):
    sound = modulate(packet)
    if attempt == 0:
        for i in range(size):
            sound[size + i] += 0.4 * sine(data, i / size)

    received = demodulate(sound)
    if len(received) != len(packet):
        print("Send it again!")
    elif checksum(received[:-1]) != received[-1]:
        print("Send it again!")
    else:
        print(received[:-1])
        break

def complaints(bits):
    address = 0
    for i, bit in enumerate(bits, 1):
        if bit:
            address ^= i
    return address

def protect(a, b, c, d):
    bits = [0, 0, a, 0, b, c, d]
    missing = complaints(bits)
    for i in [1, 2, 4]:
        bits[i - 1] = int(bool(missing & i))
    return bits

def repair(bits):
    bits = bits.copy()
    i = complaints(bits)
    if i:
        bits[i - 1] ^= 1
    return [bits[j - 1] for j in [3, 5, 6, 7]]

sent = protect(1, 0, 1, 1)
received = demodulate(modulate(sent))
received[5] ^= 1
print(complaints(received), repair(received))
