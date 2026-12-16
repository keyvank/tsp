#import "style.typ": plate, soundtrack, trail, finale

= Compute! <compute>

#soundtrack("Computer Love", "Kraftwerk")

If I asked you to calculate the next Fibonacci number, you'd probably write something like `a + b`. Now let's make things a bit harder. I'll give you two switches, as many copies of them as you like, and forbid you to use `+` to add the two numbers! (Your fingers are allowed to do arithmetic. The switches aren’t.)

We'll stop three times. First when we have a counter that can count to 255, then when we can change what our machine does without touching a single wire, and finally when we can make it write programs for us. If you're still curious we'll try replacing the switches themselves. You'll need Python classes and a little bit of binary arithmetic. We'll start `circuit.py` as soon as we have something worth simulating.

== Which came first, the compiler or the code? <which-came-first-the-chicken-or-the-egg>

Imagine, for a moment, that a catastrophic event occurs, causing us to lose all the technology we once had. All that remains is ashes, and our situation is similar to humanity's early days millions of years ago. But there's one key difference: we still have the ability to read, and fortunately, many books are available that explain how our modern technology once worked. Now, here's an interesting question: How long would it take for us to reach the level of advancement we have today?

My prediction is that we would get back on track within a few decades. One reason it might take longer than expected is that we would need tools to build other tools. For example, we can't just start building a modern CPU, even if we have the specifications and detailed design. First, we would need to rebuild the tools required to create complex electronic circuits. If we are starting from scratch, as we've assumed, we would also need to relearn how to find and extract the materials we need from the Earth, and then use those materials to make simpler tools. These simpler tools would then allow us to create more advanced ones. Here's the key point that makes all of our technological progress possible: *_technology can accelerate the creation of more technology!_*

Just like the chicken-and-egg paradox, I've often wondered how people built the very first compilers and assemblers. What language did they use to describe the first assembly languages? Did they have to write early assembler programs directly in 0s and 1s? Well, if all you have is a machine that understands 0s and 1s, you can still translate a small program into those 0s and 1s yourself! As an example, here is one way we could build a C compiler from scratch:

+ First, you write a C compiler directly in machine code or assembly (or some other lower-level language).
+ Next, you rewrite the same C compiler in C.
+ Then, you compile the new C source code using the compiler written in assembly.
+ Now try compiling the C source code again, this time using the program you just generated! If everything works fine, you can keep this binary and completely discard the assembly implementation.

See this beautiful loop? Technology sustains and reproduces itself, which makes me want to say that *_technology is a form of life_*! The simpler computer language (in this case, machine-assembly) helped the C compiler emerge, but once the compiler was created, it could stand on its own. We no longer need the machine-assembly version, since there's nothing stopping us from describing a C compiler in C itself! This phenomenon isn't limited to software---just like a hammer can be used to build new hammers!

Now, let's return to our original question: Which came first, the chicken or the egg? Well, a lot of creatures were laying eggs long before there were any chickens! Even if you could point at a particular chicken and say that this was the very first chicken, what prevents a creature which is *_almost_* a chicken from laying the egg that chicken came out of? Just like how a compiler which wasn't written in C could give birth to one which was!

== When the dominoes fall <when-the-dominoes-fall>

If you ask someone deeply knowledgeable about computers how a computer works at the most fundamental level, they'll probably start by talking about electronic switches, transistors, and logic gates. Well, I'm going to take a similar approach, but with a slight twist! While transistors are the basic building blocks of nearly all modern computers, the real magic behind what makes computers "do their thing" is something I like to call "Cause & Effect" chains.

Let's begin by looking at some everyday examples of cause-and-effect scenarios. Here's my list (feel free to add yours as you think of them):

- You press a key on your computer → A character appears on the screen → *_END_*
- You push the first domino → The next domino falls → The next domino falls → ...
- You ask someone to open the window → He opens the window → *_END_*
- You tell a rumor to your friend → He tells the rumor to his friend → ...
- You toggle the switch → The light bulb turns on → *_END_*
- A neuron fires in your brain → Another neuron gets excited and fires → ...

Now, let's explore why some of these cause-and-effect chains keep going, setting off a series of events that lead to significant changes in their environment, while others stop after just a few steps. Why do some things trigger a cascade of actions, while others don't?

There's an important pattern here: It's particularly easy to keep going with cause-and-effect chains where *_the effects are of the same type as the causes_*. This means that these chains become particularly interesting when they can form cycles. For example, when a "mechanical" cause leads to another "mechanical" effect (like falling dominoes), or when an "electrical" cause triggers another electrical effect (like in electronic circuits or the firing of neurons in your brain).

If you connect, in a straight line, components that transform a *_single cause into a single effect_*, you'll get something not very different from a chain of falling dominoes (or when rumors circulate within a company). While it's still impressive and has its own interesting aspects, we don't want to stop there. The real magic happens when you start transforming *_multiple causes into a single effect_*---especially when all the causes are of the same type. That's when Cause & Effect chains truly come to life!

A simple example of a multi-input/single-output component is a switch. A switch controls the flow of an input to an output through a third, controlling input. Light switches, push buttons, and faucets (which control the flow of water through a pipe) are all examples of switches. However, in these cases, the type of the controlling input is different from the other inputs and outputs. For instance, the controlling input of a push button is mechanical, while the others are electrical. You still need a finger to push the button, and the output of the push button cannot be used as the mechanical input of another button. As a result, you can't build domino-like structures or long-lasting cause-and-effect chains using faucets or push buttons in the same way you would with purely similar types of inputs and outputs!

#plate("pushbutton.svg", 71%)[A push-button converts an electrical and a mechanical cause to an electrical effect.]

A push-button becomes more interesting when its controlling input is electrical rather than mechanical. In this case, all of its inputs and outputs are of the same type, allowing you to connect the output of one push-button to the controlling input of another.

Similarly, in the faucet example, you could design a special kind of faucet that opens with the force of water, rather than requiring a person to open it manually with their hands. In the picture below, when no water is present in the controlling pipe (the pipe in the middle), the spring will push the block down, preventing water from flowing from the left pipe to the right pipe. However, when water enters the controlling pipe, its pressure will push the block up, creating space for the water to flow from the left pipe to the right pipe.

#plate("faucet.svg", 72%)[The flow of water coming from the controller input opens up the gate and allows the water to flow from left to right.]

The controlling input doesn't have to sharply switch the flow between no-flow and maximum-flow. Instead, the controller can adjust the flow to any level, depending on how much the controlling input is pushed. Additionally, the controlling input doesn't need to be as large or powerful as the other inputs/outputs. It could be a thinner pipe that requires only a small force of water to fully open the valve. This means you can control a large and powerful water flow using a much smaller input and less force.

There's also a well-known name for the electronic version of our imaginary faucet: a *_transistor_*!

In 1947, two American physicists working at Bell Labs, John Bardeen and Walter Brattain, managed to make a signal applied to one gold contact affect the current flowing through another one on a piece of germanium. The exciting part? The signal got amplified! They shared the 1956 Nobel Prize in Physics with William Shockley for their work on semiconductors and the transistor.

Where is the extra energy coming from? Stop supplying water on the left and see how much water you can get out of our amplifier! Now keep the valve half open and make the pressure in the small pipe go up and down a little bit around its original value, like a sine wave. If the valve is reasonably linear in this range, we'll see the same little dance in a much larger flow. Our favorite guitarist doesn't have to supply all the energy needed to shake the speakers of a stadium with his fingers!

That's not the only use case for transistors, though. Because the cause-and-effect types of the inputs and outputs are the same, we can chain them together---and if we can keep the signals strong enough, we can start building machines that can compute things (we'll explore the details soon!). These inputs don't necessarily have to be electrical; they can be mechanical as well. Yes, we can build computers that operate using the force of water!

A typical transistor in the real world is conceptually similar to our imaginary faucet described above. Substitute water with electrons, and you have an analogy for a transistor. Transistors, the building blocks of modern computers, allow you to control the flow of electrons using a third pin!

