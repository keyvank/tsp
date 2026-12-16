from circuit import Circuit, NTransistor, PTransistor

def Not(circuit, inp, out):
    circuit.add_component(PTransistor(inp, circuit.one(), out))
    circuit.add_component(NTransistor(inp, circuit.zero(), out))

c = Circuit()
for inp in [c.zero(), c.one()]:
    out = c.new_wire()
    Not(c, inp, out)
    c.stabilize()
    print(inp.get(), "->", out.get())
