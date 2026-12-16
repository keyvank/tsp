from circuit import *

if __name__ == "__main__":
    c = Circuit()
    a = num_to_wires(c, 13)[:4]
    b = num_to_wires(c, 11)[:4]
    answer = Multiply4(c, a, b)
    c.stabilize()
    print(wires_to_num(answer))  # 143
