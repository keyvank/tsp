#import "style.typ": plate, soundtrack, trail, finale, lab, route-board

= Compute! <compute>

#soundtrack("Computer Love", "Kraftwerk")

Imagine, for a moment, that a catastrophic event occurs, causing us to lose all the technology we once had. All that remains is ashes, and our situation is similar to humanity's early days millions of years ago. But there's one key difference: we still have the ability to read, and fortunately, many books are available that explain how our modern technology once worked. Now, here's an interesting question: How long would it take for us to reach the level of advancement we have today?

If I had to bet, I'd say a few decades. That's a wild guess! Having the drawings of a modern CPU wouldn't give us a factory capable of making one. We'd need tools for making the tools, people who know how to use them, a source of power, materials of ridiculous purity, and so on. The part that gives me some hope is that once we've made even a few simple tools, we can use them to make better ones. In other words, *_technology can accelerate the creation of more technology!_*

== Which came first, the compiler or the code? <which-came-first-the-chicken-or-the-egg>

Just like the chicken-and-egg paradox, I've often wondered how people built the very first compilers and assemblers. What language did they use to describe the first assembly languages? Did they have to write early assembler programs directly in 0s and 1s? Well, if all you have is a machine that understands 0s and 1s, you can still translate a small program into those 0s and 1s yourself! As an example, here is one way we could build a C compiler from scratch:

+ First, you write a C compiler directly in machine code or assembly (or some other lower-level language).
+ Next, you rewrite the same C compiler in C.
+ Then, you compile the new C source code using the compiler written in assembly.
+ Now try compiling the C source code again, this time using the program you just generated! If everything works fine, you can keep this binary and completely discard the assembly implementation.

== When the dominoes fall <when-the-dominoes-fall>

By the way, I cheated in the very first step. I gave you a machine that “understands” 0s and 1s. What the hell does it mean for a piece of metal to understand anything?!

Suppose I put a 1 on a wire and, as a result, a light turns on. Interesting. But if I want to do a billion things one after the other, who's going to be sitting there watching the light to decide what to do next?

One falling domino can knock over the next. Can the light press the next button? Our push-button has two inputs: electricity and a finger. Its output is electrical. We're one finger short!

#plate("pushbutton.svg", 71%)[A push-button converts an electrical and a mechanical cause to an electrical effect.]

Can we do that with water? Imagine a faucet that water itself can open. The spring pushes the block down, closing the path from left to right. Send water up the middle pipe and its pressure lifts the block. Now the flow from one faucet can open the next one.

#plate("faucet.svg", 72%)[The flow of water coming from the controller input opens up the gate and allows the water to flow from left to right.]

Try opening the faucet just a little bit. Our valve needn't be limited to “open” and “closed”. And if we arrange for the control pressure to push on a large enough surface, even a small change in pressure can move the valve against the spring. Making the pipe thinner won't magically give us more force!

There's also a well-known name for the electronic version of our imaginary faucet: a *_transistor_*!

In 1947, two American physicists working at Bell Labs, John Bardeen and Walter Brattain, managed to make a signal applied to one gold contact affect the current flowing through another one on a piece of germanium. The exciting part? The signal got amplified! They shared the 1956 Nobel Prize in Physics with William Shockley for their work on semiconductors and the transistor.

Where is the extra energy coming from? Stop supplying water on the left and see how much water you can get out of our amplifier! Now keep the valve half open and make the pressure in the small pipe go up and down a little bit around its original value, like a sine wave. If the valve is reasonably linear in this range, we'll see the same little dance in a much larger flow. Our favorite guitarist doesn't have to supply all the energy needed to shake the speakers of a stadium with his fingers!

Why use electrical signals instead of plumbing in a computer?

- We can manufacture enormous numbers of tiny switches and their connections on a single chip.
- Electrical signals can travel very quickly along a wire. The individual electrons in the metal don't have to race from one end to the other!

== Our first circuit simulator <taming-the-electrons>

I'm going to cheat once more and borrow your computer to build mine! We'll give Python the job of figuring out what happens to each switch when we play with the other switches.

Usually you'd describe a circuit in a Hardware Description Language (HDL) and let a piece of software simulate it for you. We'll write that piece of software too. There is one job I won't allow Python to do, though. When it's time for our computer to add 5 to 8, I don't want to see `5 + 8` anywhere in the implementation of the adder!

For a short trip, stop at #trail(1, "make-it-count")[the counter]. For the whole machine, keep going until it prints 13. The complete programs are in `examples/1`.

Let's start with a single wire. What exactly am I putting on it when I say I'm putting a 1 on it?

== Voltage needs a reference <everything-is-relative>

The very first term you encounter when exploring electricity is "voltage," so it's essential to grasp its meaning before studying how transistors behave under different voltages. Formally, voltage is the difference in electric potential energy *_per unit of charge_* between two points in a circuit. To understand this concept, let's set aside electricity for a moment and think about heights.

Lift a book, then let go. Where did the energy for that bang come from? We stored it in lifting the book.

If you remember high school physics, you'll know that the potential energy of an object near the Earth's surface can be calculated using the formula: $U = m g h$, where $m$ is the mass of the object, $h$ is its height above the ground, and $g$ is the acceleration due to gravity (approximately $9.8 thin m \/ s^2$).

According to this formula, when the object is on the ground ($h = 0$), the potential energy is also $U = 0$. But here's an important question: does that mean an object lying on the ground has no potential energy?

With the ground as our reference, zero is exactly right. But dig a hole under the object. It can still fall and do some damage! Keeping the old reference, what's its potential energy at the bottom of the hole? *_Negative!_*

#plate("potential.svg", 64%)[We _assume_ that the height on the ground is 0, although you can reach lower heights by digging the ground! Height and potential energy are relative concepts.]

It takes energy to pull opposite charges apart too.

That's essentially how batteries work. They use chemical reactions to keep a potential difference between their two poles. When you connect the two poles of a battery through a light bulb, the electrons "fall" through the bulb, releasing energy in the process. By the way, $Delta U = q Delta V$. For a negative charge, going *_up_* in voltage means going *_down_* in potential energy!

Now imagine I drop two identical objects instead of one. I have twice as much energy available, but did I double the height of the building?! The same thing happens with electricity. Twice as much charge passing through our light bulb with the same voltage transfers twice as much energy. That's why we divided the difference in potential energy by the amount of charge in our definition of voltage!

== Wires with four possible answers <pipes-of-electrons>

Our switch has three terminals. One controls the path between the other two. Before building it, let's model the “pipes” that connect our switches, i.e. the *_wires_*.

In our digital circuits we'll use a low voltage for 0 and a high voltage for 1, both measured relative to a reference we call *_ground_*. Real chips accept *ranges* of voltages. Between the two ranges there may be voltages for which the manufacturer doesn't promise you either answer. Check the specifications of the particular chip before deciding what counts as high!

At first glance, it might seem that we could model a wire using a single boolean value: `false` to represent zero and `true` to represent one. However, this approach fails to account for all the possible scenarios that can arise in a circuit simulator.

For example, consider a wire in your simulator that isn't connected to either the positive or negative pole of a battery. Should we put a 0 on it or a 1? Now imagine a wire that connects a high-voltage (1) wire to a low-voltage (0) wire. What would the voltage of this intermediary wire be? In the first case nobody is telling our simulator what to put on the wire, and in the second case two different guys are telling it two contradictory things!

Don't try connecting the two poles of a battery together to see what the answer is! The current can be dangerously large. Even an undriven wire can have a voltage, e.g. because of charge left on it. Our simulator won't calculate either the current or that voltage.

Instead, we'll give our imaginary wire four possible answers. Only two of them are bits:

- `Z` state - Nobody is actively driving the wire. Plenty of things may still be connected to it!
- `0` state - The wire is connected to a ground voltage source and has 0 voltage.
- `1` state - The wire is driven high (Let's pick 5 V as our high voltage).
- `X` state - The wire's voltage cannot be determined, e.g. because it is connected to both a 5.0 V and a 0.0 V voltage source simultaneously.

#plate("wires.svg", 83%)[4 different wire states]

Think of a wire as a list of drivers. Ignore the ones that say `Z`. If everybody lets go, the answer is `Z` (Unless we've supplied a fallback). If the remaining guys all say `1`, we have a `1`, and similarly for `0`. If they disagree, or even one of them says `X`, we return `X`. That last answer means “I don't know”, not “I measured a short circuit”.

Here’s our entire rule for combining two answers. A `*` stands for anything, even `X`.

#table(
    columns: 3,
    table.header([A], [B], [A + B],),
    [Z], [\*], [\*],
    [\*], [Z], [\*],
    [X], [\*], [X],
    [\*], [X], [X],
    [0], [0], [0],
    [1], [1], [1],
    [0], [1], [X],
    [1], [0], [X],
)

Open `circuit.py`. Append the Python definitions in order, even when I give you two or three different versions of the same gate! Put the experiments starting with `if __name__` in a second file, `try_it.py`, beside it, with `from circuit import *` as its first line. Replace the experiment each time and run `python3 try_it.py`. This way we'll always be trying the latest version of our circuit.

```python
FREE = "Z"
UNK = "X"
ZERO = 0
ONE = 1


class Wire:
    def __init__(self):
        self._drivers = {}
        self._assume = FREE

    def assume(self, val):
        self._assume = val

    def get(self):
        curr = FREE
        for b in self._drivers.values():
            if b == UNK:
                return UNK
            elif b != FREE:
                if curr == FREE:
                    curr = b
                elif b != curr:
                    return UNK
        return curr if curr != FREE else self._assume

    def put(self, driver, value):
        is_changed = self._drivers.get(driver) != value
        self._drivers[driver] = value
        return is_changed
```

By the way, `self` is the particular wire I'm talking to. `w.put("Alice", 1)` will look up the `put` method and give it `w` as its first argument. Why didn't I write `self` in the call? Python did it for me! `put` records what one driver says. `get` looks at all their answers and returns a symbol. We'll have to wait until *Fly!* to actually calculate voltages.

The dictionary keeps only the last value from each driver. If Alice changes her mind, she replaces her old answer. She doesn't get two votes!

The `put` function also checks whether there has been a change in the values applied to the wire. This will later help our simulator determine if the circuit has reached a stable state, where the values of all wires remain fixed.

In some cases---particularly in circuits containing feedback loops and recursion---it is necessary to assume that a wire already has a value in order to converge on a solution. For this purpose, we have designed the `assume()` function, which allows us to assign an assumed value to a wire if no gates have driven a value into it. If you don't yet fully understand what the `assume()` function does, don't worry---we'll explore its usage in the next sections.

Try this in a Python shell after `from circuit import Wire`: put `w = Wire()` and `w.assume(0)`. Now `w.put("Alice", 1)` gives Alice the last word. After `w.put("Bob", 0)`, what does `w.get()` say? `X`! Ask Bob to let go by putting `"Z"` instead of 0. You'll see 1 again. Let Alice go too and you'll see our assumed 0 come back. Nobody erased that assumption!

=== Two kinds of switch <magical-switches>

Now that we've successfully modeled wires, it's time to implement the second most important component of our simulator: the transistor.

The transistors we are going to simulate are imaginary three-pin switches. I borrowed the names of the pins from a kind of transistor we'll see in the last chapter: *_base_*, *_collector_* and *_emitter_*. In our simulator the base is the controller, the collector is the input and the emitter is the output. When the switch is on, whatever you put on the collector will appear on the emitter.

If I had named those three pins `control`, `in` and `out`, in that order, I could have saved you some confusion! The switches we are trying to imitate are MOS transistors. A voltage on the gate relative to the source controls conduction between source and drain. Our Python switches don't know anything about those voltage differences, and they only copy in one direction. Don't use the names here to figure out how to connect an actual bipolar transistor in *Fly!*

This key behavior means that turning off the transistor does not set the *_emitter_* to `0` but instead puts a `Z` on it. Some other transistor might still be putting a `1` on the very same wire!

We can also describe the wire arithmetic of a transistor using the following table:

#table(
    columns: 3,
    table.header([B], [C], [E],),
    [0], [0], [Z],
    [0], [1], [Z],
    [1], [0], [0 (Strong)],
    [1], [1], [1 (Weak)],
)

The transistor we have been discussing so far is a Type-N transistor. The Type-N transistor turns on when the base wire is driven with a `1`. There is also another type of transistor, known as Type-P, which turns on when the base wire is driven with a `0`. The truth table for a Type-P transistor looks like this:

#table(
    columns: 3,
    table.header([B], [C], [E],),
    [0], [0], [0 (Weak)],
    [0], [1], [1 (Strong)],
    [1], [0], [Z],
    [1], [1], [Z],
)

Assuming we define a voltage of *_5.0V_* as `1` and a voltage of *_0.0V_* as `0`, a wire is driven with a *_strong_* `0` when its voltage is very close to 0 (e.g., 0.2 V), and a *_strong_* `1` when its voltage is close to 5 (e.g., 4.8 V). The truth is, the transistors we build in the real world aren't ideal, so they won't always provide strong signals. A voltage of 4.0 V for example could be considered a *_weak_* `1`, and a voltage of 1.0 V a *_weak_* `0`. Type-P MOS transistors are very good at passing a strong `1`, but their `0` signals tend to be weak. On the other hand, Type-N MOS transistors pass a strong `0`, but their `1` signals are weak. By using both types of transistors together, we can build logic gates that provide strong outputs in both cases. I'm using “strong” here to talk about how close we get to the desired voltage, not how much current we can supply. We'll ignore both effects in Python.

=== A transistor in Python <the-transistor>

In our digital circuit simulator, we'll have two different types of components: primitive components and components that are made of primitives. We'll define components as primitives when they can't be described as a group of smaller primitives.

For example, we can simulate Type-N and Type-P transistors as primitive components, since everything else can be constructed by combining Type-N and Type-P transistors together.

```python
class NTransistor:
    def __init__(self, in_base, in_collector, out_emitter):
        self.in_base = in_base
        self.in_collector = in_collector
        self.out_emitter = out_emitter

    def update(self):
        b = self.in_base.get()
        if b == ONE:
            return self.out_emitter.put(self, self.in_collector.get())
        elif b == ZERO:
            return self.out_emitter.put(self, FREE)
        else:
            return self.out_emitter.put(self, UNK)


class PTransistor:
    def __init__(self, in_base, in_collector, out_emitter):
        self.in_base = in_base
        self.in_collector = in_collector
        self.out_emitter = out_emitter

    def update(self):
        b = self.in_base.get()
        if b == ZERO:
            return self.out_emitter.put(self, self.in_collector.get())
        elif b == ONE:
            return self.out_emitter.put(self, FREE)
        else:
            return self.out_emitter.put(self, UNK)
```

Our primitive components are classes with an `update()` function. The `update()` function is called whenever we want to calculate the output of the primitive based on its inputs. As a convention, we will prefix the input and output wires of our components with `in_` and `out_`, respectively.

Sometimes, the inputs of a component might not be ready when the `update()` function is called. For example, if the `base` wire is in the `Z` state, there might be another transistor that needs to be updated before the current transistor can calculate its output. But what if you have simply forgotten to connect the wire to anything? We can't wait for the rest of our lives for you to connect it! We put an `X` on the output for now. If the input gets a meaningful value later on, the transistor will update its output too.

Additionally, remember that the `put()` function of the `Wire` class also returns a boolean value. This value indicates whether the driver of that wire has placed a new value on the wire. A new value on a wire means there has been a change in the circuit, and the entire circuit needs to be updated again.

=== When has a circuit settled? <the-circuit>

Now, it would be useful to have a data structure for keeping track of the wires and transistors allocated in a circuit. We will call this class `Circuit`. It will provide methods for creating wires and adding transistors. The `Circuit` class is responsible for calling the `update()` function of the primitive components and will allow you to calculate the values of all the wires in the network.

```python
class Circuit:
    def __init__(self):
        self._wires = []
        self._comps = []

        self._zero = self.new_wire()
        self._zero.put(self, ZERO)
        self._one = self.new_wire()
        self._one.put(self, ONE)

    def one(self):
        return self._one

    def zero(self):
        return self._zero

    def new_wire(self):
        w = Wire()
        self._wires.append(w)
        return w

    def add_component(self, comp):
        self._comps.append(comp)

    def num_components(self):
        return len(self._comps)

    def update(self):
        has_changes = False
        for t in self._comps:
            has_changes = has_changes | t.update()
        return has_changes

    def stabilize(self, limit=1000):
        for _ in range(limit):
            if not self.update():
                return
        raise RuntimeError("The circuit didn't stabilize!")
```

The `update()` method of the `Circuit` class calculates the values of the wires by iterating through the transistors and calling their update method. In circuits with feedback loops, a single iteration of updates may not be sufficient, and multiple iterations may be needed before the circuit reaches a stable state. To address this, we introduce an additional method specifically designed for this purpose: `stabilize()`. This method repeatedly performs updates until no changes are observed in the wire values, meaning the iteration has stopped changing its mind. An `X` that stays `X` is also a perfectly stable answer as far as this loop is concerned! By the way, why `|` instead of `or`? Once the first component reports a change, Python's `or` could skip calling the remaining ones!