Understanding how modern electron-based transistors work involves a fair bit of physics and chemistry. But if you insist, here's a very simple (and admittedly silly) example of a push-button with an electrical controller: Imagine a person staring at a light bulb. This person presses the push-button whenever the light bulb is on. Together, the bulb, the person and the push-button form something akin to a transistor, because now the types of all inputs and outputs in the system are the same.

It might sound like the strangest idea in the world, but if you had enough of these "transistors" connected together, you could theoretically build a computer capable of connecting to the internet and rendering webpages!

Why did people choose electrons to flow in the veins of our computers instead of something like water? There are several reasons:

- Electrons are extremely small.
- Electrical effects propagate extremely fast!

Thanks to these properties, we can create complex and dense cause-and-effect chains that produce amazing behaviors while using very little space, like in your smartphone!

== Our first circuit simulator <taming-the-electrons>

In the previous section, we explored what a transistor is. Now it's time to see what we can do with it! To quickly experiment with transistors, we'll simulate imaginary transistors on a computer and arrange them in the right order to perform fancy computations for us.

Our ultimate goal is to construct a fully functional computer using a collection of three-way switches. If you have prior experience designing hardware, you're likely familiar with software tools that allow you to describe hardware using a Hardware Description Language (HDL). These tools can generate transistor-level circuits from your designs and even simulate them for you. However, since this book focuses on the underlying concepts rather than real-world, production-ready implementations, we will skip the complexity of learning an HDL. Instead, we'll use the Python programming language to emulate these concepts as we progress. This approach will not only deepen our understanding of the transistor-level implementation of something as intricate as a computer but also shed light on how HDLs transform high-level circuit descriptions into collections of transistors.

So let's begin and start building our own circuit simulator!

== Voltage needs a reference <everything-is-relative>

The very first term you encounter when exploring electricity is "voltage," so it's essential to grasp its meaning before studying how transistors behave under different voltages. Formally, voltage is the difference in electric potential energy *_per unit of charge_* between two points in a circuit. To understand this concept, let's set aside electricity for a moment and think about heights.

Imagine lifting a heavy object from the ground. The higher you lift it, the more energy you expend (and the more tired you feel, right? That energy needs to be replenished, like by eating food!). According to the law of conservation of energy, energy cannot be created or destroyed, only transformed or transferred. So where does the energy you used to lift the object go?

Now, release the object and let it fall. It hits the ground with a bang, possibly breaking the ground---or itself. The higher the object was lifted, the greater the damage it causes. Clearly, energy is needed to create those noises and damages. But where did that energy come from?

You've guessed it! When you lifted the object, you transferred energy to it. When you let it fall, that stored energy was released. Physicists call this stored energy "potential energy." A raised object has the potential to do work, which is why it's called potential energy!

If you remember high school physics, you'll know that the potential energy of an object near the Earth's surface can be calculated using the formula: $U = m g h$, where $m$ is the mass of the object, $h$ is its height above the ground, and $g$ is the acceleration due to gravity (approximately $9.8 thin m \/ s^2$).

According to this formula, when the object is on the ground ($h = 0$), the potential energy is also $U = 0$. But here's an important question: does that mean an object lying on the ground has no potential energy?

Actually, it does have potential energy! Imagine taking a shovel and digging a hole under the object. The object would fall into the hole, demonstrating that it still had the capacity to do work due to gravity.

The key point is this: the equation $U = m g h$ represents the potential energy difference relative to a chosen reference point (in this case, the ground), not the absolute potential energy of the object. A more precise way to express this idea would be: $Delta U = m g Delta h$.

This equation shows that the potential energy difference between two points $A$ and $B$ depends on $m g$, the gravitational force, and $Delta h$, the difference in height between the two points.

In essence, *_potential energy is relative!_*

#plate("potential.svg", 64%)[We _assume_ that the height on the ground is 0, although you can reach lower heights by digging the ground! Height and potential energy are relative concepts.]

The reason it takes energy to lift an object is rooted in the fact that massive bodies attract each other, as described by the universal law of gravitation: $F = G frac(m_1 m_2, r^2)$.

Similarly, a comparable law exists in the microscopic world, where electrons attract protons, and like charges repel each other. The magnitude of this force is given by Coulomb's law: $F = k_e frac(\| q_1 q_2 \|, r^2)$.

As a result, we also have the concept of "potential energy" in the electromagnetic world. It takes energy to separate two electric charges of opposite types (positive and negative), as you're working against the attractive electric force. When you pull them apart and then release them, they will move back toward each other, releasing the stored potential energy.

That's essentially how batteries work. They use chemical reactions to keep a potential difference between their two poles. When you connect the two poles of a battery through a light bulb, the electrons "fall" through the bulb, releasing energy in the process. By the way, $Delta U = q Delta V$. For a negative charge, going *_up_* in voltage means going *_down_* in potential energy!

Now imagine I drop two identical objects instead of one. I have twice as much energy available, but did I double the height of the building?! The same thing happens with electricity. Twice as much charge passing through our light bulb with the same voltage transfers twice as much energy. That's why we divided the difference in potential energy by the amount of charge in our definition of voltage!

== Wires with four possible answers <pipes-of-electrons>

We discussed that transistors are essentially three-way switches that control the flow between two input/output paths using a third input. When building a transistor circuit simulator---whether simulating the flow of water or electrons---it makes sense to begin by simulating the "pipes," the elements through which electrons will flow. In electrical circuits, these "pipes" are commonly referred to as *_wires_*.

Wires are likely to be the most fundamental and essential components of our circuit simulation software. Wires are conductors of electricity, typically made of metal, that allow different components to connect and communicate via the flow of electricity. We can think of wires as containers that hold electrons at specific voltage levels. In a metallic wire, electrons drift from the lower voltage towards the higher one (Remember, electrons are negatively charged!). By convention, we consider the direction of electrical current to be the opposite of that.

In digital circuits, transistors and other electronic components operate using two specific voltage levels: "zero" (commonly referred to as *_ground_*) and "one." It's important to emphasize that the terms "zero" and "one" do not correspond to fixed or absolute values. Instead, "zero" acts as a reference point, while "one" represents a voltage level that is higher relative to "zero."

At first glance, it might seem that we could model a wire using a single boolean value: `false` to represent zero and `true` to represent one. However, this approach fails to account for all the possible scenarios that can arise in a circuit simulator.

For example, consider a wire in your simulator that isn't connected to either the positive or negative pole of a battery. Should we put a 0 on it or a 1? Now imagine a wire that connects a high-voltage (1) wire to a low-voltage (0) wire. What would the voltage of this intermediary wire be? In the first case nobody is telling our simulator what to put on the wire, and in the second case two different guys are telling it two contradictory things!

In a digital circuit, connecting a 0 wire to a 1 wire is not always a good idea and could indicate a mistake in your circuit design, potentially causing a short circuit. Therefore, it is useful to consider a value for a wire that is either mistakenly or intentionally left unconnected (Free state) or connected to both 0 and 1 voltage sources simultaneously (Short-circuit/Unknown state).

Based on this explanation, a wire can be in four different states:

- `Z` state - Nobody is actively driving the wire. Plenty of things may still be connected to it!
- `0` state - The wire is connected to a ground voltage source and has 0 voltage.
- `1` state - The wire is driven high (Let's pick 5 V as our high voltage).
- `X` state - The wire's voltage cannot be determined, e.g. because it is connected to both a 5.0 V and a 0.0 V voltage source simultaneously.

#plate("wires.svg", 83%)[4 different wire states]

Initially, a wire that is not connected to anything is in the `Z` state. When you connect it to a gate or wire that has a state of `1`, the wire's state will also become `1`. A wire can connect to multiple gates or wires at the same time. For example, if a wire already in the `1` state is connected to another source of `1`, it will remain 1. However, the wire will enter the `X` state if it is connected to a wire or gate with a conflicting value. For instance, if the wire is connected to both `0` and `1` voltage sources simultaneously, its state will be `X`. Similarly, connecting any wire to an `X` voltage source will also result in the wire taking on the `X` state.

We can summarize all the possible scenarios in a custom table that defines the arithmetic of wire states:

#table(
    columns: 3,
    table.header([A], [B], [A + B],),
    [Z], [Z], [Z],
    [0], [Z], [0],
    [1], [Z], [1],
    [X], [Z], [X],
    [Z], [0], [0],
    [0], [0], [0],
    [1], [0], [X],
    [X], [0], [X],
    [Z], [1], [1],
    [0], [1], [X],
    [1], [1], [1],
    [X], [1], [X],
    [Z], [X], [X],
    [0], [X], [X],
    [1], [X], [X],
    [X], [X], [X],
)

A wildcard version of this table would look like this (`*` means any value, even `X`):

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

By the way, `self` is the particular wire I'm talking to. `w.put("Alice", 1)` will look up the `put` method and give it `w` as its first argument. Why didn't I write `self` in the call? Python did it for me! By definition, a wire that is not connected to anything remains in the `Z` state. Using the `put` function, a driver (such as a battery or a gate) can apply a voltage to the wire. The final voltage of the wire is determined by iterating over all the voltages applied to it.

We store the voltage values applied to the wire in a dictionary to ensure that a single driver cannot apply two different values to the same wire.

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

Digital circuits are essentially logical expressions that are automatically evaluated by the flow of electrons through what we refer to as gates. Logical expressions are defined using zeros and ones, but as we have seen, wires in an electronic circuit are not always guaranteed to be either 0 or 1. Therefore, we must redefine our gates and determine their output in cases where the inputs are faulty.

Consider a NOT gate as an example. In an ideal world, its truth table would be as follows:

#table(
    columns: 2,
    table.header([A], [NOT A],),
    [0], [1],
    [1], [0],
)

However, the real world is not ideal, and wires connected to electronic logic gates can have unexpected voltages. Since a wire in our emulation can have four different states, our logic gates must be able to handle all four. The following is the definition of a NOT gate using our wire arithmetic. If the input to the NOT gate is `Z` or `X`, the output will be the faulty state `X`.

#table(
    columns: 2,
    table.header([A], [NOT A],),
    [0], [1],
    [1], [0],
    [Z], [X],
    [X], [X],
)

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

The NOT gate modeled as a primitive component is accurate and functions as expected. However, we know that a NOT gate is actually built from transistors, and it might be more interesting to model it using a pair of transistors rather than *_cheating_* by emulating its high-level behavior with Python code.

The following is an example of a NOT gate constructed using a P-type and an N-type transistor:

```python
def Not(circuit, inp, out):
    circuit.add_component(PTransistor(inp, circuit.one(), out))
    circuit.add_component(NTransistor(inp, circuit.zero(), out))
```

#plate("not.svg", 60%)[NOT gate with a pair of transistors]

As you know, our N-type transistor turns on when the `inp` wire is driven with `1`. So the output gets connected to the `circuit.zero()` wire, causing `out` to hold a `0` signal. Notice that the P-type transistor is off when `inp` is `1`, so the `circuit.one()` wire will *_not_* get connected to the output pin. If that were the case, we would get a short circuit, causing the `out` signal to become faulty (`X`).

Likewise, when `inp` is `0`, the P-type transistor turns on and connects the output to `circuit.one()`, while the N-type transistor turns off, leaving the output unconnected to the ground.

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

The simplest digital circuit we might consider a "computer" is one that can perform basic arithmetic, like adding two numbers together. In digital circuits, information is represented using binary signals---0s and 1s. So, when we talk about adding numbers in a digital circuit, we're working with binary numbers.

How do you read `1101`? Start from the right and give each position twice the value of the previous one: 1, 2, 4 and 8. Which ones are turned on? 1, 4 and 8, giving us 13. In Python `13 >> 2` throws away the rightmost two bits, leaving `11` in binary. Now `& 1` keeps just the last bit. That's how we'll ask for the bit in position 2 without having to convert 13 into a string!

To start with, let's focus on a very basic example: a circuit that can add two one-bit binary numbers. A one-bit number can only be either a 0 or a 1, so adding them together can yield one of three possible results: 0 + 0 = 0, 0 + 1 = 1, and 1 + 1 = 10 (which is 2 in decimal). Notice that the result of adding two one-bit numbers is always a two-bit number, because 1 + 1 produces a carry, which means we need two bits to store the result.

To design such a circuit, one of the most effective approaches is to start by figuring out what the output should be for each possible combination of inputs. Since there are two inputs (each one-bit numbers), there are four possible input combinations: 00, 01, 10, and 11. For each of these combinations, we can determine what the output should be. Since the result is always a two-bit number, we can break the circuit into two smaller subcircuits: one that calculates the sum bit (the least significant bit) and one that calculates the carry bit (the more significant bit). Each subcircuit works independently to compute its corresponding part of the result.

In this way, we approach building the circuit step by step, using logic gates to implement the required operations for each input combination.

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

Building a full-adder is not that challenging. You can use two half-adders to compute the sum bit and then take the OR of the carry outputs to obtain the final carry bit.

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

Multiplication and division seem like entirely different problems. Let's postpone multiplication until we have one more gate up our sleeve.

=== What if we connect the ends? <not-gates-can-be-fun-too>

If you remember, we connected our dominoes in a straight line. Now, what if we connect the last component of the chain to the first one? This creates a loop, which is definitely something new. Assuming two consecutive NOT gates cancel each other out, we can build two different kinds of NOT loops:

#plate("notloops.svg", 80%)[Two possible kinds of NOT loops]

Try writing a 0 or a 1 on the wire in the first loop. Whichever one you write, the NOT gate disagrees with you! It's like the statement _This sentence is not true_. There's no *binary* solution. That doesn't tell you whether an actual circuit would sit at an intermediate voltage or keep changing. Our Python switches don't even know how much time has passed.

Try `c = Circuit()`, `w = c.new_wire()`, `Not(c, w, w)` and `c.stabilize()` in that order. No exception! Did we solve the paradox? Ask `w.get()`. We have discovered a third answer to the question of whether the sentence is true or false: “I have absolutely no idea!”

On the other hand, the loop with two NOT gates can achieve stability. The resulting circuit has two possible states: either the first wire is 1 and the second wire is 0, or the first wire is 0 and the second wire is 1. It will not switch between these states automatically. If you build such a circuit using real components, the initial state will be somewhat random. A slight difference in the transistor conditions may cause the circuit to settle into one of the states and remain there.

== Remembering one bit: the SR latch <try-to-remember>

So far, we have been experimenting with stateless circuits---circuits that do not need to store or remember anything to function. However, circuits without memory are severely limited in their capabilities. To unlock their full potential, we need to explore how to store data within a digital circuit and maintain it over time. This is one of the most critical steps before we can build a computer, as computers are essentially machines that manipulate values stored in some kind of *_memory_*. Without memory, a computer cannot perform complex tasks or execute meaningful programs.

As a child, you may have tried to leave a light switch in a "middle" position. If the switch was well-made, you probably found it frustratingly difficult to do! The concept of memory arises when a system with multiple possible states can only stabilize in a single state at a time. Once it becomes stable, it can only change through an external force. In this sense, a light switch can function as a single-bit memory cell.

Another silly example: imagine a piece of paper---it remains stable in its current state. If you set it on fire, it gradually changes until it is completely burned, after which it stabilizes again. Keeping the paper in a "half-burned" state is not easy! You could consider the paper as a crude single-bit memory cell, but it has a major flaw: once burned, it cannot return to its original state.

Fortunately, there are ways to build circuits with multiple possible states, where only one state remains stable at a time. The simplest example is a circuit that forms a loop by connecting two NOT gates to each other. This setup involves two wires: if the first wire is 1, the second wire will be 0, and the circuit will stabilize in that configuration (and vice versa).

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

