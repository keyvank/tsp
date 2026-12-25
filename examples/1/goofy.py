from quantum import (QuantumState, zeros, identity, kronecker,
                     grover_oracle, hadamard_all, diffusion)

def goofy(x):
    a = x >> 2
    b = (x >> 1) & 1
    c = x & 1
    return 4 * (a ^ b) + 2 * (b ^ c) + (a & c)

def goofy_gate():
    gate = zeros(64, 64)
    for x in range(8):
        for y in range(8):
            before = 8 * x + y
            after = 8 * x + (y ^ goofy(x))
            gate[after][before] = 1
    return gate

def find_input(wanted):
    state = QuantumState(6)
    leave_alone = identity(8)
    gate = goofy_gate()
    mark = grover_oracle(wanted, 3)

    state.apply(kronecker(hadamard_all(3), leave_alone))
    state.apply(gate)
    state.apply(kronecker(leave_alone, mark))
    state.apply(gate)
    state.apply(kronecker(diffusion(3), leave_alone))
    return state


for wanted in [0b111, 0b010]:
    state = find_input(wanted)
    print([round(abs(a)**2, 5) for a in state.values[::8]])