Why did I put a limit on the number of iterations? Are there circuits that never stabilize? We'll build one of those too!

Our `Circuit` class also provides global `zero()` and `one()` wires, which can be used by components requiring fixed `0` and `1` signals. These wires function like battery poles in our circuits.

Electronic components can be defined as functions that take a circuit as input and add wires and transistors to it. Let's explore the implementation details of some of them!

=== Logic with missing inputs <life-in-a-non-ideal-world>

A NOT gate turns 0 into 1 and 1 into 0. What should it make of a wire nobody is driving?

#table(
    columns: 2,
    table.header([A], [NOT A],),
    [0], [1],
    [1], [0],
    [Z], [X],
    [X], [X],
)

// example: direct-not
The following is an example of a NOT gate constructed using a P-type and an N-type transistor:

```python
def Not(circuit, inp, out):
    circuit.add_component(PTransistor(inp, circuit.one(), out))
    circuit.add_component(NTransistor(inp, circuit.zero(), out))
```

#plate("not.svg", 60%)[NOT gate with a pair of transistors]

As you know, our N-type transistor turns on when the `inp` wire is driven with `1`. So the output gets connected to the `circuit.zero()` wire, causing `out` to hold a `0` signal. Notice that the P-type transistor is off when `inp` is `1`, so the `circuit.one()` wire will *_not_* get connected to the output pin. If that were the case, we would get a short circuit, causing the `out` signal to become faulty (`X`).

Likewise, when `inp` is `0`, the P-type transistor turns on and connects the output to `circuit.one()`, while the N-type transistor turns off, leaving the output unconnected to the ground.

Want to see why we bothered writing `stabilize`? Try `c = Circuit()` and `mid, out = c.new_wire(), c.new_wire()`. I'll build two NOT gates in a row, but I'll build the *last* one first: `Not(c, mid, out)` and then `Not(c, c.zero(), mid)`. Now try `print(c.update(), mid.get(), out.get())` three times. I got `True 1 X`, then `True 1 0`, then `False 1 0`. On the first trip we asked the last gate for its answer before anybody had told it the question. On the second trip we got the right answer. What was the third trip for?!

NOT gates are probably the simplest components you can build using the current primitive elements provided by our simulator. Now that we're familiar with transistors, it's time to expand our component set and build some of the most fundamental logic gates. In addition to NOT gates, you've likely heard of AND and OR gates, which are a bit more complex---mainly because they take more than one input. Here's their definition:

The next two tables say what I can deduce by looking at the inputs. The last row means “otherwise”. Our transistors are more pessimistic! In `0 AND Z`, I already know the answer has to be 0 for either value of the missing bit. Our implementation below will give us `X` instead, since a single transistor putting `X` on a wire spoils it for everybody.

*_AND gate:_* outputs `0` when at least one of the inputs is `0`, and gets `1` when all of the inputs are `1`. Otherwise the output is faulty (`X`).

#table(
    columns: 3,
    table.header([A], [B], [A AND B],),
    [0], [\*], [0],
    [\*], [0], [0],
    [1], [1], [1],
    [], [], [X],
)

*_OR gate:_* outputs `1` when at least one of the inputs is `1`, and gets `0` only when all of the inputs are `0`. Otherwise the output is unknown (`X`).

#table(
    columns: 3,
    table.header([A], [B], [A OR B],),
    [1], [\*], [1],
    [\*], [1], [1],
    [0], [0], [0],
    [], [], [X],
)

== NAND, the mother of the gates <mother-of-the-gates>

A NAND gate is a logic gate that outputs 0 if and only if both of its inputs are 1. It is essentially an AND gate with its output inverted. It can be proven that all the basic logic gates (AND, OR, NOT) can be built using different combinations of this single gate:

- $"NOT" \( x \) = "NAND" \( x \, x \)$
- $"AND" \( x \, y \) = "NOT" \( "NAND" \( x \, y \) \) = "NAND" \( "NAND" \( x \, y \) \, "NAND" \( x \, y \) \)$
- $"OR" \( x \, y \) = "NAND" \( "NOT" \( x \) \, "NOT" \( y \) \) = "NAND" \( "NAND" \( x \, x \) \, "NAND" \( y \, y \) \)$

It is the "mother gate" of all logic circuits. Although building everything with NAND gates would be very inefficient in practice, for the sake of simplicity, let's try to construct other gates by connecting them together.

#plate("nand.svg", 66%)[NAND gate with transistors]

It turns out that we can build NAND gates with strong and accurate output signals using 4 transistors (2 Type-N and 2 Type-P). Let's prototype a NAND gate using our simulated N/P transistors!

```python
def Nand(circuit, in_a, in_b, out):
    inter = circuit.new_wire()
    circuit.add_component(PTransistor(in_a, circuit.one(), out))
    circuit.add_component(PTransistor(in_b, circuit.one(), out))
    circuit.add_component(NTransistor(in_a, circuit.zero(), inter))
    circuit.add_component(NTransistor(in_b, inter, out))
```

Now, other primitive gates can be defined as combinations of NAND gates. Take the NOT gate as an example. Here is a third way we can implement a NOT gate (So far, we have implemented a NOT gate in two ways: 1. Describing its behavior through plain Python code, and 2. By connecting a pair of Type-N and Type-P transistors):

```python
def Not(circuit, inp, out):
    Nand(circuit, inp, inp, out)
```

Go ahead and implement the other primitive gates using the NAND gate we just defined. Here I took a shortcut for the OR gate. Just like how we can build a NAND gate using 4 transistors, we can also build a NOR gate using 4 transistors, and negate its output!

```python
def And(circuit, in_a, in_b, out):
    not_out = circuit.new_wire()
    Nand(circuit, in_a, in_b, not_out)
    Not(circuit, not_out, out)


def Or(circuit, in_a, in_b, out):
    not_out = circuit.new_wire()
    Nor(circuit, in_a, in_b, not_out)
    Not(circuit, not_out, out)


def Nor(circuit, in_a, in_b, out):
    inter = circuit.new_wire()
    circuit.add_component(PTransistor(in_a, circuit.one(), inter))
    circuit.add_component(PTransistor(in_b, inter, out))
    circuit.add_component(NTransistor(in_a, circuit.zero(), out))
    circuit.add_component(NTransistor(in_b, circuit.zero(), out))
```

An XOR gate is another incredibly useful gate that comes in handy when building circuits that can perform numerical additions. The XOR gate outputs 1 only when the inputs are unequal, and outputs 0 when they are equal. XOR gates can be built from AND, OR, and NOT gates: $"Xor" \( x \, y \) = "Or" \( "And" \( x \, "Not" \( y \) \) \, "And" \( "Not" \( x \) \, y \) \)$. However, since XOR gates will be used frequently in our future circuits, it makes more sense to provide a transistor-level implementation for them, as this will require fewer transistors!

```python
def Xor(circuit, in_a, in_b, out):
    a_not = circuit.new_wire()
    b_not = circuit.new_wire()
    Not(circuit, in_a, a_not)
    Not(circuit, in_b, b_not)

    inter1 = circuit.new_wire()
    circuit.add_component(PTransistor(b_not, circuit.one(), inter1))
    circuit.add_component(PTransistor(in_a, inter1, out))
    inter2 = circuit.new_wire()
    circuit.add_component(PTransistor(in_b, circuit.one(), inter2))
    circuit.add_component(PTransistor(a_not, inter2, out))

    inter3 = circuit.new_wire()
    circuit.add_component(NTransistor(in_b, circuit.zero(), inter3))
    circuit.add_component(NTransistor(in_a, inter3, out))
    inter4 = circuit.new_wire()
    circuit.add_component(NTransistor(b_not, circuit.zero(), inter4))
    circuit.add_component(NTransistor(a_not, inter4, out))
```

What if we want a copy of a bit on a second wire? Two NOTs will do it! Let's call this a `Forward` gate. It's a one-way buffer, not a piece of copper. Driving its output won't change its input, and feeding it `Z` gives us `X`, not `Z`.

```python
def Forward(circuit, inp, out):
    tmp = circuit.new_wire()
    Not(circuit, inp, tmp)
    Not(circuit, tmp, out)
```

== Adding two bytes <hello-world-circuit>

Put a 1 on each of two wires. I want you to add them up for me. There is a small problem here. Which one of our gates can put a 2 on its output?!

How do you read `1101`? Start from the right and give each position twice the value of the previous one: 1, 2, 4 and 8. Which ones are turned on? 1, 4 and 8, giving us 13. In Python `13 >> 2` throws away the rightmost two bits, leaving `11` in binary. Now `& 1` keeps just the last bit. That's how we'll ask for the bit in position 2 without having to convert 13 into a string!

To start with, let's focus on a very basic example: a circuit that can add two one-bit binary numbers. A one-bit number can only be either a 0 or a 1, so adding them together can yield one of three possible results: 0 + 0 = 0, 0 + 1 = 1, and 1 + 1 = 10 (which is 2 in decimal). Notice that the result of adding two one-bit numbers is always a two-bit number, because 1 + 1 produces a carry, which means we need two bits to store the result.

To design such a circuit, one of the most effective approaches is to start by figuring out what the output should be for each possible combination of inputs. Since there are two inputs (each one-bit numbers), there are four possible input combinations: 00, 01, 10, and 11. For each of these combinations, we can determine what the output should be. Since the result is always a two-bit number, we can break the circuit into two smaller subcircuits: one that calculates the sum bit (the least significant bit) and one that calculates the carry bit (the more significant bit). Each subcircuit works independently to compute its corresponding part of the result.

Cover one of the last two columns with your finger. Do you recognize the gate in the other one?

#table(
    columns: 4,
    table.header([A], [B], [Sum (bit 0)], [Carry (bit 1)],),
    [0], [0], [0], [0],
    [0], [1], [1], [0],
    [1], [0], [1], [0],
    [1], [1], [0], [1],
)

The relation of the second digit with A and B is very familiar; it's essentially an AND gate! Try to figure out how the first digit can be calculated by combining primitive gates. (Hint: It outputs 1 only when A is 0 AND B is 1, or A is 1 AND B is 0.)

*_Answer:_* It's an XOR gate! ($"Xor" \( x \, y \) = "Or" \( "And" \( x \, "Not" \( y \) \) \, "And" \( "Not" \( x \) \, y \) \)$), and here is the Python code for the entire thing:

```python
def HalfAdder(circuit, in_a, in_b, out_sum, out_carry):
    Xor(circuit, in_a, in_b, out_sum)
    And(circuit, in_a, in_b, out_carry)
```

What we have just built is known as a half-adder. With a half-adder, you can add 1-bit numbers together. You might think that we can build multi-bit adders by stacking multiple half-adders in a row, but that's not entirely correct. Recall that the addition algorithm we learned in primary school also applies to binary numbers. Imagine we want to add the binary numbers `1011001` (89) and `111101` (61) together. Here's how it works:

```
 1111  1

  1011001
+  111101
-----------
 10010110
```

By examining the algorithm, we can see that for each digit, the addition involves *_three bits_* (not just two). In addition to the original bits, there is also a third carry bit from the previous addition that must be considered. Therefore, to design a multi-bit adder, we need a circuit that can add three one-bit numbers together. Such a circuit is known as a *_full-adder_*, and the third number is often referred to as the carry bit. Here's the truth table for a three-bit adder:

#table(
    columns: 5,
    table.header([A], [B], [Carry in], [Sum (bit 0)], [Carry out],),
    [0], [0], [0], [0], [0],
    [1], [0], [0], [1], [0],
    [0], [1], [0], [1], [0],
    [1], [1], [0], [0], [1],
    [0], [0], [1], [1], [0],
    [1], [0], [1], [0], [1],
    [0], [1], [1], [0], [1],
    [1], [1], [1], [1], [1],
)

Let's add the first two bits with a half-adder and give its sum and the incoming carry to another half-adder. Now I have *two* carry wires. Am I going to need a third half-adder to add them up?!

Try to get a 1 on both of them. To get the first carry you have to give the first guy two 1s. But then he gives the second guy a sum of 0! Even if the incoming carry is 1, adding it to 0 won't produce another carry. So at most one of the two wires can be 1. An OR gate will do.

```python
def FullAdder(circuit, in_a, in_b, in_carry, out_sum, out_carry):
    sum_ab = circuit.new_wire()
    carry1 = circuit.new_wire()
    carry2 = circuit.new_wire()
    HalfAdder(circuit, in_a, in_b, sum_ab, carry1)
    HalfAdder(circuit, sum_ab, in_carry, out_sum, carry2)
    Or(circuit, carry1, carry2, out_carry)
```

Once we have a full-adder ready, we can proceed with building multi-bit adders. For example, to create an 8-bit adder, we need to connect eight full-adders in a row. The carry output of each adder serves as the carry input for the next, mimicking the addition algorithm we discussed earlier.

```python
def Adder8(circuit, in_a, in_b, in_carry, out_sum, out_carry):
    middle = [circuit.new_wire() for _ in range(7)]
    carries = [in_carry] + middle + [out_carry]
    for i in range(8):
        FullAdder(
            circuit,
            in_a[i],
            in_b[i],
            carries[i],
            out_sum[i],
            carries[i + 1],
        )
```

Before we continue, let's try our adder. Add the two conversion functions to `circuit.py` and replace the old NOT experiment in `try_it.py` with the part starting at `if __name__`. For a quick test replace the first `range(256)` with `[255]` and the second one with `[1]`. We should get a zero and a carry of 1. Now put the loops back. No news is good news! Building 65,536 circuits one after the other can keep your computer quiet for a while.

For that one pair, put `print(out, carry.get())` just before the assertions. Expect `0 1`. Take the print out before restoring the loops. Python can add the numbers to *check* our work. See if you can find where the circuit did it.

```python
def num_to_wires(circuit, num):
    wires = []
    for i in range(8):
        bit = (num >> i) & 1
        wires.append(circuit.one() if bit else circuit.zero())
    return wires


def wires_to_num(wires):
    out = 0
    for i, w in enumerate(wires):
        bit = w.get()
        if bit not in (ZERO, ONE):
            raise ValueError("This wire doesn't have a bit on it!")
        if bit == ONE:
            out += 2**i
    return out


if __name__ == "__main__":
    for x in range(256):
        for y in range(256):
            circuit = Circuit()
            wires_x = num_to_wires(circuit, x)
            wires_y = num_to_wires(circuit, y)
            wires_out = [circuit.new_wire() for _ in range(8)]
            carry = circuit.new_wire()
            Adder8(circuit, wires_x, wires_y,
                   circuit.zero(), wires_out, carry)
            circuit.stabilize()
            out = wires_to_num(wires_out)
            assert out == (x + y) % 256
            assert carry.get() == (x + y) // 256
```

Here, we are checking if the outputs are correct for all possible pairs of bytes. We have defined two auxiliary functions, `num_to_wires` and `wires_to_num`, to convert numbers into a set of wires that can connect to an electronic circuit, and vice versa. Notice that the very first wire carries the least significant bit. E.g. if you convert 2 to wires, you'll get `0, 1, 0, 0, 0, 0, 0, 0` and not the other way round.

== When addition is subtraction <when-addition-is-subtraction>

So far, we have been able to implement the addition operation by combining N and P transistors. Our adder is limited to 8 bits, meaning that the input and output values are all in the range $\[ 0 \, 255 \]$ if we ignore the carry wire. If you try to add two numbers whose sum exceeds 255, you will still get a result in the range $\[ 0 \, 255 \]$. This happens because a number larger than 255 cannot be represented by 8 bits, and an *_overflow_* occurs. Upon closer inspection, you'll notice that what we have designed isn't the typical addition operation we are used to in elementary school mathematics; instead, it's addition modulo 256.

$ a +_256 b = \( a + b \) mod med 256 $

Try `255 + 2` on our eight output wires. If you got 1, you already know what “modulo” means here: keep the remainder after division by 256.

It is good to know that this kind of addition has some interesting properties:

+ $\( a +_256 b \) +_256 c = a +_256 \( b +_256 c \)$
+ For every byte $x$, there is a byte $y$, where $x +_256 y = 0$. $y$ is known as the negative of $x$.

In our 8-bit world, the negative of a non-zero number can be calculated by subtracting that number from $2^8 = 256$. For example, the negative of $10$ is $256 - 10 = 246$, so $10 +_256 246 = 0$.

Surprisingly, the number $246$ behaves exactly like $- 10$. Try adding $246$ to $15$. You will get $246 +_256 15 = 5$ which is the same as $15 + \( - 10 \)$! This has an important implication: we can perform subtraction without designing a new adder! All we need to do is negate the number. Take the XOR of that number with `11111111` (Which flips all the bits and gives $255 - a$), and then add $1$ to it. This is how you take the two's complement of a number. Try it with zero too, the result will overflow and you'll get zero again!

