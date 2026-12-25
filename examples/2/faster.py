import sys, struct

def get():
    data = sys.stdin.buffer.read(2)
    if not data:
        return None
    if len(data) != 2:
        raise ValueError("Incomplete last sample")
    return struct.unpack("<h", data)[0]

def put(x):
    sys.stdout.buffer.write(struct.pack("<h", round(x)))

samples = []
while True:
    x = get()
    if x is None:
        break
    samples.append(x)

pos = 0
while pos <= len(samples) - 1:
    i = int(pos)
    j = min(i + 1, len(samples) - 1)
    weight = pos - i
    put((1 - weight) * samples[i] + weight * samples[j])
    pos += 1.5
