#import "style.typ": plate, trail, lab, finale

= Companion projects <projects>

Each workshop picks up a question from the book. Open the corresponding folder under `examples`, keep its files together and run `python3` followed by the filename. The #link("https://github.com/keyvank/tsp/tree/main/examples")[example guide] gives the commands, dependencies and expected results.

== Folder 1 · Compute! <projects-compute>

#trail(1, "compute")[Back to the chapter]

== Can we dispense with the transistors? <direct-not>

Try `python3 not.py` in `examples/1`. It uses the wire from #trail(1, "pipes-of-electrons")[our simulator]. Predict the output for an undriven input before you try it.

There are two ways to simulate gates in our software. We can either implement them using plain Python code as primitive components, similar to transistors, or we can construct them as a circuit of transistors. The following is an example of a NOT gate implemented using the first approach:

```python
class Not:
    def __init__(self, wire_in, wire_out):
        self.wire_in = wire_in
        self.wire_out = wire_out

    def update(self):
        v = self.wire_in.get()
        if v == FREE or v == UNK:
            return self.wire_out.put(self, UNK)
        elif v == ZERO:
            return self.wire_out.put(self, ONE)
        elif v == ONE:
            return self.wire_out.put(self, ZERO)
```

We can also test our implementation:

```python
if __name__ == '__main__':
    inp = Circuit().zero()
    out = Wire()
    gate = Not(inp, out)
    gate.update()
    print(out.get())
```

== How short is a clock pulse? <edge-pulse>

A straightforward idea for solving the problem is to make the time the clock stays high short enough to resemble a pulse---just long enough to let the circuit transition to its next state, but not so long that it starts looping and becomes unstable. One way to create such pulses is by passing a typical clock signal through an edge detector. An edge detector is an electronic circuit that can recognize sharp changes in a signal.

So, how can we build an edge detector? There's an interesting twist in the real world that we can exploit: because logic gates have propagation delays, unusual behaviors---known as hazards---can occur. These are brief, unintended outputs caused by timing mismatches in signal changes.

Consider this example circuit:

#plate("edgedetector.svg", 80%)[An AND gate where one of the inputs is routed through three NOTs]

When the input is 0, the last NOT gate outputs 1. Now, when the input switches to 1, the wire that goes directly to the AND gate receives 1 immediately. However, the wire that goes through the three NOT gates takes a brief moment to reflect the change, still holding 1 for a short time before it becomes 0. During that brief moment, both inputs of the AND gate are 1, causing it to produce a short high output---a glitch or pulse.

By closely observing the behavior of this circuit, we can see that it effectively converts a clock signal into a train of ultra-short pulses. If we connect this component to the enable pin of a latch, the latch can update during a very short period after the rising edge of the clock signal. What we would like to have is a component that captures a value right at the edge, a *_flip-flop_*.

Unfortunately, our digital circuit simulator is not a perfect representation of the real world. Since it doesn't account for gate delays, we can't build edge detectors as we discussed earlier. Even if we could, it wouldn't be a very clean solution for someone like me, who tends to be a bit paranoid. Just imagine if one of those pulses happens to be shorter or longer than expected---it could break the entire computation!

== Moving, copying and clearing bytes <tape>

Use the #trail(1, "a-playground")[interpreter]. Try `python3 interpreter.py brainfuck/copy.bf --cells`. Can you get two threes without leaving a third one on the tape?

Nothing explains the language better than a few examples:

*_Storing a value in a memory cell_*

Setting the value of different slots is quite easy. You just have to navigate to the target cell using the `<>` instructions, and then repeat `+` as many times as needed. For example, the following code sets the first memory cell to 5 and the second memory cell to 7:

```
+++++       (set cell #0 to 5)
> +++++++   (move to cell #1 and set it to 7)
```

*_Moving a value from one cell to another_*

The values you'll be working with in your program are not always static. Sometimes, you'll want to move an existing value from one memory cell to another. That's where the loop instructions `[]` come in handy. The code below simply decrements the source cell and increments the target cell as long as the source cell is above zero, effectively zeroing out the source cell and incrementing the target cell by the same amount:

```
+++         (set cell #0 to 3)
[->+<]      (move the value from cell #0 to cell #1)
```

*_Copying a value from one cell to another_*

The fact that the move operation will wipe out the source cell is sometimes inconvenient. What if you want to copy a value while preserving the original value of the source cell? This is typically done by decrementing the source cell while incrementing both the target cell and a *_temporary_* memory cell. You then move the value from the temporary cell back into the source cell, restoring its original value. The code would look like this (we are copying cell \#0 to cell \#1, using cell \#2 as temporary storage):

```
+++         (set cell #0 to 3)
[->+>+<<]   (move the value in cell #0 to both cell #1 and #2)
>> [-<<+>>] (move the value in cell #2 back to cell #0)
```

*_Adding two cells together_*

Now, an important point when moving or copying values is that the target cell is not necessarily zero. In this case, you are effectively adding two numbers together. (Voila! The first useful case of Brainfuck!):

```
+++         (set cell #0 to 3)
> ++++ <    (set cell #1 to 4 and go back to cell #0)
[->+<]      (move the value from cell #0 to cell #1)
```

*_Zeroing out a cell_*

So, what if you want to ignore the current value of the target cell and ensure it holds exactly the value from the source cell? Easy! Just clear out the target cell before performing the move. Clearing a cell is as simple as using a loop with a decrement instruction: `[-]`

```
+++         (set cell #0 to 3)
> ++++ <    (assume the target cell is not zero)
> [-] <     (clear out the target cell)
[->+<]      (perform the move operation)
```

== From eight commands to C <transpiler>

If you'd like to run a Brainfuck program faster, it's worth noting that Brainfuck can be directly transpiled to C. You only need to initialize a few variables and then perform the following substitutions:

```clike
unsigned char mem[30000] = {0};
unsigned int ptr = 0;
```

#table(
    columns: 2,
    table.header([Instruction], [Equivalent C code],),
    [`>`], [`ptr = (ptr + 1) % 30000;`],
    [`<`], [`ptr = (ptr + 29999) % 30000;`],
    [`+`], [`mem[ptr]++;`],
    [`-`], [`mem[ptr]--;`],
    [`.`], [`putchar(mem[ptr]);`],
    [`,`], [`mem[ptr] = getchar();`],
    [`[`], [`while(mem[ptr]) {`],
    [`]`], [`}`],
)

We'll assume 8-bit `unsigned char`, byte streams and a `getchar` returning −1 at end of file, which becomes 255 in our cell. Save `find_pairs` by itself in `brackets.py` so that we can complain about unmatched brackets before generating C. Here is `bf2c.py`:

```python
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
```

To use this tool for running your Brainfuck programs:

+ Write your Brainfuck program in a file called `main.bf`.
+ Transpile it to C: `python3 bf2c.py < main.bf > main.c`
+ Compile the C program: `gcc main.c`
+ Run the program: `./a.out`

=== Hello Brainfuck! <hello-brainfuck>

Printing a string is one of the first things people do when learning a new programming language. Surprisingly, printing text isn't that straightforward in an esoteric language like Brainfuck. Since a Brainfuck program's inputs and outputs are bytes, let's use an encoding in which each character fits in a single byte (E.g. the 7-bit ASCII).

The instruction `.` is responsible for outputting bytes, and it prints the byte stored in the memory cell that the program is currently pointing to. Therefore, we somehow need to place the desired ASCII value in that memory cell before printing it.

A naïve approach would require many `+` instructions to increment the current memory cell until it reaches the ASCII value of the desired character. For example, we would need 72 `+` instructions to print the character `H`.

However, there are ways to optimize this process. Once the value 72 is already in memory, we don't need to add 69 `+` instructions in another memory cell to print the next letter, `E`. Instead, we can simply subtract 3 from the current value (since 72-3=69) and print again.

Using this idea, we can write a Brainfuck program that prints "HELLO WORLD" in roughly 160 instructions:

```
+++++++++++++++++++++++++++++++++++
+++++++++++++++++++++++++++++++++++
++.---.+++++++..+++.                ; Print 'HELLO'

>++++++++++++++++++++++++++++++++.< ; Print ' '

++++++++.--------.+++.------.------
--.                                 ; Print 'WORLD'
```

Printing the space character (ASCII code 32) required a large jump in value, so we chose to generate it in a separate memory cell. To do this, we moved the cursor to the next cell, incremented it 32 times, printed it, and then moved the cursor back to its original position.

From now on, instead of jumping to different memory locations using the `<>` instructions directly, we will improve readability by assigning names to memory locations. When we want to move to a different memory cell, we will simply refer to it by its name.

For example, imagine that we have named the memory cells of our machine like this:

```
0 1 2 3 4 5 6 7 8 9 ...
    A     B   C
```

Imagine we want to add the values in memory locations B and C to A. Assuming we are currently at the 0th memory cell, we can write the code like this:

```
>>>>>[-<<<+>>>]>>[-<<<<<+>>>>>]
```

As humans, it would be very difficult to analyze what is happening in this code. We can make it significantly more readable by expressing it like this:

```
B[-A+B]C[-A+C]
```

Don't try running this one yet! Our interpreter will simply ignore `A`, `B` and `C`. They are abbreviations for the `>`s and `<`s it takes to get from wherever we are to the respective memory cells. Look how much easier it gets when you describe a Brainfuck algorithm using this representation (Assuming `B` and our temporary cell `T` are initially zero):

Moving from A to B: `A[-B+A]`

Copying from A to B: `A[-B+T+A]T[-A+T]A`

We can actually write a compiler that handles all these names and memory management for us, making our lives much easier!

== A program that writes programs <generator>

In `examples/1`, run `python3 generate.py > letters.bf`, then `python3 interpreter.py letters.bf`. Look for five copies of the letter `A`. Can you make the interpreter print nothing by changing just one number?

I want to write `B[-A+B]C[-A+C]` and let Python count the arrows. Let's make a library that writes Brainfuck programs for us.

In this framework, the modules of our Brainfuck application will live inside Python functions. Each function will accept a `BrainfuckGenerator` class as its first argument, while the other inputs and outputs of the module will be memory locations (Pointers).

The generator class will provide an append method, allowing modules to emit raw Brainfuck code into the generator. In addition, it would be useful for the generator class to include memory management functionality, enabling users to allocate and free memory cells when needed. This way, users won't have to worry about accidentally using memory cells that are already in use by other modules, and can instead focus on the application's logic.

Here is an example of what this might look like:

```python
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
```

Our Brainfuck code generator helps us keep track of the memory locations used by different modules in our Brainfuck programs and prevents conflicts. The generator does not allow you to move to different memory locations manually; instead, you must use the `move` function. This function keeps track of the current location of the data pointer and generates the necessary `<` or `>` instructions whenever the pointer needs to move.

The `alloc` function finds the first unused memory location and marks it as allocated. The `free` function allows the user to release a memory cell again by removing its flag from the `self.allocated` set. Notice that `free` doesn't generate a single Brainfuck instruction! So don't assume that the next time you allocate that cell, its value will be zero.

Don't use a pointer after freeing it. And here is a more subtle bug. If we enter a loop at A, move to B and close the loop there, our generator now thinks we are at B. But what if A was zero and we skipped the entire loop?! In the modules we're going to write, we'll always return to the opening cell before writing `]`.

Great! Now let's implement some modules. We'll start with simple ones: a module that zeroes out a memory cell by moving to it and decrementing it until it reaches 0 (`zeroize`), and a module for placing a fixed number into a memory cell (`fill`). The `fill` module will make use of the `zeroize` module.

```python
def zeroize(bf: BrainfuckGenerator, target: Pointer):
    bf.move(target)
    bf.append('[-]')


def fill(bf: BrainfuckGenerator, target: Pointer, val: int):
    if not 0 <= val <= 255:
        raise ValueError("Expected a byte")
    zeroize(bf, target)
    bf.move(target)
    bf.append('+' * val)
```

A more complicated example is the `copy` operation. As you know, we need a third memory cell in order to copy a value from a source cell to a destination cell. We will use the `alloc` function to find an unused cell, and once we are finished with it, we will `free` it so that other modules can use it later.

```python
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


bf = BrainfuckGenerator()
src, dst = bf.alloc(), bf.alloc()
fill(bf, src, 3)
copy(bf, src, dst)
print(bf.code)
```

We can even take advantage of Python's `with` statement to implement a loop. Give it a separate counter `i` and don't modify that cell inside the body. `__enter__` and `__exit__` run just once each. Who is going to repeat the instructions in between?!

```python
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
```

Now add the #trail(1, "befriending-complexity")[five-letter experiment].

=== A ray tracer in Brainfuck? <an-art-project>

