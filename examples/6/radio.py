import math

def listen(tau):
    rate = 16000
    keep = math.exp(-1 / (rate * tau))
    voltage = 0
    heard = []
    for i in range(rate):
        t = i / rate
        song = math.sin(2 * math.pi * 5 * t)
        carrier = math.cos(2 * math.pi * 1000 * t)
        incoming = (1 + song / 2) * carrier
        voltage = max(incoming, voltage * keep)
        heard.append((song, 2 * (voltage - 1)))
    return heard

for tau in [0.00005, 0.02, 0.5]:
    pairs = listen(tau)
    error = sum(abs(a - b) for a, b in pairs) / len(pairs)
    print(tau, round(error, 3))