That's where the `assume` function we defined for our `Wire` class comes in handy. The `assume` function essentially hints to the simulator the initial value(s) of the wires in our memory cell, making it stable. In fact, if you don't call these `assume` functions when defining the gates, the simulator won't be able to simulate it, and the output of both NOR gates would become `X`. Assumption is only necessary when we want to initialize the circuit in a stable state for the first time. While the wires are driven the assumptions don't get a vote. Should all their drivers put `Z` on them, the assumptions would matter again. _Note: In the real world, the memory cell randomly settles into one of the set/reset states due to environmental noise and slight differences between the transistors._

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

In fact, the enable input of the D-latch (the clock signal) should be set to 1 for only a very short time---we just need a brief tick. Otherwise, the circuit will enter an unstable state. As soon as the input of the memory cell is captured, the output will change shortly after. If the enable signal is still 1, the circuit will continue incrementing and updating its internal state. The duration for which the enable signal is 1 should be short enough that the incrementer component doesn't have enough time to update its output. Otherwise, our circuit will be no different from connecting the output of a NOT gate to its input, in terms of instability!

A straightforward idea for solving the problem is to make the time the clock stays high short enough to resemble a pulse---just long enough to let the circuit transition to its next state, but not so long that it starts looping and becomes unstable. One way to create such pulses is by passing a typical clock signal through an edge detector. An edge detector is an electronic circuit that can recognize sharp changes in a signal.

So, how can we build an edge detector? There's an interesting twist in the real world that we can exploit: because logic gates have propagation delays, unusual behaviors---known as hazards---can occur. These are brief, unintended outputs caused by timing mismatches in signal changes.

Consider this example circuit:

#plate("edgedetector.svg", 80%)[An AND gate where one of the inputs is routed through three NOTs]

When the input is 0, the last NOT gate outputs 1. Now, when the input switches to 1, the wire that goes directly to the AND gate receives 1 immediately. However, the wire that goes through the three NOT gates takes a brief moment to reflect the change, still holding 1 for a short time before it becomes 0. During that brief moment, both inputs of the AND gate are 1, causing it to produce a short high output---a glitch or pulse.

By closely observing the behavior of this circuit, we can see that it effectively converts a clock signal into a train of ultra-short pulses. If we connect this component to the enable pin of a latch, the latch can update during a very short period after the rising edge of the clock signal. What we would like to have is a component that captures a value right at the edge, a *_flip-flop_*.

The only difference between a flip-flop and a latch is in how they respond to the clock: flip-flops are edge-triggered, while latches are level-triggered. Flip-flops are preferred when designing synchronous circuits, as they provide better timing control and predictability.

Unfortunately, our digital circuit simulator is not a perfect representation of the real world. Since it doesn't account for gate delays, we can't build edge detectors as we discussed earlier. Even if we could, it wouldn't be a very clean solution for someone like me, who tends to be a bit paranoid. Just imagine if one of those pulses happens to be shorter or longer than expected---it could break the entire computation!

Fortunately, there's a cleaner and more reliable way to solve the looping problem, one that doesn't rely on exploiting subtle physical behaviors. It starts by breaking the loop through serially connecting two D-latches: one that activates when the clock signal goes high, and the other when the clock signal goes low. This way, in our imaginary circuit, there is no point in time when both latches are active. Here is a silly way to remember it: when the clock signal rises, the first D-latch gets activated and it "flips". Then, when the clock signal falls, the first latch becomes inactive, the second latch activates, and it "flops"! And just like that, we form a flip-flop!

#plate("dflipflop.svg", 78%)[A DFlipFlop made of two DLatches. Notice the NOT gate on the way to the second latch.]

Here's the Python implementation of the structure we just described:

```python
def DFlipFlop(circuit, in_clk, in_data, out_data, initial=0):
    neg_clk = circuit.new_wire()
    Not(circuit, in_clk, neg_clk)
    inter = circuit.new_wire()
    DLatch(circuit, in_clk, in_data, inter, initial)
    DLatch(circuit, neg_clk, inter, out_data, initial)
```

Now go back to `Reg8` and change a single word: replace `DLatch` with `DFlipFlop`. That's it! Here is the version of `Reg8` we'll be using from now on:

```python
class Reg8:
    def snapshot(self):
        return wires_to_num(self.out_data)

    def __init__(self, circuit, in_clk, in_data, out_data, initial=0):
        self.out_data = out_data
        for i in range(8):
            DFlipFlop(circuit, in_clk, in_data[i], out_data[i],
                      initial % 2)
            initial //= 2
```

Run the `Counter` example again, this time after defining `DFlipFlop` and the new `Reg8`. You should see `0, 0, 1, 1, 2, 2, 3, 3, 4, 4`. Why is it printing every number twice? We are calling `snapshot` every time the clock changes, but the output of our register only changes when the clock goes from 1 to 0!

```
Clock                  0   1   0   1   0
First latch (next)     0   1   1   2   2
Second latch (now)     0   0   1   1   2
```

By the way, our simulator uses the new value of a wire as soon as a component puts it there. Try reversing `circ._comps` just before the loop. My counter couldn't even give me the first number! An `X` can get into the feedback loop before the inputs have been calculated. Keep the order we used and allow the circuit to settle after each clock change. We're figuring out what a flip-flop does, not how fast we can clock one in the real world.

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

Now count the adders in our design. Four! How many clock pulses did we give them? Zero! The `for` loop is running while we are *_building_* our circuit. All four adders are sitting there together when we start using it. In fact, the first one spends its entire life adding zero to something. Feel free to fire him!

What if you could only afford one adder? You already have a register for keeping yesterday's answer, and a counter for remembering which row you're adding today. This time you'd be trading hardware for clock pulses.

Now we're fully ready to move forward and implement our RAM design!

=== Building and testing RAM <chaotic-access>

First things first---what do we mean by *_random-access_* memory?

In our RAM, it's very efficient to read or write a value at any address, regardless of its position. You don't have to go through the first 200 cells to get to the 201st one! RAMs are efficient even when your read pattern is random!

Compare it to a tape. To hear the last minute of a long recording you may have to wind the whole thing! A hard drive lets you request a block directly too, but moving its head can make some requests much more expensive than others. Even in real RAM, random access doesn't mean all reads take exactly the same time.

However, real-world programs don't always access memory so predictably. Instead, they often jump around, requesting data from widely different memory addresses. And RAM is designed specifically to handle such patterns efficiently.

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

Our definition of a computer in this chapter is a machine that can be programmed---something on which you can run different algorithms, provided you have enough memory and the right instructions. We want this program to be replaceable, meaning we may deploy one program now and later substitute it with another. Therefore, it makes perfect sense that the programs on this computer need to be stored in some form of alterable memory.

Our construction of memory is simply an addressable group of memory cells that can store a certain number of bits. So, the "programs" we're referring to must be representable in a binary format---otherwise, how could they persist in memory that only stores data as bits?

In this section, we will discuss how we can assign meaning to numbers and bit patterns. Essentially, we want to design a very simplistic mapping from 8-bit values to "meanings." These mappings will make up the *_instruction set_* of our computer. We'll also design circuits that can fetch those values from memory, interpret them, and execute their intended operations.

Before diving into this book's design and implementation of a processor, there's an important question we need to address. Computer programs need a place to store and manipulate temporary values---much like using a sheet of paper as a draft when solving a math problem. That's actually one of the primary reasons computers have memory. But we just said that a "program" itself is also data stored in memory. So, *_is the memory used by the program for drafting its data the same as the memory where the program itself is stored? Or are these two separate memory spaces?_*

For many modern computers, the answer is yes---both the program and its data reside in the same main memory. This concept is often summed up by the phrase: *_code is data, and data is code_*. It's one of the most brilliant and fundamental ideas that form the basis of modern computers.