I have always dreamed of writing something extraordinarily complicated using the Brainfuck language. When a computer scientist says you can absolutely do any type of computation using Brainfuck, it really means something, but you won't believe it unless you see it in action. That's why I was thinking of writing something as complicated as a 3D renderer using this language, and calling it an art project. Because, it really is art! Just imagine how a bunch of `<>[]+-.` characters can, in theory, be used to generate a photo-realistic render of a 3D scene! (Of course, if we want to run it on the stupidly simple processor we created in previous sections, we'll have to do something about the `[` instruction and those 256 bytes of memory first!)

I did really start writing a ray-tracer for this language, named it BFRT (Brainfuck Ray Tracer) but never finished it. It is extremely difficult to be honest, especially if you lose passion along the way, but indeed possible. But maybe you are more brave than me and can finish what I started, and if you really do it, your work is truly a masterpiece that will amaze a lot of programmers! If you don't have any idea what a ray-tracer is and how it works, don't worry, we'll discuss it in chapter 3. But don't forget to get back to this section and give a second thought on trying this challenge!

Here are some of my findings in this journey:

- You are not alone, a lot of people have tried implementing complicated stuff using Brainfuck. Some of those insane people have even created an algorithm library for this language, so that you don't have to think about things like how to calculate equality of two memory cells as a boolean, or how to implement something like an if block, and prevent you from reinventing the wheel. Just search for "Brainfuck algorithms" and you'll find those!
- And what about fractions? I decided to use *_fixed-point_* numbers. Imagine I owe you 12.34 dollars. I'll store 1234 cents. Addition hasn't changed at all! Now multiply 12.34 by 56.78. `1234 * 5678` gives us 7006652, but we have multiplied by 100 *twice*. To go back to hundredths we divide by 100 once, keeping the integer part. We get 70066, i.e. 700.66 instead of 700.6652. Even the shortened answer doesn't fit in two bytes! The intermediate product needs three. If we had chosen 256 instead of 100 as our scale, the division would simply throw away the lowest byte. And if you're still not satisfied, nothing prevents you from trying to implement IEEE 754 floating-point arithmetic in Brainfuck. Good luck!
- In order to implement division, look for algorithms that will allow you to calculate reciprocals. This way, division will become a multiplication: $a \/ b = a times \( 1 \/ b \)$.
- After having the basic arithmetic operations, the only remaining math operation that you will need in order to render a simple scene made of spheres is the square-root calculation.
- Try writing unit tests for each operation you'll implement. Since Brainfuck programs are massive chunks of random-looking characters, it becomes very important to handle complexity and keep your system maintainable. Specially, make sure your arithmetic operations all work as expected.

Now even if you successfully implement a working ray-tracer in Brainfuck, it may actually take an entire year (Or even more!) to render a single frame of a very simple scene with a small resolution, practically useless. But that's not the point. The point is that you've proven to yourself that you are able to build whatever you want in an insanely limited environment like Brainfuck. And the journey will give you complexity-management skills and a mindset that is beneficial for you as an engineer.

== How do I push 84 bits through one pin? <fpga-serial>

Use the settings from the #trail(1, "fpga-experiment")[repaired adder] in `fpga.py`.

I put a 1 on DIN, the serial data input of our FPGA, and leave it there. Did I just send you a single 1 or a million of them? You can't tell! That's what the other wire is for. In our design, every time the configuration clock CCLK goes from low to high, you take *one* bit. I'll keep DIN steady for a little while on either side of that edge.

Remember how we connected the #trail(1, "when-you-hate-wires")[pixels of our imaginary screen]? Let's try the same trick with just the four configuration bits for R and J. Connect the output Q of each flip-flop to the data input D of the next one. Give them all the *same* clock. There's our *_shift register_*. Start with four zeros and keep the output drivers of the chip disabled.

#plate("fpga-shift.svg", 100%)[Above, the four cells after the last pulse. Below, read time from left to right. Each dot on DIN is a sample taken on a rising edge of CCLK. The four little boxes under each pulse show the contents just afterwards. Follow the first 1 in its double frame.]

Put a 1 on DIN and give me a pulse. We have `1000`. Put a 0 there and give me another pulse. Why do we get `0100` instead of `0000`? The second guy copied the *old* 1 from the first guy at the very instant the first guy sampled the 0. Now hold DIN high for two pulses. Cover the last two answers in the drawing. What do you get?

`1010`, then `1101`. Stop the clock. Follow the wires going up. The first two cells give R its `11`, one bit for each multiplexer. The last two give J its `01`. We fed the bits in *serially*, but all four are available *in parallel*. Which bit had to travel the farthest? The one on the right. That's why I sent `1011`, not `1101`.

Now exchange the first two bits on DIN. We send `0111` and end up with `1110`. Split that down the middle. R gets `11` and J gets `10`. With A, B, K set to `110`, which lamp goes out? There's the middle picture again, and we didn't touch a single wire!

Now put the 80 cells of our five LUTs *between* DIN and those four flip-flops. From left to right put the words in the order of `config`, each with its most significant bit on the left. Where are the four bits we just sent after four pulses? In the first LUT! We need another 80 pushes to get them to R and J.

#plate("fpga-bitstream.svg", 100%)[The same 84 cells after 4, 44 and 84 pulses. A filled cell holds 1. Follow the frame around `1101`. When it reaches the far end, the other five groups of cells hold the truth tables. The arrows below show where their answers go.]

Read the bottom row from right to left, including all the zeros. There's our *_bitstream_*, in the order we have to send it. First J, then R, then the OR gate in L8. Its word is `0xEEEE`. Each E is `1110`, so the next four bits on DIN are `0111`, starting with the answer at address 0. What if we'd started with 84 ones in the chain? How many of those original ones could possibly survive the last pulse?

Once the settings have settled, enable the output drivers. Leave CCLK alone and flip A. The 16 cells of the first LUT still hold `0x6666`. A and B choose which of those cells we read. How many configuration pulses did that addition cost us? Zero!

I made up the order of the cells and the format of those 84 bits. A real FPGA might read a bitstream from flash memory at power-up and use a controller to write whole groups of configuration cells at a time. The chip's documentation tells you how to load it.

== A copper trace in Gerber <gerber>

The #trail(1, "lets-talk-in-gerber")[two pads] are in `wire.py`. Try `python3 wire.py > tmp.gbr`.

In Gerber, `MOMM` selects millimeters. The `26` in the format gives each coordinate two integer digits and six fractional ones. We'll use a 1.5 mm round pen for the two pads (`D100`) and a 0.3 mm pen for the trace (`D101`). Can you spot the change of pen?

```python
def coordinate(x, y):
    a = round(x * 1000000)
    b = round(y * 1000000)
    return f"X{a}Y{b}"


def draw_wire(a, b):
    print("D100*")
    print(coordinate(*a) + "D03*")
    print(coordinate(*b) + "D03*")
    print("D101*")
    print(coordinate(*a) + "D02*")
    print(coordinate(*b) + "D01*")


print("%FSLAX26Y26*%")
print("%MOMM*%")
print("%ADD100C,1.5*%")
print("%ADD101C,0.3*%")
print("G01*")
draw_wire((2, 3), (12, 3))
print("M02*")
```

Redirect the output of this program to a file named `tmp.gbr` and open it with a Gerber viewer. We put two big dots on the board for the pins of our gates, picked a thinner pen, moved it to the first dot without drawing anything (`D02`) and dragged it on a straight line to the second dot (`D01`).

`D03` stamps a pad without dragging the pen. `M02` ends the drawing.

See Ucamco’s #link("https://www.ucamco.com/en/gerber/downloads")[Gerber Layer Format Specification].

== Wiring more than two qubits <quantum-wiring>

Start with the gates from #trail(1, "bell-pair")[our pair of qubits]. Run `python3 quantum.py` in `examples/1`. After the wiring test, try the search in the same file. Then run `python3 goofy.py` beside it. What changes if two answers fit?

Here is a Python implementation. We'll number the qubits starting from the leftmost bit of the printed string, calling it qubit 0:

```python
def apply_single_bit_gate_at(gate, i, n):
    assert 0 <= i < n
    mats = [I] * n
    mats[i] = gate
    return kron_all(mats)
```

Now, some of our quantum gates (E.g. CNOT and SWAP) accept two qubits. So we'll also need a function to extend those 4×4 matrices to $2^n$ by $2^n$ ones. This one assumes you want to apply the gate on two adjacent qubits `i` and `i+1`:

```python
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
```

=== Moving a qubit out of the way <moving-a-qubit>

What if we want to apply a 2-qubit gate on qubits of the state that are not necessarily adjacent? Remember the SWAP gate? You can somehow _move_ the qubit to the correct location by repeatedly swapping it with its neighbor, slowly shifting it to the left until the two desired qubits get adjacent, and then apply your gate using the `apply_two_adjacent_bit_gate_at` function, and then put the moved qubit back in its original location by swapping in reverse. This is what the implementation will look like:

*Optional wiring exercise.* Follow the swaps for one pair, then use the assembled `examples/1/quantum.py` if you'd like to skip the general indexing code. Check that the other qubits end up where they started.

```python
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
```

Notice I introduced some matrix helper functions which can be used for generating zero and identity matrices. Also, since we want a single gate matrix returned by the `apply_two_bit_gate_at` function, we are combining all of the needed matrix operations together using a matrix-multiplication function `matmul`.

In order to test our quantum circuits, we will add two helper functions. The first, `basis_state`, creates basis states from their numerical representation (e.g., `index = 6` corresponds to $\| 110 ⟩$). The second function converts a basis state into a bit string (e.g., given the column vector `[[0],[0],[1],[0],[0],[0],[0],[0]]`, it returns `"010"` for a 3-qubit system).

Why all the extra brackets? `QuantumState.apply` knew that the second argument of the multiplication was a vector. Our `matmul` expects two matrices, so we'll give it a matrix with a single column!

We will then create basis states, pass them through our quantum circuit, and convert the resulting state back into a bit string. This little trick works for our CNOT example, since we know we'll get a basis state back. Don't try it with the Hadamard gate!

```python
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
```

Here we will assume all eight basis-states of a 3-bit quantum state are fed into a circuit that applies CNOT on qubit 0 and 2 of the state. We will then print the binary representations of the before/after states to see if a CNOT is indeed being applied.

```python
NUM_QUBITS = 3

for i in range(8):
    before = basis_state(i, 3)
    print(basis_state_to_bitstring(before, NUM_QUBITS), '=>', end=" ")
    gate = apply_two_bit_gate_at(CNOT, 0, 2, NUM_QUBITS)
    after = matmul(gate, before)
    print(basis_state_to_bitstring(after, 3))
```

Here is the output of the code:

```
000 => 000
001 => 001
010 => 010
011 => 011
100 => 101
101 => 100
110 => 111
111 => 110
```

As you can see, the first 4 states are intact, because the MSB qubit (Which is the control qubit) is zero, which means a NOT operation should not be applied on the LSB qubit. The last 4 states are clearly showing a qubit-flip in their LSB qubit since the control qubit is 1. This shows our primitive functions are working correctly.

=== Grover's algorithm <grovers-algorithm>

Here is a cool quantum computer algorithm that lets you find an input to a function that gives out a specific output using only $O \( sqrt(N) \)$ calls to the function. Imagine we have N possible inputs, only one of them gives us the desired output and we have absolutely no clue which one it is. Normally we'll have to run the function around N/2 times on average. Something like this:

```python
N = 10000

def search(f, desired_y):
    for x in range(N):
        if f(x) == desired_y:
            return x


def f(x):
    return (3 * x + 7) % N


print(search(f, 22))  # 5
```

Of course you can cheat by looking at the definition of `f` and figuring out the answer yourself. Now assume I don't show you the code and only allow you to call the function. What if I tell you, you can find that `x` with a good probability using only around 100 calls to a quantum version of the function? That's what Grover's algorithm is all about: brute-forcing a function with significantly fewer function runs. I mean how is that possible? Well, it's like allowing other computers in parallel universes to do that search for you. But that's not a real scientific explanation! Here is a better analogy:

Imagine you have a set of tuning forks with different frequencies. You want to find the one with frequency $f$. One way to find your desired fork is to just take them one by one, strike them, and see if they make the desired sound. That's an $O \( N \)$ algorithm. Now a smarter approach would be to stand beside those forks, and generate a sound of frequency $f$. Now, the fork with the same frequency will start resonating. You didn't even need to strike any of them, the "answer" just popped up in your face. All you needed was shouting the frequency, and the fork just revealed itself.

Now, in Grover's algorithm too, we want the amplitude of one of the possible answers to get bigger than the rest of them. Let's play with 3 qubits, giving us 8 possible answers. The first step is to apply a Hadamard gate on every single qubit. This way all 8 answers will have the very same amplitude, $1 \/ sqrt(8)$. Let's call this number $a$.

Now imagine somebody gives us a gate that does a very useless thing. It multiplies the amplitude of the correct answer by −1 and leaves the other ones untouched! It's called an *_oracle_*. If we try to measure the state at this point, what is the probability of seeing the correct answer? Still $1 / 8$, since $\( - a \)^2 = a^2$!

Here is the trick. Calculate the average of all the amplitudes. We have seven $a$s and one $- a$, so the average is $6 a \/ 8$. Now mirror every single number around this average. I.e. if a number is 2 units below the average, put it 2 units above the average and vice versa. The formula is simply $x_("new") = 2 times "average" - x$.

What happens to our poor negative number? It becomes $2.5 a$, while all the others become $0.5 a$! And we didn't even have to know which one was negative to perform this operation! Look at the `diffusion` matrix below. Every row calculates twice the average, and subtracts one of the original numbers from it.

In the following code, we'll pretend we are also the guy who built the oracle, so we'll give it the answer ourselves. In a real problem, it's the calculation of `f(x) == desired_y` that tells the oracle when to change the sign.

```python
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
```

Output:

```
Final amplitudes:
000 : 0.177
001 : 0.177
010 : 0.177
011 : 0.177
100 : 0.177
101 : 0.884
110 : 0.177
111 : 0.177

Sampling:
000 286
001 285
010 346
011 338
100 339
101 7775
110 307
111 324
```

We went from a probability of 12.5% to $\( 2.5 a \)^2 = 25 \/ 32$, or around 78%, by asking the oracle only once! (I fixed the random seed so that you can reproduce the experiment.) Try passing `rounds=2` and then `rounds=3`. The probabilities are $121 / 128$ and then $169 / 512$. Surprisingly, doing it too many times makes things worse! For a single answer among a large number of possibilities, we need around $pi / 4 sqrt(N)$ iterations. Of course, each of our dense matrices has $4^n$ entries for $n$ qubits. We're counting questions to a ready-made oracle, not the work of building it, and simulating all those huge matrices on our regular computer is much more expensive than simply calling `search`!

=== The Goofy hash <goofy-hash>

OK, now you might say, now what?! If you're like me, you're probably not satisfied yet. We did all these experiments and even simulated a quantum computer. But when I asked the poor thing to find 5, what was the first thing I did? I told it the answer!

I wanted a “simple” practical example of how you could use the whole quantum computing idea to break unbreakable things. I decided to go for hash functions, since as a programmer you're probably already familiar with them, and we can describe one using a few logic gates.

Let me introduce you to the *_Goofy hash_*, my made-up hash function which gets 3 bits as input and outputs 3 bits. Call the input wires `a`, `b` and `c`, starting from the left. Connect `a` and `b` to an XOR gate, `b` and `c` to another XOR gate, and `a` and `c` to an AND gate. That's it!

```python
def goofy(x):
    a = x >> 2
    b = (x >> 1) & 1
    c = x & 1
    return 4 * (a ^ b) + 2 * (b ^ c) + (a & c)
```

The multiplications by 4 and 2 just put the wires in their respective positions. Now, I have a piece of paper with `111` written on it. It's the output of `goofy`. What did I feed it? An input giving us this particular output is called a *_preimage_*.

Let's turn `goofy` into a quantum gate. Can we simply replace `x` with `goofy(x)`? Try `001` and `110`. Both give us `010`! If I run the gate backwards, which one should I get?! We have to be able to undo a quantum gate.

Here's a very simple solution. Give me three more wires, `y`. I'll leave `x` alone and XOR the hash into `y`. Do it a second time and you'll get the original `y` back, whatever it was! Our six wires are arranged as `xxxyyy`, so the index of a state is `8*x + y`.

```python
def goofy_gate():
    gate = zeros(64, 64)
    for x in range(8):
        for y in range(8):
            before = 8 * x + y
            after = 8 * x + (y ^ goofy(x))
            gate[after][before] = 1
    return gate
```

In terms of gates, flip the first wire of `y` if `a` is 1, then flip it if `b` is 1. Two CNOTs! Do the same with `b` and `c` for the second wire. Flip the last one only if *both* `a` and `c` are 1. This last gate, a NOT with two controls, is called a *_Toffoli gate_*.

#plate("goofy.svg", 78%)[Read from left to right. Flip the bit at a circled plus if all the solid dots on its vertical line are 1. Feed the six outputs back into the six inputs and try it again!]

Now put the extra three wires in `000`, calculate the hash, and change the sign of the amplitude wherever those wires say `111`. Hey, aren't we giving `grover_oracle` the answer again?! Look at which three wires it's connected to. We're giving it the number on my piece of paper!

```python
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
```

Why did I calculate the hash a second time? Look at the last `kronecker`. Our diffusion gate mixes the amplitudes of inputs whose last three wires *agree*. I want all eight inputs to take part in the very same calculation! So I put the three extra wires back in `000`. It's like erasing all the calculations on the blackboard and leaving just the minus sign!

`000000`, `001000`, `010000`, … That's why we only need every eighth element of `values`. Here are the probabilities, in order from input 0 to input 7:

```
[0.03125, 0.03125, 0.03125, 0.03125, 0.03125, 0.78125, 0.03125, 0.03125]
[0.0, 0.5, 0.0, 0.0, 0.0, 0.0, 0.5, 0.0]
```

5 again! But this time look for the line where I told the quantum computer to find 5. The second time I wrote `010` on my piece of paper. Now we have *two* correct answers, and after just one round we won't get a single wrong one! Draw six $a$s and two $-a$s and try mirroring them around their average.

Try commenting out the second `state.apply(gate)` in `goofy.py` and adding up the eight probabilities. You'll get $1 \/ 8$, except for rounding errors. Where did the rest of the probability go?! Look for it in the other 56 elements of `values`. Now put the gate back and ask for `011`, which our gates can't possibly produce. All eight inputs are equally probable again. Always check the answer by passing it to `goofy`!

=== Why matrices? <why-matrices>

Think of a classical computer controlling a device that can perform operations on a quantum state. For example, the quantum operation could be exposing a particle to an electromagnetic wave of some frequency. A real quantum computer doesn't have to go through the rows of a matrix like what we did in our simulator! Matrices just happened to be good mathematical structures for modeling different quantum operations!

The state is a vector of amplitudes. Its length is one, and applying any of our gates to it will keep its length one.

In a quantum gate, each new amplitude is a linear combination of the old amplitudes. That's why we used matrices, because matrices are just a group of coefficient-rows that are stacked on top of each other. They are some sort of machines that are able to be combined with each other with some nice mathematical properties. These little creatures are going to be used in other chapters as well.

Read #link("https://arxiv.org/abs/quant-ph/9605043")[Grover’s original paper].

== Folder 2 · Hear! <projects-hear>

#trail(2, "hear")[Back to the chapter]

== Which three notes? <chords>

In `examples/2`, start with `python3 scales.py > scales.raw`. Then try `python3 chords.py > twinkle.raw` and `python3 ears.py`. Why does the #trail(2, "name-that-tune")[listener] give us a different tune?

Sequences may have minor/major feelings too. Go back to the `f` function that plays `SONG` with a little bit of silence after each note. Play these two sequences of notes and think about how you feel about them:

```python
A_MAJOR = [A, B, C_SHARP, D, E, F_SHARP, G_SHARP]
A_MINOR = [A, B, C, D, E, F, G]
f = play_song
SONG = A_MAJOR + [A * 2, SILENCE] + A_MINOR + [A * 2]
length = len(SONG) * DURATION
```

Which one would you use for the happy part of a movie? Would you still choose the same one if I played it very very slowly?!

If you are already excited about the way a simple note sequence might feel, you might want to try these two:

```python
A_MINOR_HARMONIC = [A, B, C, D, E, F, G_SHARP]
A_MINOR_MELODIC = [A, B, C, D, E, F_SHARP, G_SHARP]
SONG = A_MINOR_HARMONIC + [A * 2, SILENCE] + A_MINOR_MELODIC + [A * 2]
length = len(SONG) * DURATION
```

We changed the seventh note for harmonic minor, and both the sixth and seventh for this ascending melodic minor. Try changing just one of them back.

You can keep going and expanding the sequences by appending the same notes that are in the next octaves. It's easier to catch the feelings of the sequences this way:

```python
def next_octave(m):
    return [n * 2 for n in m]


SONG = A_MINOR_MELODIC.copy()
SONG += next_octave(A_MINOR_MELODIC)
SONG += next_octave(next_octave(A_MINOR_MELODIC))
length = len(SONG) * DURATION
```

Now, think of these notes not as sequences, but as ingredients which you can use for making melodies. Choose a sequence and cook a melody by picking notes only from that sequence. You will have a melody which can have a happy, sad, confusing or even a more complicated feeling! These sequences, or note-ingredients, are what musicians call *_musical scales_*. We just explored A-major and A-minor scales.

What is the musical scale of the Twinkle Twinkle Little Star melody we synthesized earlier? Try finding a single note in our melody that isn't in A natural minor (Allowing for octaves). Does this mean the song is in A minor?!

To understand what is happening, let's first play the expanded version of the A-minor scale again, but this time, we'll cut the first two notes and stop after two octaves:

```python
A_MINOR = [A, B, C, D, E, F, G]
SONG = A_MINOR.copy()
SONG += next_octave(A_MINOR)
SONG += next_octave(next_octave(A_MINOR))
SONG = SONG[2:17]
length = len(SONG) * DURATION
```

Weird, it seems like the location from which we start and end our sequence has a strong effect on the way the melody feels!

We started with a C and kept going up until we reached another C. Does it sound like we have reached home? Musicians call this home note the *_tonic_*. It's not necessarily the first note of a melody. In Twinkle Twinkle Little Star, all the notes we used belong to A-minor, but our home is C. It's C-major!

```python
C_MAJOR = [C, D, E, F, G, A * 2, B * 2]
```

What is the pattern that makes `A_MAJOR` and `C_MAJOR` have similar feelings, although using different notes? The truth lies in the ratio by which the frequency is increasing!

```python
def ratios(song):
    res = []
    curr = song[0]
    for i in range(1, len(song)):
        res.append(song[i] / curr)
        curr = song[i]
    return res

A_MAJOR = [A, B, C_SHARP, D, E, F_SHARP, G_SHARP]
C_MAJOR = [C, D, E, F, G, A * 2, B * 2]

for scale in [A_MAJOR, C_MAJOR]:
    print([round(r, 3) for r in ratios(scale)], file=sys.stderr)
```

The resulting lists are equal (We rounded them since our frequencies were rounded too). This means that the particular note we start with isn't what makes a scale major, it's the way the frequencies are increasing! By the way, why did I print the numbers to `stderr`? Remember who is listening to our `stdout`?!

We can have functions that can make minor/major scales for us:

```python
HALF_STEP = math.pow(2, 1 / 12)
WHOLE_STEP = HALF_STEP * HALF_STEP

def apply_scale(starting_note, scale):
    result = [starting_note]
    for step in scale:
        result.append(result[-1] * step)
    return result


def minor(starting_note):
    return apply_scale(
        starting_note,
        [WHOLE_STEP, HALF_STEP, WHOLE_STEP,
         WHOLE_STEP, HALF_STEP, WHOLE_STEP]
    )


def major(starting_note):
    return apply_scale(
        starting_note,
        [WHOLE_STEP, WHOLE_STEP, HALF_STEP,
         WHOLE_STEP, WHOLE_STEP, WHOLE_STEP]
    )
```

These lists give us seven notes. To hear the *last* interval back to the tonic, append the first note multiplied by 2. That last step is a half step for major, a whole one for natural minor.

Go back to the seven notes of the C major scale. Play the first one, skip the second one, play the third one, skip the fourth one and play the fifth one. Now, instead of taking turns, let the three guys sing together. Do you recognize the sound?

Given a starting note, here are some of the triads you can make:

```python
def major_triad(root):
    return [root, root * (HALF_STEP ** 4), root * (HALF_STEP ** 7)]

def minor_triad(root):
    return [root, root * (HALF_STEP ** 3), root * (HALF_STEP ** 7)]

def diminished_triad(root):
    return [root, root * (HALF_STEP ** 3), root * (HALF_STEP ** 6)]

def augmented_triad(root):
    return [root, root * (HALF_STEP ** 4), root * (HALF_STEP ** 8)]
```

Let's automate this and write a function that can generate the triad chords of a given scale for us on the fly:

```python
def triads(scale):
    # The scale is repeated twice to avoid overflows!
    notes = scale + next_octave(scale)
    res = []
    for i in range(7):
        res.append([notes[i], notes[i+2], notes[i+4]])
    return res
```

Sometimes we already have a note in a given scale, and we just want to extract the corresponding triad of it:

```python
def triad_of(note, scale):
    i = next((j for j, f in enumerate(scale)
              if math.isclose(f, note, abs_tol=0.01)), None)
    if i is None:
        raise ValueError("Note outside this scale or octave")
    return triads(scale)[i]
```

Try `triad_of(D, major(C))`. Why didn't I simply use `scale.index(note)`? `D` in our table is 587.33, but when I ask `major(C)` for its second note I get 587.328266…! For our little table a hundredth of a hertz is close enough. If you have an entire piano to deal with, it's much easier to use the key number as the identity of a note.

Now let's substitute the notes in Twinkle Twinkle Little Star with their corresponding triads, and play the triad notes simultaneously on every note. We'll define a new function `combo` to make it easier for us to play a note-combination given a list of frequencies:

```python
def combo(t, freqs):
    return sum([
        math.sin(t * 2 * math.pi * f) for f in freqs
    ]) / len(freqs)

SONG = TWINKLE
length = len(SONG) * DURATION

def f(t):
    i = int(t / DURATION)
    local_time = t - i * DURATION
    note = SONG[i % len(SONG)]
    if note == SILENCE or local_time >= WIDTH * DURATION:
        return SILENCE
    return combo(local_time, triad_of(note, C_MAJOR))
```

See #link("https://openmusictheory.github.io/triads.html")[Open Music Theory: Triads].

== Two more oscillators <oscillators>

Predict what will appear in the #trail(2, "spectrogram")[four-instrument picture]. Run `python3 synth.py > synth.raw` and `python3 spectrogram.py synth.raw`.

*_Sawtooth_*

```python
def Sawtooth(freq):
    def out(t):
        return 2*(t*freq - math.floor(1/2 + t*freq))
    return out
```

#plate("sawtoothwave.svg", 74%)[Sawtooth wave with frequency 3.0]

*_Triangle_*

```python
def Triangle(freq):
    def out(t):
        return 2*abs(t*freq - math.floor(1/2 + t*freq))
    return out
```

#plate("triangularwave.svg", 74%)[Triangular wave with frequency 3.0]

Notice that our `Triangle` goes from 0 to 1 instead of −1 to 1. How can you fix that? Multiply the result by 2 and subtract 1!

== Giving each hand a program <mml-parser>

Run `python3 mml.py > hands.raw` beside `synth.py` and `music.py`. Keep #trail(2, "music-macro-language")[`simple_instrument`] and add `import re` for matching patterns.

Let's give each hand its own little program and start the two programs together. We'll use an old language called Music Macro Language (MML). There are several versions of this language. Here is a brief spec of the one we'll implement:

An MML program consists of commands.

- `cdefgab` the notes. You may get the sharp/flat versions of them by appending `#`/`-` respectively. You may also specify the duration as a fraction of the whole note. E.g `a2` is a half-note and `b#8` is an eighth note. If a duration is not specified, a default duration is used. If a `.` appears after the note duration, the duration should be multiplied by 1.5.
- `r`/`p` rest/pause! Just like the regular notes it may have a duration as a fraction. E.g `p4` pauses as long as a quarter note.
- `o` followed by a number, selects the octave.
- `>`, `<` used for going to the next/previous octave.
- `l` sets the default duration for note, as a fraction of the whole note. E.g `l8` sets the default duration to 1/8 of a whole note.
- `v` followed by a number from 0 to 15, sets the volume of the instrument.
- `t` followed by a number, sets the tempo in beats per minute.

In our version we'll use `&` to separate lines of melodies which should be played at the same time.

`ComposeMML` will accept an MML string and an instrument and give us *two* things: a sampler and the number of seconds to play it. The instrument is simply a function that returns a sampler given a pitch and a duration.

```python
import re

def melody(line, instrument):
    steps = dict(c=0, d=2, e=4, f=5, g=7, a=9, b=11)
    octave, divisor, volume, tempo = 4, 4, 15, 120
    start = 0
    samplers = []
    line = "".join(line.lower().split())
    while line:
        cmd = line[0]
        line = line[1:]
        if cmd in "<>":
            octave += 1 if cmd == ">" else -1
            continue
        if cmd in "olvt":
            number = re.match(r"\d+", line)
            if not number:
                raise ValueError(cmd)
            value = int(number.group())
            if cmd in "lt" and value == 0 or cmd == "v" and value > 15:
                raise ValueError(cmd)
            line = line[number.end():]
            if cmd == "o":
                octave = value
            elif cmd == "l":
                divisor = value
            elif cmd == "v":
                volume = value
            elif cmd == "t":
                tempo = value
            continue

        match = re.match(r"([#-]?)(\d*)(\.?)", line)
        sign, size, dot = match.groups()
        line = line[match.end():]
        if cmd not in "cdefgabrp" or size and int(size) == 0:
            raise ValueError(cmd)
        dur = 4 * 60 / tempo / int(size or divisor)
        if dot:
            dur *= 1.5
        if cmd not in "rp":
            step = steps[cmd] + {"": 0, "#": 1, "-": -1}[sign]
            pitch = 440 * 2 ** (octave - 4 + (step - 9) / 12)
            note = Gain(instrument(pitch, dur), volume / 15)
            samplers.append(Delay(Mask(note, dur), start))
        start += dur
    return Compose(samplers), start
```

Look what happens when we encounter a rest. Absolutely nothing! We just increment `start` without adding anything to the list. And if we want to start another melody from the beginning of time, all we need to do is to call `melody` again!

```python
def ComposeMML(mml, instrument):
    lines = mml.split("&")
    parts = [melody(line, instrument) for line in lines]
    sounds = [s for s, duration in parts]
    seconds = max(duration for s, duration in parts)
    return Gain(Compose(sounds), 1 / len(parts)), seconds


f, length = ComposeMML("t120 o5 l4 c c g g a a g2 & "
               "t120 o3 l2 v9 c e f c", simple_instrument)
```

Try removing the `&` and the second string. Familiar? It's the opening phrase of Twinkle Twinkle Little Star! Each line takes 4 seconds. Change the second tempo to 60. `length` becomes 8, since we have to wait for the slow guy to finish. Now replace `Sine` with `Square` inside `simple_instrument`. Did you notice that in order to change the instrument playing our song, we didn't even have to look at the MML code of the song?

== Can you see a vowel? <vowel>

Run `python3 spectrogram.py` without a filename. It uses #trail(2, "spectrogram")[the same windows] as the song.

No microphone? Let's give our computer an imaginary mouth. Keep the rungs 120 Hz apart and move two regions of strong response in opposite directions. Add this to the file and run `python3 spectrogram.py` without arguments:

```python
def vowel(t):
    def strength(f):
        centers = [750 - 225 * t, 1100 + 650 * t]
        return sum(1 / (1 + ((f - c) / 80)**2) for c in centers)

    return sum(strength(f) * math.sin(2 * math.pi * f * t)
               for f in range(120, 3000, 120)) / 8

if len(sys.argv) == 1:
    voice = [vowel(i / 44100) for i in range(2 * 44100)]
    draw(spectra(voice), "vowels.pgm")
```

#plate("vowels.png", 70%)[Our two-second imitation of a change of vowel. Follow any one horizontal line. Does its frequency change or does it just get darker and lighter?]

- *Seeing a voice.* Compare the window and hop in SciPy's #link("https://docs.scipy.org/doc/scipy/reference/generated/scipy.signal.ShortTimeFFT.html")[ShortTimeFFT] with ours. The University of New South Wales has #link("https://www.phys.unsw.edu.au/jw/voice.html")[recordings and spectra of real voices]. Try to follow one harmonic as the vowel changes.

== Folder 3 · See! <projects-see>

#trail(3, "see")[Back to the chapter]

== Koch snowflake <koch-snowflake>

Run `python3 fractals.py` in `examples/3` and compare the edges with #trail(3, "sierpiński-triangle")[Sierpiński’s triangle].

This time instead of dividing a triangle, let's divide a single line into 3 equal parts. Remove the middle part and put two sides of an equilateral triangle in its place. How many lines do we have now? 4! What if we do the same thing on each one of these 4 lines?

Imagine the two ends of our line are complex numbers `a` and `b`. `b - a` is the direction and length of the trip we have to make to get from `a` to `b`. Divide it by 3, and after going one third of the way, turn 60 degrees and go the same distance. You have just found the tip of the triangle!

```python
def point(z):
    return Vec2D(z.real, z.imag)

def koch(rows, a, b, n):
    if n == 0:
        draw_line(rows, point(a), point(b))
        return
    step = (b - a) / 3
    p = a + step
    q = b - step
    angle = -math.pi / 3
    tip = p + step * (math.cos(angle) + 1j * math.sin(angle))
    koch(rows, a, p, n - 1)
    koch(rows, p, tip, n - 1)
    koch(rows, tip, q, n - 1)
    koch(rows, q, b, n - 1)


rows = paper(960, 960)
a = 480 + 64j
b = a + 360 + 360j * math.sqrt(3)
c = b - 720
koch(rows, a, b, 4)
koch(rows, b, c, 4)
koch(rows, c, a, 4)
save_ppm(rows, "snow.ppm")
```

#plate("koch.svg", 51%)[The Koch snowflake. Our screen's y axis points down, so a negative angle turns the first horizontal step towards the top. Try removing the minus sign from the angle!]

There is a very strange thing about this snowflake. Every time we repeat the operation, the length of the border gets multiplied by $4 \/ 3$. If we keep doing it forever, we'll have a snowflake which easily fits inside our picture but has an infinitely long border!

== Reading the last bit <postcard-decoder>

Run `python3 postcard.py`. Follow the first eight bytes from #trail(3, "little-jpeg")[the encoder] through `unpack`. Change the step and watch the size and error change together.

```python
def unpack(data):
    magic, w, h, step = header.unpack_from(data)
    if magic != b"SP1" or not step or not w or not h or w % 8 or h % 8:
        raise ValueError("Bad postcard")
    bits = "".join(f"{v:08b}" for v in data[header.size:])
    if w * h > len(bits):
        raise ValueError("Not even one bit per pixel!")
    values = numbers(bits)
    rows = [[0] * w for _ in range(h)]
    for y in range(0, h, 8):
        for x in range(0, w, 8):
            block = [[next(values) * step for _ in range(8)]
                     for _ in range(8)]
            for i, line in enumerate(transform(block, True)):
                rows[y+i][x:x+8] = [max(0, min(255, round(v + 128)))
                                    for v in line]
    return rows
```

I cheated a little bit. I padded the last byte with zeros. Why didn't we need to tell `numbers` how many of them to throw away? Count the calls to `next`! And don't forget to clip the result of the inverse transform. We can get whiter than white again.

== Twenty pictures make a movie <adding-the-4th-dimension>

From `examples/3` run `sh movie.sh`. It uses #trail(3, "circle")[the crescent] and needs FFmpeg.

We just went from one color to another in a bunch of small steps, putting the results beside each other. What if instead of changing a color we change a position, and instead of displaying the pictures beside each other we display them one after the other? Let's move the second circle of our imaginary Moon 20 pixels between pictures:

```python
for i in range(20):
    inner.center.x = 100 + 20 * i

    def color_of(x, y, width, height):
        p = Vec2D(x, y)
        if outer.contains(p) and not inner.contains(p):
            return white
        return black

    save_ppm(render(color_of, 600, 600), f"out{i}.ppm")
```

If you have the `ffmpeg` package installed on your system, you can give it a bunch of PPM files to generate an MP4 video for you:

```sh
ffmpeg -framerate 10 -i out%d.ppm -frames:v 20 -c:v libx264 -crf 25 \
-vf "scale=500:500,format=yuv420p" -movflags +faststart output.mp4
```

With that command FFmpeg looks for `out0.ppm`, `out1.ppm` and so on, then joins them into a video at 10 frames per second using the encoding and format you specified. Use a clean directory for your frames. With 20 frames at 10 per second you should get a two-second movie.

== How much of a square is inside a circle? <darts>

In `pi.py` we borrow `rand` from the #trail(3, "monte-carlo-method")[lamp]. How much does the answer change between runs?

Let's explore the Monte Carlo approximation in a simpler example: approximating the number $pi$ by shooting a lot of random points inside a square, and counting how many of them are inside a circle. If the random points we are generating are uniformly distributed, about $pi / 4$ of them are going to be inside the circle (Let's assume we have a square with width $2$, and a circle with radius 1 inside it. The area of the circle would be $1^2 pi = pi$ and the area of the square would be $2 times 2 = 4$, so the circle would be taking $pi / 4$ of the area of the square).

