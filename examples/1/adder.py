from circuit import *

if __name__ == "__main__":
    for x in range(256):
        for y in range(256):
            circuit = Circuit()
            wires_x = num_to_wires(circuit, x)
            wires_y = num_to_wires(circuit, y)
            wires_out = [circuit.new_wire() for _ in range(8)]
            carry = circuit.new_wire()
            Adder8(circuit, wires_x, wires_y,
                   circuit.zero(), wires_out, carry)
            circuit.stabilize()
            out = wires_to_num(wires_out)
            assert out == (x + y) % 256
            assert carry.get() == (x + y) // 256