The implications of this design---known as the Von Neumann architecture---are profound. When a computer stores both the program and the data it operates on in the same memory, several important things become possible:

- Since programs are stored as data, they can even modify themselves during execution if allowed to do so!
- A program may generate another program. Remember our compiler at the very beginning of the chapter?
- You have to be careful about which parts of memory a program is allowed to write to, or you might end up changing your program by mistake!

An interesting perspective is that when you download a compressed executable file from the internet, the decompressor is generating what it considers to be data, and your CPU may later fetch the very same bytes as instructions!

To keep our computer implementation simple, we will not follow the Von Neumann architecture. Instead, we will assume that code and data are stored in separate memory components (A Harvard architecture). This has made our lives much easier, mainly because we can now read an instruction, decode it, and execute it all in a single clock cycle. If the program and data were both stored in a single memory component, the CPU would need to perform two memory reads for an instruction that reads data: one to read the instruction itself, and another in case the fetched instruction involves accessing memory. (Our current RAM doesn't allow reading from two different memory locations at the same time.) Moreover, the CPU would also require additional circuitry to determine which "stage" it is in during a cycle: Is it supposed to "read" an instruction, or execute one that it has already read and stored in a temporary buffer? We avoided all of this simply by separating the memories.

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

If you're wondering why I designed the opcodes of this CPU's instruction set this way: since we have only six instructions, 3 bits are enough to represent all of them.

However, the JNZ instruction requires an argument: the target address to jump to. One way to pass this argument would be to use the remaining 5 bits of the instruction. But our memory has 256 cells, and 5 bits can only represent 32 locations, leaving 224 locations we couldn't jump to directly, which isn't ideal.

Instead, a more efficient design is to dedicate the first bit of the 8-bit instruction to indicate whether the instruction is JNZ or something else. If the first bit indicates that it is not JNZ, the CPU can use the remaining bits to determine the exact instruction type.

This approach gives us 7 bits for the jump location, allowing us to access 128 memory locations instead of just 32. This makes much more efficient use of the available space.

Now, while we are okay with this limitation, there are several ways to overcome it. For example, we could make our instructions wider (e.g., 16 bits), or allow some instructions to take extra arguments by performing additional memory reads. For instance, when the current instruction is JNZ, we could wait for another clock cycle and perform an extra memory read to retrieve the memory location to jump to.

However, this would make the JNZ instruction multi-staged, since it would require additional circuitry to read the memory cell following the program counter (PC) in order to obtain the target address in the next clock cycle.

Handling all of that would significantly increase the complexity of our processor. Therefore, to keep things simple, we will assume that jumps cannot target instructions beyond slot \#127.

Perfect! Now it's time to get our hands dirty and begin by building hardware that can recognize the type of instruction after fetching it from memory. We'll call this component the `Decoder`, since it decodes the instruction. The way it works is simple: it performs several equality checks using the `MultiEquals` component we used earlier when designing the memory.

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

The computer we are going to implement will be very minimal. In fact, it will have only six different instructions. However, these six instructions are enough to build programs that are more than interesting. Our goal is to design a CPU with enough features to create a Brainfuck compiler that can target its instruction set. We have a whole section dedicated to describing the Brainfuck programming language and the ways you can build complex programs using it. For now, let's focus on the processor's instructions and the way they are fetched.

Before our processor can decode an instruction, it must first fetch it from memory. The first question is: *_which memory address should be fetched_*---that is, where is the instruction to be executed located? The next important question is: *_what is the location of the next instruction_* that should be fetched and executed?

You might think the next instruction to be executed resides in the program memory cell immediately after the current one. However, that is not always the case. In fact, programs often jump to other parts of the code that are not simply the next instruction. This is how loops and conditional branches are implemented.

To answer the first question, we need a register to hold the current location in program memory from which the instruction should be fetched. Let's call this register the Program Counter (or simply PC). The PC is initialized to 0, meaning the first instruction to be executed is located at the 0th cell of program memory.

If the current instruction is not a jump, then the next value of the PC should simply be `PC + 1`. However, if the current instruction is a jump, then the next value of the PC is determined by that instruction. We'll dedicate a module to holding the PC and determining its next value. We'll call this module the `InstructionPointer`.

Practically speaking, the `InstructionPointer` module could first check if a jump is needed (based on the current instruction) and set the instruction pointer to the new value (`JNZ_Addr`); otherwise, it would simply increment it.

```
ShouldJump = IsJNZ && (Data[DataPointer] != 0)
InstPtr = ShouldJump ? JNZ_Addr : (InstPtr + 1)
```

JNZ stands for Jump if Not Zero. It is an instruction that tells the processor to jump to a specific instruction if the value pointed to in data memory is not zero.

Assuming we have a `Decoder` module that can detect whether the current instruction is `JNZ`, we can pass the `is_jnz` flag, along with the data value and the jump address, to the `InstructionPointer` module so it can calculate the next value of the program counter.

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

Remember how we decided to separate the program and its data into different memory modules? That means we need another pointer and memory to manage. Similar to how we introduced the Program Counter to track the current instruction, our processor will also have a register called the Data Pointer. As the name suggests, this register points to a specific cell in the *_data_* memory. By default, it is initialized to zero, pointing to the first memory cell.

Unlike the `InstructionPointer`, which is automatically incremented unless we jump, the `DataPointer` usually remains unchanged. Its value is updated only when we execute `FWD` or `BWD`, which increment or decrement the pointer, respectively.

To describe this behavior using multiplexers, we can introduce two input signals, `is_fwd` and `is_bwd`, which are provided by the `Decoder` module and indicate whether the current instruction is FWD or BWD.

From these signals, we can derive an intermediate signal `is_fwd_bwd` that indicates whether the current instruction modifies the data pointer at all. If neither instruction is active, the data pointer retains its previous value. We can also define a `data_pointer_next` signal that holds `data_pointer + 1` when `is_fwd` is high, and `data_pointer - 1` when `is_bwd` is high.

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

Before connecting the wires, let's follow one instruction around the whole computer:

#plate("datapath.svg", 100%)[The upper memory tells us what to do, the lower one tells us what we're doing it to. Each address, instruction and data byte occupies eight wires. Only a jump needs an answer from both memories to decide the next PC.]

Run the program that moves 3 from one cell to another. Stop at slot 3, the first `DEC`. Will the counter get to slot 4 *before* we've had a chance to write the 2? Let's spy on the wires. Each column shows a settled circuit:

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

Isn't it beautiful? Go ahead and look for the line of Python code where we have added 5 to 8. Good luck finding it!

Unfortunately, the CPU we just implemented is not a 100% accurate implementation of Brainfuck. In standard Brainfuck, the operation `[` acts like a `JZ` (Jump if zero!) instruction, it jumps to the instruction after the corresponding `]` when the current data cell is zero. In our implementation, the `[` operator is compiled to nothing, although this doesn't stop us from having loops! See the difference? Our loops run *_at least once_*, even if they shouldn't have run at all.

There you go. If you wanted to know where the software ends and the transistors begin, you can stop here. If you're wondering why your computer can stop calculating those numbers in the middle of the job and answer a key press, let's change our design a little bit.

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

Interrupts are essential in modern computers because constantly checking for new inputs would be inefficient. Instead, it's better for external events to notify the processor when attention is needed. The concept is actually quite simple:

Imagine we have an input signal `in_interrupt` for our processor, which is a boolean flag indicating that an interrupt has occurred. This flag can represent any external event, not just a key press, signaling that the current execution flow should be paused so the processor can handle the input.

Before executing the currently fetched instruction, the processor can check the value of this flag. If it is `true`, the processor updates the program counter to point to a special location in program memory. That location contains an interrupt handler routine, which defines how the processor should respond to the event---for example, storing the pressed key in a memory buffer.

Once the interrupt handler has finished executing, the processor must resume its previous execution. Otherwise, the original program flow would be lost. The solution is simple: store the current PC before jumping to the interrupt handler, and restore it after the handler finishes. Provided the handler also puts back any other registers it used, this ensures that the processor can continue exactly where it left off.

=== Taking turns on one processor <the-most-ingenious-interrupt-ever>

By now, everything about a computer should make sense to you. You can probably imagine how a system as complex as a server responding to a web request and a browser rendering its response can ultimately be described using nothing more than transistors!

But there's still one big question that isn't immediately obvious: how can a processor execute two different processes at the same time?

The answer may surprise you: we can give the illusion of simultaneous execution on a single core by taking turns! You just need a special kind of interrupt that triggers your CPU at fixed intervals: a timer interrupt, for example, that fires every 10 milliseconds.

How does this help? Remember that when an interrupt occurs, the processor stops executing the current process and jumps to a special part of memory where the interrupt handler resides. What if the interrupt handler decides to switch to another process instead of returning to the previous one? That's one of the most important jobs of an *_operating system_*: to determine what the next value of the program counter should be!

Of course, saving the PC alone won't be enough. Even in our stupidly simple processor, if we continue calculating Fibonacci numbers with somebody else's data pointer, we will be calculating some very strange numbers! We'll have to save the contents of the other registers too, and retrieve them whenever we want to continue running that program.

Interesting, right? I'll stop here, I'm confident you now have the tools to figure out the rest!

== Booting and virtual memory <important-questions-you-should-ask-yourself>

*_What is the first program that runs on my computer?_*

We saw that CPUs are simple devices that can fetch instructions from memory, run them and write the side effects back to the memory. So, what are the first instructions that are being run in a computer? When you turn your computer on, the program that loads your operating system from your hard disk is not yet in your RAM. Who loads the loader?!

Remember how we initialized the PC of our processor to zero? What prevented us from initializing it to any other number? Nothing! Now, instead of connecting all the address wires to a single RAM, imagine we use the very last wire to select between two memories. One of them is our regular RAM, and the other one is a memory that doesn't forget its contents when you turn your computer off.

We're changing our design here. Our Brainfuck CPU couldn't even write to its program memory! Give the loader a way to write to the RAM from which we'll fetch instructions. Put a little program in the second memory, and make sure the initial value of the PC points to that memory. That's it! This is how a processor can start executing a program (Part of the *_firmware_* of your computer) which in turn can load other programs into RAM and jump to them.

*_How can programs not conflict with each other in memory locations?_*

This is a question that you might not have asked yourself but is an important one: when you compile a program, you may get a binary that contains the CPU opcodes that need to be executed. Those opcodes that have something to do with your RAM may use static locations in your memory. Now, imagine you want your computer to load and maintain multiple programs in your RAM at the same time. Since the programs are using static locations, there is a very high probability that they will use the same locations of memory for storing data. How does a CPU prevent that?

Again, let's play with the address wires! Imagine we are rich enough to double the size of our RAM. How many more address wires do we need? Only one! Now here is the trick: don't let either of the two programs have access to that wire. Let the operating system put a 0 on it when the first program is running and a 1 when the second one is running.

Both programs are happily reading and writing the contents of cell number 5. But one of them is actually working with cell number 5 and the other one with cell number 261! On a modern computer, instead of dedicating half of your RAM to each program, you can have a table per program, mapping small pieces of its imaginary memory (*_virtual memory_*) to different pieces of the actual RAM.

=== Writing your own operating system <if-you-are-nerd-enough-to-write-an-os-yourself>

One of the most interesting ways to learn about a modern CPU is to write a little operating system for it. Unfortunately, writing an operating system for a popular CPU like x86-64 involves a lot of details that are not necessarily helpful for a book like this. I highly encourage you to write a simple OS yourself! Here is a good roadmap for an OS project:

- Read about cross-compilers and try to set up a C compiler targeting your CPU.
- Write a bootloader that is able to print something on the screen.
- Let it load a second program and jump to it. Now try handling a keyboard interrupt in that program.
- Write two programs, one that keeps printing `A` and one that keeps printing `B`. Use a timer interrupt to switch between them. Don't cheat by putting a single `B` in the first program!
- Give both programs a counter at the same virtual address and see if they can count independently.

== Brainfuck: eight commands <brainfuck>

Let's leave `circuit.py` and `cpu.py` alone. You can start here with an empty file. Created in 1993 by Urban Müller, Brainfuck is an esoteric programming language: designed mainly for fun and as a challenge. Learning to program in Brainfuck is a great way to see and understand how amazing things can be built by combining really simple components.

Brainfuck is extremely minimalistic, consisting of only eight simple commands. It's easy to learn but hard to build anything meaningful with! Despite its simplicity, Brainfuck (Assuming you never run out of memory) is Turing-complete, which means you can theoretically build web browsers, 3D games, and all kinds of complex software with it.

The processor we designed and implemented earlier in this chapter was heavily inspired by this language. Now it's time to see what the hell all those `>`s and `<`s in our Fibonacci program were doing!

Brainfuck is a minimalistic language that works with a simple array of memory cells, each initially set to zero, and a pointer that moves along these cells. You can increase or decrease the value in the current cell, move the pointer to adjacent cells, and perform input and output operations based on the value at the pointer's position. The language also lets you jump to other parts of your code depending on whether the value of the current cell is zero or not. This basic setup enables surprisingly powerful computation through careful manipulation of memory and control structures.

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

These are some very simple and primitive operations you can perform in a Brainfuck program. Things get more interesting when you start nesting loops, for example, you can implement multiplication by placing one loop inside another. We'll take a much deeper approach to implementing Brainfuck programs in the later sections.

Go back and have a look at the Fibonacci program. Do you recognize the `.[->+>+<<]` part? We are printing a number and then moving it to two different cells. One copy will be added to the previous number to give us the next number, and we need to keep the other copy. Otherwise what are we going to add the next number to?!

In fact, write down the contents of the first four cells. Just before the dot let them be `[a, b, 0, 0]`, with both `a` and `b` nonzero and our finger on `b`. Here's a single trip around the big loop. The numbers in parentheses tell you where your finger ends up:

```
.[->+>+<<]     a     0     b     b   (1)
>[-<+>]        a     b     0     b   (2)
<<[->>+>+<<<]  0     b     a   a+b   (0)
>>[-<<+>>]     a     b     0   a+b   (2)
>[-<+>]<       a     b   a+b     0   (2)
```

Wait a minute, we didn't get `[b, a+b, 0, 0]`! Look one cell farther to the right. Our little group of four cells has itself moved one place! Try it with 5 and 8. We're using a fresh cell on each trip. We'll run into another problem much sooner, though. What does 144 plus 233 look like on eight wires? `121`! That's why we only printed a few numbers.

== An interpreter and a translator to C <a-playground>

I would like us to dig deeper into Brainfuck, but it's a bit hard to try running and debugging these programs on our simulated hardware. So, let's set that processor aside and instead learn this wonderful language using an interpreter or compiler that runs on your own computer. We'll start by writing an interpreter for the language.

We'll use 30,000 memory cells, each storing an 8-bit byte (an unsigned integer between 0 and 255). First, we will initialize an array of that size. Then we'll write a while loop that increments the program counter and jumps forward or backward whenever needed. In this version, if we go one step to the left of the first cell, we'll end up on the last one and vice versa.

#table(
    columns: (25%, 35%, 40%),
    table.header([Question], [Our CPU], [Interpreter below]),
    [Tape], [256 bytes, wraps], [30,000 bytes, wraps],
    [Loop entry], [Always enter], [Skip if zero],
    [Input], [None], [Byte, or 255 at EOF],
    [Output], [We display a number], [We write a byte],
    [End of code], [PC keeps going], [Stop],
)