By the way, where do you think we can get that extra 1 from? Remember the `in_carry` wire of the very first full-adder which we connected to the ground? Connect it to `circuit.one()` instead!

We didn't add a special wire telling us whether the number was negative. If we decide to call the top bit a sign bit, a byte represents numbers from −128 to 127. Try adding 1 to 127. You'll get the pattern for −128 without a carry out of the byte! Now add 1 to 255. This time you get a carry, but as signed numbers we simply added 1 to −1 and got zero. Signed overflow and carry are two different questions.

Can these wires add fractions? If I owe you 12.34 dollars, store 1234 cents. That’s *_fixed-point_* arithmetic. Try multiplying by 56.78. `1234 * 5678` gives 7006652. We scaled twice! Divide by 100 and drop the fraction to get 70066 cents. Even the shortened answer overflows two bytes.

Multiplication and division seem like entirely different problems. Let's postpone multiplication until we have one more gate up our sleeve.

=== What if we connect the ends? <not-gates-can-be-fun-too>

If you remember, we connected our dominoes in a straight line. Now, what if we connect the last component of the chain to the first one? This creates a loop, which is definitely something new. Assuming two consecutive NOT gates cancel each other out, we can build two different kinds of NOT loops:

#plate("notloops.svg", 80%)[Two possible kinds of NOT loops]

Try writing a 0 or a 1 on the wire in the first loop. Whichever one you write, the NOT gate disagrees with you! It's like the statement _This sentence is not true_. There's no *binary* solution. That doesn't tell you whether an actual circuit would sit at an intermediate voltage or keep changing. Our Python switches don't even know how much time has passed.

Try `c = Circuit()`, `w = c.new_wire()`, `Not(c, w, w)` and `c.stabilize()` in that order. No exception! Did we solve the paradox? Ask `w.get()`. We have discovered a third answer to the question of whether the sentence is true or false: “I have absolutely no idea!”

On the other hand, the loop with two NOT gates can achieve stability. The resulting circuit has two possible states: either the first wire is 1 and the second wire is 0, or the first wire is 0 and the second wire is 1. It will not switch between these states automatically. If you build such a circuit using real components, the initial state will be somewhat random. A slight difference in the transistor conditions may cause the circuit to settle into one of the states and remain there.

== Remembering one bit: the SR latch <try-to-remember>

Give our adder 5 and 8. Wait until you get 13 and then put zeros on all the inputs. Where did the 13 go? Looking at the wires now, can you even tell whether I had given it 5 and 8 or 2 and 3?

The adder is *_stateless_*. But if one of the wires of our two-NOT loop settled on 1 yesterday and we left the power on, I can come back today and still read that 1. We have almost invented *_memory_*!

As a child, you may have tried to leave a light switch in a "middle" position. If the switch was well-made, you probably found it frustratingly difficult to do! The concept of memory arises when a system with multiple possible states can only stabilize in a single state at a time. Once it becomes stable, it can only change through an external force. In this sense, a light switch can function as a single-bit memory cell.

What I like about the two NOT gates is that *both* patterns are stable. The circuit can be in either one, and we'd like to be able to choose which one.

The problem with a simple NOT gate loop is that it cannot be controlled externally---it lacks an input mechanism to change its state. To fix this, we can replace the NOT gates with logic gates that accept two inputs instead of one. For example, a NOR gate behaves exactly like a NOT gate if we keep one of its inputs at 0. What happens if we put a 1 on that input? The output will become 0 regardless of what the other gate is telling it to do! This type of circuit is known as an SR latch:

#plate("srlatch.svg", 69%)[A Set-Reset latch made of two NOR gates. The wires crossing in the middle are not connected to each other.]

Now, the user can set the latch to the first or second state by setting S=1 and R=0, or S=0 and R=1, respectively. The magic lies in the fact that *_the circuit will stably remain in the latest state_*, even after both S and R inputs are set to zero!

Don't put a 1 on both inputs at the same time. Both outputs will become 0, and when you release both inputs, which of the two gates is going to win?

Here you can find an example of an SR latch implemented in Python:

```python
def SRLatch(circuit, in_r, in_s, out_data, initial=0):
    neg_out = circuit.new_wire()
    Nor(circuit, in_r, neg_out, out_data)
    Nor(circuit, in_s, out_data, neg_out)
    neg_out.assume(1 - initial)
    out_data.assume(initial)
```

Notice how we ingeniously feed two set/reset inputs into something that is essentially a NOT loop! Now, there's something tricky about simulating a NOR/NOT loop: How can the first NOR gate function when `neg_out` is still not calculated? Or similarly, how can the second NOR gate calculate `neg_out` when `out_data` is still not calculated? There are two approaches we can use to resolve the chicken-and-egg problem in our simulation:

+ Give up and attempt to simulate a memory-cell component without performing low-level transistor simulations. This would require us to define a new *_Primitive Component_* (similar to N/P transistors), which includes an `update()` function that mimics the expected behavior of a latch.
+ Hint the simulator with the initial values of wires, and let the simulator settle in a stable state by running the update function of the transistors for a few iterations and stopping the iterations after the wire values stop changing (Meaning that the system has entered a stable state).

That's where `assume` in our `Wire` class comes in handy. With both control inputs at 0, try omitting the two calls to `assume`. Both NOR outputs can settle on `X`! We gave the simulator a way to start in a particular state. While a wire is driven, the assumption doesn't get a vote. Should all its drivers put `Z` on it, the assumption matters again. A real latch doesn't read my Python hints. Tiny differences between transistors can even make it prefer the same state every time you switch on the power. If you need a particular initial state, set or reset the latch!

=== A D latch and an eight-bit register <a-more-user-friendly-latch>

SR latches are perfect examples of memory cells since they can store a single bit of data. However, the unusual aspect of SR latches is that they require two inputs to determine whether to set them to a set (1) or reset (0) state. To set the latch to a 1 (set) state, you would feed it `S=1 & R=0`, and to reset it to 0 (reset) state, you would feed it `S=0 & R=1`. But what if we only had a single wire, `D=0/1`, and wanted the latch to remember the value stored in that wire? This is where the D-latch, a second type of latch, comes in handy.

Building a D-latch is quite straightforward: you simply need to create a circuit that decodes a single `D` bit into two `S` and `R` bits. The circuit should output `SR=01` when `D=0` and `SR=10` when `D=1`. This circuit is essentially a 1×2 decoder, which can then be connected to your existing SR-latch.

There's a problem when we simply connect a 1×2 decoder to an SR latch: how can we tell the latch to stop copying whatever value is present on the `D` wire into its internal state? In an SR latch, the answer is straightforward: when both `S` and `R` are set to 0, the latch's internal state won't change and will simply remain in its most recent state. We would like to have the same kind of control in a D-latch, or else the D-latch would be no different than a simple wire! To achieve this, we introduce a new *_control_* wire called `clock` (or `clk`), which stops the latch from acquiring the value of `D` when it's 0. The truth table for such a circuit would look something like this:

#table(
    columns: 4,
    table.header([Previous state], [CLK], [D], [Next state],),
    [0], [0], [0], [0],
    [0], [0], [1], [0],
    [0], [1], [0], [0],
    [0], [1], [1], [1],
    [1], [0], [0], [1],
    [1], [0], [1], [1],
    [1], [1], [0], [0],
    [1], [1], [1], [1],
)

Here is how the schematic representation of a D-latch would look:

#plate("dlatch.svg", 77%)[DLatch made of logic gates]

And how it can be represented with our Python simulator:

```python
def DLatch(circuit, in_clk, in_data, out_data, initial=0):
    not_data = circuit.new_wire()
    Not(circuit, in_data, not_data)
    and_d_clk = circuit.new_wire()
    And(circuit, in_data, in_clk, and_d_clk)
    and_notd_clk = circuit.new_wire()
    And(circuit, not_data, in_clk, and_notd_clk)
    neg_out = circuit.new_wire()
    Nor(circuit, and_notd_clk, neg_out, out_data)
    Nor(circuit, and_d_clk, out_data, neg_out)

    neg_out.assume(1 - initial)
    out_data.assume(initial)
```

Later in this book, we will be building a computer with memory cells of size 8 bits (a.k.a. a byte). It might make sense to group 8 of these DLatches together as a separate component in order to build our memory cells, registers, and RAM. We'll need to arrange the latches in a row and connect their enable pins together. The resulting component will have 9 input wires (1-bit `in_clk` and 8-bit `in_data`) and 8 output wires (8-bit `out_data`):

```python
class Reg8:
    def snapshot(self):
        return wires_to_num(self.out_data)

    def __init__(self, circuit, in_clk, in_data, out_data, initial=0):
        self.out_data = out_data
        for i in range(8):
            DLatch(
                circuit,
                in_clk,
                in_data[i],
                out_data[i],
                ZERO if initial % 2 == 0 else ONE,
            )
            initial //= 2
```

There is something wrong with this register component. Let's discover the problem in action!

== Why the counter won’t stop <make-it-count>

Since we now know how to build memory cells, we can create circuits that maintain state/memory and behave accordingly! Let's build something useful with it!

A very simple yet useful *_stateful_* circuit you can build, using adders and memory cells, is a counter. An 8-bit counter can be made by taking the output of an 8-bit memory cell, incrementing it, and then feeding it back to the input of the memory cell. In this case, we expect the value of the counter to be incremented every time the clock signal rises and falls. Here's what the Python simulator for an 8-bit counter would look like. Try running it, and you'll see that the simulator gets stuck and is unable to stabilize!

```python
class Counter:
    def snapshot(self):
        print("Value:", self.counter.snapshot())

    def __init__(self, circuit: Circuit, in_clk: Wire):
        one = [circuit.one()] + [circuit.zero()] * 7

        counter_val = [circuit.new_wire() for _ in range(8)]
        next_counter_val = [circuit.new_wire() for _ in range(8)]

        Adder8(
            circuit,
            counter_val,
            one,
            circuit.zero(),
            next_counter_val,
            circuit.new_wire(),
        )

        self.counter = Reg8(circuit, in_clk, next_counter_val,
                            counter_val, 0)


if __name__ == "__main__":
    circ = Circuit()
    clk = circ.new_wire()

    OSCILLATOR = "OSCILLATOR"

    clk.put(OSCILLATOR, ZERO)

    counter = Counter(circ, clk)
    print("Num components:", circ.num_components())

    for _ in range(10):
        try:
            circ.stabilize()
        except RuntimeError as err:
            print(err)
            break
        counter.snapshot()
        clk.put(OSCILLATOR, 1 - clk.get())
```

When you think about it, the reason the circuit doesn't stabilize becomes clear: as soon as the clock signal rises to 1, the feedback loop activates and continues to operate as long as the clock remains at 1. However, the clock signal stays at 1 for a certain period before dropping back down to 0. During that time, the circuit keeps trying to increment the value of the memory cell, which prevents it from stabilizing. We introduced the clock signal to allow us to control our stateful circuit as it iterates through different states, but it seems that a DLatch isn't giving us the control we need.

Don't blame the latch! I can leave it enabled all day if I give it a steady input. It's the path from the output, through the incrementer and back to the input that's getting us into trouble. Whatever number settles on those eight wires would have to be equal to itself plus one, modulo 256. Good luck finding such a number!

What I want is a *_flip-flop_*. Let the clock stay high as long as it likes, but let just one new number through.

An enabled latch is transparent: changes can pass right through it. A flip-flop samples at an edge. In real hardware the input has to be stable for a little while around that edge (the *_setup_* and *_hold_* times), and the output takes time to change too. “At the edge” is our shorthand.

Could we make the clock give us a #lab("edge-pulse")[very short pulse]? Our simulator knows nothing about gate delays. Let’s use two doors instead.

Fortunately, there's a cleaner and more reliable way to solve the looping problem, one that doesn't rely on exploiting subtle physical behaviors. It starts by breaking the loop through serially connecting two D-latches: one that activates when the clock signal goes high, and the other when the clock signal goes low. This way, in our imaginary circuit, there is no point in time when both latches are active. Here is a silly way to remember it: when the clock signal rises, the first D-latch gets activated and it "flips". Then, when the clock signal falls, the first latch becomes inactive, the second latch activates, and it "flops"! And just like that, we form a flip-flop!

#plate("dflipflop.svg", 78%)[A DFlipFlop made of two DLatches. Notice the NOT gate on the way to the second latch.]

Put eight of these side by side and stop our counter at 7 with the clock low. The incrementer is already saying 8. Raise the clock. Where's the 8 now? On the eight little wires *between* the two rows of latches. The second row is closed, so the incrementer is still looking at 7. Lower the clock. Now the 8 gets out and the incrementer immediately wants to put a 9 in. Too late! The first row is closed.

Here's the Python implementation of the structure we just described:

```python
def DFlipFlop(circuit, in_clk, in_data, out_data, initial=0):
    neg_clk = circuit.new_wire()
    Not(circuit, in_clk, neg_clk)
    inter = circuit.new_wire()
    DLatch(circuit, in_clk, in_data, inter, initial)
    DLatch(circuit, neg_clk, inter, out_data, initial)
```

In `Reg8` change one word: replace `DLatch` with `DFlipFlop`.

Run the `Counter` example again, this time after defining `DFlipFlop` and the new `Reg8`. You should see `0, 0, 1, 1, 2, 2, 3, 3, 4, 4`. Why is it printing every number twice? We are calling `snapshot` every time the clock changes, but the output of our register only changes when the clock goes from 1 to 0!

```
Clock                  0   1   0   1   0
First latch (next)     0   1   1   2   2
Second latch (now)     0   0   1   1   2
```

One limitation: our simulator uses the new value of a wire as soon as a component puts it there. Try reversing `circ._comps` just before the loop. My counter couldn't even give me the first number! An `X` can get into the feedback loop before the inputs have been calculated. Keep the order we used and allow the circuit to settle after each clock change. We're figuring out what a flip-flop does, not how fast we can clock one in the real world.

== Giving memory an address <counters-on-steroids>

A counter circuit is a perfect example of how digital circuits can remember their state and transition to a new state in a controlled fashion. It's also a fundamental concept that inspires us to build much more complex systems, including computers.

A computer, in its simplest form, consists of memory, which stores all instructions and data, and a CPU, which fetches and interprets them. Looking closely at the whole system, you can see that the CPU/memory pair is not very different from the register/incrementer pair in a counter circuit. There is a state (in the counter circuit, a single byte within a register; in the computer, several billion memory cells), and there is a state manipulator (in the counter circuit, an incrementer; in the computer, a component that decodes the current instruction and executes it). On every clock pulse, the old state is processed by the manipulator, and the result is saved back into the state holder.

However, there is an important difference: in the case of a computer, we can't feed the entire state (all several billion 8-bit cells) into the manipulator to compute the next state---that would be enormous. It would require a giant manipulator circuit and billions of wires, which is excessive for a state change that typically affects only a small portion of the entire state.

We don't want to give up on having a large memory. But as previously mentioned, a single state transition typically affects only a small portion of the overall state. So, we don't need to feed the entire memory into the manipulator---*_we only need to feed in the parts that are relevant_*.

But how do we specify which part of the memory we want to use?

=== A smarter state storage <a-smarter-state-storage>

The solution is simple but powerful: instead of feeding the entire "state" to the manipulator and letting it decide what the new state is, we let the manipulator decide which portion of the state it wants to access or change through an "address," and we feed the manipulator only the value stored at that address. This way, we can reference and access only the specific parts of memory we need during each operation.

The "manipulator" part of our digital circuit will only be fed the portion of memory it intends to read (through an "address" that is sent to a memory module by the manipulator circuit itself). It can then modify the memory by outputting an "address" and a "value," which are fed back into the memory module.

#plate("addressable.svg", 86%)[Instead of feeding the entire state to the manipulator, we let it choose the portion it wants to read/modify through an address. Bold lines indicate higher number of wires needed to connect the modules together.]

Yes, what we need is an *_Addressable Memory_*.

In this section, we're going to implement a very simple---and admittedly foolish---way to build an addressable memory. I say "foolish" because the memory in a typical computer is far more complex and efficient than what we're about to construct. But that's fine---the goal here isn't efficiency. It's to understand the core concept and to get creative with the tools we already have.

So, let's begin by defining what we want to build. We'll assume we're designing an 8-bit computer. This computer will have a CPU capable of handling 8-bit instructions and an addressable memory (RAM) with an 8-bit address space. That means it will contain $2^8 = 256$ memory cells, and each cell will store 8 bits of data. A 256-byte random-access memory, which is embarrassingly small by today's standards!

In this section, we'll focus specifically on building the RAM component.

Given these specifications, our RAM will need:

- *8 address input wires* --- to specify the memory cell we want to read from or write to.
- *1 read/write control wire* --- to determine whether we want to write.
- *1 clock wire* --- to tell the registers when to store their inputs.
- *8 data input wires* --- used only in write mode, to supply the value to store at the specified address.
- *8 data output wires* --- to output the value stored at the specified address.

That gives us a total of *18 input wires* and *8 output wires*.

Now the challenging question is how to allow only a single 8-bit memory-cell to be read/written, given an address? Not too hard, let's solve the problem for read and write operations independently.

=== Selective writing <selective-writing>

Let's assume that the 8-bit input pins of all the memory cells within our memory are connected to the 8 input pins of the memory component. This would cause the internal value of every memory cell to be updated to the given input value on the next clock cycle. We definitely don't want that! So how can we prevent it?

Remember how our register stores the input values within itself only when the clock signal falls? We can use a similar idea here. Specifically, we need to prevent the clock signal from reaching all memory cells except the one whose address matches the input address. Additionally, when the memory is in read mode, the clock signal should be completely disabled for all memory cells.

Technically, the clock signal should only reach a memory cell if: `(addr == cell_index) && write_mode`. To achieve this, simply set the input clock signal of each memory cell to: `(addr == cell_index) && write_mode && clk`

If you're still unsure why this works, try analyzing the value of the equation for different input scenarios.

If `write_mode` is false, the entire expression evaluates to false for all memory cells, which is exactly what we want---no writes occur. If the address provided to the memory component doesn't match a given cell's index, the expression again evaluates to false, regardless of whether `write_mode` is true or whether the clock signal is high. This, too, is the intended behavior.

However, when the memory is in write mode and the address matches a specific memory cell's index, the condition becomes: `true && true && clk = clk`

This means the global clock signal is effectively passed through to only that memory cell, allowing it to store the input value on the next falling edge---just as intended. We'll change the address and the write-mode wire only when the clock is low.

Implementation-wise, we already have AND gates, and the only missing piece is the ability to check the equality of two 8-bit values. As always, it's best to start simple: we'll first design a circuit that can check the equality of two single bits, and then extend that solution to handle multi-bit inputs.

To achieve this, we'll create two modules:

- `Equals`: This module checks the equality of two single bits. Functionally, it's just `Not(Xor(a, b))`.
- `MultiEquals`: This module checks the equality of two multi-bit values. It will be especially useful for comparing memory addresses and decoding instructions in the sections to come.

```python
def Equals(circuit, in_a, in_b, out_eq):
    xor_out = circuit.new_wire()
    Xor(circuit, in_a, in_b, xor_out)
    Not(circuit, xor_out, out_eq)


def MultiEquals(circuit, in_a, in_b, out_eq):
    if len(in_a) != len(in_b):
        raise Exception("Expected equal num of wires!")

    count = len(in_a)
    xor_outs = []
    for i in range(count):
        xor_out = circuit.new_wire()
        Xor(circuit, in_a[i], in_b[i], xor_out)
        xor_outs.append(xor_out)

    inter = xor_outs[0]
    for i in range(1, count):
        next_inter = circuit.new_wire()
        Or(circuit, inter, xor_outs[i], next_inter)
        inter = next_inter
    Not(circuit, inter, out_eq)
```

To keep our implementation of `MultiEquals` efficient---especially since we'll use many of them in our RAM module---we'll avoid the naive approach of using an array of `Equals` components followed by a big AND gate.

Instead, we'll take a more optimized route:

- XOR each pair of corresponding bits from the two inputs. This will produce a 1 for any position where the bits differ.
- OR all the XOR results together. If any pair of bits is unequal, the result will be 1.
- NOT the final result. This gives us 1 only if all bits are equal---exactly what we want.

See how many NOT gates we saved? For comparing two bytes, instead of inverting 8 different XOR outputs, we only inverted a single wire!

=== Selective reading <selective-reading>

The read-mode scenario is even simpler. Memory cells continuously output their internal values to their output pins, regardless of the clock signal---so the clock doesn't matter at all in this case. What we do need is a way to *_select_* which register's outputs should be routed to the memory component's output pins, based on the given address.

To handle this, we introduce a new and very useful component: the multiplexer. Before moving on to our final RAM implementation, let's take a closer look at how a multiplexer works and how it can be implemented.

A *vanilla multiplexer* is a digital circuit that takes in $2^n$ input bits---representing the options to choose from---and another $n$ bits as a `selection` input, which tells the circuit which option to access. The output is a single bit: the value of the selected input at the specified index.

You can think of a multiplexer as being conceptually similar to accessing a boolean array: `output = data[selection]`, where `data` is a bit array with $2^n$ elements and `selection` is an $n$-bit value indicating which array entry to output.

You can start by building a 2-input multiplexer and then use it to construct larger multiplexers. A 2-input multiplexer takes two data bits as available options and a single selection bit. If the selection bit is 0, the first data bit is output. If the selection bit is 1, the second data bit is output.

Here is a truth-table for the multiplexer described:

#table(
    columns: 3,
    table.header([data], [sel], [out],),
    [00], [0], [0],
    [00], [1], [0],
    [01], [0], [0],
    [01], [1], [1],
    [10], [0], [1],
    [10], [1], [0],
    [11], [0], [1],
    [11], [1], [1],
)

Which can be easily constructed using basic logic gates:

`out = (data[0] & !sel) | (data[1] & sel)`

And here is the equivalent Python component:

```python
def Mux1x2(circuit, in_sel, in_options, out):
    wire_select_not = circuit.new_wire()
    and1_out = circuit.new_wire()
    and2_out = circuit.new_wire()
    Not(circuit, in_sel[0], wire_select_not)
    And(circuit, wire_select_not, in_options[0], and1_out)
    And(circuit, in_sel[0], in_options[1], and2_out)
    Or(circuit, and1_out, and2_out, out)
```

Now given two $2^n$ input multiplexers you can build a $2^(n + 1)$ multiplexer!

+ A $2^(n + 1)$ input multiplexer has $2^(n + 1) = 2 times 2^n$ inputs.
+ Feed the first $2^n$ input bits to the first multiplexer and the second $2^n$ input bits to the second multiplexer.
+ Connect the first $n$ bits of the $n + 1$ selection pins to both multiplexers.
+ Now you have two outputs---one from each multiplexer. The final output depends on the last (most significant) selection bit. Use a 2-input multiplexer to select between these two outputs and compute the final result.

We can define a meta-function that generates multiplexer component creators, given the number of selection pins and a multiplexer component with one fewer selection bit. For example, you can build a $2^5$-input multiplexer using two $2^4$-input multiplexers like this: `Mux5x32 = Mux(5, Mux4x16)`

Then, we'll iteratively build a $2^8 = 256$ input multiplexer, which is exactly what we need for constructing our 8-bit RAM:

```python
def Mux(bits, sub_mux):
    def f(circuit, in_sel, in_options, out):
        out_mux1 = circuit.new_wire()
        out_mux2 = circuit.new_wire()

        sub_mux(
            circuit,
            in_sel[0 : bits - 1],
            in_options[0 : 2 ** (bits - 1)],
            out_mux1,
        )
        sub_mux(
            circuit,
            in_sel[0 : bits - 1],
            in_options[2 ** (bits - 1) : 2**bits],
            out_mux2,
        )
        Mux1x2(circuit, [in_sel[bits - 1]], [out_mux1, out_mux2], out)

    return f


Mux2x4 = Mux(2, Mux1x2)
Mux3x8 = Mux(3, Mux2x4)
Mux4x16 = Mux(4, Mux3x8)
Mux5x32 = Mux(5, Mux4x16)
Mux6x64 = Mux(6, Mux5x32)
Mux7x128 = Mux(7, Mux6x64)
Mux8x256 = Mux(8, Mux7x128)
```

Try putting the letters `A B C D` on the four inputs of `Mux2x4`. Feed it the list `[0, 1]`. The two little multiplexers both receive 0 and therefore pick `A` and `C`. The last one receives 1 and picks `C`! In ordinary binary notation our selection was `10`, i.e. 2.

== How much does a shift cost? <shift-and-add>

Before putting this guy inside our memory, I owe you a multiplication. Suppose I tell you to multiply 13 by 11, and you write down:

```
  13
  26
   0
 104
 ---
 143
```

What the hell kind of multiplication is that?! Well, 11 in binary is `1011`. So I need one 13, two 13s, no group of four 13s, and eight 13s. Try doubling a number in binary. Put a zero at the right of `1101` and you'll get `11010`. Did you have to do any additions?

Here is the beautiful part. When building a circuit we don't even have to build a component for multiplying by 2. Connect wire number 0 of the first component to wire number 1 of the next one, wire number 1 to wire number 2, and so on. Connect the unused input at the bottom to ground. *_Multiplication by 2 is a wiring diagram!_* (We might lose the last bit, of course.)

Let's use two 4-bit numbers so that the entire result fits in one byte. For each of the 4 rows, which of our components can decide between a zero and a shifted copy of the number? We could use a multiplexer with a zero on one side. But have a look at the truth table of that particular multiplexer. Isn't it just an AND gate?!

```python
def Multiply4(circuit, a, b):
    zero = circuit.zero()
    total = [zero] * 8
    for i in range(4):
        row = [zero] * 8
        for j in range(4):
            row[i + j] = circuit.new_wire()
            And(circuit, b[i], a[j], row[i + j])
        result = [circuit.new_wire() for _ in range(8)]
        Adder8(circuit, total, row, zero, result, circuit.new_wire())
        total = result
    return total


if __name__ == "__main__":
    c = Circuit()
    a = num_to_wires(c, 13)[:4]
    b = num_to_wires(c, 11)[:4]
    answer = Multiply4(c, a, b)
    c.stabilize()
    print(wires_to_num(answer))  # 143
```

We have four adders and we haven't given them a single clock pulse. The `for` loop ran while we were *_building_* our circuit. All four adders are sitting there together when we start using it. In fact, the first one spends its entire life adding zero to something. Feel free to fire him!

What if you could only afford one adder? You already have a register for keeping yesterday's answer, and a counter for remembering which row you're adding today. This time you'd be trading hardware for clock pulses.

Let's give the multiplexer its old job back. This time there are 256 bytes sitting in front of it and I want to see just one of them on the output wires.

=== Building and testing RAM <chaotic-access>

First things first---what do we mean by *_random-access_* memory?

In our RAM, it's very efficient to read or write a value at any address, regardless of its position. With our numbering starting at 0, do I have to go through the first 200 cells to get to cell number 200? No! RAMs are efficient even when your read pattern is random!

Compare it to a tape. To hear the last minute of a long recording you may have to wind the whole thing! A hard drive lets you request a block directly too, but moving its head can make some requests much more expensive than others. Even in real RAM, random access doesn't mean all reads take exactly the same time.

As discussed in the previous section, the read and write modes of our RAM work independently. For the write-mode functionality, we simply need to initialize 256 8-bit registers using a loop and condition their clock signals.

While tracking their outputs in the wire array `reg_outs`, we'll use eight `Mux8x256` components to select which register's output pins should be routed to the RAM's output. Eight multiplexers are required because each of our registers has 8 bits.

```python
class RAM:
    def snapshot(self):
        return [self.regs[i].snapshot() for i in range(256)]

    def __init__(self, circuit, in_clk, in_wr, in_addr,
                 in_data, out_data, initial):
        self.regs = []
        reg_outs = [[circuit.new_wire() for _ in range(8)]
                    for _ in range(256)]

        for i in range(256):
            is_sel = circuit.new_wire()
            addr = num_to_wires(circuit, i)
            MultiEquals(circuit, in_addr, addr, is_sel)
            is_wr = circuit.new_wire()
            And(circuit, is_sel, in_wr, is_wr)
            is_wr_and_clk = circuit.new_wire()
            And(circuit, is_wr, in_clk, is_wr_and_clk)
            self.regs.append(
                Reg8(circuit, is_wr_and_clk, in_data,
                     reg_outs[i], initial[i])
            )

        for i in range(8):
            options = [reg_outs[j][i] for j in range(256)]
            Mux8x256(circuit, in_addr, options, out_data[i])
```

Soon, you'll realize that our simulator isn't efficient enough to handle transistor-level simulations of RAM, especially as memory size grows. To keep things practical, it makes sense to cheat a little and provide a secondary, faster implementation of RAM---a primitive component described directly in plain Python code, much like how we handled transistors.

```python
class FastRAM:
    def snapshot(self):
        return self.data.copy()

    def __init__(self, circuit, in_clk, in_wr, in_addr,
                 in_data, out_data, initial):
        self.in_clk = in_clk
        self.in_wr = in_wr
        self.in_addr = in_addr
        self.in_data = in_data
        self.out_data = out_data
        self.data = list(initial)
        self.clk_is_up = False
        circuit.add_component(self)

    def update(self):
        clk = self.in_clk.get()
        addr = wires_to_num(self.in_addr)
        if clk == ZERO and self.clk_is_up:
            wr = self.in_wr.get()
            if wr == ONE:
                self.data[addr] = wires_to_num(self.in_data)
            self.clk_is_up = False
        elif clk == ONE:
            self.clk_is_up = True

        value = self.data[addr]
        changed = False
        for i in range(8):
            changed |= self.out_data[i].put(self, (value >> i) & 1)
        return changed
```

Let's check whether we got away with cheating. Put this in `try_it.py` after `from circuit import *`. We'll write 99 in cell 5, look at its neighbor and try writing again, this time forgetting to turn the write signal on:

```python
def try_memory(memory):
    c = Circuit()
    clk, wr = c.new_wire(), c.new_wire()
    addr = [c.new_wire() for _ in range(8)]
    out = [c.new_wire() for _ in range(8)]
    memory(c, clk, wr, addr, num_to_wires(c, 99), out, list(range(256)))
    result = []
    for index, write in [(5, 1), (6, 0), (5, 0)]:
        wr.put("me", write)
        for i, w in enumerate(addr):
            w.put("me", (index >> i) & 1)
        for level in [0, 1, 0]:
            clk.put("me", level)
            c.stabilize()
            result.append(wires_to_num(out))
    return result

for memory in [FastRAM, RAM]:
    print(try_memory(memory))
```

You should get `[5, 5, 99, 6, 6, 6, 99, 99, 99]` twice. Notice that I changed the address and write signal with the clock low and left them and the input byte alone throughout the pulse. If I changed the address while the clock was high, one register in the slow version could see its own clock fall even though our global clock hadn't changed at all!

== A CPU with six instructions <the-manipulator>

Who decided when to write the 99, which address to put it in and when to go back and read it? Go back to the test. We did all that stuff in Python! If I disconnect the guy running the test, our beautiful RAM is just going to sit there for the rest of its life.

We could build a circuit to do exactly what the test did. But I'd have to change the circuit every time I wanted it to do something else. I'd much rather write down the instructions for the test and give them to a circuit that knows how to follow instructions. And we just built a place to keep them!

An instruction has to fit in memory too. When you unpack an executable, the bytes the decompressor writes as data may be the very bytes the processor later reads as instructions. A machine with a shared store for the two is called a *_von Neumann machine_*.

Now ask our RAM to fetch instruction 7 and read data cell 0 at the same time. Which address do you put on its eight wires? We only built one read port! We could take two turns. Instead we'll give the program its own memory, separate from the data. This is a *_Harvard architecture_*.

Keep a finger on #trail(1, "cpu-path")[the wiring diagram] as we build it. PC picks an instruction upstairs. DP picks a byte downstairs. Can you spot the instruction that needs to know what's going on on both floors?

=== Decoder <decoder>

So, we assume that the program is stored in a separate 256-byte memory, where each byte represents an instruction. Since every slot in the program memory represents a single instruction and contains 8 bits of data, we can theoretically have $2^8 = 256$ different instructions. Let's assign meanings to some of these values to make practical use of them.

Here, I propose a very simple instruction set (a mapping from 8-bit values to meanings/instructions) that will make it easy for us to build a compiler for a slightly different version of a programming language called Brainfuck. (We will explore the details of that language in future sections.) Our processor won't have an instruction for reading input, and as you'll see, it can't skip a loop without running it at least once!

This instruction set consists of six instructions:

- *_FWD_*: Increases the data-pointer by 1, i.e., moves the data-pointer to the next cell.
- *_BWD_*: Decreases the data-pointer by 1, i.e., moves the data-pointer to the previous cell.
- *_INC_*: Increases the value of the current data cell by 1.
- *_DEC_*: Decreases the value of the current data cell by 1.
- *_JNZ_*: Jumps to a given address if the value in the current cell is not zero.
- *_PRNT_*: Outputs the value of the current data cell.

Now, here is my proposed mapping from 8-bit patterns to these instructions:

#plate("decoder.svg", 87%)[Decoding the instruction. Wire number 0 is on the left, and a star means we don't care about the value of that wire.]

Three bits would name six instructions, but leave only five bits for a jump. That buys us 32 destinations. Instead, let bit 0 tell us whether this is a `JNZ`. If it is, we have seven bits left for the address. We can jump to slots 0 through 127. Can we still *execute* slot 128?