```python
def is_in_circle(x, y):
    return math.sqrt(x**2 + y**2) <= 1

cnt = 0
total = 100000
for _ in range(total):
    x, y = (rand(), rand())
    if is_in_circle(x, y):
        cnt += 1

print(cnt / total * 4)
```

This will output a number very close to $pi$.

== Building a globe <globe>

Compare `globe(4)` with #trail(3, "round-triangles")[`round_cube(1)`] in `meshes.py`. Use the same `paint` for both.

Get yourself a globe. Follow one of the meridians from the South Pole to the North Pole and divide the journey into `n` equal parts (at least two). Go around the equator and divide that journey into `2*n` parts. Now look at the little four-sided patches between two neighboring meridians and two neighboring parallels. Draw a diagonal across each one. What happens to the ones touching the North Pole? They were already triangles!

```python
def globe(n):
    def point(i, j):
        if i == 0:
            return Vec3D(0, -1, 0)
        if i == n:
            return Vec3D(0, 1, 0)
        latitude = math.pi * (i / n - 0.5)
        angle = math.pi * (j % (2 * n)) / n
        r = math.cos(latitude)
        return Vec3D(r * math.cos(angle), math.sin(latitude),
                     r * math.sin(angle))

    faces = []
    for i in range(n):
        for j in range(2 * n):
            a, b = point(i, j), point(i + 1, j)
            c, d = point(i + 1, j + 1), point(i, j + 1)
            if i + 1 < n:
                faces.append(Triangle(a, b, c, paint))
            if i > 0:
                faces.append(Triangle(a, c, d, paint))
    return Mesh(faces)
```