Try running `[+].` on a fresh tape. The interpreter will skip the loop. The CPU will increment a zero 256 times before getting to the dot. They'll both give you a zero! If you really want to catch the difference, put the dot *_inside_* the loop.

To determine which `]` instruction corresponds to which `[`, we'll maintain a stack. Every time we reach a `]`, it belongs to the last `[` that hasn't found a pair yet. Let's do this once, even before running the program. This way we know where to jump even when we need to skip a whole loop!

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

Now let's try building some things with this language!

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

== A program that writes programs <befriending-complexity>

As you write more complicated programs in Brainfuck, you will soon notice that the immense amount of complexity becomes unmaintainable over time, and eventually you won't be able to add more logic or features to your programs. That's when you start missing functions, classes, and other tools that your favorite high-level programming language normally provides for free.

Brainfuck is very similar to the assembly language of a very simple CPU. Because of that, it makes sense to start describing our programs in a higher-level language that can later be translated into Brainfuck. This makes it much easier to build complex programs without losing our sanity.

I have decided not to guide you through the full process of building a compiler, because that topic is a world of its own. Compilers are programs that convert strings in one language into strings in another language. In essence, they are string manipulation programs. Even if you don't know the inner workings of a modern compiler, you probably already have some intuition about how one works. For that reason, we won't go deep into compiler construction in this book. The main goal here is to understand the core ideas, not to build production-level implementations!

