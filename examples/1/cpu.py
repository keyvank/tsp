from circuit import *

if __name__ == "__main__":
    circ = Circuit()
    clk = circ.new_wire()

    out_ready = circ.new_wire()
    out = [circ.new_wire() for _ in range(8)]

    OSCILLATOR = "OSCILLATOR"

    clk.put(OSCILLATOR, ZERO)

    code = "+>+[.[->+>+<<]>[-<+>]<<[->>+>+<<<]>>[-<<+>>]>[-<+>]<]"

    cpu = CPU(circ, clk, compile(code), out_ready, out)
    print("Num components:", circ.num_components())

    printed = 0
    while printed < 6:
        circ.stabilize()

        if out_ready.get() == ONE and clk.get() == ONE:
            print(wires_to_num(out))
            printed += 1

        clk.put(OSCILLATOR, 1 - clk.get())