`r` is the radius of a circle at a particular latitude, not the radius of the ball. We used the remainder so the last patch ends at the *exact* same point where the first one started. Try `math.sin(2 * math.pi)` to see why! For `n = 4` we have eight slices, each with a triangle at either end and two four-sided patches in between. That's 48 triangles.

== A reader for our pyramid <obj-reader>

Run `python3 meshes.py` with #trail(3, "obj-files")[`pyramid.obj`] beside it. Try changing just the last vertex and watch four faces move.

```python
def read_obj(lines):
    vertices = [None]
    faces = []
    for line in lines:
        words = line.split("#")[0].split()
        if not words:
            continue
        if words[0] == "v":
            x, y, z = map(float, words[1:])
            vertices.append(Vec3D(x, y, z))
        if words[0] == "f":
            i, j, k = [int(s.split("/")[0]) for s in words[1:]]
            if min(i, j, k) < 1:
                raise ValueError("Use positive vertex numbers!")
            faces.append(Triangle(vertices[i], vertices[j],
                                  vertices[k], paint))
    return Mesh(faces)


with open("pyramid.obj") as file:
    pyramid = read_obj(file)
save_ppm(rasterize(pyramid, portrait, lit, 560, 560), "pyramid.ppm")
```

What are those slashes doing there? A face may refer to a vertex as `5/2/7`, giving you the indices of a position, a texture coordinate and a normal. We're only reading the first one. If you export a model, ask your software to triangulate the faces. We're assuming three numbers per `v`, positive indices referring to vertices we've already read, and ignoring materials. Make the model fit our camera too. A perfectly good elephant standing behind you is going to give you a very disappointing PPM file!

== Folder 4 · Think! <projects-think>

#trail(4, "think")[Back to the chapter]

== The other methods of Value <value-tools>

Inside `Value` in `gradients.py` put these methods after #trail(4, "worlds-tiniest-gradient-engine")[`backward`]. Try `3 - Value(2)`. Which method does Python need? See the MIT notice with the class.

```python
    def __neg__(self): # -self
        return self * -1

    def __radd__(self, other): # other + self
        return self + other

    def __sub__(self, other): # self - other
        return self + (-other)

    def __rsub__(self, other): # other - self
        return other + (-self)

    def __rmul__(self, other): # other * self
        return self * other

    def __truediv__(self, other): # self / other
        return self * other**-1

    def __rtruediv__(self, other): # other / self
        return other * self**-1

    def __repr__(self):
        return f"Value(data={self.data}, grad={self.grad})"
```

== Two bars, one button <pause-training>

Continue #trail(4, "cnn-layers")[the pause button experiment] at the end of `cnn.py`. What if you widen the gap?

```python
def stripes(line):
    return responses(windows(bars(line)), shared)

examples = [".X.X.", ".X...", "...X.", "..X..", "....."]
pair = fit([stripes(s) for s in examples], [1, 0, 0, 0, 0])

def pause(line):
    first = stripes(line)
    second = responses(windows([first], 1, 3), pair)
    return first, second

for line in ["..X.X..", "...X.X.", ".X...X."]:
    first, second = pause(line)
    show(first)
    show(second)
```

```
[0.02, 0.98, 0.0, 0.98, 0.02]
[0.0, 0.82, 0.0]
[0.33, 0.02, 0.98, 0.0, 0.98]
[0.14, 0.0, 0.82]
[0.98, 0.02, 0.33, 0.02, 0.98]
[0.14, 0.0, 0.14]
```

== Can a Diffusion Transformer draw? <diffusion-transformer>

*A fresh project.* Start `dit.py` next to `tensors.py` in `examples/4`. We'll train from scratch. If you're here for the essay, go straight to #lab("our-path-towards-artificial-general-intelligence")[the question about `I`].

I have a very stupid idea. Remember the plus sign and the X from the #trail(4, "the-game-of-life")[Game of Life]? Instead of asking my student which one he's looking at, I'm going to ask him to *draw* one. What should I give him as input? How about a picture of absolutely nothing?!

Here's a deal. I'll give you one of the two pictures with some noise added to it. You give me back the original. I'll even tell you how badly I screwed it up. Let's see how far I can push my luck.

#plate("dit-noise.svg", 100%)[I used the very same 36 random numbers for both rows. Cover everything except the last column. Which of the two pictures did the top one come from? Now exchange the two rows. Did I change a single pixel in that column?]

In the last column I threw the original away altogether. In other words I've asked you to do something impossible. Keep this objection in mind. It's a very good one!

=== Four words, nine numbers per word <dit-patches>

Let's write a tiny *_Diffusion Transformer_* (DiT). The tensor and graph operations are the ones we built in `think.py` with the demonstrations removed.

I'll splurge and give each picture 6 rows of 6 pixels. A white pixel is 1 and a black one is −1. Cut the picture into four squares, as if you were cutting a sandwich. Unlike our #trail(4, "convolutional-networks")[sliding windows], these patches don't overlap. Each patch is going to play the part of *one word* in our Transformer.

```python
import math
import random
import sys
from tensors import (Tensor, Graph, MatMul, Add, Transpose, Softmax,
                     LayerNorm, ReLU, Error, random_tensor)

def patches(rows):
    data = []
    for y in (0, 3):
        for x in (0, 3):
            for row in rows[y:y+3]:
                data.extend(row[x:x+3])
    return Tensor(data, (4, 9))

def rows(image):
    a, b, c, d = image.to_list()
    return [u[i:i+3] + v[i:i+3] for u, v in [(a, b), (c, d)]
            for i in (0, 3, 6)]

def picture(rule):
    return patches([[1 if rule(x, y) else -1 for x in range(6)]
                    for y in range(6)])

plus = picture(lambda x, y: x in (2, 3) or y in (2, 3))
cross = picture(lambda x, y: x == y or x + y == 5)
```

Try `rows(plus)` and `plus.to_list()`. Where did the top right pixel of the picture go? It should be the third number in the second word. Try `patches(rows(cross)).data == cross.data` before doing anything more exciting!

Now give me a knob marked 0 to 16. At zero you get the original pixel $x$. At 16 you get a random number $z$ from a normal distribution with mean zero and standard deviation one. In between, at position $t$, you get:

$ x_t = a_t x + b_t z quad quad a_t = sqrt(1 - t / 16) quad quad b_t = sqrt(t / 16) $

Why the square roots? At the halfway mark, if I used half of each, the two squared coefficients would only add up to half. Here $a_t^2 + b_t^2 = 1$. Since $x^2 = 1$ and the average of the cross term is zero, the expected square of the noisy pixel stays at 1. This guy can easily go outside the interval from −1 to 1. Don't clip him just because your monitor can't show him!

```python
T = 16

def levels(t):
    return math.sqrt(1 - t/T), math.sqrt(t/T)

def noise(rng):
    return Tensor([rng.gauss(0, 1) for _ in range(36)], (4, 9))

def mix(clean, z, t):
    a, b = levels(t)
    data = [a*x + b*n for x, n in zip(clean.data, z.data)]
    return Tensor(data, (4, 9))
```

We can jump straight to any amount of corruption. No need to ruin a picture 13 times to get a training question for `t = 13`. We draw a separate random number for each pixel.

=== Let the first word peek at the last one! <dit-attention>

Our GPT had three things I'd like to change. First, how the hell am I supposed to look up nine floating point numbers in a dictionary? Multiply each row of nine numbers by a $9 times 8$ matrix instead. Second, in addition to *where* a patch is, I'd like to tell it *when* it is. Multiply `[a, b]` by a $2 times 8$ matrix and add that same row to all four patches. There's our clock.

Third, suppose the top left corner is a mess but I can still make out part of a diagonal in the bottom right corner. Why the hell would I want to put a mask over it?! All four patches are already on my desk. It's the *clean* picture I mustn't let my student see.

#plate("dit-patches.svg", 100%)[Read across the four rows of the attention table. Each row says how a patch mixes the four value vectors. These are the actual weights halfway through our first drawing. How much attention is the top left patch paying to the bottom left one?]

```python
random.seed(42)
weights = []

def weight(n, m):
    w = random_tensor((n, m), 1/math.sqrt(n))
    weights.append(w)
    return w

k = 8
read = weight(9, k)
place = weight(4, k)
clock = weight(2, k)
query, key = weight(k, 1), weight(k, 1)
value = weight(k, k)
wide, narrow = weight(k, 16), weight(16, k)
write = weight(k, 9)
```

Count them! I got 528 tunable numbers. We'll have just one head. Each query and each key is a *single number*, so the division by the square root of the key size is a division by one. The values still have 8 numbers each. Follow the two shortcuts from our GPT. At the end I want nine numbers per patch, my guess for the original pixels. No softmax on these guys!

For our first experiment, leave `prompt` set to `None`. When we get to #lab("dit-prompts")[ordering a drawing] we'll write `encode_prompt` and give the network a `dictionary`. That extra addition is where the words will get into the picture!

```python
def dit(g, image, t, prompt=None):
    def dot(x, w):
        return g.apply(MatMul(), x, w)

    time = Tensor(list(levels(t)), (1, 2))
    x = g.apply(Add(), dot(image, read), place)
    x = g.apply(Add(), x, dot(time, clock))
    if prompt is not None:
        words = encode_prompt(prompt)
        x = g.apply(Add(), x, dot(words, dictionary))

    y = g.apply(LayerNorm(), x)
    q, keys, v = dot(y, query), dot(y, key), dot(y, value)
    scores = dot(q, g.apply(Transpose(), keys))
    attention = g.apply(Softmax(), scores)
    x = g.apply(Add(), x, dot(attention, v))

    y = g.apply(LayerNorm(), x)
    y = g.apply(ReLU(), dot(y, wide))
    x = g.apply(Add(), x, dot(y, narrow))
    return dot(g.apply(LayerNorm(), x), write)
```

At `t = 8`, with `seed = 0`, I got about 0.46 for the answer to the question under the drawing. That's a place our GPT's mask would have put a zero! Notice that `place` gives each patch its own address, whereas `read` is shared. What happens if you exchange two patches but leave their addresses alone?

=== How do I undo something impossible? <dit-sampling>

Let's make up 4,000 questions. Toss a coin, pick a setting for the knob, make some fresh noise and charge our student the sum of the 36 squared mistakes. I'll gradually reduce the size of the steps we take when changing the weights. This counter and the one on the noise knob have absolutely nothing to do with one another!

```python
def learn(steps=4000, pairs=None):
    params = weights
    if pairs is None:
        pairs = [(None, plus), (None, cross)]
    else:
        params = weights + [dictionary]
    rng = random.Random(7)
    for i in range(steps):
        prompt, clean = rng.choice(pairs)
        t = rng.randint(1, T)
        image = mix(clean, noise(rng), t)
        g = Graph()
        guess = dit(g, image, t, prompt)
        error = g.apply(Error(clean), guess)
        g.step(error, params, 0.004 * (1 - i/steps))
```

What would a really clever student do at 16? Take a pixel that's white in the plus sign and black in the X. If you always bet on white, half the time you'll pay nothing and half the time you'll pay 4. Bet on gray, i.e. zero. You'll pay 1 either way! With squared error the best guess is the average of the possible answers, weighted by how probable they are given what you can see.

But I wanted a drawing, not the average of two drawings! Here's the trick. Don't throw away the noise. At 16 our best student may give everybody the same grayish answer, but you and I started with *different noise*. Turn the knob back just one notch. Mix a little of the guess with a lot of that very same noise. Ask again. Now one of our two pictures might be a little more plausible than the other.

Take just one pixel. At 16 I got 0.8 from the random number generator. You guessed that the clean pixel was black, i.e. −1. Turn the knob to 15. What goes into our Transformer next time? `levels(15)` gives us about `(0.25, 0.968)`. So $0.25 times (-1) + 0.968 times 0.8 approx 0.52$. Hey, the pixel is still on the white side! We're giving the other 35 pixels another chance to change your mind.

At any step we have the current noisy pixel `v` and a new guess `x` for the clean one. If the guess were right, how much noise would explain what we have? Solve `v = a*x + b*z` for `z`. Use that estimate and the guess to mix the picture for the *previous* setting. This is a deterministic DDIM sampling step. At the very last step `levels(0)` gives us `(1.0, 0.0)`. Where did all the noise go?!

```python
def sample(seed, prompt=None):
    image = noise(random.Random(seed))
    frames = [image]
    for t in range(T, 0, -1):
        guess = dit(Graph(), image, t, prompt)
        a, b = levels(t)
        z = [(v - a*x)/b for v, x in zip(image.data, guess.data)]
        image = mix(guess, Tensor(z, (4, 9)), t-1)
        frames.append(image)
    return frames
```