Instead of designing a completely new language that compiles to Brainfuck, a simpler approach is to write a Python library that generates Brainfuck code. This library will allow us to split our Brainfuck applications into modules, making them much easier to manage.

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

Here is a program that generates the Brainfuck code for printing the letter `A` five times:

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

See how easy it is getting? The more you organize stuff into modules and the more abstractions you make, the easier it gets to describe any kind of logic in a weird, unimaginably hard to maintain language like Brainfuck.

== A ray tracer in Brainfuck? <an-art-project>

I have always dreamed of writing something extraordinarily complicated using the Brainfuck language. When a computer scientist says you can absolutely do any type of computation using Brainfuck, it really means something, but you won't believe it unless you see it in action. That's why I was thinking of writing something as complicated as a 3D renderer using this language, and calling it an art project. Because, it really is art! Just imagine how a bunch of `<>[]+-.` characters can, in theory, be used to generate a photo-realistic render of a 3D scene! (Of course, if we want to run it on the stupidly simple processor we created in previous sections, we'll have to do something about the `[` instruction and those 256 bytes of memory first!)

I did really start writing a ray-tracer for this language, named it BFRT (Brainfuck Ray Tracer) but never finished it. It is extremely difficult to be honest, especially if you lose passion along the way, but indeed possible. But maybe you are more brave than me and can finish what I started, and if you really do it, your work is truly a masterpiece that will amaze a lot of programmers! If you don't have any idea what a ray-tracer is and how it works, don't worry, we'll discuss it in chapter 3. But don't forget to get back to this section and give a second thought on trying this challenge!

Here are some of my findings in this journey:

- You are not alone, a lot of people have tried implementing complicated stuff using Brainfuck. Some of those insane people have even created an algorithm library for this language, so that you don't have to think about things like how to calculate equality of two memory cells as a boolean, or how to implement something like an if block, and prevent you from reinventing the wheel. Just search for "Brainfuck algorithms" and you'll find those!
- And what about fractions? I decided to use *_fixed-point_* numbers. Imagine I owe you 12.34 dollars. I'll store 1234 cents. Addition hasn't changed at all! Now multiply 12.34 by 56.78. `1234 * 5678` gives us 7006652, but we have multiplied by 100 *twice*. To go back to hundredths we divide by 100 once, keeping the integer part. We get 70066, i.e. 700.66 instead of 700.6652. Even the shortened answer doesn't fit in two bytes! The intermediate product needs three. If we had chosen 256 instead of 100 as our scale, the division would simply throw away the lowest byte. And if you're still not satisfied, nothing prevents you from trying to implement IEEE 754 floating-point arithmetic in Brainfuck. Good luck!
- In order to implement division, look for algorithms that will allow you to calculate reciprocals. This way, division will become a multiplication: $a \/ b = a times \( 1 \/ b \)$.
- After having the basic arithmetic operations, the only remaining math operation that you will need in order to render a simple scene made of spheres is the square-root calculation.
- Try writing unit tests for each operation you'll implement. Since Brainfuck programs are massive chunks of random-looking characters, it becomes very important to handle complexity and keep your system maintainable. Specially, make sure your arithmetic operations all work as expected.

Now even if you successfully implement a working ray-tracer in Brainfuck, it may actually take an entire year (Or even more!) to render a single frame of a very simple scene with a small resolution, practically useless. But that's not the point. The point is that you've proven to yourself that you are able to build whatever you want in an insanely limited environment like Brainfuck. And the journey will give you complexity-management skills and a mindset that is beneficial for you as an engineer.

== Programming the gates: FPGAs <one-circuit-to-rule-them-all>

Sometimes it makes more sense to build specialized hardware than to describe a computation as instructions for a general-purpose CPU. Not all algorithms need the fancy set of instructions your CPU provides. In fact, many of the computationally intensive applications only require simple math operations. Generating or manipulating an image is a good example. That's why computers nowadays have specialized processors called GPUs, which used to take care of what you see on your monitors (GPUs today are not limiting themselves to graphical computations and are being used for many kinds of heavy computation).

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

Now imagine we have a 2D grid of those cells on a board. Obviously, these gates need to be connected with each other in order to do their job, and you can't just consider a fixed way of connecting those gates to each other since every circuit is different. Just like how the logic of the gates needs to be configurable, the way the outputs of these gates are fed to the inputs of other gates needs to be configurable too. You need to somehow dynamically "route" these values in your grid of gates.

There is a cool way this can be done. Imagine buses of wires going through your configurable gates in a grid-like structure, and assume there are some "stations" at points where buses collide with each other. These stations are the structures that decide which wire within a bus is routed to which wire in which bus, and just like how you configure a CLB by storing something in its respective register, you can configure these routings by putting data in those routing components.

Now that would be a lot of registers to set in order for your custom circuit to work and you may assume you will need thousands of wires coming out of your FPGA board in order to set those registers. But that's not the case. Do you remember how we avoided having millions of wires in order to set the values of pixels in a computer screen? In our FPGA we can also connect those registers to each other as a shift-register chain, and try to configure the entire set of registers by feeding in the values of those registers to the very first register.

Now just imagine how challenging and cool it would be to design a piece of software that allows you to:

+ Describe your custom hardware
+ List all the logic gates needed and decide the most efficient places to put them in a 2D grid
+ Decide the best and most efficient way the inputs/outputs of these gates can be connected with each other
+ Finalize the values that must reside in the FPGA's registers that would reflect the design
+ Convert those values to a serially injectable form and feed them into the FPGA according to the way those shift-registers are chained together

I'm sure that based on things we have learned so far you can completely imagine how you can build a simplified program that does all this in an inefficient way, but that's fine. We don't care about the details, only the core idea!

== Drawing copper with Gerber <lets-talk-in-gerber>

Using the discussed simulation techniques, we have been able to build a very simple computer that is surprisingly useful, only by connecting a bunch of transistors together! We showed how simple it is to build a CPU that is able to run our version of Brainfuck, and we also showed that you can (With some practice and hard work) write amazingly complex programs that can perform useful stuff using a programming language as simple as Brainfuck.

The fact that our CPU is only a simulation and not a real one, is a bit of a downer, but hey, since our simulation is actually a mixture of components that do exist in the real world, we can surely build a physical version of our computer with real electronic components!

The scary side is, our Brainfuck computer, although very simple, is still composed of thousands of transistors, which certainly means, good luck building it with a bunch of breadboards and tons of wires!

So, what's the solution? Let's design the whole thing again using electronic circuit-design software and ship the design file to an electronic board manufacturer? Well that's not how we do things in this book!

Instead of trying to hold the whole thing together with loose wires, let's put our components on a printed circuit board. How do you tell a manufacturer which parts of the board should have copper on them? Notice that our Python circuit tells us *_what_* to connect, not where the components go, or which path the connection should take. These are separate problems, known as placement and routing.

One of the most famous languages designed for exactly this purpose is named Gerber, and we are going to try to generate a Gerber file describing a very small part of our Brainfuck computer, again using a pure Python script. Let's dive in!

As you might have guessed, Gerber is somehow a graphical file format, since it describes an image that should be printed on a board. The difference is that in case of a copper layer we are drawing with copper, as opposed to regular printing, where colorful inks and materials are involved.

Here is a Hello World Gerber program which outputs a solid circle filled with copper:

```
%FSLAX26Y26*%
%MOMM*%
%ADD100C,1.5*%
D100*
X0Y0D03*
M02*
```

That's a lot of trouble for drawing a single dot! `MOMM` means we are working with millimeters, and `26` means we have considered 2 digits for the integer part of each coordinate and 6 for the fractional part. `ADD100C,1.5` defines a circular pen with a diameter of 1.5 mm and `D100` selects it. `D03` puts a dot at the given location and `M02` tells us we are done.

Remember our `Forward` gate? We had two NOT gates and connected the output of the first one to the input of the second one using a wire named `tmp`. Now, imagine we have already decided where to put the two gates on our board. Here is a very inefficient way of drawing that wire:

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

#plate("trace.svg", 72%)[Here is our wire! The centers of the pads are 10 mm apart. There's no hole in either of them. All we described is the copper on one layer.]

Now do the same thing for all the wires of your circuit. Easy, right? Well, what if on your way to the second dot, you have to cross another wire? Remember, a copper line crossing another copper line will actually *_connect_* the two wires! That's the part of the job our `draw_wire` function has conveniently left for you. We haven't even decided where to put the components yet! So don't send `tmp.gbr` to a manufacturer expecting to get a computer back.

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

That's it, yet another way to compute! The point is to admire how little pieces that do simple stuff can get together and do amazing stuff!

== Can a bit travel faster than light? <exploiting-the-subatomic-world>

So far, we have been working on gates that were totally deterministic and predictable. Even in our last experiment, although we randomly chose the inputs of the AND gate, there was nothing random about what the AND gate itself did!

The result of measuring some properties of a particle in our universe can be probabilistic. You might first think that randomness is a poison for computers, but we humans are greedy, we want to take advantage of everything, and luckily, we have found ways of doing computations using these particles too!

Before getting into the details of quantum computing and algorithms, it's good to know the history behind it.

As you may already know, Albert Einstein, the famous German physicist, in his special theory of relativity, argued that you can't transfer data between two points in the space faster than the speed of light. This means that, there are some unfortunate limitations in our universe. For example:

- We can't have real-time communication with people living on Mars, there will always be an annoying lag.
- We can't see the current state of the stars far away from us. We can only see their past. The star could be long gone and what we perceive could be really old photons that are reaching our eyes from millions of years ago.
- As humans residing on Earth, we will never see other humans reach planets that are more than hundreds of light-years far from us, even if we assume that we are capable of building spaceships that can travel near the speed of light. It will take hundreds of years to reach there, and we'll be dead by then!

There is no way to escape this limitation. It takes around 8 minutes and 20 seconds for light to travel from the Sun to Earth. What if we could somehow remove the Sun from the solar system? (I know, you can't just delete the Sun like a Python object!) Will the Earth stop orbiting the non-existing Sun immediately? If changes in the gravitational field could be felt immediately, we could build a communication system with no delay! You could just map the presence of gravity to 1, and the loss of gravity to 0, and send your data through such a protocol! Unfortunately for us programmers, gravitational disturbances also travel at the speed of light.

Everything was alright and made sense, until some physicists started talking about particles that are somehow coupled/connected with each other, even if they are light-years away from each other. Now, if I do something with the first particle, can you, holding the other particle on the other side of the universe, somehow "sense" it? Can we finally transfer a single bit of data faster than light?

== Bell’s experiment with envelopes <we-live-in-the-matrix>

We are not going to explore all the physics and math behind these phenomena, we are engineers, not physicists. In order to make sense of it, let's assume that the world we live in is a computer simulation, just like in the movie The Matrix.

In this simulation, our world is made of *_particles_*. Smallest possible building blocks of this universe. For optimization purposes, some properties of these particles are undetermined and random. These properties will only get their determined values when someone tries to measure them!

Now, here is the strange thing: assume there are some particles in our simulated world that have a boolean property named "spin", which can *_randomly_* become false (Down!), or true (Up!), upon measurement. But, some of these particles have a pair that are guaranteed to have opposite spin.

How is this possible? How can the spin of a particle be both:

+ Random
+ Opposite of its pair

at the same time? To be more accurate, we are talking about a particular pair of entangled spin-1/2 particles (A *_singlet_*), and we have to measure both spins along the same axis.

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

You get `[0.707, 0.0, 0.0, 0.707]` and a bunch of `00`s and `11`s. This particular pair agrees, unlike our singlet which disagreed when we measured along the same axis. Can we imitate these measurements with envelopes? Of course! Put the result of a single coin flip in both envelopes.

Here is the annoying part. Before opening the envelopes, let me change the experiment. I'll apply a Hadamard to *_both_* qubits.

```python
pair.apply(kronecker(HADAMARD, HADAMARD))
print([round(abs(a)**2, 3) for a in pair.values])
```

`[0.5, 0.0, 0.0, 0.5]` again! Try feeding `00` alone to that last matrix. All four answers are equally probable. Now try `11` alone. The very same probabilities! If I had actually picked one of these two input states by tossing a regular coin, I'd get four equally probable answers too. But we didn't pick one. Look at columns 0 and 3 of the matrix. At rows 1 and 2, the two contributions cancelled each other out!

That's the difference between a *_superposition_* and a random choice in this experiment. We have also managed to make an entangled pair: if the two bits were independent and each had an equal chance of being 0 or 1, how come we never got `01`?!

=== Moving a qubit out of the way <moving-a-qubit>

What if we want to apply a 2-qubit gate on qubits of the state that are not necessarily adjacent? Remember the SWAP gate? You can somehow _move_ the qubit to the correct location by repeatedly swapping it with its neighbor, slowly shifting it to the left until the two desired qubits get adjacent, and then apply your gate using the `apply_two_adjacent_bit_gate_at` function, and then put the moved qubit back in its original location by swapping in reverse. This is what the implementation will look like:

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

== Grover's algorithm <grovers-algorithm>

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

== The Goofy hash <goofy-hash>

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

By the way, on our classical computer we just evaluated `goofy` 64 times to build a matrix for searching among 8 numbers! Don't try this with SHA-256. Even on a quantum computer, for an ideal 256-bit hash with one match among $2^256$ candidates, Grover's algorithm still needs on the order of $2^128$ rounds. That's astronomically big, and we'd have to build the whole reversible calculation. Finding *any two* inputs with the same hash is a different problem. Nobody gives you the piece of paper in that one!

=== Why matrices? <why-matrices>

#finale[
Think of a classical computer controlling a device that can perform operations on a quantum state. For example, the quantum operation could be exposing a particle to an electromagnetic wave of some frequency. A real quantum computer doesn't have to go through the rows of a matrix like what we did in our simulator! Matrices just happened to be good mathematical structures for modeling different quantum operations!

The state is a vector of amplitudes. Its length is one, and applying any of our gates to it will keep its length one.

In a quantum gate, each new amplitude is a linear combination of the old amplitudes. That's why we used matrices, because matrices are just a group of coefficient-rows that are stacked on top of each other. They are some sort of machines that are able to be combined with each other with some nice mathematical properties. These little creatures are going to be used in other chapters as well.

Remember how we were excited about a faucet that could be opened by the water coming out of another faucet? Now we are feeding the output of a matrix to another matrix. The ingredients have changed a lot, but we are still playing with the very same idea!

A few pages ago our program was putting 1, 2, 3, 5, 8 and 13 on eight wires. We printed them on the screen. What if we could get rid of the screen and connect a speaker instead? Would you be able to *_hear_* what your program is doing?!
]