The `Decoder` is composed of 5 `MultiEquals` components to distinguish between `FWD`, `BWD`, `INC`, `DEC`, and `PRNT`, as well as a single `Equals` module responsible for detecting whether the instruction is a `JNZ` by examining the first bit. The module outputs 6 boolean bits, indicating the type of instruction:

```python
def Decoder(
    circuit,
    in_inst,
    out_is_fwd,
    out_is_bwd,
    out_is_inc,
    out_is_dec,
    out_is_jnz,
    out_is_prnt,
):
    MultiEquals(
        circuit,
        in_inst[0:4],
        [circuit.zero()] * 4,
        out_is_fwd,
    )
    MultiEquals(
        circuit,
        in_inst[0:4],
        [circuit.zero(), circuit.one(), circuit.zero(), circuit.zero()],
        out_is_bwd,
    )
    MultiEquals(
        circuit,
        in_inst[0:4],
        [circuit.zero(), circuit.zero(), circuit.one(), circuit.zero()],
        out_is_inc,
    )
    MultiEquals(
        circuit,
        in_inst[0:4],
        [circuit.zero(), circuit.one(), circuit.one(), circuit.zero()],
        out_is_dec,
    )
    MultiEquals(
        circuit,
        in_inst[0:4],
        [circuit.zero(), circuit.zero(), circuit.zero(), circuit.one()],
        out_is_prnt,
    )
    Equals(circuit, in_inst[0], circuit.one(), out_is_jnz)
```

If I give you the byte `00000100` (4) written the usual way, the wires from number 0 to number 7 will be `[0,0,1,0,0,0,0,0]`. The first four of these match `INC`. Now try `00000111` (7). Wire 0 says `JNZ`. Throw it away and the remaining number is 3. So this is `JNZ(3)`! Some even bytes, e.g. 10, turn on none of our six wires. We'll simply advance to the next instruction in that case. And we can still reach slot 128 by going through 127.

To get an idea of how this instruction set actually works, let's look at some examples.

Assuming that all of the data cells and the data pointer are initially zero, the following program stores the number 2 in the second memory cell and the number 4 in the third memory cell:

```
0: FWD // Now we are on the second memory-cell
1: INC
2: INC
3: FWD // Moving forward to the third memory-cell
4: INC
5: INC
6: INC
7: INC
```

Or, this is a program that moves the number from the first memory cell to the second one:

```
0: INC
1: INC
2: INC

3: DEC
4: FWD
5: INC
6: BWD
7: JNZ(3)
```

In this program, we store the number 3 in the first memory cell by initially incrementing it three times. Then, the move logic follows. In each step, we subtract 1 from the first cell and add 1 to the second cell. This process continues as long as the value in the first cell is not zero (using the `JNZ` instruction).

(Note: `JNZ(3)` means setting the program counter register to 3 if the current data cell isn't zero. Otherwise the processor continues with instruction number 8.)

The interesting thing is that you can perform surprisingly complex tasks using such a simple instruction set. If you're up for a challenge, try implementing a program that calculates the factorial of 5 using these instructions and prints the result once. Stop the clock when it prints. Why didn't I ask for the factorial of 6?!

=== Fetching the instruction <fetching-the-instruction>

Put your finger on line 0 of the program that moves the 3. Now follow the instructions, moving your finger as you go. When you reach line 7 for the first time, your finger goes back to line 3. The third time around, it goes on to line 8. We forgot to build the finger!

Our finger is a register called the Program Counter (PC). Start it at zero. The job of `InstructionPointer` is to pick its next value:

```
ShouldJump = IsJNZ && (Data[DataPointer] != 0)
InstPtr = ShouldJump ? JNZ_Addr : (InstPtr + 1)
```

Here is the implementation of our simplified `InstructionPointer` module. `condition ? a : b` above is shorthand for “if the condition is true, choose `a`, otherwise choose `b`”. In the circuit we'll actually calculate both options and use the selector wire of our multiplexer to pick one!

```python
def Mux1x2Byte(circuit, in_sel, in_a, in_b, out):
    for i in range(8):
        Mux1x2(
            circuit,
            [in_sel],
            [in_a[i], in_b[i]],
            out[i],
        )


def InstructionPointer(circuit, in_clk, in_is_jnz, in_data,
                       in_addr, out_inst_pointer):
    zero = [circuit.zero()] * 8
    one = [circuit.one()] + [circuit.zero()] * 7

    # should_jump = Data[DataPointer] != 0 && in_is_jnz
    is_data_zero = circuit.new_wire()
    is_data_not_zero = circuit.new_wire()
    should_jump = circuit.new_wire()
    MultiEquals(circuit, in_data, zero, is_data_zero)
    Not(circuit, is_data_zero, is_data_not_zero)
    And(circuit, in_is_jnz, is_data_not_zero, should_jump)

    # InstPointer = should_jump ? in_addr : InstPointer + 1
    inst_pointer_inc = [circuit.new_wire() for _ in range(8)]
    inst_pointer_next = [circuit.new_wire() for _ in range(8)]
    Adder8(
        circuit,
        out_inst_pointer,
        one,
        circuit.zero(),
        inst_pointer_inc,
        circuit.new_wire(),
    )
    Mux1x2Byte(
        circuit,
        should_jump,
        inst_pointer_inc,
        in_addr + [circuit.zero()],
        inst_pointer_next,
    )

    return Reg8(circuit, in_clk, inst_pointer_next, out_inst_pointer, 0)
```

Next, we introduce an `InstructionMemory`, which is a 256-byte RAM that stores our program. We connect the PC output of the `InstructionPointer` to the address pins of the `InstructionMemory`, which outputs the fetched instruction. This instruction is then passed to a `Decoder` module so it can be decoded, determining what action the processor should take next.

```python
def InstructionMemory(circuit, in_clk, in_inst_pointer, out_inst, code):
    return FastRAM(
        circuit,
        in_clk,
        circuit.zero(),
        in_inst_pointer,
        [circuit.zero()] * 8,
        out_inst,
        code,
    )
```

The Data Pointer starts at zero too. It points into the other memory. Unless we see `FWD` or `BWD` it stays put.

```
IsFwdOrBwd = IsFwd | IsBwd
DataPtrNext = IsFwd ? (DataPtr + 1) : (DataPtr - 1)
DataPtr = IsFwdOrBwd ? DataPtrNext : DataPtr
```

In the Python implementation of this logic, we first precompute the incremented and decremented versions of the data pointer by adding `0b00000001` and `0b11111111` (i.e., −1 in two's complement) to the current data pointer, respectively. We then feed either the original value, the incremented value, or the decremented value back into the data pointer register, following the logic described above using two multiplexers.

```python
def DataPointer(circuit, in_clk, in_is_fwd, in_is_bwd, data_pointer):
    one = [circuit.one()] + [circuit.zero()] * 7
    minus_one = [circuit.one()] * 8

    # data_pointer_inc = data_pointer + 1
    data_pointer_inc = [circuit.new_wire() for _ in range(8)]
    Adder8(
        circuit, data_pointer, one, circuit.zero(),
        data_pointer_inc, circuit.new_wire()
    )

    # data_pointer_dec = data_pointer - 1
    data_pointer_dec = [circuit.new_wire() for _ in range(8)]
    Adder8(
        circuit,
        data_pointer,
        minus_one,
        circuit.zero(),
        data_pointer_dec,
        circuit.new_wire(),
    )

    data_pointer_next = [circuit.new_wire() for _ in range(8)]
    in_is_fwd_bwd = circuit.new_wire()
    Or(circuit, in_is_fwd, in_is_bwd, in_is_fwd_bwd)
    tmp = [circuit.new_wire() for _ in range(8)]
    Mux1x2Byte(circuit, in_is_bwd, data_pointer_inc,
               data_pointer_dec, tmp)
    Mux1x2Byte(circuit, in_is_fwd_bwd, data_pointer,
               tmp, data_pointer_next)

    return Reg8(circuit, in_clk, data_pointer_next, data_pointer, 0)
```

The data-pointer register points to a memory location, right? That means we also need a `DataMemory` module to actually store data. This module takes the data address to be read from or written to as an input (which is driven by the data pointer). It also receives two control wires, `is_inc` and `is_dec`, which indicate whether the processor has reached an `INC` or `DEC` instruction and should increment or decrement the value stored at the given memory location on the next clock cycle. The module outputs the current value stored in the memory slot being pointed to.

Our `DataMemory` module is essentially a wrapper around a RAM module. The RAM module's write-enable flag is set to true only when either `is_inc` or `is_dec` is high. The new value to be written to memory is selected using a multiplexer between two precomputed values: `data_inc` and `data_dec`.

```python
def DataMemory(circuit, in_clk, in_addr,
               in_is_inc, in_is_dec, out_data):
    one = [circuit.one()] + [circuit.zero()] * 7
    min_one = [circuit.one()] * 8

    is_wr = circuit.new_wire()
    Or(circuit, in_is_inc, in_is_dec, is_wr)

    data_inc = [circuit.new_wire() for _ in range(8)]
    data_dec = [circuit.new_wire() for _ in range(8)]
    Adder8(circuit, out_data, one, circuit.zero(),
           data_inc, circuit.new_wire())
    Adder8(circuit, out_data, min_one, circuit.zero(),
           data_dec, circuit.new_wire())
    data_next = [circuit.new_wire() for _ in range(8)]
    Mux1x2Byte(circuit, in_is_dec, data_inc, data_dec, data_next)

    return FastRAM(
        circuit, in_clk, is_wr, in_addr, data_next, out_data, [0] * 256
    )
```

=== Following one instruction <cpu-path>

Before connecting the wires, let's follow one instruction around the whole computer:

#plate("datapath.svg", 100%)[The upper memory tells us what to do, the lower one tells us what we're doing it to. Each address, instruction and data byte occupies eight wires. Only a jump needs an answer from both memories to decide the next PC.]

Predict the next five half-cycles of our program for moving 3. At slot 3, will the PC get to 4 before the 2 is written? Each column below is a settled circuit. For a check, run `python3 trace.py` in `examples/1`: the second trace prints *whole* cycles, just the columns with clock 0.

```
Clock                 0     1     0     1     0
PC                    3     3     4     4     5
Instruction          DEC   DEC   FWD   FWD   INC
Data address (DP)     0     0     0     0     1
Byte at DP            3     3     2     2     0
Write enabled?        1     1     0     0     1
```

Look at the first falling edge. The RAM wrote the answer to `DEC` and the PC advanced to `FWD` on the *same* edge. At the second falling edge we didn't erase our 2. We simply stopped looking at it!

At the end of each trip from slot 3 to slot 7, our DP is back at 0. Here are the three visits to the very same instruction, just before the falling edge:

```
PC    DP    Data[0]    Data[1]    Next PC
 7     0       2          1          3
 7     0       1          2          3
 7     0       0          3          8
```

Finally, our computing machine begins operating when all of these modules are brought together and properly connected. We also provide a `snapshot()` function, which allows us to inspect the internal state of the machine for debugging purposes:

```python
class CPU:
    def snapshot(self):
        print("Data Pointer:", self.data_pointer.snapshot())
        print("Instruction Pointer:", self.inst_pointer.snapshot())
        print("RAM:", self.ram.snapshot())

    def __init__(
        self,
        circuit: Circuit,
        in_clk: Wire,
        code: list,
        out_ready: Wire,
        out_data,
    ):
        inst_pointer = [circuit.new_wire() for _ in range(8)]
        inst = [circuit.new_wire() for _ in range(8)]

        data_pointer = [circuit.new_wire() for _ in range(8)]
        data = [circuit.new_wire() for _ in range(8)]
        for w in data:
            w.assume(ZERO)

        is_fwd = circuit.new_wire()
        is_bwd = circuit.new_wire()
        is_inc = circuit.new_wire()
        is_dec = circuit.new_wire()
        is_jmp = circuit.new_wire()
        is_prnt = circuit.new_wire()

        Forward(circuit, is_prnt, out_ready)
        for i in range(8):
            Forward(circuit, data[i], out_data[i])

        # inst = Inst[inst_pointer]
        self.rom = InstructionMemory(
            circuit, in_clk, inst_pointer, inst, code
        )

        # is_fwd = inst[0:4] == 0000
        # is_bwd = inst[0:4] == 0100
        # is_inc = inst[0:4] == 0010
        # is_dec = inst[0:4] == 0110
        # is_prnt = inst[0:4] == 0001
        # is_jmp = inst[0] == 1
        Decoder(circuit, inst, is_fwd, is_bwd, is_inc,
                is_dec, is_jmp, is_prnt)

        # inst_pointer =
        #   if is_jmp and data != 0: inst[1:8]
        #   else: inst_pointer + 1
        self.inst_pointer = InstructionPointer(
            circuit, in_clk, is_jmp, data, inst[1:8], inst_pointer
        )

        # data_pointer =
        #   if is_fwd: data_pointer + 1
        #   if is_bwd: data_pointer - 1
        #   else: data_pointer
        self.data_pointer = DataPointer(
            circuit, in_clk, is_fwd, is_bwd, data_pointer
        )

        # data = Data[data_pointer]
        #   if is_inc: Data[data_pointer] + 1
        #   if is_dec: Data[data_pointer] - 1
        #   else: Data[data_pointer]
        self.ram = DataMemory(
            circuit, in_clk, data_pointer, is_inc, is_dec, data
        )
```

Did you notice the `assume` again? The instruction pointer needs to know the value in our data memory to decide if it should jump or not. But the very first time we call `update`, we haven't even reached the data memory in our list of components! Fortunately we know what all 256 cells contain at the beginning, so we can give the simulator a hint.

Remember the `PRNT` instruction? It allows our computer to communicate with the external world! Our interface consists of two outputs from the CPU module: `out_data` and `out_ready`.

- `out_data` is an 8-bit output representing the value the CPU intends to send to the outside world (for example, it could be the letter `H` in a program that prints `Hello world!`).
- `out_ready` is a 1-bit flag indicating whether there is valid data on `out_data` to be written.

To satisfy this interface, we simply connect the `is_prnt` output from our `Decoder` to `out_ready` and forward the output of the `DataMemory` module to `out_data`. This way, `out_data` always reflects the value at the current data pointer location, but it is only recognized as an output when the CPU is executing a `PRNT` instruction, just as intended!

Now, let's write a compiler/assembler that can convert our version of Brainfuck into opcodes runnable by our processor! (Don't worry, we'll dive deeper into that language later. For now, we just need to feed some real code into our computer to see if it actually works!)

Notice that in the comments below, I have written the numbers in the usual binary notation, i.e. wire number 0 is now on the *_right_*.

```python
def compile(bf):
    opcodes = []
    locs = []

    for c in bf:
        if c == ">":
            opcodes.append(0)  # FWD 00000000
        elif c == "<":
            opcodes.append(2)  # BWD 00000010
        elif c == "+":
            opcodes.append(4)  # INC 00000100
        elif c == "-":
            opcodes.append(6)  # DEC 00000110
        elif c == ".":
            opcodes.append(8)  # PRNT 00001000
        elif c == "[":
            locs.append(len(opcodes))  # Remember where to jump back
        elif c == "]":
            if not locs:
                raise ValueError("Missing [")
            addr = locs.pop()
            if addr > 127:
                raise ValueError("Jump address needs more than 7 bits!")
            opcodes.append(1 + (addr << 1))  # JNZ, low bit is 1
        elif c == ",":
            raise ValueError("We don't have a keyboard yet!")

    if locs:
        raise ValueError("Missing ]")
    if len(opcodes) > 256:
        raise ValueError("Out of program memory!")
    return opcodes + [0] * (256 - len(opcodes))
```

Before giving this thing a real program, try `compile("+++[->+<]")[:8]`. You should get `[4, 4, 4, 6, 0, 4, 2, 7]`. Recognize the program that moved the 3? The opening bracket didn't cost us a byte. We just wrote down the address of the next free slot, 3, in `locs`. At the closing bracket we shifted that 3 one place to the left to make room for the 1 that means jump. There's our 7!

Here, I have a Brainfuck program that prints Fibonacci numbers. Notice that I haven't designed an instruction for stopping the computer. Even the zeros we put at the end of the program mean something to our processor (`FWD`)! So let's just stop giving it clock pulses after getting a few numbers.

Save `circuit.py` and put the following piece of code in a new file beside it, named `cpu.py`. Keep the experiments in `try_it.py`. The `CPU` samples the old state and updates its registers at the falling edge, so let's inspect `out_ready` on the high half only. Otherwise we might print the same number twice! Notice that in each clock cycle, we check whether the `out_ready` flag is set to 1. Whenever this happens, the value in the `out_data` signal is printed.

```python
from circuit import *

if __name__ == "__main__":
    circ = Circuit()
    clk = circ.new_wire()

    out_ready = circ.new_wire()
    out = [circ.new_wire() for _ in range(8)]

    OSCILLATOR = "OSCILLATOR"

    clk.put(OSCILLATOR, ZERO)

    code = "+>+[.[->+>+<<]>[-<+>]<<[->>+>+<<<]>>[-<<+>>]>[-<+>]<]"

    cpu = CPU(circ, clk, compile(code), out_ready, out)
    print("Num components:", circ.num_components())

    printed = 0
    while printed < 6:
        circ.stabilize()

        if out_ready.get() == ONE and clk.get() == ONE:
            print(wires_to_num(out))
            printed += 1

        clk.put(OSCILLATOR, 1 - clk.get())
```

```
Num components: 4866
1
2
3
5
8
13
```

The dot prints the byte under our finger. `>` and `<` move the finger, `+` and `-` change the byte. At `]` we go back just past `[` if the byte isn't zero. The first little loop copies `b` into the next two empty cells.

In fact, write down the contents of the first four cells. Just before the dot let them be `[a, b, 0, 0]`, with both `a` and `b` nonzero and our finger on `b`. Here's a single trip around the big loop. The numbers in parentheses tell you where your finger ends up:

```
.[->+>+<<]     a     0     b     b   (1)
>[-<+>]        a     b     0     b   (2)
<<[->>+>+<<<]  0     b     a   a+b   (0)
>>[-<<+>>]     a     b     0   a+b   (2)
>[-<+>]<       a     b   a+b     0   (2)
```

Put 5 and 8 in the first two cells. Start reading the last row one cell farther right, including a fresh zero: `[8, 13, 0, 0]`. Our finger is on 13, ready for the next dot!

Isn't it beautiful? Go ahead and look for the line of Python code where we have added 5 to 8. Good luck finding it!

Unfortunately, the CPU we just implemented is not a 100% accurate implementation of Brainfuck. In standard Brainfuck, the operation `[` acts like a `JZ` (Jump if zero!) instruction, it jumps to the instruction after the corresponding `]` when the current data cell is zero. In our implementation, the `[` operator is compiled to nothing, although this doesn't stop us from having loops! See the difference? Our loops run *_at least once_*, even if they shouldn't have run at all.

You can stop here. Or ask two more questions: #trail(1, "poking-your-processor")[Who makes the machine switch jobs?] And #trail(1, "brainfuck")[who wrote that ridiculous string of symbols?]

== Connecting a keyboard and a screen <what-about-keyboards-monitors-and-etc>

Our processor's connection with the external world is currently very limited. Although we have enabled it to “print” values to a console, there is much more work needed to make it resemble a real computer with a monitor, keyboard, mouse, and so on.

Even though this may seem complicated, the general idea remains the same: you need to allow your CPU to expose some of its internal state and provide flags that indicate when outputs are available for external modules (like a console, or even a full-featured monitor capable of displaying images using a grid of RGB values). Then, all you have to do is design third-party hardware that understands these outputs and interprets them correctly.

A potentially more efficient way to render a computer screen (e.g., the desktop of an operating system) is to store RGB values directly in RAM and share a portion of that RAM with another hardware module that mirrors the values on a display.

So far, we have discussed how your processor can output values. But what about reading input from the external world, like a key press on a keyboard or mouse movement? The principle is the same. A third-party hardware module can provide two signals, `out_ready` and `out_data`. For our imaginary ASCII keyboard, `out_ready` indicates whether a key has been pressed, and `out_data` holds the ASCII value of the pressed key. These signals can be connected to `in_ready` and `in_data` on your processor, giving it access to external input.

The original Brainfuck language has an instruction for reading an 8-bit input from the user into the current data cell. Let's assume a new instruction `INP` for similar functionality (in Brainfuck, this is represented by `,`). While we haven't implemented it here, you can try it as an exercise:

- When the processor reaches an `INP` instruction, it should pause incrementing the PC.
- It should wait for `in_ready` to become true.
- Once ready, it should capture the value from `in_data`, store it in the current data-pointer location and let the PC move to the next instruction.

Also give the keyboard a way to know we've taken the byte, so that another `INP` won't take the very same byte again. The two guys agreeing on when to let go of a piece of data is called a *_handshake_*.

=== When you hate wires <when-you-hate-wires>

A computer screen/monitor is effectively a grid of pixels, whose colors are determined by a computer through a hardware interface. Your screen may have millions of pixels, but if you look at the port by which your screen is connected to your computer, you may only see a few wires. This means something important: the pixel data are fed to your monitor "serially". In a simple model, your computer transfers pixel after pixel through that port to your monitor, which is effectively a whole computer on its own that can understand the raw pixel data transferred to it and set the color of each pixel under its control according to it.

Now, look closer, logically speaking each pixel on your screen should somehow be connected to the screen's main board in order to be controlled, but you won't see that many wires connected to your pixel-array either. So what's happening here? How can we set the value of each individual pixel, if there isn't an independent wire for each pixel? One possible solution lies in a simple trick we use in everyday life too: e.g. when you try to distribute question sheets in a classroom during a test. You don't need to go to every student and give him his sheet one by one, it's inefficient. You'll just give the student in the front a group of sheets and they will just pick one and pass the rest to the student behind them.

This is a possible design, not a description of every monitor. Imagine each pixel is a register that stores the RGB components of the pixel, and the registers are all connected to each other. When you feed the very first pixel a value, it will store that value in itself, and spit out the old value to the next pixel. These values will all get shifted in a domino-like effect. Now, if you have 2000 pixels and feed the very first pixel 2000 values, one in each clock cycle (Yes, your processor is not the only component that has a clock signal), you can effectively set all of these pixels to your desired values, and you won't need 2000 wires, since your only endpoint to input the pixel values will be the first pixel. The value for the last pixel is fed first and the value for the first pixel is fed last! The registers that are chained together with such a structure are called shift registers, and this is in fact a very useful design pattern seen in a lot of hardware.

== Interrupting a program <poking-your-processor>

I know, I know. Even if you implement the `INP` instruction, our basic computer model still leaves many questions unanswered. Perhaps the most important question right now is this: imagine my computer is busy running a computationally heavy algorithm. It doesn't have an `INP` instruction anywhere in its code, but it still wants to detect if the user pressed a key on the keyboard and respond accordingly.

For example, what if the intended behavior is to cancel the running algorithm and jump to another routine when a key is pressed? This is where one of the most important solutions in modern computers comes into play: interrupts.

Interrupts, as the name suggests, allow us to temporarily take control and provide external inputs to a processor mid-execution. They literally “interrupt” the current execution flow so that the processor can execute a different routine in response to some event---like a key press on a keyboard or an incoming network packet.

Checking again and again is called *_polling_*. It can be a good idea when data arrive very frequently. But if I'm typing one character every few seconds, why should the processor spend all that time asking the keyboard if I'm done yet? Let's have the keyboard interrupt it instead:

Imagine we have an input signal `in_interrupt` for our processor, which is a boolean flag indicating that an interrupt has occurred. This flag can represent any external event, not just a key press, signaling that the current execution flow should be paused so the processor can handle the input.

Before executing the currently fetched instruction, the processor can check the value of this flag. If it is `true`, the processor updates the program counter to point to a special location in program memory. That location contains an interrupt handler routine, which defines how the processor should respond to the event---for example, storing the pressed key in a memory buffer.

Once the interrupt handler has finished executing, the processor must resume its previous execution. Otherwise, the original program flow would be lost. The solution is simple: store the current PC before jumping to the interrupt handler, and restore it after the handler finishes. Provided the handler also puts back any other registers it used, this ensures that the processor can continue exactly where it left off.

=== Taking turns on one processor <the-most-ingenious-interrupt-ever>

I have a very silly suggestion. What if we interrupt the processor even when nobody has pressed a key? As a matter of fact, let's keep interrupting the poor guy all day long!

Connect a timer to the interrupt pin and let it go off every 10 milliseconds. Now we can give two programs the illusion that they're running simultaneously on a single core by making them take turns.

How does this help? Remember that when an interrupt occurs, the processor stops executing the current process and jumps to a special part of memory where the interrupt handler resides. What if the interrupt handler decides to switch to another process instead of returning to the previous one? That's one of the most important jobs of an *_operating system_*: to determine what the next value of the program counter should be!

Of course, saving the PC alone won't be enough. Even in our stupidly simple processor, if we continue calculating Fibonacci numbers with somebody else's data pointer, we will be calculating some very strange numbers! We'll have to save the contents of the other registers too, and retrieve them whenever we want to continue running that program.

I left out two little details. Who started the operating system? And what if, while I'm away for 10 milliseconds, the other program puts a zero where I had left my 13?!

== Booting and virtual memory <important-questions-you-should-ask-yourself>

*_What is the first program that runs on my computer?_*

We saw that CPUs are simple devices that can fetch instructions from memory, run them and write the side effects back to the memory. So, what are the first instructions that are being run in a computer? When you turn your computer on, the program that loads your operating system from your hard disk is not yet in your RAM. Who loads the loader?!

We initialized the PC of our processor to zero. That was our decision. We could just as well start it at an address whose highest bit is 1. Now use that bit to select between two memories. A 0 selects our regular RAM. A 1 selects a memory that doesn't forget its contents when you turn the computer off.

We're changing our design here. Our Brainfuck CPU couldn't even write to its program memory! Give the loader a way to write to the RAM from which we'll fetch instructions. Put a little program in the second memory, and make sure the initial value of the PC points to that memory. That's it! This is how a processor can start executing a program (Part of the *_firmware_* of your computer) which in turn can load other programs into RAM and jump to them.

*_How can programs not conflict with each other in memory locations?_*

This is a question that you might not have asked yourself but is an important one: when you compile a program, you may get a binary that contains the CPU opcodes that need to be executed. Those opcodes that have something to do with your RAM may use static locations in your memory. Now, imagine you want your computer to load and maintain multiple programs in your RAM at the same time. Since the programs are using static locations, there is a very high probability that they will use the same locations of memory for storing data. How does a CPU prevent that?

Imagine we are rich enough to double the size of our RAM. That costs us just one extra address wire. Here's the trick: don't let either program touch it. Let the operating system put a 0 on it when the first program is running and a 1 when the second one is running.

Both programs are happily reading and writing the contents of cell number 5. But one of them is actually working with cell number 5 and the other one with cell number 261! On a modern computer, instead of dedicating half of your RAM to each program, you can have a table per program, mapping small pieces of its imaginary memory (*_virtual memory_*) to different pieces of the actual RAM.

Let's build one of those tables on paper. Chop the 256 bytes our program can see into 16 pieces of 16 bytes each. We'll call the pieces *_pages_*. Where's byte 37? `divmod(37, 16)` gives us `(2, 5)`. Page 2, five bytes from its beginning. Suppose entry 2 of my table says 9. The hardware leaves the 5 alone and goes to byte `9 * 16 + 5`, i.e. 149 in RAM. We replaced the top four bits of the address and kept the bottom four!

Now put 9 in entry 7 of *your* table. Write something at address 117 in your program and ask mine to read address 37. Surprise! We just invented shared memory. If we'd rather not share, who do you think should be allowed to change those tables?

== We both added one. Where did the other one go? <race>

Put 8 in byte 149. I’ll add one at 37. You add one at 117. Shall we bet on 10?

In `race.py` we get two turns apiece. On my first turn I read the byte into my private notebook. On my second I write the number in *my notebook* plus one. You have your own notebook. This is a little scheduler, not an interrupt in the middle of our CPU’s single `INC` instruction.

Write down all six possible schedules before running this. `ABAB` means A reads 8, B reads 8, A writes 9, B writes 9. Try `AABB`.

// program: race.py
```python
from itertools import permutations

def run(schedule):
    ram = {149: 8}
    saved = {}
    for who in schedule:
        if who not in saved:
            saved[who] = ram[149]
        else:
            ram[149] = saved[who] + 1
    return ram[149]

for turns in sorted(set(permutations("AABB"))):
    print("".join(turns), run(turns))
```

Four nines! This is a *_race condition_*: which answer we get depends on when the scheduler changes jobs. Can I blame the last writer? In `ABBA`, A is both the first reader and the last writer. Follow the contents of the two notebooks:

```
Turn           A       B      RAM
Start          -       -        8
A reads        8       -        8
B reads        8       8        8
B writes       8       8        9
A writes       8       8        9
```

Protect just the writing and we can still both read 8. Now make a turn last from the read through the write. Run `print(run("AABB"), run("BBAA"))`. The only two schedules left both give 10. We’ve made the pair *_atomic_* with respect to the other program.

== Brainfuck: eight commands <brainfuck>

Start here with an empty file. Urban Müller invented Brainfuck in 1993. The whole language fits in eight commands. How many of them do we need to print an `A`? Before you try, check which of our two machines you're using.

#table(
    columns: (25%, 35%, 40%),
    table.header([Question], [Our CPU], [Interpreter below]),
    [Tape], [256 bytes, wraps], [30,000 bytes, wraps],
    [Loop entry], [Always enter], [Skip if zero],
    [Input], [None], [Byte, or 255 at EOF],
    [Output], [We display a number], [We write a byte],
    [End of code], [PC keeps going], [Stop],
)

Here is the specification of the instructions:

#table(
    columns: (50%, 50%),
    table.header([Instruction], [Description],),
    [`>`], [Increment the data pointer],
    [`<`], [Decrement the data pointer],
    [`+`], [Increment the byte at the data pointer],
    [`-`], [Decrement the byte at the data pointer],
    [`.`], [Output the byte at the data pointer],
    [`,`], [Store an input byte at the data pointer],
    [`[`], [If the byte at the data pointer is zero, jump forward to the command after the corresponding `]`],
    [`]`], [If the byte at the data pointer is not zero, jump back to the command after the corresponding `[`],
)