Which part was the Transformer and which part was diffusion? Try running `dit` just once on the noise. It gives you a guess for all 36 pixels at once. Our GPT would have added one word to its sentence. Here `sample` keeps the same four words and rewrites *all four* at each step. Adding noise on the way out and learning how to work our way back is the diffusion part. We use exactly the same 528 numbers on all 16 visits to the Transformer.

```python
def display(image):
    for row in rows(image):
        print("".join("X" if x > 0 else "." for x in row))

if __name__ == "__main__" and len(sys.argv) == 1:
    learn()
    for seed in (0, 5, 1):
        print("Seed", seed)
        display(sample(seed)[-1])
```

```
Seed 0
X....X
.X..X.
..XX..
..XX..
.X..X.
X....X
Seed 5
..XX..
..XX..
XXXXXX
XXXXXX
..XX..
..XX..
Seed 1
X..X..
.X.X..
..XXXX
..XX..
.X..X.
X....X
```

#plate("dit-samples.svg", 100%)[Three pieces of fresh noise, the same 528 weights and no hints about which picture to draw. Gray levels show intermediate pixels. Only the last column uses the sign test from `display`. Look at the top right corner in the last row!]

Run `python3 dit.py`. Change the seeds. Search `sample` for `plus` and `cross`. Neither one is there! We didn't recover anybody's lost photograph. We started with 36 random numbers and generated a picture using what we'd learned about two very boring photographs.

=== Were the four pieces really talking? <dit-exam>

Perhaps I just picked two nice seeds to impress you. Try all the seeds from 0 to 63. I'll count a drawing as a failure even if just *one* pixel has the wrong sign. Now repeat the exam with the wires coming out of the attention head cut. We'll keep the noise, the clock, the positions, both shortcuts and all the other weights exactly the same.

```python
def bits(image):
    return [x > 0 for x in image.data]

def exam():
    results = [bits(sample(s)[-1]) for s in range(64)]
    a = results.count(bits(plus))
    b = results.count(bits(cross))
    return a, b, len(results) - a - b

if __name__ == "__main__" and len(sys.argv) == 1:
    print(exam())
    old = value.data
    value.data = [0] * len(old)
    print(exam())
    value.data = old
```

```
(21, 37, 6)
(3, 0, 61)
```

Plus signs, Xs and failures, respectively. In my run 58 out of 64 drawings matched one of our pictures. Without the messages, only 3 did. Want to try the same exam before training? From the directory containing `dit.py`, run `python3 -c "from dit import exam; print(exam())"`. I got 64 failures! Try training a new student with no attention from the beginning. Is that the same experiment as cutting the wires after training?

Our whole art gallery fits in two lines of Python. The test only tells us how often the network reproduced those two patterns from new noise, not whether it can draw a horse! In William Peebles and Saining Xie's DiT, the patches come from a compressed representation of a picture. They also tell the model which class of object to draw. We worked directly with pixels, predicted the clean picture instead of the noise and let our artist choose the subject. How would you let me order a plus sign?

=== Draw me a small cross! <dit-prompts>

If you have the finished `dit.py`, open a terminal in its directory and tell our artist what you want. If you’re typing along, finish this section first:

```sh
python3 dit.py "draw a small cross" --seed 0
```

Open `drawing.svg` in your browser. Now change just `small` to `large` and run the program again. Refresh the picture. Next, leave `large` alone and change `cross` to `square`. I didn't change a single one of the 36 random numbers we started with. Who the hell is reading my English?!

Let's give the poor guy just five words. A request lights up two wires. In the order `small, large, plus, cross, square`, what's `a small cross`? `[1, 0, 0, 1, 0]`. Multiply that row by a matrix with five rows and eight columns. Which two rows did we just add together?

```python
vocabulary = ["small", "large", "plus", "cross", "square"]
aliases = {"کوچک": "small", "بزرگ": "large", "جمع": "plus",
           "ضربدر": "cross", "مربع": "square", "big": "large",
           "+": "plus", "x": "cross", "بعلاوه": "plus"}
dictionary = random_tensor((5, k), 0.5)

def encode_prompt(prompt):
    prompt = prompt.replace("ي", "ی").replace("ك", "ک")
    words = prompt.lower().strip(".! ").split()
    terms = {aliases.get(w, w) for w in words}
    terms -= {"draw", "a", "please", "sign", "یک", "علامت", "بکش"}
    data = [int(w in terms) for w in vocabulary]
    if len(terms) != 2 or sum(data[:2]) != 1 or sum(data[2:]) != 1:
        raise ValueError("Use small/large and plus/cross/square")
    return Tensor(data, (1, 5))
```

The first and the fourth! Remember our #trail(4, "embedding")[word embeddings]? We just added the embedding of `small` to the embedding of `cross`. We have 40 new numbers to learn. Go back to `dit` and find where the row of eight numbers gets added to *every patch*. How many times does `sample` remind the artist what we ordered?

You can also say `یک ضربدر کوچک بکش`. I put the Persian words on the same wires myself. Our little student gets no credit for translation! This is a *_bag of words_*. Change the order of the words. Did any of those five numbers change?

Now put a caption under each training picture. For a small plus or cross I'll just turn off the pixels around the outside. What if I did the same thing to a hollow square?!

```python
def crop(image):
    pixels = rows(image)
    return picture(lambda x, y: 1 <= x <= 4 and 1 <= y <= 4
                   and pixels[y][x] > 0)

def square(lo, hi):
    def edge(x, y):
        inside = lo <= x <= hi and lo <= y <= hi
        return inside and (x in (lo, hi) or y in (lo, hi))
    return picture(edge)

lessons = [("large plus", plus), ("small plus", crop(plus)),
           ("large cross", cross), ("small cross", crop(cross)),
           ("large square", square(0, 5)),
           ("small square", square(1, 4))]
```

One little detail before we take orders. Remember that 0.8 from the noise experiment? With a prompt, at the very last setting of the knob we can still tell whether a particular pixel should be black or white. The noise doesn't tell us a damn thing, but the *words* do! That's called *_conditioning_*. Follow `pairs` through `learn`. We pass the noisy picture, its caption and the clock to the Transformer. The clean picture goes to `Error`. Which entries of `dictionary` get a complaint when the caption is `small cross`?

Let's write a tiny SVG file so we can actually see the result. Each pixel becomes one square. We enlarge it for the benefit of our eyes, not our Transformer!

```python
def save(image):
    with open("drawing.svg", "w") as f:
        print('<svg xmlns="http://www.w3.org/2000/svg"', file=f)
        print('width="300" height="300" viewBox="0 0 6 6">', file=f)
        for y, row in enumerate(rows(image)):
            for x, v in enumerate(row):
                color = "white" if v > 0 else "black"
                print(f'<rect x="{x}" y="{y}" width="1" height="1"',
                      f'fill="{color}"/>', file=f)
        print('</svg>', file=f)
```

Now append this to `dit.py`. With no arguments we get our old exam. Give the program some words and it'll train a fresh student with the six captioned pictures instead. The last line of the output tells you which file we just replaced.

```python
if __name__ == "__main__" and len(sys.argv) > 1:
    import argparse
    parser = argparse.ArgumentParser(description=
        "Draw a small or large plus, cross or square.")
    parser.add_argument("prompt", nargs="+")
    parser.add_argument("--seed", type=int, default=0)
    args = parser.parse_args()
    prompt = " ".join(args.prompt)
    try:
        encode_prompt(prompt)
    except ValueError as e:
        parser.error(str(e))
    learn(6000, lessons)
    image = sample(args.seed, prompt)[-1]
    display(image)
    save(image)
    print("drawing.svg")
```

#plate("dit-prompts.svg", 100%)[Same student, same starting noise, six orders. Hide the words and look only at the column marked `t = 16`. Can you tell which row will give you a large square? Now uncover one column at a time.]

Try a particularly nasty exam. Change `learn(6000, lessons)` to `learn(6000, lessons[:-1])` and ask for `a small square` with seed 0. Has our student seen a square? Yes. Has he seen the word `small`? Of course! Did he draw a small square? Mine got 13 of the 36 pixels wrong. Being able to add two rows of numbers together and knowing what two words mean together are very different achievements!

- *Drawing from noise.* See Peebles and Xie, #link("https://arxiv.org/abs/2212.09748")[Scalable Diffusion Models with Transformers], and Song, Meng and Ermon, #link("https://arxiv.org/abs/2010.02502")[Denoising Diffusion Implicit Models]. Find the two terms in our `mix` in the deterministic sampling rule.

== An essay on general intelligence <our-path-towards-artificial-general-intelligence>

There's one question I didn't put on our language exam. When our student says `I`, who is he talking about? I know exactly which row he fetched from the embedding table. I'm not sure that answers my question!

We've taught Python to predict words and draw pictures. Now I want to do something a bit different and think out loud about building an intelligent creature. Being good at a lot of tasks, recognizing yourself and actually experiencing anything at all are three different questions. I don't have a test that settles all three of them!

In my November 2023 draft I was trying to explain why it made sense for a company to pay people to build, say, a movie recommender. Then I wrote this:

“We can't just build a business out of a human-level intelligent system.”

_My edit, already in that draft:_ When I wrote this paragraph, LLMs were not as sophisticated as they are today! Things are very different now.

And here you are, reading a book I asked a language model to help me finish! I can tell you exactly what I wanted it to do. I have no idea how to tell whether _it_ wanted to do anything.

Take our own little language model. We decided how many layers it would have and whether to give it an attention mechanism. *_Then_* we allowed it to learn. Who gets to decide how the next creature's brain is wired?

=== How close are we to AGI? <we-are-so-close-to-agi>

You can hear people saying that our computers can't even simulate the brain of a bee. Well, how accurately do you want to simulate the bee?

Evolution has had an awful lot of time to try variations. The variations don't have to be useful, but which ones get passed on depends in part on how well their carriers reproduce. There's no particular reason for the result to be easy to simulate on a laptop. Think of it this way:

How many computations did we have to do in the first chapter in order to add two 8-bit numbers together? We were going through a list of transistors, asking every single one of them if it wanted to change the voltage of some wire, and we had to do the whole thing over and over until none of them wanted to do so. Now how many additions can you perform with your computer in the time it took us to simulate a single addition?

The problem is, in case of the adder, we knew what the shortcut version of that whole circuit was. In case of the bee, we are still looking for it! So, how close are we really? I'm not sure if we can even measure that distance.

=== Can we invent food? <lets-act-like-a-god>

Let's make a world out of a grid of pixels. Give each creature a position. I'll scatter a few bright pixels around the grid. How do I make finding one matter?

Let's say we add an integer variable named `energy` to each of our creatures, and decrement it in every iteration of our simulation. When it reaches zero, we simply remove the creature from our list. Now, let's put some extra pixels on the screen, and whenever a creature reaches one of those pixels, remove the pixel and increment the `energy` of that creature by, let's say, 100.

Did you notice that we just invented *_food_*? There is an `if` somewhere in our code that relates the position of a pixel to the lifetime of a Python object. That's all. Giving a creature an energy counter doesn't give it a desire to live, or a way of learning from experience. Can we get more creatures to go towards food even if *none* of them ever learns anything in his lifetime?

Give each creature two eyes, two legs and a few tunable gates. When one finds enough food, copy it with a small change to one connection. If walking in circles gets you to the food, we'll soon have a world full of creatures walking in circles. Which line in our program rewarded intelligence?

=== Is consciousness a loop? <consciousness-is-a-loop>

Here is an idea: what if a loop in the input/output gateways of our brain makes the "thinking of thinking" phenomenon possible?

When you talk, you also hear yourself talking. How come you don't get surprised by what you hear? Your ears don't have a separate input pin for your own voice! In fact, you can think of some of your thinking as talking without making sounds, and redirecting the result back to your brain without the need for hearing it.

Is that enough to make a creature conscious? Remember, even our stupidly simple counter had a feedback loop!

=== How to experiment with self-awareness? <how-to-experiment-with-self-awareness>

In an experiment known as the "rouge test", a bit of rouge is put on the nose of a child, and the child is placed in front of a mirror. Now, if you see a red spot on the nose of the guy in front of you and want to remove it, where would you put your finger? On the mirror, or on *_your own nose_*? Interestingly, many children start touching their own nose in this experiment during the second year of their lives.

How would you put a mirror in our simulated world? Easy! Just draw a second copy of the creature in front of him and feed the movements of the original creature to the copy. Now after some time, disconnect the two and let the copy do whatever it wants to do. How long will it take the first creature to figure out that the guy in front of him is no longer himself?

And here is a more challenging question for you, how would *_you_* figure out that he has figured it out?!

Try giving him a copy that's always one step late. Perhaps all you've taught him is to complain when two movements don't happen at the same time. A very stupid program could do that without even having an opinion about its own existence!

- The #link("https://doi.org/10.1002/dev.420050403")[mirror study by Beulah Amsterdam] concerns children, not machines.

== Folder 5 · Trust! <projects-trust>

#trail(5, "trust")[Back to the chapter]

== Whose coin is it? <platform>

Start with #trail(5, "coins-with-custom-locks")[Bob’s unspent output]. Who can spend it, and under what conditions?

Read the `apply_block` function again. Suppose Charlie and Alice own a shop together and have agreed that neither one of them can spend the shop's money without the other's permission. Where did we put that condition? Nowhere! Our little function doesn't even look at a signature. We've been assuming somebody else did that part of the job.

Now imagine being able to write a little program specifying the conditions under which *your particular money* can be spent. Where would you put the program?

Now, what exactly does "For Bob" mean? How does my stupid program know who Bob is? Interestingly, one of the things stored in an output is a little *_program_*, written in a language called Bitcoin Script! Instead of writing the name of the owner, you specify the conditions under which the money can be spent.

As an example, here is a very simple kind of lock:

```
<Bob's public key> OP_CHECKSIG
```

Bitcoin Script is a stack-based language. Imagine Bob has already put his signature on the stack. The first instruction of our program puts his public key on top of it. The next one takes both of them off the stack, checks the signature against the appropriate transaction data and puts the result back on the stack. If the result is false, goodbye! Of course, Bob has to sign the transaction in which he is *_spending_* the money, not the transaction in which I sent it to him.

Can we put two locks on the same coin, requiring both Alice and Bob to sign in order to spend it? Yes! How about giving 3 people keys, any 2 of whom can spend the money together? That's called a multisignature. Keep the two-lock coin in mind, we'll need it very soon.

=== Colored coins and smart contracts <your-brand-new-token-hosted-by-bitcoin>

*Optional application.* To keep following the payments, skip to #lab("scale")[the channel].

Bitcoin's scripting was sufficient for a lot of use cases, but people began to wonder: what if we want to build custom “tokens” that are transferable, just like Bitcoin, but without all those consensus complexities? Do we really need to implement an entirely new Bitcoin software suite from scratch just to create a new coin? That's not a great idea. What if there are too few users mining our new coin? There must be a smarter way to create new coins without having to worry about double-spending attacks every time.

The answer is simple: instead of viewing Bitcoin purely as a cryptocurrency, think of it as a platform that can host other “tokens” as well. Bitcoin already keeps track of which outputs have been spent. Why not give some of those outputs an additional meaning? If people cannot spend the same Bitcoin output twice, they also won't be able to spend that particular piece of your meme cryptocurrency twice, even if no one is really using it.

This idea led to the concept of hosting sub-currencies within a currency through a technique known as “colored coins.” Imagine you have 1,000,000 satoshis in an output in your wallet. Now you tell everyone that the satoshis in this particular output are also CAT coins. If everyone agrees to treat this as true, those satoshis may gain additional value because people handle them differently. Just like that, you've introduced a new coin.

Of course, this is not the most robust way to do it. Imagine spending a red coin and a blue coin in a single transaction with two outputs. Which of the new coins is red? What color is the transaction fee?! You have to agree on some extra rules for following the colors, and it's your CAT software that has to enforce those rules. Bitcoin itself doesn't give a damn about your cats!

