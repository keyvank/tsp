import sys
from brackets import find_pairs

bf = sys.stdin.read()
find_pairs(bf)
print('#include <stdio.h>')
print('int main(void) {')
print('unsigned char mem[30000] = {0};')
print('unsigned int ptr = 0;')

mapping = {
    '>': 'ptr = (ptr + 1) % 30000;',
    '<': 'ptr = (ptr + 29999) % 30000;',
    '+': 'mem[ptr]++;',
    '-': 'mem[ptr]--;',
    '[': 'while(mem[ptr]) {',
    ']': '}',
    '.': 'putchar(mem[ptr]);',
    ',': 'mem[ptr] = getchar();'
}

for ch in bf:
    if ch in mapping:
        print(mapping[ch])

print('}')
