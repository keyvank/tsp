class Pointer:
    def __init__(self, pos: int):
        self.pos = pos


class BrainfuckGenerator:
    def __init__(self):
        self.code = ""
        self.pos = 0
        self.allocated = set()

    def append(self, code):
        if "<" in code or ">" in code:
            raise ValueError("Use move instead!")
        self.code += code

    def alloc(self) -> Pointer:
        pos = 0
        while pos in self.allocated:
            pos += 1
        if pos >= 30000:
            raise MemoryError()
        self.allocated.add(pos)
        return Pointer(pos)

    def free(self, ptr: Pointer):
        self.allocated.remove(ptr.pos)

    def move(self, target: Pointer):
        if target.pos > self.pos:
            self.code += ">" * (target.pos - self.pos)
        else:
            self.code += "<" * (self.pos - target.pos)
        self.pos = target.pos

def zeroize(bf: BrainfuckGenerator, target: Pointer):
    bf.move(target)
    bf.append('[-]')


def fill(bf: BrainfuckGenerator, target: Pointer, val: int):
    if not 0 <= val <= 255:
        raise ValueError("Expected a byte")
    zeroize(bf, target)
    bf.move(target)
    bf.append('+' * val)

def copy(bf: BrainfuckGenerator, src: Pointer, dst: Pointer):
    if src.pos == dst.pos:
        return
    tmp = bf.alloc()
    zeroize(bf, tmp)
    zeroize(bf, dst)

    # Move src to tmp and dst
    bf.move(src)
    bf.append("[-")
    bf.move(tmp)
    bf.append("+")
    bf.move(dst)
    bf.append("+")
    bf.move(src)
    bf.append("]")

    # Move tmp to src
    bf.move(tmp)
    bf.append("[-")
    bf.move(src)
    bf.append("+")
    bf.move(tmp)
    bf.append("]")

    bf.free(tmp)

class For:
    def __init__(self, bf: BrainfuckGenerator,
                 i: Pointer, count: Pointer):
        self.bf = bf
        self.i = i
        self.count = count

    def __enter__(self):
        copy(self.bf, self.count, self.i)
        self.bf.move(self.i)
        self.bf.append('[')

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.bf.move(self.i)
        self.bf.append('-]')

if __name__ == "__main__":
    bf = BrainfuckGenerator()

    i = bf.alloc()
    cnt = bf.alloc()
    ascii_a = bf.alloc()

    fill(bf, ascii_a, 65)
    fill(bf, cnt, 5)
    with For(bf, i, cnt):
        bf.move(ascii_a)
        bf.append('.')

    print(bf.code)