Everything else will be ignored. So you can write comments anywhere you want, as long as you don't use any of the above 8 characters in your comments!

// example: tape

Our Fibonacci loop moves one cell to the right on each trip. Will we run out of cells first, or out of bits? Try adding 144 and 233 on eight wires.

== An interpreter and a stack of brackets <a-playground>

I would like us to dig deeper into Brainfuck, but it's a bit hard to try running and debugging these programs on our simulated hardware. So, let's set that processor aside and instead learn this wonderful language using an interpreter or compiler that runs on your own computer. We'll start by writing an interpreter for the language.

We'll use 30,000 memory cells, each storing an 8-bit byte (an unsigned integer between 0 and 255). First, we will initialize an array of that size. Then we'll write a while loop that increments the program counter and jumps forward or backward whenever needed. In this version, if we go one step to the left of the first cell, we'll end up on the last one and vice versa.

Try `[+].` on a fresh tape. The interpreter skips the loop and writes one invisible zero byte. Try `print(list(output))` if you've saved those bytes in `output`. In `cpu.py` change the program and set `while printed < 1:`. The CPU takes 256 increments to come back to zero. Its first print is at cycle 512, counting from zero! Now move the dot inside: `[+.]`. Which machine stays silent?

To determine which `]` instruction corresponds to which `[`, we'll maintain a stack. Every time we reach a `]`, it belongs to the last `[` that hasn't found a pair yet. Let's do this once, even before running the program. This way we know where to jump even when we need to skip a whole loop!

Number the characters of `[>[-]<-]` starting at 0. By the time we get to the minus sign inside the little loop, we have `[0, 2]` on our stack. The bracket at 4 takes the 2 off the stack, leaving the 0 for the bracket at 7. If the first cell is empty, we'll jump from 0 to 7 and the `pc += 1` at the bottom will take us to 8. What would have happened if we had simply looked for the first closing bracket?

The following code is a Brainfuck interpreter written in Python, which executes a "Hello World!" program written in Brainfuck.

```python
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
```

// example: transpiler

== A program that writes programs <befriending-complexity>

// example: generator

Can you spot the loop in the *output* of a Python program? In `examples/1`, run `python3 generate.py`. Here’s the whole experiment at the end of the file. `alloc` gives us a tape cell. `fill` writes the commands to set it. `For` writes a loop using `i` as a counter.

Count the dots you expect to see. Then run `python3 generate.py > letters.bf` and `python3 interpreter.py letters.bf`.

```python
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
```

Try substituting the resulting string for `code` in our Python interpreter. You should get `AAAAA`. Now change 5 to 0 and run it again. Good thing we implemented the `[` instruction correctly in our interpreter!

There's a single dot in the generated program. Python went through the body of the `with` statement only once. So who did the looping?! Look at the brackets on either side of that dot. We wrote a program in one language and arranged for the loop to take place in another one.

Try the #lab("generator")[generator] and the #lab("transpiler")[translation to C] in the companion. Can you tell which program actually prints the letters?

*Another way to program.* Start fresh with `examples/1/fpga.py`. If you want to change what a bit means instead, try #trail(1, "other-ways-to-compute")[the probability experiment].

== Programming the gates: FPGAs <one-circuit-to-rule-them-all>

