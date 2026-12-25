class RenderingLibrary:
    def __init__(self):
        self.clear()

    def clear(self):
        self.boxes = set()

    def draw_box(self, x, y, z):
        self.boxes.add((x, y, z))

    def draw_sphere(self, r):
        for z in range(-r, r + 1):
            for y in range(-r, r + 1):
                for x in range(-r, r + 1):
                    if x*x + y*y + z*z <= r*r:
                        self.draw_box(x, y, z)

def simulate(commands, r, printing):
    screen = RenderingLibrary()
    if not printing:
        for z in range(-r, r + 1):
            for y in range(-r, r + 1):
                for x in range(-r, r + 1):
                    screen.draw_box(x, y, z)

    position = None
    for command in commands:
        words = command.split()
        if (len(words) == 4 and words[0] == "G0" and
                [w[0] for w in words[1:]] == list("XYZ")):
            position = [int(w[1:]) for w in words[1:]]
        elif (len(words) == 2 and words[0] == "G1" and
              words[1].startswith("X") and position is not None):
            x, y, z = position
            end = int(words[1][1:])
            step = 1 if end >= x else -1
            for i in range(x, end + step, step):
                if printing:
                    screen.draw_box(i, y, z)
                else:
                    screen.boxes.discard((i, y, z))
            position = [end, y, z]
        else:
            raise ValueError(command)
    return screen

import math

def gcode(r, printing):
    commands = []

    def line(start, end, y, z):
        if start <= end:
            commands.append(f"G0 X{start} Y{y} Z{z}")
            commands.append(f"G1 X{end}")

    for z in range(-r, r + 1):
        for y in range(-r, r + 1):
            d = r*r - y*y - z*z
            if d < 0:
                if not printing:
                    line(-r, r, y, z)
                continue
            x = int(math.sqrt(d))
            if printing:
                line(-x, x, y, z)
            else:
                line(-r, -x - 1, y, z)
                line(x + 1, r, y, z)
    return commands


r = 8
target = RenderingLibrary()
target.draw_sphere(r)
for printing in [True, False]:
    commands = gcode(r, printing)
    result = simulate(commands, r, printing)
    matches = result.boxes == target.boxes
    print(len(commands), len(result.boxes), matches)
