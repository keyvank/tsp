import math
import struct
from pathlib import Path

waves = []
for k in range(8):
    scale = 1 / math.sqrt(8) if k == 0 else 0.5
    waves.append([scale * math.cos(math.pi * k * (x + 0.5) / 8)
                  for x in range(8)])

def transform(block, inverse=False):
    recipes = list(zip(*waves)) if inverse else waves

    def across(rows):
        return [[sum(a * b for a, b in zip(row, recipe))
                 for row in rows] for recipe in recipes]

    return across(across(block))

def code(v):
    positive = 2 * v if v > 0 else 1 - 2 * v
    digits = bin(positive)[2:]
    return "0" * (len(digits) - 1) + digits

def numbers(bits):
    start = 0
    while start < len(bits):
        one = bits.index("1", start)
        end = one + 1 + (one - start)
        if end > len(bits):
            raise ValueError("Incomplete number")
        n = int(bits[one:end], 2)
        yield n // 2 if n % 2 == 0 else -(n // 2)
        start = end

header = struct.Struct("<3sHHB")

def pack(rows, step):
    w, h = len(rows[0]) if rows else 0, len(rows)
    if not w or w % 8 or h % 8 or not 1 <= step <= 255:
        raise ValueError("Check the dimensions and step")
    if any(len(row) != w for row in rows):
        raise ValueError("I need a rectangle")
    words = []
    for y in range(0, h, 8):
        for x in range(0, w, 8):
            block = [[v - 128 for v in row[x:x+8]]
                     for row in rows[y:y+8]]
            for line in transform(block):
                words.extend(code(round(c / step)) for c in line)
    bits = "".join(words)
    bits += "0" * (-len(bits) % 8)
    data = bytes(int(bits[i:i+8], 2) for i in range(0, len(bits), 8))
    return header.pack(b"SP1", w, h, step) + data

def unpack(data):
    magic, w, h, step = header.unpack_from(data)
    if magic != b"SP1" or not step or not w or not h or w % 8 or h % 8:
        raise ValueError("Bad postcard")
    bits = "".join(f"{v:08b}" for v in data[header.size:])
    if w * h > len(bits):
        raise ValueError("Not even one bit per pixel!")
    values = numbers(bits)
    rows = [[0] * w for _ in range(h)]
    for y in range(0, h, 8):
        for x in range(0, w, 8):
            block = [[next(values) * step for _ in range(8)]
                     for _ in range(8)]
            for i, line in enumerate(transform(block, True)):
                rows[y+i][x:x+8] = [max(0, min(255, round(v + 128)))
                                    for v in line]
    return rows

def sunset(x, y):
    if y >= 81 - abs(x - 65) // 2:
        return 32
    if (x - 86)**2 + (y - 47)**2 < 30**2:
        return 245
    return 65 + 2 * y

picture = [[sunset(x, y) for x in range(144)] for y in range(96)]
for step in [20, 96]:
    path = Path(f"sun{step}.sp1")
    path.write_bytes(pack(picture, step))
    copy = unpack(path.read_bytes())
    error = sum(abs(a - b) for r, s in zip(picture, copy)
                for a, b in zip(r, s))
    print(step, path.stat().st_size, round(error / (144 * 96), 2))
    pixels = bytes(v for row in copy for v in row)
    path.with_suffix(".pgm").write_bytes(b"P5 144 96 255\n" + pixels)
