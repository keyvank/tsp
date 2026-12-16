from circuit import *

def try_memory(memory):
    c = Circuit()
    clk, wr = c.new_wire(), c.new_wire()
    addr = [c.new_wire() for _ in range(8)]
    out = [c.new_wire() for _ in range(8)]
    memory(c, clk, wr, addr, num_to_wires(c, 99), out, list(range(256)))
    result = []
    for index, write in [(5, 1), (6, 0), (5, 0)]:
        wr.put("me", write)
        for i, w in enumerate(addr):
            w.put("me", (index >> i) & 1)
        for level in [0, 1, 0]:
            clk.put("me", level)
            c.stabilize()
            result.append(wires_to_num(out))
    return result

for memory in [FastRAM, RAM]:
    print(try_memory(memory))
