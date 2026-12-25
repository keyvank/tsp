import sys

code = '''
++++++++[>++++[>++>+++>+++>+<<<<-]>+>+>->>+[<]<-]>>.>
---.+++++++..+++.>>.<-.<.+++.------.--------.>>+.>++.
'''

memory = [0] * 30000
ptr = 0
pc = 0

def find_pairs(code):
    stack = []
    pairs = {}
    for i, c in enumerate(code):
        if c == "[":
            stack.append(i)
        elif c == "]":
            if not stack:
                raise ValueError("Missing [")
            j = stack.pop()
            pairs[i] = j
            pairs[j] = i
    if stack:
        raise ValueError("Missing ]")
    return pairs

if len(sys.argv) > 1:
    with open(sys.argv[1], encoding="utf-8") as file:
        code = file.read()

pairs = find_pairs(code)
while pc < len(code):
    if code[pc] == ">":
        ptr = (ptr + 1) % 30000
    elif code[pc] == "<":
        ptr = (ptr - 1) % 30000
    elif code[pc] == "+":
        memory[ptr] = (memory[ptr] + 1) % 256
    elif code[pc] == "-":
        memory[ptr] = (memory[ptr] - 1) % 256
    elif code[pc] == "[" and memory[ptr] == 0:
        pc = pairs[pc]
    elif code[pc] == "]" and memory[ptr] != 0:
        pc = pairs[pc]
    elif code[pc] == ".":
        sys.stdout.buffer.write(bytes([memory[ptr]]))
    elif code[pc] == ",":
        data = sys.stdin.buffer.read(1)
        memory[ptr] = data[0] if data else 255

    pc += 1

if "--cells" in sys.argv[2:]:
    print(memory[:8], file=sys.stderr)
