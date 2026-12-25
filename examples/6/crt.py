letter = [[255, 255, 255, 255, 255],
          [  0,   0, 255,   0,   0],
          [  0,   0, 255,   0,   0]]

def scan(picture, blank=True):
    h, w = len(picture), len(picture[0])
    back = max(2, w//4)
    for y, row in enumerate(picture):
        for x, brightness in enumerate(row):
            yield x, y, brightness
        next_y = (y + 1) % h
        for i in range(1, back + 1):
            t = i/back
            yield (w-1)*(1-t), y+(next_y-y)*t, 0 if blank else 255

import math

def photograph(w, h, signals):
    light = [[0]*w for _ in range(h)]
    x = y = 0
    for u, v, b in signals:
        dx, dy = u-x, v-y
        steps = max(1, math.ceil(max(abs(dx), abs(dy))))
        for i in range(1, steps + 1):
            col = round(x + dx*i/steps)
            row = round(y + dy*i/steps)
            light[row][col] += b/steps
        x, y = u, v
    return [bytes(min(255, round(a)) for a in row)
            for row in light]

assert photograph(5, 3, scan(letter)) == list(map(bytes, letter))

def moon():
    sky = [[0]*96 for _ in range(72)]
    for y in range(72):
        for x in range(96):
            if (x-48)**2 + (y-36)**2 < 27**2:
                shadow = (x-59)**2 + (y-30)**2 < 26**2
                sky[y][x] = 24 if shadow else 255
    for x, y in [(13, 18), (34, 6), (81, 11), (88, 52), (9, 60)]:
        sky[y][x] = 200
    return sky

def save(name, rows):
    with open(name, "wb") as f:
        f.write(f"P5 {len(rows[0])} {len(rows)} 255\n".encode())
        f.writelines(rows)

if __name__ == "__main__":
    picture = moon()
    h, w = len(picture), len(picture[0])
    with open("beam.csv", "w") as f:
        for x, y, b in scan(picture):
            print(x, y, b, sep=",", file=f)
    save("tv.pgm", photograph(w, h, scan(picture)))
    save("oops.pgm", photograph(w, h, scan(picture, False)))
