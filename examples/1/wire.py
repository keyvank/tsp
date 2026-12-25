def coordinate(x, y):
    a = round(x * 1000000)
    b = round(y * 1000000)
    return f"X{a}Y{b}"


def draw_wire(a, b):
    print("D100*")
    print(coordinate(*a) + "D03*")
    print(coordinate(*b) + "D03*")
    print("D101*")
    print(coordinate(*a) + "D02*")
    print(coordinate(*b) + "D01*")


print("%FSLAX26Y26*%")
print("%MOMM*%")
print("%ADD100C,1.5*%")
print("%ADD101C,0.3*%")
print("G01*")
draw_wire((2, 3), (12, 3))
print("M02*")