So why make things complicated? Let's embed an entire virtual machine (VM) within a blockchain. This was one of the ideas behind Ethereum, proposed by Vitalik Buterin. A VM is essentially software that simulates an abstract processor with its own instruction set. Remember the first chapter? You have already implemented one! The Ethereum Virtual Machine (EVM), specified in detail by Gavin Wood in the Ethereum Yellow Paper, defines instructions that Ethereum nodes can execute.

This instruction set supports typical operations a regular processor can perform---basic arithmetic, loops, and more. In addition to temporary memory, it allows programs deployed on the blockchain to maintain persistent key-value storage, enabling them to keep track of state over time.

E.g. we can write a program that maintains a KV store mapping addresses to CAT balances, just like our naive implementation of a currency. This time the computers running the program already agree on the order in which the instructions for transferring CATs should be executed!

Ethereum allows us to assign blockchain addresses to programs stored on the blockchain. Just as real users have Ethereum addresses controlled by private keys, Ethereum allows programs to have addresses as well. This means a program can receive ETH just like a user can. The interesting thing is that when you make a call to such a program (Which is known as a *_smart contract_*), you can send it some ETH together with the arguments of the function!

That code determines what happens to the funds. If the call fails, the changes made by that call, including that transfer, are reverted. This doesn't mean you'll get back the money you paid for the computation though!

What happens if I submit a program which has a `while True` in it? Should every computer on the network sit there for the rest of its life running my program?! In Ethereum the operations cost units of something called *_gas_*. A transaction gets a limited budget of it. Running out of gas can abort a computation even when the guy who wrote the program forgot to put a way out of the loop.

You can implement multisignature wallets, Rock/Paper/Scissors games (How the hell do you play that game when everybody can see everybody else's transactions? We'll get back to it!) and even programs that help the blockchain itself handle more transactions.

=== Payment channels and scaling <scale>

Blockchain transactions are expensive. For every transaction you make, data must be processed not just on one computer, but on many computers around the world (Recall that cryptocurrencies are decentralized systems). You can't simply assume that node runners are willing to sacrifice their precious hard disk space for meaningless data.

Even if they don't receive direct payment for storing your data, the system must at least limit spam. Otherwise, people could fill up the blocks by sending large numbers of tiny transactions across the network. Transaction fees are one way of making this expensive.

There is only so much work and space per block. Charging a fee may ration that space but doesn't give us one extra byte! What if I want to make thousands of legitimate microtransactions per second? What if I want to pay a video streamer \$0.0001 per millisecond of video I watch? Do I really have to store all those transactions on the blockchain?

Assuming each transaction occupies 250 bytes, that's 250000 bytes per second. Now, how many people are watching the video? If there are 10000 of us, we are generating 2.5 gigabytes of transactions per second! Clearly, we cannot assume infinite storage or take node runners' resources for granted.

Even if storage were unlimited, someone would still have to validate all those transactions. However, there are some clever techniques that allow blockchains to scale. I'd like to discuss a few of them---not to turn you into a blockchain engineer, but because these ideas are elegant and interesting, and worth exploring in a book like this.

Let's start with a *_payment channel_*. Here's a real-world analogy:

Imagine the blockchain is a bank. You and your friend want to transact frequently, but you don't want to visit the bank every time you make a small payment and incur a fee. At the same time, you still want the security and enforceability that the bank provides.

Here's a clever solution:

Suppose you and your friend each deposit \$50 into the bank (for a total of \$100) and sign a contract stating that \$50 belongs to Alice and \$50 belongs to Bob. Since both of you have signed it, either of you can present this contract to the bank, which can verify the signatures and distribute the funds accordingly.

Now imagine you both sign a new contract stating that \$49 belongs to you and \$51 belongs to your friend. This effectively represents you paying your friend \$1---but without going to the bank or paying any fees.

These contracts include timestamps, and naturally, the contract with the latest timestamp is considered the valid one. But how does the bank know whether a submitted contract is the most recent? What prevents Alice from submitting an older contract (where she still had \$50) and reclaiming money she already paid to Bob?

The solution is this: the bank does not process withdrawals immediately. Instead, it introduces a delay (say, one week) and notifies the other party when a withdrawal request is made.

During this delay, the other party can submit a newer contract if one exists. This proves that the original submitter presented an outdated agreement. As a penalty, the bank can punish the dishonest party---for example, by confiscating their entire balance and awarding it to the other party.

Now replace the \$100 in the bank with our two-lock coin. The signed pieces of paper are transactions spending that coin. This is roughly the idea behind a channel in Bitcoin's *_Lightning Network_*. Of course Bitcoin doesn't call you to see if you have a newer transaction! In the traditional Lightning channel, when replacing an agreement, each party gives the other one a secret which can be used to take the first party's share if he publishes his old version of the agreement. That's why there is a delay before he can spend that part. You, or someone on your behalf, have to be watching the blockchain.

Don't look for a bank comparing the dates of two letters in Lightning. The timestamp was a convenient rule I invented for the bank; the traditional channel uses the revocation mechanism we just described.

Now here is the interesting part. What if Alice has a channel with Bob, and Bob has a channel with Charlie? Can Alice pay Charlie without having to open yet another channel? Charlie picks a secret number and gives Alice its hash. Alice promises Bob a coin if he can give her the number before Friday. Bob promises Charlie a coin if he can give him the number before Thursday. By claiming his coin, Charlie gives Bob the very thing he needs to claim his own coin! And if nothing happens, each payer can eventually get his money back. Notice why I gave Bob an extra day.

We have just put two very interesting things in the lock of a coin, a hash and a time limit. This kind of contract is known as an *_HTLC_* (Hash Time-Locked Contract).

```
Alice  --->  Bob  --->  Charlie
  Friday      Thursday     (deadlines)
```

If Charlie waits until the very last minute *before* Thursday, Bob still needs time to collect from Alice. Reverse the deadlines and see who's going to be unhappy!

Another idea, called *_Plasma Cash_*, was proposed for Ethereum. Imagine giving each coin a serial number and moving the history of the coins to a separate, smaller blockchain. Every once in a while we send a single hash representing a whole bunch of transactions to a smart contract on Ethereum. Now if I want to take a coin back to Ethereum, I have to convince the contract I can withdraw it, and give others time to challenge my claim. But how do I show the history of my coin without giving the contract the entire history of everybody's coins? Keep this question in mind when we get to Merkle trees!

- See the #link("https://lightning.network/lightning-network-paper.pdf")[Lightning paper] and #link("https://ethereum.org/en/developers/docs/gas/")[Ethereum’s gas documentation].

== Counting around a cycle <making-things-hard>

Start with #trail(5, "inventing-a-new-math")[modular arithmetic]. Find the mailbox example in `trust.py`. These are toy numbers for paper and pencil.

Now, let's discuss one of the most fundamental assumptions that made modern cryptography possible. I would like to start with a simple equation. Find $x$ such that:

$ 3^x = 243 $

Finding the correct value of $x$ in such an equation is not going to be difficult. You'll just need to take the logarithm of the right hand side of the equation, and you'll have the correct $x$. You'll basically divide the right hand side by $3$, until it gets $1$. $x$ is the number of times you have done the division.

Let's change the equation a little bit, by switching to a made-up mathematics (E.g mathematics defined on numbers modulo 19) that we discussed earlier! Here is the new equation, try to solve it:

$ 3^x mod med 19 = 4 $

Unfortunately, this equation is not as simple to solve as the previous one. We know how to divide by 3 (Multiply by 13!). But remember, when dividing 243 by 3, the numbers kept getting smaller and smaller. Now divide 4 by 3 in our new math. You get 14! We can still keep dividing until we reach 1, but imagine having to do that with a 256-bit exponent! Let's try the other direction for our little example, by trying different $x$s:

- $3^0 mod med 19 = 1$
- $3^1 mod med 19 = 3$
- $3^2 mod med 19 = 9$
- $3^3 mod med 19 = 8$
- $3^4 mod med 19 = 5$
- $3^5 mod med 19 = 15$
- $3^6 mod med 19 = 7$
- $3^7 mod med 19 = 2$
- $3^8 mod med 19 = 6$
- $3^9 mod med 19 = 18$
- $3^10 mod med 19 = 16$
- $3^11 mod med 19 = 10$
- $3^12 mod med 19 = 11$
- $3^13 mod med 19 = 14$
- $3^14 mod med 19 = 4$

Voila! The solution is $x = 14$! Let's not stop here and keep trying higher $x$s:

- $3^15 mod med 19 = 12$
- $3^16 mod med 19 = 17$
- $3^17 mod med 19 = 13$
- $3^18 mod med 19 = 1$
- $3^19 mod med 19 = 3$
- $3^20 mod med 19 = 9$
- $3^21 mod med 19 = 8$
- $dots.h$

After $3^18$, we'll see that the results are repeating again. It looks like a cycle! In fact, you can start with any number under 19, after multiplying it by 3 for 18 times, you'll get back to that number again! So 14 wasn't our only answer. Add any multiple of 18 to 14 and you have another exponent giving 4. We got lucky with the base too. Try starting from 1 and multiplying by 1 instead of 3. How many times do you have to do it to reach 4?!

$ a times 3^18 mod med 19 = a $

Let's try a different modulus this time. For example, let's try 23. This time, you'll see that we are back at 1 after only 11 iterations! Well, what will we get after 22 iterations? Again 1. It seems like:

$ 3^(m - 1) mod med m = 1 $

But that is not the case! Try 25:

- $3^0 mod med 25 = 1$
- $3^1 mod med 25 = 3$
- $3^2 mod med 25 = 9$
- $3^3 mod med 25 = 2$
- $3^4 mod med 25 = 6$
- $3^5 mod med 25 = 18$
- $3^6 mod med 25 = 4$
- $3^7 mod med 25 = 12$
- $3^8 mod med 25 = 11$
- $3^9 mod med 25 = 8$
- $3^10 mod med 25 = 24$
- $3^11 mod med 25 = 22$
- $3^12 mod med 25 = 16$
- $3^13 mod med 25 = 23$
- $3^14 mod med 25 = 19$
- $3^15 mod med 25 = 7$
- $3^16 mod med 25 = 21$
- $3^17 mod med 25 = 13$
- $3^18 mod med 25 = 14$
- $3^19 mod med 25 = 17$
- $3^20 mod med 25 = 1$

Our prediction didn't work out, the cycle happened after 20 iterations and $3^24$ gave us 6 instead of 1! When the modulus is a prime number other than 3, the prediction is guaranteed to work (Fermat's little theorem). Don't try using the reverse of this statement for recognizing primes though. Try 91!

So, how can we predict a number of steps after which we'll get back to 1 in case of a non-prime modulus? Let's count the numbers between 1 and $m$ that have no common divisor with $m$ other than 1. This number is known as Euler's totient function, named after the Swiss mathematician Leonhard Euler, and can be calculated using the formula below:

$ phi \( m \) = p_1^(k_1 - 1) \( p_1 - 1 \) times p_2^(k_2 - 1) \( p_2 - 1 \) dots.h.c p_r^(k_r - 1) \( p_r - 1 \) $

(Assuming $m = p_1^(k_1) p_2^(k_2) p_3^(k_3) dots.h.c p_r^(k_r)$ where the $p$s are different primes)

Now, Euler's theorem tells us that if $a$ and $m$ have no common divisor other than 1:

$ a^(phi \( m \)) equiv 1 med \( mod med m \) $

So, in the previous example, we know that $25 = 5^2$, therefore, $phi \( 25 \) = 5^(2 - 1) \( 5 - 1 \) = 20$. Start with 1 and multiply by 3 for 20 times, we'll get back to 1! Notice that the actual cycle length might be smaller, but it has to divide the number of steps we took, just like how 11 divided 22 in our experiment with 23.

=== RSA: a mathematical mailbox <a-mathematical-private-mailbox>

Now, using the facts mentioned above, we would like to design a public-key cryptography system. In such a cryptographic protocol, one can encrypt a message $a$ by calculating $A = a^e med mod med m$ (Where $e$ and $m$ are public for everyone), and the receiver can decrypt it by calculating $a = A^d med mod med m$. We are assuming our message is a number between 0 and $m - 1$.

Let's forget about the generalized form of the totient function and only focus on composite numbers of the form $m = p q$ where $p$ and $q$ are two different primes. In this case, the output of the totient function is $phi \( m \) = \( p - 1 \) \( q - 1 \)$ which means, for a message relatively prime to $m$:

$ a^(\( p - 1 \) \( q - 1 \)) equiv 1 med \( mod med m \) $

(You might first think that $e = p - 1$ and $d = q - 1$ are practical candidates for $e$ and $d$, but they are not, since the right hand side of the equation above is $1$ instead of $a$)

Therefore:

$ a^(\( p - 1 \) \( q - 1 \) + 1) equiv a med \( mod med m \) $

We need to find $e$ and $d$ such that $\( a^e \)^d equiv a med \( mod med m \)$. It would be sufficient for $e d$ to be one more than *_any_* positive multiple of $\( p - 1 \) \( q - 1 \)$. In other words, $d$ can be the multiplicative inverse of $e$ modulo $phi \( m \)$. We already wrote the `egcd` function for this job!

Now let's say Bob calculates $e$ and $d$, gives the numbers $e$ and $m$ to Alice and keeps $d$, $p$ and $q$ for himself. Let's say Alice has a message $a$ which she wants to send to Bob. Instead of $a$, she can send $A$ to Bob. Upon receiving it, Bob can get the original message back:

```python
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
```

```
143 7 103
81 42
```

What if Alice's message was 11? Our proof doesn't work anymore! But try the code. You should get 132 and then 11. It still works. Look at the result modulo each prime separately. For each of them either the message is zero modulo that prime and remains zero, or we can use Fermat's little theorem. So the difference between the original and the recovered messages is divisible by both primes, and thus by their product.

This is the mathematical idea behind *_RSA_*. Why did Bob hide $p$ and $q$? Remember how easily we calculated $d$ once we knew those two numbers! In practice very large primes are used. And even with very large primes you shouldn't directly encrypt your letters with this formula. If my message is either "yes" or "no", you can simply encrypt both of them with my friend's public key and compare the results with what I sent him! Real encryption schemes like RSA-OAEP use randomized encoding.

- Compare the mailbox with #link("https://www.rfc-editor.org/rfc/rfc8017")[RFC 8017].

== Stealth addresses! <stealth-addresses>

The Diffie-Hellman key-exchange algorithm allows you to calculate a shared secret between two parties, even when someone is eavesdropping on your communication line. Now instead of two people, imagine there are many people participating in a similar scheme, each having their own public key. Assume one of them wants to send a message to another one in the network, but doesn't want other people in the network to know whom he wants to talk with. As a first step, let's broadcast the message to everyone, instead of routing it to the desired destination. Now how does the poor receiver even figure out that the message was meant for him?

Let's do the same calculation with points on our elliptic curve. Remember that instead of multiplying two numbers we were adding two points, so instead of raising a number to a power we'll be multiplying a point by a number!

- Bob generates a key $m$ (Master private key), and computes $M = m G$ (Master public key).
- Alice generates a temporary key $r$, and publishes the temporary public key $R = r G$.
- Alice can compute a shared secret $S = r M$, and Bob can compute the same shared secret $S = m R$. Both of them are calculating $\( m r \) G$!
- Let's interpret the hash of the shared point as a number $t$ modulo $N$. Alice can calculate a new public key for Bob: $B = M + t G$.
- Bob can compute the corresponding private key $b = \( m + t \) med mod med N$. Multiply it by $G$ and see what you get!

Now, the receiver may listen to all the temporary points broadcast in the network, calculate the corresponding public keys and see if someone was meaning to communicate with him. As an example, Alice could put a lock on a coin using $B$ instead of $M$. Alice knows whose coin it is. Bob can recognize the coin and spend it. But the poor guy sitting there looking for Bob's public key in the transactions never sees that key!

Of course we haven't made the whole transaction invisible. We haven't even tried to hide the amount or the time at which it happened. And how can Bob later prove that he was entitled to something, without having to show everybody which transaction we are talking about?

== Two more constraints <extra-wires>

Use the #trail(5, "do-my-computation")[equations for the wires]. Try a zero and a one on paper before choosing a larger number.