Suppose we want to draw a picture. While I’m figuring out the color of the top left pixel, why can’t you start on the bottom right one? In our #trail(3, "ray-tracing")[ray tracer] you won’t need my answer! Give the same job to many little processors and you can see the attraction of a Graphics Processing Unit (GPU).

GPUs are really good at accelerating algorithms that are known to be *embarrassingly parallel*. An algorithm is embarrassingly parallel if you can divide it into chunks that can be processed by independent processors without any interactions between the processors. These algorithms are so easily parallelizable, that it would be embarrassing for a programmer to be proud of parallelizing them!

Now there are times when you need something even simpler than a GPU (Well, GPUs are not that simple to be fair). E.g. imagine you need a device that is only able to perform multiplications, and it needs to do billions of them per second. A whole CPU or GPU might be overkill for such an application.

Unfortunately, it would be very costly to design and manufacture a completely new electronic board whenever you need specialized hardware. Instead of doing that, let's get smart and think of an electronic circuit that can transform into another circuit without physical changes in its circuitry. Well, such infrastructures do exist and they are called Field-Programmable Gate Arrays!

Before getting to the details of the FPGAs, I would like you to think about the way something like an FPGA can work for a bit. The title itself is guiding you to the answer. It has something to do with "gates" that are "programmable", maybe, unlike a regular logic gate such as AND/OR/NOT, a programmable gate is a gate that can be configured to become whatever gate you like. Try to build a programmable gate yourself, which accepts two inputs and gives out one output, and can transform into different gates when we tune it.

You can use memory cells for storing the chosen functionality of your programmable gate, and put your configuration in it through some extra input pins. This way, "programming" a gate would mean putting the right values inside the gate's memory cells.

Remember `Mux2x4`? Connect the two inputs of your gate to its two *_selection_* pins, and put `0, 0, 0, 1` on its four data pins. What did you just build? An AND gate! Change the contents of the middle two cells to 1 and you have an OR gate. You are literally storing the last column of a truth table in your circuit!

What if instead of 2 selection wires we had 4? We would have to store $2^4 = 16$ answers. Let's also put a flip-flop beside this thing so that we can choose between the answer and the one we got on the previous clock pulse.

#plate("configurablegate.svg", 84%)[A configurable gate with 4 inputs needs 16 bits in its look-up table (LUT). The multiplexer lets us choose between the result and a stored copy of it.]

We can group a bunch of these components together and make a Configurable Logic Block (Or CLB). Let's imagine a square block, with each side having one input and one output. We can place four of our configurable gates within a block so that each output can be a function of all four inputs.

$o_1 = f_1 \( i_1 \, i_2 \, i_3 \, i_4 \)$ $o_2 = f_2 \( i_1 \, i_2 \, i_3 \, i_4 \)$ $o_3 = f_3 \( i_1 \, i_2 \, i_3 \, i_4 \)$ $o_4 = f_4 \( i_1 \, i_2 \, i_3 \, i_4 \)$

#plate("clb.svg", 55%)[A CLB block with 4 inputs and 4 outputs. Notice how these blocks can be perfectly tiled together, aligning their inputs and outputs on each side.]

=== How do I give it a 1? <fpga-pins>

I have a beautifully programmed AND gate sitting somewhere inside a chip. How the hell do I get my finger in there to give it a 1?!

Let's build an imaginary board with three switches and two LEDs. Remember our full-adder? I'll give you two bits A and B, and a carry K from the previous column. Give me back the sum bit S and the carry C for the next column. Put A and B up and K down. Before looking at the drawing, which light do you expect to be on?

#plate("fpga-board.svg", 100%)[Outside the chip, each switch connects its pin to the I/O supply (VIO) or to ground. Inside, follow the little triangles. P1 through P3 are inputs, P4 and P5 are outputs. With `110` on A, B, K, we get `10` on C, S. Read the bottom lamp first!]

Follow A. The switch puts a voltage on a piece of copper on the board. The copper goes to a pin on the package, P1 in my drawing. An *_I/O block_* at the edge of the chip has an input buffer which interprets this voltage as a 1. Its output goes to a wire *inside* the chip. For P1 we disable the output driver. Why would I want the FPGA trying to pull that wire down while my switch is connecting it to the supply?!

On the other side we enable the output drivers. A 1 on P5 can now send current through a resistor and light up C. I've picked active-high lamps. Some boards wire them the other way round. On a real board look up the pin numbers, I/O voltage and polarity in its schematic. P1 to P5 are names I made up. The resistor gets a whole experiment in #trail(6, "exciting-electronics")[Fly!]

Now follow the two wires going into CFG. That's where we tell the chip *what to build*. Once we've done that, you can change the three switches as many times as you want without sending another bit down DIN.

=== A full-adder on nine tiles <fpga-matrix>

Let's take the lid off. I've put nine CLBs on the chip and left some streets between them. Each street is a *_routing channel_* containing several short pieces of wire called tracks. Even the pieces with nothing drawn on them in color were manufactured in the factory. I can't draw a new wire. All I can do is choose which ends to connect.

#plate("fpga-grid.svg", 100%)[Our CLB matrix. Follow the arrows, starting at A, B and K. A solid path carries 1, a dashed one carries 0. Both are connected! Pale lines show spare routing. With R set to `11`, H branches at R. J selects the west input of L8.]

Put one half-adder in L0. Use its east output for `P = A XOR B` and its south output for `G = A AND B`. Put another half-adder in L2. This time `S = P XOR K` and `H = P AND K`. Finally put an OR gate in L8 to combine G and H. We'll use the direct outputs everywhere, bypassing the flip-flops. I've deliberately put the gates far apart. See if you can fit the whole full-adder in *one* of our CLBs!

Trace P with your finger. Go out of L0, turn north, then east above L1, then south and into the west side of L2. How many times did L1 have to copy the bit? Zero! The signal traveled past it on a track. The little squares at the intersections are *_switch boxes_*. Where a track meets a pin of a CLB we need another choice, a *_connection box_*. I've enlarged just one of each, R and J.

=== What's inside a routing box? <fpga-routing>

Zoom in on R, just northwest of L8. Two wires come in, G from the west and H from the north. Two go out, to the east and south. Put a two-input multiplexer at the beginning of *each outgoing wire*. Both multiplexers can see both incoming wires. Give each its own memory bit: 0 picks W and 1 picks N. Let's write the east guy's bit first.

#plate("fpga-switch.svg", 100%)[The same switch box with three different settings. For this test W carries 1 and N carries 0. With `01` the two signals cross without touching. With `10` they turn. With `11` one signal goes to two places. The dot marks a branch.]

Put your finger on the little box marked E? in the drawing. Call the bit stored there `q`. Remember how we built a multiplexer? `east = (W AND NOT q) OR (N AND q)`. If `q` is 1, the first AND gate gives us zero and the second copies N. Now change N a million times. How many times did you have to change `q`? That's how a memory cell and a few transistors can do the job of a piece of wire! The box marked S? does the same job for the southbound track. Here S means south, not the sum bit at the edge of the chip.

What happened to the guy from the west in the last picture? His wire is still there. Neither multiplexer is listening to him! Set both bits to 0 and he'll have both outputs to himself. At no point did we connect the two drivers to each other. The little lines in the pictures tell you which input each multiplexer is copying. Real switch boxes may offer only some of these turns, and there can be many tracks in each direction.

We set R to `11`. Its north input is H. The eastbound copy turns into the north input of L8. Follow the southbound copy. Why the hell did we send H to J as well? Because H is one of the wires J *can* choose. Whether it chooses it or not is up to two other bits! Meanwhile, the dot just west of R lets G reach J directly.

#plate("fpga-junction.svg", 100%)[J is a connection box. The two configuration bits under the multiplexer are `01`. They pick G for the west input D of L8. H reaches the other input independently. Here G is 1 and H is 0.]

For J I've provided four choices: `00` gives us a constant 0, `01` gives us G, `10` gives us whatever R sent south (H for now) and `11` gives us a constant 1. If I change J from `01` to `10`, did I turn our OR gate into another gate? No! But I just gave it H on *both* inputs. Try A, B, K equal to `110` again. L0 is screaming that it has a carry. Nobody's listening!

Leave J at `10`. Can you fix our adder by changing *only* R? Cover the right-hand picture and see if you can figure out how to get G to the OR gate.

#plate("fpga-routes.svg", 100%)[Same switches, same gates, three routes. With `110` we have G equal to 1 and H equal to 0. In the middle picture both inputs of the OR gate get H. On the right, R sends G east instead. Follow the solid line to the lamp.]

With R set to `01` we just exchanged the inputs of the OR gate! Now imagine putting `101` on the switches. Which half-adder produces the carry this time? Would the middle picture still give us a wrong answer?

=== Five little memories and a bad connection <fpga-experiment>

What exactly goes in the five look-up tables? Number the input bits of each LUT from the west, north, east and south, in that order, starting at the least significant bit. So a 1 from the west adds 1 to our address and a 1 from the north adds 2. For the time being tie the two unused inputs low.

#plate("fpga-luts.svg", 100%)[Each row is a whole 16-bit memory. At address 3, XOR gives 0 and AND gives 1. Look at the same two rows at 7, 11 and 15. What did changing the other two inputs do?]

Write the bits of AND from address 0 upwards: `0, 0, 0, 1`. Repeat them four times so it doesn't matter what comes in from the other two directions. Now write the resulting number the way Python does, with bit 0 on the *right*. Each group is `1000`, i.e. 8 in hexadecimal. There's our `0x8888`! The 16 bits stay put when you touch a switch. It's the *address* that changes.

Let's write `fpga.py`. I'll keep all the routes in the drawing fixed except R and J. Our little configuration consists of the two LUTs in L0, the two in L2, the one in L8 and two selection bits in each box. That's 84 bits. We haven't counted the rest of the routing, the I/O blocks or even the bits for bypassing the flip-flops.

```python
from itertools import product

config = [0x6666, 0x8888, 0x6666, 0x8888, 0xEEEE, 0b11, 0b01]

def lut(bits, west, north, east=0, south=0):
    address = west + 2*north + 4*east + 8*south
    return (bits >> address) & 1

def pins(a, b, k, image):
    east0, south0, east2, south2, east8, r, j = image
    p = lut(east0, a, b)
    g = lut(south0, a, b)
    s = lut(east2, p, k)
    h = lut(south2, p, k)
    east = [g, h][r >> 1]
    south = [g, h][r & 1]
    d = [0, g, south, 1][j]
    c = lut(east8, d, east)
    return p, g, h, d, s, c
```

With R set to `01`, `r >> 1` is 0 and `r & 1` is 1. So the eastbound wire gets G and the southbound wire gets H. Now look for a line of Python in `pins` that says AND, OR or XOR. Where did the gates go?! Let's get our three fingers ready:

```python
if __name__ == "__main__":
    for j in [0b01, 0b10]:
        image = config[:-1] + [j]
        print(f"J = {j:02b}")
        for a, b, k in product([0, 1], repeat=3):
            p, g, h, d, s, c = pins(a, b, k, image)
            if 2*c + s != a + b + k:
                print(a, b, k, "->", c, s)
```

```
J = 01
J = 10
1 1 0 -> 0 0
1 1 1 -> 0 1
```

Only two complaints in sixteen experiments! Put J back at `01`. Now change just the first word to `0xEEEE`. Can you predict the first complaint without running the program? This time the wiring is perfectly good.

Notice that Python needed to calculate P before it could calculate S. In the chip the two half-adders are sitting there all the time. Throw a switch and, after the delays of the buffers, tracks, multiplexers and LUTs, the lights settle. During that little interval they might even give you a wrong answer. If we decide to use a flip-flop, we'll have to give it a clock and make sure its input has settled in time.

How do we load those little memories? Try sending #lab("fpga-serial")[84 bits through one pin].

There's a job here for a programmer. Turn a description of the circuit into logic and map it to the available resources (*_synthesis_*), decide which CLBs get which jobs (*_placement_*), and pick the tracks and settings of the boxes (*_routing_*). The board's pin assignments tell us where the trip starts and ends. If two different signals need the same piece of wire, one of them will have to take a detour. Will it still get there before the next clock edge?

Compare the output of this imaginary piece of software with the one that printed our Brainfuck program. One tells a machine which instructions to execute. The other tells it which circuit to become!

== Can a wire find its way? <lets-talk-in-gerber>

Unfortunately, no matter how many times you reprogram your FPGA, a wire isn't going to grow out of one of its pins and connect itself to the LED sitting next to it on your desk. Can we write a program for that part of the job too?!

Our `Forward` gate used a wire named `tmp` between two NOT gates. Let's draw that one wire on a copper layer of a printed circuit board. Where to put the gates and how to get from one to the other are separate questions. I'll give you the positions this time.

// example: gerber

I used #lab("gerber")[two pens in `wire.py`], one for the dots and one for the line.

#plate("trace.svg", 72%)[Here is our wire! The centers of the pads are 10 mm apart. There's no hole in either of them. All we described is the copper on one layer.]

== How far can the copper get in eight steps? <routing>

What if there’s another wire in the way? Crossing it on the same copper layer will *connect* the two!

Draw a 5 × 5 board. Start at `(0, 2)` and aim for `(4, 2)`. Black out `(2, 1)`, `(2, 2)` and `(2, 3)`. Can you do it in six moves? No diagonals.

Color the starting square. With a new pencil color every unpainted neighbor of that square. Switch pencils again and do the same for all the squares of the second color. Whenever you paint a square, draw a little arrow back to the square that sent you there.

Here’s `route.py`. The *_queue_* takes a square off the front and adds its neighbors at the back. `parent` does two jobs: it’s our set of visited squares and it remembers the arrows. `wave` is the pencil number.

// program: route.py
```python
from collections import deque

def route(blocked):
    start, finish = (0, 2), (4, 2)
    queue = deque([start])
    parent = {start: None}
    wave = {start: 0}
    while queue:
        x, y = queue.popleft()
        for u, v in [(x-1, y), (x+1, y), (x, y-1), (x, y+1)]:
            q = u, v
            if not (0 <= u < 5 and 0 <= v < 5):
                continue
            if q in blocked or q in parent:
                continue
            parent[q] = x, y
            wave[q] = wave[x, y] + 1
            queue.append(q)

    for y in range(5):
        print(*(wave.get((x, y), ".") for x in range(5)))
    if finish not in parent:
        return None
    path = []
    p = finish
    while p is not None:
        path.append(p)
        p = parent[p]
    return path[::-1]

wire = {(2, 1), (2, 2), (2, 3)}
print(route(wire))
print(route(wire | {(2, 0), (2, 4)}))
```

I got this far with my colored pencils. The numbers are the ones `route` printed. I’ve drawn in the arrows from `parent` too. Can you spot the two places where a wave comes through the wall?

#route-board()

Read the arrows backwards from 8 to 0. Nine squares, eight steps! Why couldn’t a later visitor find a shortcut? A square at distance two joins the queue behind *all* the squares at distance one. The same holds for each wave. This is *_breadth-first search_* on a graph: the squares are vertices, the permitted steps are edges. Our shortest path proof assumes every step costs the same.

Our destination was just as far away by the lower gap. Reverse the order of the two vertical moves in the program. Which arrows change? Which numbers?

Now plug the two gaps. I got `None`. Which squares are still blank when the queue runs dry? Would changing the order of the four neighbors help?

== Multiplying probabilities with one gate <other-ways-to-compute>

I remember reading an interesting article years ago in IEEE Spectrum magazine (You can find a lot of interesting stuff there!). The article was discussing some strange form of computing, known as *_Stochastic Computing_*. It was also a research topic in the 1960s, according to the article. I'm bringing it here to remind you that there isn't a single way to build machines that can compute.

Remember how many transistors we needed in order to do a single 8-bit addition? We needed four copies of that whole adder for our very inefficient multiplication of just two four-bit numbers! What if I told you I could do a multiplication using a single AND gate? Stochastic Computing, as its name suggests, tries to exploit the laws of probability for performing calculations. The concept can be perfectly understood with an example:

What is the probability of throwing a fair die and getting a value less than or equal to 3? Easy! There are a total of 3 such outcomes (1, 2 and 3), thus, dividing $3 / 6$ gives us 0.5. In the general case, the probability of getting an outcome less than or equal to $n$ would be $n / 6$ for $n = 1 \, 2 \, dots.h \, 6$.

Now imagine we have two dice. If we throw them independently, what is the probability of getting a value less than or equal to $n_1$ for the first die and a value less than or equal to $n_2$ for the second one? Based on the rules of probability, we know that the probability would be $n_1 / 6 times n_2 / 6 = frac(n_1 n_2, 36)$. For example, in case $n_1 = 3$ and $n_2 = 2$, the probability would be $3 / 6 times 2 / 6 = 1 / 6$. As you can see, a multiplication is happening here.

Now, the point is you don't have to do the calculation yourself. You can let the universe do it for you: just throw the pair of dice as many times as you can, and count the cases where the first die got at most 3 and the second die got at most 2, and then divide it by the total number of experiments. If you perform the experiment many times, the calculated value will tend to $1 / 6$.

