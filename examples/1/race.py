from itertools import permutations

def run(schedule):
    ram = {149: 8}
    saved = {}
    for who in schedule:
        if who not in saved:
            saved[who] = ram[149]
        else:
            ram[149] = saved[who] + 1
    return ram[149]

for turns in sorted(set(permutations("AABB"))):
    print("".join(turns), run(turns))
