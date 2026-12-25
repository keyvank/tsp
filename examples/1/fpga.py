from itertools import product

config = [0x6666, 0x8888, 0x6666, 0x8888, 0xEEEE, 0b11, 0b01]

def lut(bits, west, north, east=0, south=0):
    address = west + 2*north + 4*east + 8*south
    return (bits >> address) & 1

def pins(a, b, k, image):
    east0, south0, east2, south2, east8, r, j = image
    p = lut(east0, a, b)
    g = lut(south0, a, b)
    s = lut(east2, p, k)
    h = lut(south2, p, k)
    east = [g, h][r >> 1]
    south = [g, h][r & 1]
    d = [0, g, south, 1][j]
    c = lut(east8, d, east)
    return p, g, h, d, s, c

if __name__ == "__main__":
    for j in [0b01, 0b10]:
        image = config[:-1] + [j]
        print(f"J = {j:02b}")
        for a, b, k in product([0, 1], repeat=3):
            p, g, h, d, s, c = pins(a, b, k, image)
            if 2*c + s != a + b + k:
                print(a, b, k, "->", c, s)
