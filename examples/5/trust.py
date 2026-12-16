import secrets

def xor(a, b):
    return bytes(x ^ y for x, y in zip(a, b, strict=True))

message = b"hello"
key = secrets.token_bytes(len(message))
ciphertext = xor(message, key)
print(xor(ciphertext, key))

import hashlib

def expand(k, n):
    result = b""
    while len(result) < n:
        result += hashlib.sha256(k + result).digest()
    return result[:n]

print(len(expand(b"hello", 1000)))

P = 2**256 - 2**32 - 977


def egcd(a, b):
    if a == 0:
        return (b, 0, 1)
    else:
        g, y, x = egcd(b % a, a)
        return (g, x - (b // a) * y, y)


def modinv(a):
    g, x, y = egcd(a, P)
    if g != 1:
        raise Exception("modular inverse does not exist")
    else:
        return x % P


class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def is_zero(self):
        return (self.x is None) and (self.y is None)

    def is_valid(self):
        if self.is_zero():
            return True
        return (0 <= self.x < P and 0 <= self.y < P
                and self.y**2 % P == (self.x**3 + 7) % P)

    def __neg__(self):
        if self.is_zero():
            return self
        return Point(self.x, -self.y % P)

    def __add__(self, other):
        if self.is_zero():
            return other
        elif other.is_zero():
            return self
        elif self.x == other.x and (self.y + other.y) % P == 0:
            return Point(None, None)

        if self.x == other.x and self.y == other.y:
            m = (3 * self.x * self.x) * modinv((2 * self.y) % P)
        else:
            m = (self.y - other.y) * modinv((self.x - other.x) % P)

        x = m * m - self.x - other.x
        return Point(
            x % P,
            (-(self.y + m * (x - self.x))) % P,
        )

    def __str__(self):
        if self.is_zero():
            return "Point(Inf)"
        else:
            return f"Point({self.x}, {self.y})"

    def __repr__(self):
        return str(self)

    def __eq__(self, other):
        return self.x == other.x and self.y == other.y

    def __rmul__(self, n):
        if n < 0:
            return (-n) * (-self)
        result = Point(None, None)
        p = self
        while n:
            if n % 2:
                result = result + p
            p = p + p
            n = n // 2
        return result


G = Point(
    int("79BE667EF9DCBBAC55A06295CE870B07"
        "029BFCDB2DCE28D959F2815B16F81798", 16),
    int("483ADA7726A3C4655DA4FBFC0E1108A8"
        "FD17B448A68554199C47D08FFB10D4B8", 16),
)

print((G + G) + G == G + (G + G))
print(13 * G == G + 4 * G + 8 * G)

N = int("FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE"
        "BAAEDCE6AF48A03BBFD25E8CD0364141", 16)

def random_number():
    return 1 + secrets.randbelow(N - 1)

def point_bytes(p):
    return p.x.to_bytes(32, "big") + p.y.to_bytes(32, "big")

def question(R, D, letter):
    data = point_bytes(R) + point_bytes(D) + letter
    return int.from_bytes(hashlib.sha256(data).digest(), "big") % N

def sign(d, letter):
    r = random_number()
    R = r * G
    e = question(R, d * G, letter)
    return R, (r + e * d) % N

def verify(D, letter, signature):
    R, s = signature
    if not 0 <= s < N:
        return False
    for p in (R, D):
        if p.is_zero() or not p.is_valid():
            return False
    e = question(R, D, letter)
    return s * G == R + e * D


d = random_number()
D = d * G
signature = sign(d, b"Give Bob 5 coins")
print(verify(D, b"Give Bob 5 coins", signature))
print(verify(D, b"Give Bob 6 coins", signature))

import hashlib


def h(inp):
    return int.from_bytes(hashlib.sha256(inp).digest(), "little")


NUM_VALUES = 1 << 256
THRESHOLD = NUM_VALUES // 1000000

MY_EMAIL = b"Hey, I'm not trying to spam you! :)"

i = 0
while True:
    if h(MY_EMAIL + i.to_bytes(8, "little")) < THRESHOLD:
        print("Nonce:", i)
        break
    i += 1

THRESHOLD = NUM_VALUES // 100000

def is_valid_block(block: bytes):
    return h(block) < THRESHOLD

def mine(block: bytes):
    nonce = 0
    while True:
        if is_valid_block(block + nonce.to_bytes(8, "little")):
            return nonce.to_bytes(8, "little")
        nonce += 1

block_1 = "Alice sent Bob 1 BTC, Charlie sent David 2 BTC".encode()
nonce_1 = (88356).to_bytes(8, "little")  # mine(block_1)
block_1_hash = h(block_1 + nonce_1)
if block_1_hash >= THRESHOLD:
    print("Block 1 invalid!")

block_2 = (f"Previous hash: {block_1_hash}, "
           "David sent Alice 0.5 BTC"
           ", Edward sent Charlie 0.2 BTC").encode()
nonce_2 = (275643).to_bytes(8, "little")  # mine(block_2)
block_2_hash = h(block_2 + nonce_2)
if block_2_hash >= THRESHOLD:
    print("Block 2 invalid!")

block_3 = f"Previous hash: {block_2_hash}, Nothing happened!".encode()
nonce_3 = (65352).to_bytes(8, "little")  # mine(block_3)
block_3_hash = h(block_3 + nonce_3)
if block_3_hash >= THRESHOLD:
    print("Block 3 invalid!")

def apply_block(balances, payments):
    new = balances.copy()
    for sender, receiver, amount in payments:
        if amount <= 0 or new.get(sender, 0) < amount:
            raise ValueError("Invalid payment")
        new[sender] -= amount
        new[receiver] = new.get(receiver, 0) + amount
    return new


balances = {"Alice": 5, "Bob": 5, "Charlie": 5}
old = balances
balances = apply_block(balances, [("Charlie", "Alice", 3)])
print(balances)
balances = old
balances = apply_block(balances, [("Charlie", "Bob", 3)])
print(balances)

def change(book, payments):
    before = {}
    try:
        for sender, receiver, amount in payments:
            if amount <= 0 or book.get(sender, 0) < amount:
                raise ValueError("Invalid payment")
            for name in (sender, receiver):
                if name not in before:
                    before[name] = book.get(name)
            book[sender] -= amount
            book[receiver] = book.get(receiver, 0) + amount
    except ValueError:
        undo(book, before)
        raise
    return before

def undo(book, before):
    for name, value in before.items():
        if value is None:
            del book[name]
        else:
            book[name] = value

book = old.copy()
log = change(book, [("Charlie", "Alice", 3), ("Alice", "David", 1)])
print(log)
undo(book, log)
assert book == old

import hashlib


def memory_consuming_hash(x):
    farm = [x]
    for i in range(100000):
        farm.append(hashlib.sha256(farm[-1]).digest())
    data = b''.join(reversed(farm))
    return hashlib.sha256(data).digest()


print(memory_consuming_hash(b"123"))

import hashlib, secrets

def leaf(guess, salt):
    data = b"L" + guess.to_bytes(2, "big") + salt
    return hashlib.sha256(data).digest()

def parent(left, right):
    return hashlib.sha256(b"P" + left + right).digest()

guesses = [17, 91, 42, 301]
salts = [secrets.token_bytes(16) for i in range(4)]
a, b, c, d = [leaf(x, s) for x, s in zip(guesses, salts)]
root = parent(parent(a, b), parent(c, d))

# The only things you send me for this position
my_salt = salts[2]
neighbor = d
other_half = parent(a, b)

# My calculations
my_leaf = leaf(42, my_salt)
right_half = parent(my_leaf, neighbor)
print(parent(other_half, right_half) == root)

p, q = 11, 13
m = p * q
phi = (p - 1) * (q - 1)
e = 7
g, x, y = egcd(e, phi)
assert g == 1
d = x % phi
print(m, e, d)

a = 42
A = pow(a, e, m)
print(A, pow(A, d, m))

p, g = 23, 5
a, b = 6, 15
alice = pow(g, a, p)
bob = pow(g, b, p)
print(alice, bob)
print(pow(bob, a, p), pow(alice, b, p))

def column(values, x):
    a, b, c = values
    half = 10  # 2 * 10 = 1 modulo 19
    first = a * (x - 2) * (x - 3) * half
    second = -b * (x - 1) * (x - 3)
    third = c * (x - 1) * (x - 2) * half
    return (first + second + third) % 19


def difference(a, b, c, x):
    left = column([a, b, a], x)
    right = column([1 - a, 1 - b, b], x)
    result = column([0, 0, c], x)
    return (left * right - result) % 19


for c in [0, 1]:
    print([difference(1, 0, c, i) for i in [1, 2, 3, 4]])

def imaginary_conversation(D):
    e = secrets.randbelow(N)
    s = secrets.randbelow(N)
    R = s * G + (-(e * D))
    return R, e, s

R, e, s = imaginary_conversation(D)
print(s * G == R + e * D)

# A point with x coordinate 1, i.e. y squared is 8.
H = Point(1, pow(8, (P + 1) // 4, P))
assert H.is_valid()

def rand():
    return secrets.randbelow(N)

def envelope(x, r):
    return x * G + r * H

def begin(x, r, s, t, Y):
    u = (t - x * s) % N
    i, j, k = rand(), rand(), rand()
    first = i * G + j * H
    second = i * Y + k * H

    def answer(e):
        return (i + e*x) % N, (j + e*r) % N, (k + e*u) % N

    return (first, second), answer

def check_product(X, Y, Z, points, e, answers):
    first, second = points
    a, b, c = answers
    return (a * G + b * H == first + e * X and
            a * Y + c * H == second + e * Z)

# My side of the table
x, y = 1, 0
r, s = rand(), rand()
X, Y = envelope(x, r), envelope(y, s)
z = x * y

p1, f1 = begin(x, r, -r, 0, G + (-X))
p2, f2 = begin(y, s, -s, 0, G + (-Y))
p3, f3 = begin(x, r, s, 0, Y)

# You have received X, Y, z, p1, p2 and p3
e = rand()  # Your question

# My answers
a1, a2, a3 = f1(e), f2(e), f3(e)

# Your side of the table
zero = 0 * G
assert z in (0, 1)
print(check_product(X, G + (-X), zero, p1, e, a1))
print(check_product(Y, G + (-Y), zero, p2, e, a2))
print(check_product(X, Y, z * G, p3, e, a3))