=== Migrating to bit representations <migrating-to-bit-representations>

Obviously, since we can emulate logical operators through plain math operations, we can do pretty amazing stuff too, but the variables in our circuits are normally holding numerical values, and not bits. Fortunately, there are ways we can migrate a numerical variable into its bit representation, by putting constraints like this:

- $a_0 times \( 1 - a_0 \) = 0$
- $a_1 times \( 1 - a_1 \) = 0$
- $a_2 times \( 1 - a_2 \) = 0$
- $dots.v$
- $a_(n - 1) times \( 1 - a_(n - 1) \) = 0$
- $2^0 a_0 + 2^1 a_1 + 2^2 a_2 + dots.h + 2^(n - 1) a_(n - 1) = a$

Assuming the original value is in the variable $a$, given these constraints, the solver has no way but to put the bit representation of $a$ into the variables $a_0 \, a_1 \, dots.h \, a_(n - 1)$, provided that the number fits in $n$ bits and our prime modulus is bigger than $2^n - 1$. Why the second condition? Try describing 0 using 5 bits modulo 19. Both `00000` and `10011` will satisfy your equations!

=== Is this wire zero? <checking-zeroness>

Given two variables $a$ and $z$ (And an auxiliary variable $"tmp"$), we would like to check if the value of $a$ is zero, by enforcing the value of $z$ to be 1 in case $a = 0$ and making it $0$ otherwise.

- $"tmp" times a = 1 - z$
- $z times a = 0$

Now, if $a$ is not zero, $z$ has no choice but to be zero in order to satisfy the second constraint. If $z$ is 0, then $"tmp"$ should be set to the inverse of $a$ in order to satisfy the first constraint. The inverse of $a$ exists, since $a$ is not zero. If $a$ is zero, then the first constraint is reduced to $z = 1$. In this case what should we put in `tmp`? Whatever the hell we want!

== Two bytes in one read? <local-stream>

*Optional programming exercise.* Run `python3 conversation.py` in `examples/5`. Why might we need more than one read to get two bytes?

Start a fresh file, `conversation.py`. Let's simulate a single conversation with a SOCKS5 server in Python. Remember those two telephone handsets? `socket.socketpair()` gives us two telephones that are already connected to each other! We'll use one pair for the conversation between our imaginary browser and the proxy, and another pair between the proxy and our imaginary website. All 3 guys live inside the very same Python program.

The browser is going to ask for a connection to `127.0.0.1`, port 8000, which in our imaginary world is the only website that exists. We don't even need to have a real web server listening on that port.

```python
import socket
import struct

def receive(src, n):
    data = b""
    while len(data) < n:
        part = src.recv(n - len(data))
        if not part:
            raise EOFError()
        data += part
    return data

def relay(src, dst, n):
    dst.sendall(receive(src, n))


browser, client = socket.socketpair()
remote, website = socket.socketpair()
with browser, client, remote, website:
    # Version 5, one method, no authentication
    browser.sendall(bytes([5, 1, 0]))
    version, nmethods = receive(client, 2)
    methods = receive(client, nmethods)
    if version != 5 or 0 not in methods:
        raise ValueError("Unexpected greeting")
    client.sendall(bytes([5, 0]))
    print(list(receive(browser, 2)))

    # CONNECT, IPv4 address, port
    addr = socket.inet_aton("127.0.0.1")
    browser.sendall(bytes([5, 1, 0, 1]) + addr)
    browser.sendall(struct.pack("!H", 8000))

    if receive(client, 4) != bytes([5, 1, 0, 1]):
        raise ValueError("Unexpected request")
    ip = socket.inet_ntoa(receive(client, 4))
    port, = struct.unpack("!H", receive(client, 2))
    print(ip, port)
    if (ip, port) != ("127.0.0.1", 8000):
        raise ValueError("No such website!")

    # We already have a connection to our imaginary website
    client.sendall(bytes([5, 0, 0, 1]) + addr + struct.pack("!H", 9000))
    reply = receive(browser, 10)
    print("Success?", reply[1] == 0)

    browser.sendall(b"Hello!")
    relay(client, remote, 6)
    print(receive(website, 6))
    website.sendall(b"Hi!")
    relay(remote, client, 3)
    print(receive(browser, 3))
```

```
[5, 0]
127.0.0.1 8000
Success? True
b'Hello!'
b'Hi!'
```

== Folder 6 · Fly! <projects-fly>

#trail(6, "fly")[Back to the chapter]

== Where does the extra equation go? <voltage-source>

Use `electronics.py` beside the #trail(6, "components-are-equations")[component equations]. Look for an extra row for the current through the source.

```python
class VoltageSource(Component):
    def __init__(self, volts, a: Var, b: Var, i: Var):
        super().__init__()
        self.volts = volts
        self.a = a
        self.b = b
        self.i = i

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.i.value)
        solver.add_func(self.b.index, lambda: -self.i.value)
        solver.add_func(self.i.index, lambda:
                        self.b.value - self.a.value - self.volts)

        solver.add_deriv(self.a.index, self.i.index, lambda: 1)
        solver.add_deriv(self.b.index, self.i.index, lambda: -1)
        solver.add_deriv(self.i.index, self.a.index, lambda: -1)
        solver.add_deriv(self.i.index, self.b.index, lambda: 1)
```

== A coil with a memory <coil>

An inductor can be as simple as a coil of wire. Here is a very funny thing about the coil. By changing the current through it, you are changing the magnetic field it generates, and by changing the magnetic field passing through a coil you are generating a voltage! In which direction? In the direction that opposes the change of current. Does this remind you of inertia?

In case of a capacitor we had to remember the previous voltage. In case of an inductor we have to remember the previous *_current_*. Let's introduce an extra variable like we did with the voltage source. The extra equation is $L \( i - i_("old") \) \/ d t - \( V_a - V_b \) = 0$, where $L$ is the inductance of the coil in henries.

```python
class Inductor(Component):
    def __init__(self, henries, a: Var, b: Var, i: Var):
        super().__init__()
        self.henries = henries
        self.a = a
        self.b = b
        self.i = i

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.i.value)
        solver.add_func(self.b.index, lambda: -self.i.value)
        solver.add_func(
            self.i.index,
            lambda: self.henries * (self.i.value - self.i.old_value)
            / solver.dt
            - (self.a.value - self.b.value),
        )

        solver.add_deriv(self.a.index, self.i.index, lambda: 1)
        solver.add_deriv(self.b.index, self.i.index, lambda: -1)
        solver.add_deriv(self.i.index, self.i.index,
                         lambda: self.henries / solver.dt)
        solver.add_deriv(self.i.index, self.a.index, lambda: -1)
        solver.add_deriv(self.i.index, self.b.index, lambda: 1)
```

== A transistor in the solver <transistor-model>

Compare the three currents in #trail(6, "components-are-equations")[our model] with the three rows in `electronics.py`. Do they still sum to zero?

```python
class Bjt(Component):
    def __init__(
        self,
        coeff_in,
        coeff_out,
        beta_r,
        beta_f,
        base: Var,
        collector: Var,
        emitter: Var,
    ):
        super().__init__()
        self.coeff_in = coeff_in
        self.coeff_out = coeff_out
        self.base = base
        self.emitter = emitter
        self.collector = collector
        self.beta_r = beta_r
        self.beta_f = beta_f

    def apply(self, solver: Solver):
        b = self.base.index
        c = self.collector.index
        e = self.emitter.index
        k = self.coeff_in
        scale = self.coeff_out
        f, r = 1 / self.beta_f, 1 / self.beta_r

        def forward():
            return scale * (math.exp(k * (self.base.value
                                          - self.emitter.value)) - 1)

        def reverse():
            return scale * (math.exp(k * (self.base.value
                                          - self.collector.value)) - 1)

        def df():
            return k * (forward() + scale)

        def dr():
            return k * (reverse() + scale)

        solver.add_func(c, lambda: forward() - (1 + r) * reverse())
        solver.add_func(b, lambda: f * forward() + r * reverse())
        solver.add_func(e, lambda: reverse() - (1 + f) * forward())

        solver.add_deriv(c, c, lambda: (1 + r) * dr())
        solver.add_deriv(c, b, lambda: df() - (1 + r) * dr())
        solver.add_deriv(c, e, lambda: -df())

        solver.add_deriv(b, c, lambda: -r * dr())
        solver.add_deriv(b, b, lambda: f * df() + r * dr())
        solver.add_deriv(b, e, lambda: -f * df())

        solver.add_deriv(e, c, lambda: -dr())
        solver.add_deriv(e, b, lambda: dr() - (1 + f) * df())
        solver.add_deriv(e, e, lambda: (1 + f) * df())
```

`df` and `dr` are the derivatives of the two diode-like functions with respect to the voltage of the base. Can you see why we added `scale` back to the result before multiplying it by `k`? Look at the first row. The collector current is `forward() - (1 + r) * reverse()`. Increase the collector voltage. Only `reverse` notices, and its input *decreases*, so we get two minus signs and a positive `(1 + r) * dr()`. Increase the base voltage instead and both guys notice. That's the next line of code!

== Plotting the blinker <plot-blink>

Run `python3 plot.py` next to `electronics.py` after installing Matplotlib. Measure a half-cycle against #trail(6, "hello-world")[our prediction].

You can use the `matplotlib` library for plotting the result:

```python
import matplotlib.pyplot as plt

times = [(j + 1) * DT for j in range(len(points))]
plt.plot(times, points)
plt.plot(times, other_points, "--")
plt.xlabel("Time (seconds)")
plt.ylabel("Collector voltage (V)")
plt.show()
```

== Wiring the four stations <radio-wiring>

Run `python3 stations.py` beside `electronics.py` in `examples/6`. Start at #trail(6, "radio-parts")[the amplifier]. Compare the #trail(6, "radio-bench")[four errors]. Which two wires decide whether the whistle changes the height or the spacing of the pulses?

Remember the equation our voltage source gave us? If we ground its negative terminal and ask it for zero volts, its equation simply says that the voltage of the positive terminal is zero. Now subtract `gain*x.value` from the left side of that equation. What have we built? An amplifier! What should we add to the corresponding entry of the Jacobian?

```python
import math
from electronics import (Circuit, VoltageSource, Resistor, Capacitor,
                         Inductor, Diode)

fs = 2_000_000
song = [math.sin(2*math.pi*1000*n/fs) for n in range(fs//250)]

def supply(c, volts):
    source = VoltageSource(volts, c.gnd, c.new_var(), c.new_var())
    c.new_component(source)
    return source

def output(c, part):
    c.new_component(part)
    return part.b

class Amp(VoltageSource):
    def __init__(self, c, node, gain):
        super().__init__(0, c.gnd, c.new_var(), c.new_var())
        self.node, self.gain = node, gain

    def apply(self, s):
        super().apply(s)
        i, x = self.i.index, self.node
        s.add_func(i, lambda: -self.gain*x.value)
        s.add_deriv(i, x.index, lambda: -self.gain)
```

The answer was `-self.gain`. We're assuming an ideal powered amplifier. Its input draws no current. With a gain of 1, why the hell would I pay for a component that gives me back the exact voltage I gave it? Because I can now draw current from the copy without discharging the poor capacitor I was measuring!

For our second component, give me two inputs. If the voltage at the first one is greater than or equal to the second one give me 2 V, otherwise give me −2 V. That's a *_comparator_*. And for the third one give me a resistor whose resistance is either 2 Ω or 100 million ohms, depending on another voltage. There's our electronic switch!

```python
class Compare(VoltageSource):
    def __init__(self, c, plus, minus):
        super().__init__(0, c.gnd, c.new_var(), c.new_var())
        self.plus, self.minus = plus, minus

    def apply(self, s):
        super().apply(s)
        def drop():
            high = self.plus.old_value >= self.minus.old_value
            return -2 if high else 2
        s.add_func(self.i.index, drop)

class Contact(Resistor):
    def __init__(self, control, sign, a, b):
        self.a, self.b = a, b
        self.control, self.sign = control, sign

    @property
    def ohms(self):
        return 2 if self.sign*self.control.old_value > 0 else 1e8
```

Why does `drop` return −2 when I asked for a positive 2? Because we're solving `output - 2 = 0`! Both the comparator and the switch look at `old_value`. Otherwise Newton might turn the switch on and off a hundred times in the middle of solving *one* set of equations. The price we pay is a delay of one step per decision. Here that's half a microsecond. The `@property` lets the old `Resistor` ask for `self.ohms` just as it always did.

```python
def parts():
    c = Circuit()
    mic = supply(c, 0)
    h, v, e, x = [c.new_var() for _ in range(4)]
    q = output(c, Compare(c, h, v))
    c.new_component(Resistor(30000, q, h))
    c.new_component(Resistor(10000, h, c.gnd))
    c.new_component(Resistor(1000, mic.b, e))
    c.new_component(Resistor(1000, supply(c, 4).b, e))
    for sign in [1, -1]:
        a = output(c, Amp(c, e, sign))
        c.new_component(Contact(q, sign, a, x))
    return c, mic, h, v, q, x

def load(c, node):
    t = c.new_var()
    c.new_component(Resistor(50, node, t))
    c.new_component(Resistor(50, t, c.gnd))
    return t

def am_tx(cap=1e-9):
    c, mic, h, v, q, x = parts()
    c.new_component(Resistor(23000, q, v))
    c.new_component(Capacitor(cap, v, c.gnd))
    t = load(c, x)
    return c, mic, (h, v, q, x, t)
```

The last 50 Ω resistor is our *_dummy load_*. It takes the place of an antenna on our desk. The other 50 Ω is the output resistance. With M at zero, predict the height of a positive peak at T. Did you remember the 2 Ω of the switch? I got about 0.98 V. Our carrier is a square wave. Remember those harmonics? Let's keep this station on our imaginary desk!

Give each circuit one input and as many voltmeters as you like. Put their probes on the nodes in the last tuple we returned. Let the solver worry about *all* the currents and voltages, including the ones we're not looking at.

```python
def run(board, samples):
    c, source, probes = board
    solver = c.solver(1/fs)
    traces = [[] for _ in probes]
    for value in samples:
        source.volts = value
        solver.step()
        for trace, node in zip(traces, probes):
            trace.append(node.value)
    return traces

def period(board, volts):
    h, v, q, x, t = run(board, [volts]*500)
    edges = [i for i in range(1, len(q)) if q[i-1] < 0 < q[i]]
    return edges[-1] - edges[-2]
```

```python
def tuner():
    c = Circuit()
    source = supply(c, 0)
    a, u = c.new_var(), c.new_var()
    c.new_component(Inductor(0.001, source.b, a, c.new_var()))
    c.new_component(Capacitor(15.83e-9, a, u))
    c.new_component(Resistor(160, u, c.gnd))
    return c, source, u

def am_rx(cap=10e-9):
    c, source, u = tuner()
    d = c.new_var()
    c.new_component(Diode(32, 1e-7, u, d))
    c.new_component(Resistor(10000, d, c.gnd))
    c.new_component(Capacitor(cap, d, c.gnd))
    p = output(c, Amp(c, d, 1))
    return c, source, (u, d, p, audio(c, p, 7))
```

```python
def fm_rx(cap=330e-12):
    c, source, u = tuner()
    z = output(c, Compare(c, u, c.gnd))
    d = c.new_var()
    c.new_component(Capacitor(cap, z, d))
    c.new_component(Resistor(10000, d, c.gnd))
    ref = supply(c, 1)
    p = output(c, Compare(c, d, ref.b))
    return c, source, (u, d, p, audio(c, p, 9))
```

```python
def audio(c, p, gain):
    a, b, w = [c.new_var() for _ in range(3)]
    c.new_component(Resistor(1000, p, a))
    c.new_component(Capacitor(47e-9, a, c.gnd))
    c.new_component(Resistor(10000, a, b))
    c.new_component(Capacitor(4.7e-9, b, c.gnd))
    c.new_component(Capacitor(2.2e-9, b, w))
    c.new_component(Resistor(100000, w, c.gnd))
    out = output(c, Amp(c, w, gain))
    c.new_component(Resistor(8, out, c.gnd))
    return out
```

