from generate import BrainfuckGenerator, fill, copy

bf = BrainfuckGenerator()
src, dst = bf.alloc(), bf.alloc()
fill(bf, src, 3)
copy(bf, src, dst)
print(bf.code)