In order to make use of this concept in actual hardware, we first need some kind of encoding: a method by which we can translate actual numbers into probabilities (Because our method was only able to multiply probability values with each other). A smart conversion for translating numbers in the range $0 lt.eq p lt.eq 1$ is to create bit-streams in which you'll get 1s with probability $p$. E.g. you can translate the number 0.3 to a bit-stream like this: `00101000011001100000`.

Now, the goal would be to create a third bit-stream, in which the probability of getting a 1 is $p_1 times p_2$. This can be achieved with a regular AND gate! AND gates really behave like multipliers, if the numbers we are working with are binary. So just substitute deterministic 0 and 1 with independent probabilistic bit-streams, and you'll be able to multiply numbers between 0 and 1!

#plate("andstreams.svg", 99%)[Doing a multiplication by feeding two independent bit-streams to an AND gate, one pair of bits at a time.]

Wait a minute! $0.3 times 0.5 = 0.15$, while our circuit has given us $0.1$! Well, you don't expect to get exactly 3 heads if you toss a coin 6 times either. Try it with a much longer stream:

```python
import random

count = 0
for _ in range(100000):
    a = random.random() < 0.3
    b = random.random() < 0.5
    if a and b:
        count += 1
print(count / 100000)
```

By the way, if you want to square a number, can you simply connect both inputs of the AND gate to the very same wire? Try replacing the line that generates `b` with `b = a`. You'll get about 0.3 instead of 0.09! `a and a` is nothing but `a`. Try generating `b` with a separate call to `random.random()` and a threshold of 0.3. Now we have two independent streams representing the same number.

Unlike multiplying, adding is not as straightforward. The reason is, by adding two probabilities, which are numbers between 0 and 1, you'll get a value that can get above 1 (Maximum 2). This is not a valid probability, thus you can't represent it with a bit-stream. But there is a hack! Assume our goal is not to calculate $p_1 + p_2$ but to calculate $frac(p_1 + p_2, 2)$, which can never be greater than 1. If that's what we want to calculate, we can do it using a multiplexer with its control pin connected to a third, independent bit-stream which gives out 1s 50% of the time. This way, we are effectively calculating the average of the inputs of the multiplexer, which is equal to $frac(p_1 + p_2, 2)$. Smart, right?

Can we make a circuit that gives us $min(p_1, 1 - p_2) + p_2$, i.e. the sum limited to 1? Try it with just two independent input bits and no memory. Let's feed in two zeros. The answer has to be zero. What about `01`, `10` and `11`? In all 3 cases we should get 1. We just forced ourselves to build an OR gate!

Now give both of our independent streams a probability of 0.5. We want the result to be 1, but a quarter of the time they'll both be zero. So even adding a whole bunch of gates between those same two input bits and our output won't solve the problem. What if we could arrange for the 1s of the second stream to pile up at the *_other_* end of the list?!

Try `1111100000` and `0000011111`. Our OR gate gives us ten 1s. Put the 1s at the beginning of both lists and we only get five! With ten slots we can do this trick for any two multiples of 0.1 between 0 and 1. Fill one list from the left and the other one from the right. When do the 1s start overlapping?

As soon as the 1s start overlapping, the output is already full of 1s. That's exactly where we wanted our sum to stop growing! We got away with a single gate again, but this time we did quite a bit of work for it by arranging its inputs.

== Can a bit travel faster than light? <exploiting-the-subatomic-world>

So far, we have been working on gates that were totally deterministic and predictable. Even in our last experiment, although we randomly chose the inputs of the AND gate, there was nothing random about what the AND gate itself did!

The result of measuring some properties of a particle in our universe can be probabilistic. You might first think that randomness is a poison for computers, but we humans are greedy, we want to take advantage of everything, and luckily, we have found ways of doing computations using these particles too!

Relativity gives us an annoying speed limit: I can’t send you a message faster than light.

Everything was alright and made sense, until some physicists started talking about particles that are somehow coupled/connected with each other, even if they are light-years away from each other. Now, if I do something with the first particle, can you, holding the other particle on the other side of the universe, somehow "sense" it? Can we finally transfer a single bit of data faster than light?

== Bell’s experiment with envelopes <we-live-in-the-matrix>

We are not going to explore all the physics and math behind these phenomena, we are engineers, not physicists. In order to make sense of it, let's assume that the world we live in is a computer simulation, just like in the movie The Matrix.

In this simulation, our world is made of *_particles_*. Smallest possible building blocks of this universe. For optimization purposes, some properties of these particles are undetermined and random. These properties will only get their determined values when someone tries to measure them!

Give each detector a button for choosing a direction. When we measure the spin of a spin-1/2 particle along that direction, there are two possible readings. Let's call them Up and Down. It's the *reading* that fits on one bit. I haven't said the particle carries a little Boolean variable with the answer in it!

Now imagine a source of pairs of particles. How can the reading on my side be both:

+ Random
+ Always opposite to yours

at the same time? Here's the fine print: we prepare a particular entangled state (a *_singlet_*) and set both detectors to the same direction.

Let's investigate the behavior in an experiment. Assume we have a machine that is able to generate entangled particles and shoot them to the left and right sides, and there are some spin-detectors in both sides that will show the spin of the particles once they reach there:

#plate("entangled.svg", 84%)[Measuring both spins along the same axis. If one detector shows Up, the other one shows Down.]

Well, there is a very stupid way I can build a machine that does exactly this. I'll toss a coin, write the result on a piece of paper and the opposite of it on another piece of paper, put them in two envelopes and send them to you guys. Each one of you will see a random result, and the results are always opposite of each other. Did the envelopes have to talk with each other on their way to you?!

Einstein, together with Boris Podolsky and Nathan Rosen, argued that the quantum mechanical description of the world was incomplete. But how on earth can you tell if the answers are already written inside the envelopes, without opening them? An Irish physicist named John Stewart Bell discovered a very clever way to put this kind of explanation to a test!

Fortunately, one doesn't need to know a lot of math and physics in order to understand a simplified version of the argument, made popular by the physicist N. David Mermin.

Imagine we put three buttons on each detector, allowing us to choose one of three directions in which we want to measure the spin. The directions are 120 degrees apart, just like the hands of three clocks showing 12, 4 and 8 o'clock. We only get to press *_one_* button on each side for each pair of particles.

#plate("bellsinequality.svg", 88%)[Suppose each particle already knows what to answer for each of the three buttons. Here we have pressed different buttons and got the same answer!]

Now, let's try to build the same machine using our envelopes. This time I have to put three answers in each envelope because I don't know which button you are going to press. And since you guys might press the same button, the two lists have to be exact opposites of each other. E.g. if I write Up-Up-Down in the first one, I'll have to write Down-Down-Up in the second one.

Assuming that you guys choose the buttons uniformly, independently of each other and independently of what's in my envelopes, there are 9 equally probable combinations of buttons. In our example the first two buttons on the left will give you an Up, and the first two buttons on the right will give you a Down. That's already $2 times 2 = 4$ combinations with opposite answers. Pressing the third button on both sides gives us one more. Let's try all the different things I could have written:

#table(
    columns: 3,
    table.header([Left], [Right], [Opposite answers out of 9],),
    [UUU], [DDD], [9],
    [UUD], [DDU], [5],
    [UDU], [DUD], [5],
    [UDD], [DUU], [5],
    [DUU], [UDD], [5],
    [DUD], [UDU], [5],
    [DDU], [UUD], [5],
    [DDD], [UUU], [9],
)

No matter how cleverly I choose the contents of the envelopes, the probability of seeing opposite answers is at least $5 / 9$. Now here is the strange thing: quantum mechanics predicts that in our experiment, when you press different buttons, the probability of seeing opposite answers is only $1 / 4$! Here is the one piece of physics I'm asking you to take for granted: for our singlet this probability is $\(1 + cos(theta)\) \/ 2$, where $theta$ is the angle between the directions. Try 0 and 120 degrees. So taking all 9 cases into account, we get:

$ frac(3 times 1 + 6 times 1 / 4, 9) = 1 / 2 $

You can't get an average of 50% by mixing a bunch of numbers all of which are above 55%! Experiments testing Bell's inequalities have actually shown violations of the limits imposed by these kinds of local explanations. *_We live in The Matrix!_* (Well, that's the part I made up, Bell didn't prove that!)

Now, what happened to our faster-than-light communication system? Let's say I want to send you a 1 by pressing the first button and a 0 by pressing the second one. What do you see on your side? A bunch of random Ups and Downs in both cases! In order to even notice all these strange behaviors we have to compare our lists of results and the buttons we pressed. How am I going to send you my list? Apparently we still need the internet!

== Simulating qubits and gates <exploiting-the-indeterminism>

Now, we couldn't build our dream communication system with these particles, but can we at least build a computer out of them? Welcome to the world of quantum computers!

Before teleporting to the quantum world, let's first agree on what *_state_* means on a classical computer. In a classical computer (E.g. the Brainfuck processor we built in the previous sections), an n-bit register may only be in one of the $2^n$ possible states. Now, imagine we want to describe a register whose value has a 50% chance of being `00` and a 50% chance of being `11`. We can simply put the probabilities in an array: `[0.5, 0, 0, 0.5]`.

Here is the strange thing about a quantum register: those four numbers are not enough to describe it! Instead of keeping the probability of each possible answer, we'll keep a number called its *_amplitude_*. To get the probability, you take the absolute value of the amplitude and square it. E.g. an amplitude of 0.5 gives you a probability of 0.25. An amplitude of −0.5 gives you the very same probability. So why bother keeping the sign? Because before we do the measurement we are going to *_add_* these numbers together, and in one case they may cancel out each other!

Think of a complex number as two numbers packed together. Python writes $3 + 4 i$ as `3 + 4j`. Its absolute value is the length of the arrow going from the origin to $\(3 \, 4\)$, i.e. 5. Multiplying by `1j` changes that pair into $\(−4 \, 3\)$. Draw both arrows. We'll use that quarter turn in *See!*

Our gates are going to mix amplitudes. For each new amplitude I'll give you a row of coefficients, one per old amplitude. Multiply the corresponding numbers, add them together and you have the new amplitude! Put all the rows in a list and you have a matrix. Start a fresh Python file for this experiment.

```python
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
```

As you can see in the code, our n-qubit register is a list of $2^n$ complex numbers. Since the probabilities of all possible answers should add up to 1, our state is a *_unit vector_* (A vector of length 1). That's what the `is_normalized` method checks. It says nothing about what the same gate would do to a different input!

The gates we'll be playing with are transformations that preserve the length of every state vector. They can be represented with square matrices called *_unitary matrices_*. The `apply` method applies a quantum gate $T$ (Which is basically a $2^n times 2^n$ matrix) to our state, resulting in a new state: $S_("next") = T times S$.

Lastly, we have added a `draw` method which throws a die (using Python's `random.random()` function) and decides what the result of a measurement would be. Our `sample` function repeats the experiment many times. Notice that we are cheating a bit here. We have the entire list of amplitudes in our computer's memory and we can read it as many times as we want. With a real quantum computer we would have to prepare the state all over again for each experiment!

Initially, we set the amplitude of $000 dots.h 000$ to 1, and all the other amplitudes to 0. Thus, if we start sampling a state with no transformations, we will always get the first answer:

```python
s = QuantumState(3)
print(s.sample(1000))  # {'000': 1000}
```

Here are some gates that can be applied to single qubits. The NOT gate simply swaps the two amplitudes:

```python
def not_gate():
    return [[0, 1], [1, 0]]


I = [[1, 0], [0, 1]]
h = 1 / math.sqrt(2)
HADAMARD = [[h, h], [h, -h]]
```

`I` is a very useless gate, it does absolutely nothing! The other one, named the Hadamard gate, is more interesting. Try applying it to a qubit which is initially 0:

```python
s = QuantumState(1)
s.apply(HADAMARD)
print([round(abs(a) ** 2, 2) for a in s.values])
s.apply(HADAMARD)
print([round(abs(a) ** 2, 2) for a in s.values])
```

The first time you'll get `[0.5, 0.5]`. Now, if this gate was simply tossing a coin, what would you expect to get the second time? Surprisingly you get `[1.0, 0.0]`! Look at the second row of the matrix. The two equal amplitudes we got in the first step are being multiplied by two opposite numbers and added together. That's where our minus sign comes in handy!

And there are some gates that work on two qubits. `CNOT` negates the second bit only if the first one is 1, and `SWAP` exchanges the two bits:

```python
def cnot_gate():
    return [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]


def swap_gate():
    return [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]


CNOT = cnot_gate()
SWAP = swap_gate()
```

Now we have a problem. How do you multiply a 2 by 2 matrix with a state that has 8 elements? What if we want to negate only the first bit and leave the other two bits untouched? Remember our useless gate? We just found a use case for it!

To put two gates beside each other, we use an operation called the *_Kronecker product_*. It's simple: you'll just have to replace every number in the first matrix with a whole copy of the second matrix multiplied by that number. Here is an arithmetic example (These particular matrices aren't quantum gates):

$ mat(delim: "[", 1, 0; 0, 2) ⊗ mat(delim: "[", 1, 2; 3, 4) = mat(delim: "[", 1, 2, 0, 0; 3, 4, 0, 0; 0, 0, 2, 4; 0, 0, 6, 8) $

```python
def kronecker(a, b):
    return [[val_a * val_b for val_a in row_a for val_b in row_b]
            for row_a in a
            for row_b in b]


def kron_all(mats):
    res = [[1]]
    for mat in mats:
        res = kronecker(res, mat)
    return res
```

If you want to apply a single-bit gate on the $i$th qubit of a multi-bit state, you'll have to manipulate the gate matrix using the following formula:

$ I ⊗ I ⊗ dots.h ⊗ G ⊗ dots.h ⊗ I ⊗ I $

Why does replacing numbers with whole matrices do the trick? Give `kronecker(not_gate(), I)` the state `01`. In the order `00, 01, 10, 11` the amplitudes are `[0, 1, 0, 0]`, so multiplying by this vector simply picks out column number 1, counting from 0. The top half of that column is all zeros. The bottom half is column number 1 of `I`. We get `[0, 0, 0, 1]`, i.e. `11`. The NOT gate decided *which half*, and the little copy of `I` kept our place inside that half. Now swap the two arguments. Which bit changes?

// example: quantum-wiring

== Two very different ways of getting heads twice <bell-pair>

We're about to use `kronecker`, `HADAMARD`, `CNOT`, `I` and `QuantumState` from the last few pages. If you took a break, `quantum.py` in folder 1 of the #trail(0, "what-do-i-need-to-know")[examples] starts at `QuantumState` and includes all of them.

Let's play a little game before doing all the wiring. Put two qubits in `00`. Toss our funny quantum coin on the first one, and if the first bit is 1, negate the second one:

```python
pair = QuantumState(2)
pair.apply(kronecker(HADAMARD, I))
pair.apply(CNOT)
print([round(a.real, 3) for a in pair.values])
print(pair.sample())
```

You get `[0.707, 0.0, 0.0, 0.707]` and a bunch of `00`s and `11`s. In the basis we just measured, the two answers agree. Don't expect agreement along every axis! Can we imitate these particular results with envelopes? Of course! Put the result of a single coin flip in both envelopes.

Here is the annoying part. Before opening the envelopes, let me change the experiment. I'll apply a Hadamard to *_both_* qubits.

```python
pair.apply(kronecker(HADAMARD, HADAMARD))
print([round(abs(a)**2, 3) for a in pair.values])
```

`[0.5, 0.0, 0.0, 0.5]` again! Try feeding `00` alone to that last matrix. All four answers are equally probable. Now try `11` alone. The very same probabilities! If I had actually picked one of these two input states by tossing a regular coin, I'd get four equally probable answers too. But we didn't pick one. Look at columns 0 and 3 of the matrix. At rows 1 and 2, the two contributions cancelled each other out!

So the missing `01` alone didn't prove entanglement. Even our two envelopes managed that! What gave away the difference between this *_superposition_* and the coin toss was the second experiment. And since we know the actual amplitudes in our simulator, here's a direct check: if this pure state were made of two independent qubits, getting both `00` and `11` with nonzero probability would require each qubit to allow both outcomes. Then `01` and `10` would have to be possible too. They aren't. That's an *_entangled_* state.

For more than two wires, try #lab("quantum-wiring")[the wiring and search project] in `examples/1`.

#finale[
Remember how we were excited about a faucet that could be opened by the water coming out of another faucet? Now we are feeding the output of a matrix to another matrix. The ingredients have changed a lot, but we are still playing with the very same idea!

Remember our little computer putting 1, 2, 3, 5, 8 and 13 on eight wires? We printed them on the screen. What if we could get rid of the screen and connect a speaker instead? Would you be able to *_hear_* what your program is doing?!
]
