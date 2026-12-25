from circuit import *

if __name__ == "__main__":
    circ = Circuit()
    clk = circ.new_wire()

    OSCILLATOR = "OSCILLATOR"

    clk.put(OSCILLATOR, ZERO)

    counter = Counter(circ, clk)
    print("Num components:", circ.num_components())

    for _ in range(10):
        try:
            circ.stabilize()
        except RuntimeError as err:
            print(err)
            break
        counter.snapshot()
        clk.put(OSCILLATOR, 1 - clk.get())
