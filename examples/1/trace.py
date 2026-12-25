from circuit import *

def trace(program, cycles):
    c = Circuit()
    clk = c.new_wire()
    out = [c.new_wire() for _ in range(8)]
    cpu = CPU(c, clk, compile(program), c.new_wire(), out)
    print(program)
    print("Cycle PC DP RAM[:3]")
    for step in range(2 * cycles + 1):
        clk.put("clock", step % 2)
        c.stabilize()
        if step % 2 == 0:
            print(step // 2, cpu.inst_pointer.snapshot(),
                  cpu.data_pointer.snapshot(), cpu.ram.snapshot()[:3])

trace(">++>++++", 8)
trace("+++[->+<]", 18)
