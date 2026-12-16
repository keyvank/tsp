import sys, struct

def get():
    data = sys.stdin.buffer.read(2)
    if not data:
        return None
    if len(data) != 2:
        raise ValueError("Incomplete last sample")
    return struct.unpack("<h", data)[0]

def put(x):
    sys.stdout.buffer.write(struct.pack("<h", round(x)))

while True:
    x = get()
    if x is None:
        break
    put(x)
    get()  # Skip one sample