== A camera for the television <crt-camera>

In `crt.py`, start with the #trail(6, "crt-sweep")[letter T]. Can the photograph recover every pixel? Next look for the extra stroke on the Moon. Run `python3 crt.py`.

```python
import math

def photograph(w, h, signals):
    light = [[0]*w for _ in range(h)]
    x = y = 0
    for u, v, b in signals:
        dx, dy = u-x, v-y
        steps = max(1, math.ceil(max(abs(dx), abs(dy))))
        for i in range(1, steps + 1):
            col = round(x + dx*i/steps)
            row = round(y + dy*i/steps)
            light[row][col] += b/steps
        x, y = u, v
    return [bytes(min(255, round(a)) for a in row)
            for row in light]

assert photograph(5, 3, scan(letter)) == list(map(bytes, letter))
```

What's all this business with `steps`? Suppose the spot moves four squares in one tick. It didn't disappear from here and magically appear over there. It went through the other squares too! So we divide that tick into four little intervals and give each square a quarter of the light. Notice the `+=`. Going over a bright spot with the beam off doesn't erase the light that has already entered our camera.

```python
def moon():
    sky = [[0]*96 for _ in range(72)]
    for y in range(72):
        for x in range(96):
            if (x-48)**2 + (y-36)**2 < 27**2:
                shadow = (x-59)**2 + (y-30)**2 < 26**2
                sky[y][x] = 24 if shadow else 255
    for x, y in [(13, 18), (34, 6), (81, 11), (88, 52), (9, 60)]:
        sky[y][x] = 200
    return sky

def save(name, rows):
    with open(name, "wb") as f:
        f.write(f"P5 {len(rows[0])} {len(rows)} 255\n".encode())
        f.writelines(rows)

if __name__ == "__main__":
    picture = moon()
    h, w = len(picture), len(picture[0])
    with open("beam.csv", "w") as f:
        for x, y, b in scan(picture):
            print(x, y, b, sep=",", file=f)
    save("tv.pgm", photograph(w, h, scan(picture)))
    save("oops.pgm", photograph(w, h, scan(picture, False)))
```

== An AC motor with a magnet that doesn’t exist <ac-motor>

Keep `motors.py`, `physics.py` and `electronics.py` together. Run `python3 motors.py` past the #trail(6, "motor-load")[brake experiment]. Watch the angle, then swap two phases.

Put a compass on the table and move a magnet around it. The needle tries to follow. Did I just build a motor? Well, who's going to move the magnet?! Let's screw three electromagnets to the table and see if we can make their *combined field* go around the compass without moving any of them.

#plate("motor-stator.svg", 100%)[Three stationary winding axes, 120 degrees apart. Positive current gives a field pointing towards the letter. Negative current reverses it. On the right is a rotor made of conducting bars joined by rings at both ends. Where would you connect the battery to this guy?]

Give each winding a 50 Hz alternating current with a peak of one ampere. But don't let them all reach their peaks at the same time. Give B a third of a cycle's delay with respect to A, and C another third with respect to B. There's our *_three-phase_* supply. Notice the two different jobs we gave the number 120. One is an angle between coils in *space*. The other is a delay between waves in *time*.

#plate("motor-phases.svg", 100%)[The currents in A, B and C for one 20 ms cycle. Pick a column and read down to the little compass. The long arrow is the sum of the three fields. At 60 degrees both A and B have half an ampere. Where is the other ampere going?]

At time zero we have `1, -0.5, -0.5`. Add them up. Zero! So why the hell is the needle pointing to the right? Because we're adding *arrows*. Reverse B and C and halve their lengths. Their vertical components cancel. Each contributes another quarter to the right. Our total is 1.5 units to the right. Now do the same calculation a sixth of a cycle later.

Append this to `motors.py`. We'll give each ampere one unit of field along its own axis. For this part I give you the currents themselves. If you give me voltages instead, I'll have to worry about the resistance and inductance of each winding and what the rotor is doing to it too!

```python
from math import pi, cos, sin, hypot, atan2, degrees

def field(t, reverse=False):
    axes = [0, 2*pi/3, 4*pi/3]
    angle = 2*pi*50*t
    amps = [cos(angle-a) for a in axes]
    if reverse:
        amps[1], amps[2] = amps[2], amps[1]
    x = sum(i*cos(a) for i, a in zip(amps, axes))
    y = sum(i*sin(a) for i, a in zip(amps, axes))
    return amps, x, y

if __name__ == "__main__":
    for n in range(6):
        amps, x, y = field(n/300)
        direction = round(degrees(atan2(y, x))) % 360
        print([round(i, 1) for i in amps],
              round(hypot(x, y), 1), direction)
```

```
[1.0, -0.5, -0.5] 1.5 0
[0.5, 0.5, -1.0] 1.5 60
[-0.5, 1.0, -0.5] 1.5 120
[-1.0, 0.5, 0.5] 1.5 180
[-0.5, -0.5, 1.0] 1.5 240
[0.5, -1.0, 0.5] 1.5 300
```

The last two columns give us the length and direction of the resulting arrow. Now change `field(n/300)` to `field(n/300, True)`. I exchanged two wires. Which way is the arrow going now? Did I change the frequency of any of the three signals?

=== Why is the rotor losing the race? <motor-slip>

If we put a permanent magnet in the middle and get it to follow the field, we have a *_synchronous motor_*. With one pair of poles, 50 cycles per second give us $50 times 60 = 3000$ revolutions per minute. Under load the magnet can trail the field by an angle and still keep up with it. Imagine two guys running around a track a meter apart at exactly the same speed.

Now replace the magnet with that funny cage in the drawing. As the field sweeps past the bars it induces voltages in them. The rings give the currents a way to go around. What happens to a wire carrying current in a magnetic field? We're back to our steering wheel! The torque tends to reduce the relative motion. We have an *_induction motor_*, and we didn't have to get a single wire from the battery to the rotor.

Suppose the cage actually catches up. Ride on one of the bars. How fast does the field go past you? Zero! There goes our induced voltage and, once the currents die away, our torque. To keep pulling a load we need some *_slip_*. With two pairs of poles we get half the field speed, 1,500 rpm. If the shaft does 1,440 rpm the slip is $(1500 - 1440) / 1500 = 0.04$. In the rotor's frame the field goes through $0.04 times 50 = 2$ electrical cycles a second.

=== But I only have one phase! <motor-start>

Give a symmetrical cage motor just one winding. The field gets bigger, vanishes, comes back pointing the other way and vanishes again. What exactly did I do to tell the shaft whether to start clockwise or counterclockwise? Nothing!

#plate("motor-start.svg", 100%)[One AC source, two windings at right angles. A capacitor in series with the auxiliary winding shifts its current relative to the main one. Below is the ideal case of equal peaks and a quarter cycle's lead. Follow the two currents at 0, 5, 10 and 15 ms.]

Put the main winding along X and the auxiliary one along Y. In the ideal drawing the field points up, right, down, left and up again. In an actual motor the phase difference depends on both windings, the capacitor and the load. Even an ellipse instead of a circle can get us started. Some motors disconnect the starting winding once the rotor gets going.

== Replaying the crosswind <steer>

Run `python3 landing.py` beside `physics.py`. Find the #trail(6, "landing-wind")[three-second row] in `landing.csv`. Can you predict the sign of the thrust from position alone?

```python
def steer(gains, guard=True, wind=0.6, dt=0.01):
    motor = Controller(gains, guard)
    x, u = 8, 2
    path = []
    flight = drop(dt=dt)
    for here, there in zip(flight, flight[1:]):
        t, h, v, up = here
        step = there[0] - t
        limit = min(up/4, math.sqrt(20**2 - up**2))
        side = motor.push(-x, -u, 0, -limit, limit, step)
        path.append((t, h, x, u, side))
        x, u = move(x, u, side + wind, step)
    path.append((flight[-1][0], flight[-1][1], x, u, 0))
    return path

lateral = (4, 2, 3)

if __name__ == "__main__":
    for gains, guard in [(off, True), (lateral, False),
                         (lateral, True)]:
        path = steer(gains, guard)
        t, h, x, u, _ = path[-1]
        ok = h == 0 and abs(x) < 1 and abs(u) < 0.5
        print(round(x, 3), round(u, 3), ok)

    import csv
    with open("landing.csv", "w", newline="") as f:
        log = csv.writer(f)
        log.writerow(["t", "h", "x", "u", "side"])
        log.writerows(path)
```

== The cutter on the shoulder <shoulder>

Run `python3 mill.py` beside `patches.py` and `teapot.json`. After the #trail(6, "ball-end-mill")[string test], watch the error as one move becomes 32. We’re simulating a path, not driving a machine.

On a real job I'd want to remove most of the metal quickly with a stiff tool, in successive layers, limiting how much of the cutter engages the material at a time. That's *_roughing_*. Our `leave` is a crude allowance along the approach direction. A CAM program can keep track of the remaining stock and send a smaller tool just to the places the big one couldn't reach. This is called *_rest machining_*.

What about those last little ridges in the picture of the cutter? On a flat surface take two parallel finishing passes with a ball of radius $R$, a distance $s$ apart. At the point halfway between them, Pythagoras gives us the height of the *_scallop_*:

$ h = R - sqrt(R^2 - (s \/ 2)^2) $

With a 5 mm radius and a 1 mm *_stepover_* I get about 0.025 mm. Halve the stepover and it drops to about 0.0063 mm. You pay for it with about twice as many passes. Notice that both numbers are invisible to our one-millimeter cubes! And that a *smaller* ball at the same stepover can leave a *higher* ridge.

=== Five motors, one point <tool-center>

So far we did all our cutting with the two rotary axes parked. Let's make them earn their salaries. I want to follow a diagonal across the curved shoulder of the original teapot. Throw away the cubes for a minute and give me back our smooth patch.

Put a dot on the surface. Where should the center of the ball be? Move away from the dot by one radius along the outward surface normal. Now tilt the shaft a bit, keeping the ball center where it was. Did the dot move? No! We just separated two decisions: where the cutter touches the surface, and which way the rest of the pencil points.

```python
def shoulder(t):
    u, v = 0.25 + 0.55*t, 0.20 + 0.58*t
    net = nets[4]
    p = patch(net, u, v)
    du = patch(net, u + 0.0001, v) - p
    dv = patch(net, u, v + 0.0001) - p
    normal = du.cross(dv).norm()
    center = p * 16 + normal * 2
    axis = (normal + du.norm() * 0.25).norm()
    return center, axis
```

The first four patches were the rim. Number 4, counting from zero, is the first piece of the body. Move a tiny amount in each of the two directions of that patch. Recognize the cross product from *See!*? We're approximating the normal of a curved surface with a very small triangle. Swap the two sides and we'll try to put the center *inside* the pot!

The `axis` points from the ball towards the spindle. I've leaned it towards `du` by about 14 degrees. Right on the axis of a spinning ball the surface speed due to rotation is zero. A little tilt brings a faster moving part of the edge into contact. It can also help us miss a neighboring feature. A normal and a tilt alone don't tell us that the rest of the cutter clears the pot.

Now for the trick. Put the origin at the intersection of our two rotary axes and pretend that's also the origin of the drawing. Use the #trail(3, "matrices-programmable-math-objects")[rotations from our renderer]. First spin around Z by C, then tilt around Y by B. I'll use right-handed rotations of the work itself, in radians. If I do that to `axis`, I want to get exactly the vector pointing straight up the spindle!

```python
def rotate(p, b, c):
    x = p.x * math.cos(c) - p.y * math.sin(c)
    y = p.x * math.sin(c) + p.y * math.cos(c)
    return (x * math.cos(b) + p.z * math.sin(b), y,
            -x * math.sin(b) + p.z * math.cos(b))

def joints(t):
    center, a = shoulder(t)
    b = math.atan2(math.hypot(a.x, a.y), a.z)
    c = math.atan2(a.y, -a.x)
    return (*rotate(center, b, c), b, c)
```

Look down on the table. `atan2` lets us find an angle without losing track of the quadrant. C turns the horizontal part of the arrow towards *negative X*. The arrow is now in the XZ plane. Its horizontal length is `math.hypot(a.x, a.y)`. B stands it up. Apply those same two rotations to the *center* and we know where to put all three slides. This is *_inverse kinematics_*.

Try an arrow pointing at you, along negative Y. C is a negative quarter turn and B is a positive quarter turn. Where does a point $\( x \, y \, z \)$ end up? At $\( z \, -x \, -y \)$. There's our `front` function! In an actual controller you'd have to account for the work offset, actual pivot locations, tool length and the machine's sign conventions. Our chosen tool reference point is the ball center.

Imagine keeping a pencil point on a mark 40 mm from the center of a rotating record. Turn the record a quarter turn. The mark went from `(40, 0)` to `(0, 40)`. Where should the pencil be halfway through? At about `(28.28, 28.28)`. But if my two slides go halfway to their destinations they'll put it at `(20, 20)`! We missed by almost 12 mm *without making a single mistake at either end*.

Coordinating the linear axes with the rotary ones to keep the specified tool point on its path relative to the work is the idea behind *_tool center point control_* (TCP). Depending on the machine, some of the arithmetic may already have been done by the postprocessor. You certainly don't want both guys compensating for the same rotation!

=== How fast is a degree? <five-motors>

One motor has to turn a fraction of a radian. Another has to move a few millimeters. Which one should we wait for? Let's give each a speed limit, divide its distance by that limit and pick the *longest time*. We'll also ask for at most 20 millimeters of straight-line travel between successive ball centers per second of allotted time. These are numbers for our simulation.

```python
limits = (40, 40, 40, 0.5, 0.6)

def controller(n):
    q = joints(0)
    for i in range(n):
        end = joints((i+1)/n)
        delta = [y-x for x, y in zip(q, end)]
        p, _ = shoulder(i/n)
        r, _ = shoulder((i+1)/n)
        times = [abs(d)/s for d, s in zip(delta, limits)]
        seconds = max((r-p).length()/20, *times)
        ticks = max(1, math.ceil(seconds * 1000))
        for j in range(ticks):
            f = j/ticks
            yield (i+f)/n, [x + f*d for x, d in zip(q, delta)]
        q = end
    yield 1, q

for n in [1, 8, 32]:
    worst = 0
    for tick, (t, q) in enumerate(controller(n)):
        center, _ = shoulder(t)
        wanted = rotate(center, q[3], q[4])
        worst = max(worst, math.dist(wanted, q[:3]))
    print(n, tick, round(worst, 4))
```

Every millisecond we hand all five motors a new target. For each tick we also ask where the desired ball center would be with the table in its *current* orientation. The distance from there to the actual slide command is our error in millimeters, assuming the motors obey perfectly. Run `python3 mill.py`. What happens as we chop the trip into shorter moves?

```
1 1479 0.2763
8 1535 0.0093
32 1546 0.0006
```

One move took 1,479 milliseconds. With 32 moves we took a little longer, but look at the worst error we saw at the ticks! Don't go advertising a machine accurate to 0.0006 mm. We're measuring one interpolation error on one short path. We didn't even measure the error in the angle of the shaft. Try printing `joints(0)` and `joints(1)` and see if you can find a single motor that got the day off.

One last timing puzzle: print `times` for `controller(1)`. None of the five motors asked for 1,479 ms. Which *sixth* limit did?

See how much we asked of our elevator! Each servo has to compare its command with a reading from an encoder and try to close the gap. Our little planner can demand an instantaneous change of speed at a corner. A real motion planner looks ahead to see when it needs to start slowing down. If I let it round a corner to save time, I also have to tell it how far it's allowed to wander from the path.

One last bug for you. Point the shaft straight up. What value of C should I use? *Any* value! Now lean the shaft just a tiny bit one way and then the other. The answer from `atan2` can jump by half a revolution. That's a *_singularity_*. Choosing a continuous set of angles within the travel limits, planning retracts and checking the swept volume of the whole assembly are some of the reasons you can't send our list of five numbers straight to a machine.

- *Five motors.* Compare our tilting table with #link("https://linuxcnc.org/docs/stable/html/motion/5-axis-kinematics.html")[LinuxCNC's five-axis drawings]. What changes when the axes don't meet at the origin?
