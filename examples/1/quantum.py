import math
import random


class QuantumState:
    def __init__(self, bits):
        self.bits = bits
        self.values = [0 + 0j] * (2**bits)
        self.values[0] = 1 + 0j

    def is_normalized(self):
        total = sum(abs(v) ** 2 for v in self.values)
        return math.isclose(total, 1)

    def apply(self, gate):
        if len(gate) != 2**self.bits:
            raise ValueError("Wrong number of rows!")
        res = []
        for row in gate:
            pairs = zip(row, self.values, strict=True)
            res.append(sum(a * b for a, b in pairs))
        self.values = res

    def draw(self):
        dice = random.random()
        accum = 0
        for i, p in enumerate(self.values):
            accum += abs(p) ** 2
            if dice < accum:
                s = bin(i)[2:]
                while len(s) < self.bits:
                    s = "0" + s
                return s
        raise Exception()

    def sample(self, times=1000):
        states = {}
        for _ in range(times):
            v = self.draw()
            if v not in states:
                states[v] = 0
            states[v] += 1
        return states

if __name__ == "__main__":
    s = QuantumState(3)
    print(s.sample(1000))  # {'000': 1000}

def not_gate():
    return [[0, 1], [1, 0]]


I = [[1, 0], [0, 1]]
h = 1 / math.sqrt(2)
HADAMARD = [[h, h], [h, -h]]

if __name__ == "__main__":
    s = QuantumState(1)
    s.apply(HADAMARD)
    print([round(abs(a) ** 2, 2) for a in s.values])
    s.apply(HADAMARD)
    print([round(abs(a) ** 2, 2) for a in s.values])

def cnot_gate():
    return [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]


def swap_gate():
    return [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]


CNOT = cnot_gate()
SWAP = swap_gate()

def kronecker(a, b):
    return [[val_a * val_b for val_a in row_a for val_b in row_b]
            for row_a in a
            for row_b in b]


def kron_all(mats):
    res = [[1]]
    for mat in mats:
        res = kronecker(res, mat)
    return res

def apply_single_bit_gate_at(gate, i, n):
    assert 0 <= i < n
    mats = [I] * n
    mats[i] = gate
    return kron_all(mats)

def apply_two_adjacent_bit_gate_at(gate, i, n):
    assert 0 <= i < n - 1
    mats = []
    skip = False
    for k in range(n):
        if skip:
            skip = False
            continue
        if k == i:
            mats.append(gate)
            skip = True
        else:
            mats.append(I)
    return kron_all(mats)

if __name__ == "__main__":
    pair = QuantumState(2)
    pair.apply(kronecker(HADAMARD, I))
    pair.apply(CNOT)
    print([round(a.real, 3) for a in pair.values])
    print(pair.sample())

    pair.apply(kronecker(HADAMARD, HADAMARD))
    print([round(abs(a)**2, 3) for a in pair.values])

def zeros(n, m):
    return [[0 for _ in range(m)] for _ in range(n)]

def identity(n):
    res = zeros(n, n)
    for i in range(n):
        res[i][i] = 1
    return res

def matmul(a, b):
    n, m, p = len(a), len(b), len(b[0])
    c = zeros(n, p)
    for i in range(n):
        for k in range(m):
            if a[i][k] != 0:
                for j in range(p):
                    c[i][j] += a[i][k] * b[k][j]
    return c

def apply_two_bit_gate_at(gate, i, j, n):
    assert 0 <= i < n and 0 <= j < n and i != j
    if i > j:
        i, j = j, i
        # Reverse the pins of the gate too!
        gate = matmul(SWAP, matmul(gate, SWAP))

    dim = 2**n

    # Step 1: swap j down to i+1
    U_swap = identity(dim)
    for k in range(j-1, i, -1):
        S = apply_two_adjacent_bit_gate_at(SWAP, k,  n)
        U_swap = matmul(S, U_swap)

    # Step 2: apply gate
    U_gate = apply_two_adjacent_bit_gate_at(gate, i, n)

    # Step 3: swap back
    U_unswap = identity(dim)
    for k in range(i+1, j):
        S = apply_two_adjacent_bit_gate_at(SWAP, k, n)
        U_unswap = matmul(S, U_unswap)

    return matmul(U_unswap, matmul(U_gate, U_swap))

# Create basis state |index>
def basis_state(index, num_qubits):
    state = [[0] for _ in range(2 ** num_qubits)]
    state[index][0] = 1
    return state

# Bit representation of a basis state
def basis_state_to_bitstring(state, num_qubits):
    active_index = None

    for i, amplitude in enumerate(state):
        if amplitude[0] == 1:
            if active_index is not None:
                raise Exception()
            active_index = i

    if active_index is None:
        raise Exception()

    return format(active_index, f'0{num_qubits}b')

if __name__ == "__main__":
    NUM_QUBITS = 3

    for i in range(8):
        before = basis_state(i, 3)
        print(basis_state_to_bitstring(before, NUM_QUBITS), '=>', end=" ")
        gate = apply_two_bit_gate_at(CNOT, 0, 2, NUM_QUBITS)
        after = matmul(gate, before)
        print(basis_state_to_bitstring(after, 3))

N = 10000

def search(f, desired_y):
    for x in range(N):
        if f(x) == desired_y:
            return x


def f(x):
    return (3 * x + 7) % N

if __name__ == "__main__":
    print(search(f, 22))  # 5

def hadamard_all(n):
    return kron_all([HADAMARD] * n)

def grover_oracle(target_index, n):
    dim = 2 ** n
    O = identity(dim)
    O[target_index][target_index] = -1
    return O

def diffusion(n):
    dim = 2 ** n
    D = [[2 / dim for _ in range(dim)] for _ in range(dim)]
    for i in range(dim):
        D[i][i] -= 1
    return D

def grover_search(oracle, n, rounds=1):
    qs = QuantumState(n)
    qs.apply(hadamard_all(n))
    for _ in range(rounds):
        qs.apply(oracle)
        qs.apply(diffusion(n))
    return qs

if __name__ == "__main__":
    NUM_QUBITS = 3
    TARGET = 5  # |101>

    oracle = grover_oracle(TARGET, NUM_QUBITS)
    qs = grover_search(oracle, NUM_QUBITS)

    print("Final amplitudes:")
    for i, v in enumerate(qs.values):
        print(format(i, f'0{NUM_QUBITS}b'), ":", round(v.real, 3))

    print("\nSampling:")
    random.seed(42)
    for answer, count in sorted(qs.sample(10000).items()):
        print(answer, count)
