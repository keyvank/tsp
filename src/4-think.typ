#import "style.typ": plate, soundtrack

= Think! <think>

#soundtrack("One is glad to be of service", "April Rain")

Let's say I give you the picture of the ball we generated in the previous chapter, and ask you to tell me if there is a ball in the picture or not. Easy, right? Now write a `has_ball` function which accepts `rows` as its only argument!

== The Game of Life <the-game-of-life>

The Game of Life is a very simple environment and set of rules in which very interesting creatures can evolve. It was created by the famous British mathematician John Horton Conway. The model is straightforward. It is a two-dimensional infinite plane of squares, in which each square can be either on or off. Let's call an on square a live cell, and count the 8 squares around it (Including the ones at the corners) as its neighbors. Conway's artificial world has 4 rules:

+ If a live cell has fewer than 2 live neighbors, it dies.
+ With 2 or 3 live neighbors, it stays alive.
+ If it has more than 3 live neighbors, it dies.
+ A dead cell comes to life if it has exactly 3 live neighbors.

The state of the world in each time step in Conway's Game of Life is purely dependent on the previous state of the game. Remember the `snapshot` function in the first chapter? You have to decide the fate of *_all_* the cells before killing any of them!

```
.....     .....     .....
.....     ..X..     .....
.XXX.     ..X..     .XXX.
.....     ..X..     .....
.....     .....     .....
```

Try it on a piece of paper. The poor guys at the two ends of the line have only one neighbor each, while the two empty squares above and below the middle guy each have 3 live neighbors. We have built an oscillator! Where in those 4 rules did we specify the behavior of an oscillator?

Now imagine we have an array of cells, looking at the pixels of our image. What if by playing with the rules governing the behavior of these cells, we could get the behavior of `has_ball`, without actually writing that function ourselves?

The struggle to build artificial creatures has a long story. Even the famous Italian polymath Leonardo da Vinci left us sketches from which people have tried to reconstruct a mechanical knight!

If you are here to learn about all kinds of artificial intelligence algorithms, I'm afraid to say you are in the wrong place. We are mostly going to learn about biologically inspired algorithms, and later on talk about reaching Artificial General Intelligence (AGI), because I believe nature has the answers for most of the questions already.

Long story short, interesting things can emerge as a result of many things gathering together, making a “complex” system. People have written many books on this matter, in order to amaze you by the fact that intelligence can evolve by connecting many simple things to each other, but here I assume that you are already amazed and want to know how to actually build that stuff!

I would like to remind you of the first chapter, where we claimed that interesting things can happen when cause and effect chains of the same type are connected together. That's also the building block of a computer, a lot of logic gates connect together to cause desired behaviors. Interestingly, a human/biological brain is also similar to logical circuits and digital computers in some ways. A lot of smaller units called neurons are connected together, leading to behaviors we typically call intelligence. There is a huge difference between a digital circuit and a biological brain though. A biological brain is made through the process of evolution, while a digital computer is carefully designed and made by humans, baked on pieces of silicon. When you design a digital computer, you exactly know what you want from it. You want it to make your life easier by running calculations and algorithms that take thousands of years when done by hand. When you do know what you exactly want from something, you can organize it into pieces, where each piece does one and only one independent thing very well, and then connect the solutions of subproblems together, solving the original problem. In case of a digital computer, some of the subproblems are:

- Storing data -\> FlipFlop circuits
- Doing math -\> Adder circuits
- Keeping track of which instruction to run -\> Program Counters

The fact that the original solution is a combination of solutions of subproblems means that the solution doesn't have to have a symmetric structure. By symmetric, I mean you can't expect the part that solves problem A to be also able to solve problem B. You can't expect a memory-cell to be able to add two numbers. Although a memory-cell and an adder are both logical circuits that accept electrical causes as inputs and produce electrical effects as outputs (And thus they can connect to each other), they have entirely different structures.

As humans, it is difficult for us to discover and design decentralized solutions for problems, while it is easy for us to break the problem into subproblems, and find solutions for the subproblems instead.

Interestingly, it seems to me that it's the other way around for nature. It's much easier for nature to design decentralized solutions for problems, but it's hard for it to break the problem into subproblems, and solve the original problem by solving the subproblems.

Perhaps these are some of the reasons why we see so many repetitions of a similar structure with complex and magical behaviors in biological brains. Of course you can't take the part of your brain responsible for vision and simply exchange it with the part responsible for hearing! For the sake of this discussion I would like to call biological brains and digital computers dynamic brains and static brains respectively.

Let's define a static brain as a network of gates that are static and do not change their behaviors over time, while a dynamic brain is a network of gates in which the gates themselves can change their behavior and turn into other gates. A static brain is a well organized brain designed by an intelligent creature, in which each part does exactly one thing and cannot change its original behavior when needed (E.g. an AND gate cannot change into an OR gate), while a dynamic brain in our model is a network of general-purpose gates evolved by nature to solve more general problems (E.g. maximizing a goal, like survival, pleasure, etc).

An AND gate inside a computer can only act as an AND gate. It can't change itself to an OR gate when needed. A structure like this may seem boring in the first place, since it can only do one thing and can't change its behavior over time. But we can actually bring some flexibility and ability to learn by adding a separate concept known as a memory, which can contain a program and a state. Remember our configurable gate in the first chapter? We didn't change a single transistor in it when we changed its behavior. We just changed the contents of a memory!

In a dynamic brain on the other hand, the learning can happen inside the connections. We don't necessarily need a separate module known as memory in our dynamic brain, since the learning can happen when the connections between the neurons and the neurons themselves transform. If we are trying to build an artificial general intelligence, it might make more sense to try to mimic the brain instead of trying to fake intelligence by putting conditional code that we ourselves have designed.

Now, we can emulate a dynamic brain inside an algorithm that can run on a static brain. The dynamic gates will be imaginary entities inside a digital memory that can trigger other imaginary gates.

== Tunable gates <tunable-gates>

In order to have a solid and symmetric brain, which is able to learn without losing its uniform shape, we'll need cause/effect gates that are general purpose and can change their behavior.

Let's add the inputs of an AND gate together. How big should the result be in order for the output to be 1? At least 2. Now what if I change that 2 to a 1? We have an OR gate!

#plate("gpgate.svg", 68%)[A general-purpose gate which can switch its behavior between AND and OR based on a parameter.]

Why bother modeling a gate as a function on floating point values? Because we can make the transition from 0 to 1 smooth enough for us to be able to take the *_derivative_* of the function! We'll see in a moment why on earth we would want to do that.

#plate("neuron.svg", 73%)[A more advanced and tunable general-purpose gate, an artificial neuron.]

What if one of the inputs is more important than the others? Let's give each input a weight, multiply it by its weight and then add the results together. Instead of comparing the result with a threshold, we can subtract the threshold and compare the result with zero. So the number we *_add_* in the second picture, called the bias, is the negative of the threshold in the first one. The funny looking $sigma$ is the function responsible for the smooth transition.

By the way, how did people figure out what the actual wiring of a brain looks like? Imagine trying to follow one of the wires of our CPU under a microscope, with all the other wires getting in your way. In 1873 an Italian physician named Camillo Golgi reported a way of staining nerve cells using silver nitrate. Interestingly, one of the nice things about his method was that it *_didn't_* color all the cells! You could see a single cell with all those lovely branches coming out of it. A Spanish physician named Santiago Ramón y Cajal made extensive use of Golgi's method, and in 1906 they shared the Nobel Prize in Physiology or Medicine for their work on the structure of the nervous system.

== Mysterious black boxes <mysterious-black-boxes>

Neural networks seem to be black boxes that can learn anything. Neural networks are known to be _universal function approximators_. E.g. if you give me a continuous function of one variable between 0 and 1, there is a network of enough of the right kind of neurons that can approximate your function as accurately as you wish. That's very good news. Now how do I find that network?!

Given some samples of inputs/outputs of a function, neural networks may learn to predict correct outputs given *_new inputs_*, inputs they have never seen before. The existence of that wonderful network doesn't guarantee that we will find it by looking at a few samples though. Imagine I gave you only two samples, $\( 0 \, 0 \)$ and $\( 1 \, 1 \)$. Did I have $x$ in mind or $x^2$?

Before feeding a neural network your input data, you have to convert it into numbers. You can encode them any way you want, and then feed them to a neural network (Which will give you some other numbers), and you may again interpret the numbers any way you want, and you can make the network "learn" the way you encode/decode data and try to predict correct outputs given inputs.

Some example encodings:

- Given the location, area and age of a house, predict its price

There are many ways you can encode a location into numbers:

+ Convert it to two floating point numbers, longitude and latitude.
+ Assume there are $n$ predefined locations, feed the location as an $n$ dimensional tuple, where the $i$th element shows how close the actual location is to the $i$th predefined location.

The area/age could also be fed:

+ Directly as a number in $m^2$ or years
+ Scaled to a number between 0 and 1 (E.g. by calculating $frac(a r e a, a r e a_(m a x))$)

And just like the way we design an encoding for the inputs, we may also design a decoding algorithm for our output. After that, the neural network itself will try to find a mapping between input/output data based on the way we encode/decode our data.

Now, one of the most important challenges in designing neural networks that actually work is to find a good encode/decode strategy for our data. If you encode/decode your data poorly, the network may never learn the function, no matter how big or powerful it is. For example, imagine the price of a house depends heavily on its distance from the sea. Which one would you rather be given, its longitude/latitude or its postal code?

== A learning algorithm made by humans <a-learning-algorithm-made-by-humans>

Before getting into the details of the backpropagation algorithm, let's discuss the mathematical foundations of it first. Imagine I let you change one of those weights a little bit, and as a result, the price of a house predicted by your network changes. How much does it change? Does it even change in the direction you wanted it to?

The derivative of a function is basically a new function that gives you the rate of change of the original function at any given point where the derivative exists. We'll get back to this core idea when we talk about Newton and motion in the last chapter.

The formal definition of derivative is something like this:

$ lim_(epsilon.alt arrow.r 0) frac(f \( x + epsilon.alt \) - f \( x \), epsilon.alt) $

The "limit" part of the definition means we want to know what happens to the result as $epsilon.alt$ gets closer and closer to zero (Try putting zero itself in the formula!). Based on this definition, we can numerically estimate the derivative using this piece of Python:

```python
def f(x):
    return x * x

def deriv(f):
    eps = 1e-5
    def f_prime(x):
        return (f(x + eps) - f(x)) / eps
    return f_prime

f_prime = deriv(f)

print(f_prime(5))
```

Here, the `deriv` function accepts a single-parameter function and returns a new function that estimates its derivative. In the given example, the result of `f_prime(5)` is very close to `10`. Now, the smaller the `eps` constant becomes, the more accurate our calculated derivative should get, right? Try `1e-30`! According to the floating point arithmetic of our computer, `5 + 1e-30` is exactly equal to `5`!

Now, that's not the only way to take the derivative of a function! If you try different `x`s on `f_prime`, you'll soon figure out that `f_prime(x)` is almost exactly equal to `x * 2`. If we are sure that this is true for all `x`s, we can define a *_shortcut version_* of the `f_prime` function, and avoid dealing with epsilons and fat calculations. That's a great optimization!

You can actually find out this *_shortcut function_* by substituting $f \( x \)$ in the formal definition of derivative with the actual function. In case of $f \( x \) = x^2$:

$ lim_(epsilon.alt arrow.r 0) frac(\( x + epsilon.alt \)^2 - x^2, epsilon.alt) = lim_(epsilon.alt arrow.r 0) frac(2 x epsilon.alt + epsilon.alt^2, epsilon.alt) = lim_(epsilon.alt arrow.r 0) \( 2 x + epsilon.alt \) = 2 x $

Now, let's imagine we have a set of different primitive functions (Functions whose derivatives we know). We connect the output of one of them, $g$, to the input of another one, $f$. Around the point we are interested in, a very small change in the input of $g$ causes, let's say, 3 times as much change in its output. Now if $f$ doubles that change again, how much change will we have at the end of the chain? 6 times the original change!

This is known as the *_chain rule_*:

$ frac(d f \( g \( x \) \), d x) = frac(d f \( g \( x \) \), d g \( x \)) times frac(d g \( x \), d x) $

$ \( f circle.stroked.tiny g \)' \( x \) = f' \( g \( x \) \) times g' \( x \) $

```python
def f(x):
    return x * x

def g(x):
    return 1 / x

def fog(x):
    return f(g(x))

fog_prime = deriv(fog)
print(fog_prime(5))

f_prime = deriv(f)
g_prime = deriv(g)
print(g_prime(5) * f_prime(g(5)))
```

You should get two numbers very close to $- 0.016$. Notice that the input of `f_prime` is `g(5)`, not `5`! What if I told you that you could put a million gates after each other and use this very same trick to find out the effect of the first one on the last one?

== Derivative of the tunable gate <derivative-of-the-tunable-gate>

Remember our design of a tunable gate? We can formulate it using a math function:

```python
def f(x, y, threshold):
    if x + y >= threshold:
        return 1
    else:
        return 0
```

Let's say both inputs are 1 and the threshold is 1.5. Change the threshold to 1.50001. How much did the output change? Absolutely nothing! Almost everywhere, the derivative of our function with respect to the threshold is zero, and at the very interesting point where it jumps, we don't even have a derivative!

Let's replace the sudden jump with a smooth one. A function named *_sigmoid_* does exactly that:

```python
import math

def sigmoid(x):
    if x < 0:
        return math.exp(x) / (1 + math.exp(x))
    return 1 / (1 + math.exp(-x))

def f(x, y, b):
    return sigmoid(x + y - b)
```

Here `b` is still the threshold. Give `sigmoid` a very large positive number and you'll get almost 1, give it a negative number with a very large absolute value and you'll get almost 0. What will you get right in the middle? (The two formulas are the same! I just don't want to ask Python to calculate $e^1000$ when you give it `-1000`.)

The derivative of this particular function is very interesting:

$ sigma' \( x \) = frac(e^(- x), \( 1 + e^(- x) \)^2) = sigma \( x \) \( 1 - sigma \( x \) \) $

In other words, by the time you have calculated the output of the gate, you have almost calculated its derivative too! Let's call the output $o$. Using the chain rule, the derivative with respect to `x` is $o \( 1 - o \)$, and the one with respect to `b` is $- o \( 1 - o \)$. Why the minus sign?

Now imagine the desired output of the gate is 1 and the current output is 0.5. Let's define our error as $E = \( o - 1 \)^2$. The derivative of the error with respect to the output is $2 \( o - 1 \) = - 1$, and the derivative of the output with respect to `b` is $- 0.25$. Multiply the two numbers together and you get 0.25. So increasing `b` a little bit will *_increase_* our error. Let's decrease it instead!

```python
b = 2
for i in range(3):
    o = f(1, 1, b)
    print(round(o, 3), round((o - 1)**2, 3))
    b -= 0.5 * 2 * (o - 1) * (-o * (1 - o))
```

We just trained a gate! The `0.5` I put there is called the learning rate. By the way, if we had decided to add a bias instead of subtracting a threshold, we would have had to *_increase_* that bias.

== World's tiniest gradient engine! <worlds-tiniest-gradient-engine>

I would like to dedicate a section to explaining Andrej Karpathy's micrograd, an ultra-simple gradient engine he designed from scratch which is theoretically enough for training a whole network of gates. His engine is nothing more than a single class named `Value`, which not only stores a value, but also keeps track of *_how_* that value is calculated (The operation and the operands). Here is his code, with a few lines shortened to fit the page:

```python
class Value:
    """ stores a single scalar value and its gradient """

    def __init__(self, data, _children=(), _op=''):
        self.data = data
        self.grad = 0
        # internal variables used for autograd graph construction
        self._backward = lambda: None
        self._prev = set(_children)
        self._op = _op # the op that produced this node

    def __add__(self, other):
        other = other if isinstance(other, Value) else Value(other)
        out = Value(self.data + other.data, (self, other), '+')

        def _backward():
            self.grad += out.grad
            other.grad += out.grad
        out._backward = _backward

        return out

    def __mul__(self, other):
        other = other if isinstance(other, Value) else Value(other)
        out = Value(self.data * other.data, (self, other), '*')

        def _backward():
            self.grad += other.data * out.grad
            other.grad += self.data * out.grad
        out._backward = _backward

        return out

    def __pow__(self, other):
        assert isinstance(other, (int, float)), "int/float powers only"
        out = Value(self.data**other, (self,), f'**{other}')

        def _backward():
            self.grad += (other * self.data**(other-1)) * out.grad
        out._backward = _backward

        return out

    def relu(self):
        out = Value(0 if self.data < 0 else self.data, (self,), 'ReLU')

        def _backward():
            self.grad += (out.data > 0) * out.grad
        out._backward = _backward

        return out

    def backward(self):

        # topological order all of the children in the graph
        topo = []
        visited = set()
        def build_topo(v):
            if v not in visited:
                visited.add(v)
                for child in v._prev:
                    build_topo(child)
                topo.append(v)
        build_topo(self)

        # go one variable at a time and apply the chain rule
        self.grad = 1
        for v in reversed(topo):
            v._backward()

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

Typically, when you have two variables `a` and `b` and you add them together in a third variable `c`, the only thing stored in `c` is the result of addition of `a` and `b`:

```python
a = 5
b = 6
c = a + b
```

But, let's imagine a world where all values are stored within a wrapper class like `Value`:

```python
a = Value(5)
b = Value(6)
c = a + b
d = c * c + a
d.backward()
print(d, c)
print(a, b)
```

What's the value of `c`? 11. What's the value of `d`? 126. Now, what is the derivative of `d` with respect to `c`? You already know that the derivative of $x^2$ is $2 x$, so the answer is 22. But have a look at the `__mul__` function. Where the hell did we multiply anything by 2?!

Both `self` and `other` are pointing to the *_same_* object! We added 11 to `c.grad` twice. By the way, how many times have we used `a` in our calculations? Once in the calculation of `c`, and once directly in the calculation of `d`. That's why `a.grad` is 23, while `b.grad` is only 22.

Notice that when we add two numbers together, we are also generating a function named `_backward`, but we don't call it yet! We have absolutely no idea what the person adding these two numbers is going to do with the result of the addition. We have to wait until he is finished with all his calculations and calls `backward` on the final result.

Now the derivative of `d` with respect to itself is obviously 1. We put that 1 in `d.grad` and start calling those little functions in the reverse order of the calculations. `build_topo` makes sure that by the time we get to `c`, everybody who had something to add to `c.grad` has already done so. This process of propagating the derivatives backwards is known as *_backpropagation_*.

Here is the license of the above piece of software, in case you guys want to use it in your own projects:

#quote(block: true)[
The MIT License (MIT) Copyright (c) 2020 Andrej Karpathy

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
]

== Tensor <tensor>

Now imagine the number of `Value` objects we would have to create if we wanted to multiply two 1000x1000 matrices! What if instead of remembering who added every two numbers together, we remembered that we multiplied two matrices together?

If you have had experience doing machine-learning stuff, you know that there is usually some tensor processing library involved (Famous examples in Python are TensorFlow and PyTorch). Tensor is a fancy word for a multi-dimensional array, and tensor libraries provide you with lots of functions and tools for manipulating tensors and applying the backpropagation algorithm to them.

Tensor libraries are essential for building super-complicated neural networks. So let's implement a tensor library for ourselves!

A tensor can be simply modeled as a piece of data in your memory which we *_assume_* has a particular shape.

As an example, consider the data: `[1, 2, 3, 4, 5, 6]`. There are multiple ways to interpret these data as a multidimensional array:

- 6 `[1, 2, 3, 4, 5, 6]`
- 6x1 `[[1], [2], [3], [4], [5], [6]]`
- 1x6 `[[1, 2, 3, 4, 5, 6]]`
- 3x2 `[[1, 2], [3, 4], [5, 6]]`
- 2x3 `[[1, 2, 3], [4, 5, 6]]`
- 1x2x3x1 `[[[[1], [2], [3]], [[4], [5], [6]]]]`

See? The data is always the same. It's just the way we interpret it that makes different shapes possible. Given that, we can implement a tensor as a Python class, holding a list of values as its `data`, and a tuple of positive integers as its shape:

```python
def shape_size(shape):
    res = 1
    for d in shape:
        if not isinstance(d, int) or d < 1:
            raise ValueError("Invalid dimension")
        res *= d
    return res


class Tensor:
    def __init__(self, data, shape):
        if len(data) != shape_size(shape):
            raise ValueError("Wrong number of elements")
        self.data = data
        self.shape = shape
```

We can also make sure that the data and the shape are compatible by checking if `data` has the same number of values as the size of the shape. (You can calculate the size of a shape by multiplying all of its dimensions, as we did in the `shape_size` function.) How many numbers do we have in a tensor of shape `()`? Just one! We'll use it for representing a scalar.

Let's first add some static methods allowing us to generate tensors with constant values:

```python
class Tensor:
    # ...

    @staticmethod
    def const(shape, val):
        return Tensor([val] * shape_size(shape), shape)

    @staticmethod
    def zeros(shape):
        return Tensor.const(shape, 0)

    @staticmethod
    def ones(shape):
        return Tensor.const(shape, 1)
```

It's also very helpful to print a tensor according to its shape. We do this by first converting the tensor into a regular Python nested-list, and then simply converting it to string:

```python
class Tensor:
    # ...

    def sub_tensors(self):
        sub_tensors = []
        sub_shape = self.shape[1:]
        sub_size = shape_size(sub_shape)
        for i in range(self.shape[0]):
            sub_data = self.data[i * sub_size : (i + 1) * sub_size]
            sub_tensors.append(Tensor(sub_data, sub_shape))
        return sub_tensors

    def to_list(self):
        if self.shape == ():
            return self.data[0]
        else:
            return [t.to_list() for t in self.sub_tensors()]

    def __str__(self):
        return str(self.to_list())
```

The `sub_tensors` function allows us to decompose a tensor into its inner tensors by removing its first dimension. As an example, it can convert a 4x3x2 tensor into a list containing four 3x2 tensors. Having this, we can implement a recursive function `to_list` which can convert a tensor into a nested-list by recursively converting its sub-tensors to lists.

Two kinds of mathematical operations in tensor libraries that we are interested in are element-wise operations that work on scalar values (E.g. add/sub/mul/div) and operations that accept two-dimensional tensors (E.g. matrix multiplication).

Element-wise operations, as their name suggests, perform the operation on the corresponding elements of two tensors. However, sometimes we can see people adding two tensors with different shapes and sizes to each other. How are those interpreted?

Examples:

- `3x4x2 + 4x2 = 3x4x2`
- `4x2 + 3x4x2 = 3x4x2`
- `5x3x4x2 + 4x2 = 5x3x4x2`
- `5x3x4x2 + 3x4x2 = 5x3x4x2`
- `5x1x4x2 + 3x4x2 = 5x3x4x2`
- `5x1x4x2 + 3x1x2 = 5x3x4x2`

Our algorithm:

- Add as many 1s as needed to the beginning of the shape with the smaller number of dimensions so that the numbers of dimensions become equal. E.g. when adding a 5x1x4x2 tensor with a 3x1x2 tensor, we first reshape the second tensor to 1x3x1x2.
- Make sure the corresponding dimensions in both tensors are equal *_or_* at least one of them is 1. E.g. it's ok to add a 5x4x3x2 tensor to a 4x3x2 or a 4x1x2 tensor, but it's NOT ok to add it to a 4x2x2, because $2 eq.not 3$.
- Calculate the final shape by taking the maximum of corresponding dimensions.

This will be the Python code of the mentioned algorithm:

```python
def add_shapes(s1, s2):
    while len(s1) < len(s2):
        s1 = (1,) + s1
    while len(s2) < len(s1):
        s2 = (1,) + s2
    res = []
    for i in range(len(s1)):
        if s1[i] != s2[i] and s1[i] != 1 and s2[i] != 1:
            raise ValueError("Incompatible shapes")
        else:
            res.append(max(s1[i], s2[i]))
    return tuple(res)
```

Now that we have the shape of the result tensor, it's time to fill it according to the operation.

Remember how we were able to address an arbitrary pixel of an image using `y * width + x`? What's the address of an element of a 3D image? `((z * height) + y) * width + x`. You can easily generalize this formula to as many dimensions as you want.

Now imagine you want to add the row `[10, 20, 30]` to both rows of our 2x3 matrix. You can either generate a 2x3 matrix out of that row by repeating it twice, or you can simply pretend that whenever someone asks for row number 1, he actually means row number 0! This trick is known as *_broadcasting_*.

```python
from itertools import product

def indices(shape):
    return product(*(range(d) for d in shape))

def address(shape, index):
    # Ignore the extra dimensions on the left
    index = index[len(index) - len(shape):]
    result = 0
    for d, i in zip(shape, index):
        if d == 1:
            i = 0
        result = result * d + i
    return result
```

`indices((2, 3))` gives us `(0, 0)`, `(0, 1)`, `(0, 2)`, `(1, 0)`, `(1, 1)` and `(1, 2)`, in that order. We'll always give `address` an index from the result of a compatible operation. Let's add this method to `Tensor`:

```python
class Tensor:
    # ...

    def __add__(self, other):
        shape = add_shapes(self.shape, other.shape)
        data = []
        for i in indices(shape):
            a = self.data[address(self.shape, i)]
            b = other.data[address(other.shape, i)]
            data.append(a + b)
        return Tensor(data, shape)
```

```python
a = Tensor([1, 2, 3, 4, 5, 6], (2, 3))
b = Tensor([10, 20, 30], (3,))
print(a + b)
```

```
[[11, 22, 33], [14, 25, 36]]
```

== Gradient Engines <gradient-engines>

Our implementation of a tensor is ready, our next big step is now to implement a gradient engine. Don't get scared by its name, a gradient engine is just a tool you can use to keep track of the derivatives of the last number you calculate, with respect to the elements of your tensors (This last number typically shows you how far the outputs of your network are from the desired outputs).

Let's call that number $E$. If you have 6 elements in your tensor, you may ask me 6 different questions. How much does $E$ change if I change the first element a little bit and leave all the other ones alone? What if I change the second element? And etc. Let's put the answers in another tensor of the very same shape and call it the *_gradient_* of the first tensor.

In production scale neural-network libraries, such as PyTorch and TensorFlow, the building of computation graphs can be done automatically. You can go ahead and add tensors and multiply them together using ordinary Python operators (`+/-/*`). We could implement the magic functions of operators (E.g. `__add__`) in a way such that the resulting tensor keeps track of its parent tensors and is able to change their gradient values when needed. For example, when performing `c = a + b`, the gradient values of `a` and `b` are both influenced by `c`, so we have to keep track of these relations somewhere. Here we aren't going to make our implementation complicated and prefer to keep our code simple, tolerating some unfriendliness in tensor operations syntax. In our implementation, we assume there is an abstract class named `Operator`, which all tensor operations in our graph inherit from.

```python
from abc import ABC, abstractmethod
from typing import List


class Operator(ABC):
    def __init__(self):
        pass

    @abstractmethod
    def run(self, inps: List[Tensor]) -> Tensor:
        pass

    @abstractmethod
    def grad(self, inps: List[Tensor], out_grad: Tensor) -> List[Tensor]:
        pass
```

The `run` function performs the operation on inputs, and then gives us an output tensor. The `grad` function on the other hand calculates the contributions to the gradients of `inps`, given `inps` and the gradient of the output tensor according to the network's error (`out_grad`).

Let's take a look at the implementation of the `Add` operation:

```python
class Add(Operator):
    def run(self, inps: List[Tensor]) -> Tensor:
        return inps[0] + inps[1]

    def grad(self, inps: List[Tensor], out_grad: Tensor) -> List[Tensor]:
        result = []
        for x in inps:
            dx = Tensor.zeros(x.shape)
            for i, g in zip(indices(out_grad.shape), out_grad.data):
                dx.data[address(x.shape, i)] += g
            result.append(dx)
        return result
```

The gradient of tensor $x$ is the derivative of our error function with respect to $x$.

$ frac(d E, d x) $

It shows us the impact of changing the single tensor $x$ on the total network error.

Let's first look at two scalar values. Assuming we already know the derivative of the error function with respect to the output of the operation, $frac(d E, d f \( x \, y \))$, we can calculate our desired value using the chain rule:

$ frac(d E, d x) = frac(d E, d f \( x \, y \)) times frac(d f \( x \, y \), d x) $

In case of addition, let's call that known derivative $delta$:

- $frac(d E, d x) = frac(d E, d f \( x \, y \)) times frac(d f \( x \, y \), d x) = delta times frac(d \( x + y \), d x) = delta times 1 = delta$
- $frac(d E, d y) = frac(d E, d f \( x \, y \)) times frac(d f \( x \, y \), d y) = delta times frac(d \( x + y \), d y) = delta times 1 = delta$

Therefore, if the shapes are the same, we could just return `[out_grad, out_grad]` as our output!

Now look at the 10 in the previous example. How many times did we use it? Twice! Remember the trick `__mul__` played on us in micrograd? Here too we have to add up the contributions of both occurrences. E.g. if our error is the sum of all the output elements, `out_grad` will be all ones:

```python
da, db = Add().grad([a, b], Tensor.ones((2, 3)))
print(da)
print(db)
```

```
[[1, 1, 1], [1, 1, 1]]
[2, 2, 2]
```

Implementing gradient engines is not an easy task at all. A very tiny mistake in calculation of a gradient can invalidate all of the gradients in previous layers. Your neural network may keep training but never converge to a satisfactory solution, and it's almost impossible to tell which part of the calculations you did wrong.

There is a very simple debugging idea you can use for checking the correctness of your gradient calculations, which can come in handy when developing deep learning libraries. It's named the gradient check method, and it simply checks if the result of the gradient function is close to the gradient calculated using our old friend `eps`!

In case of scalar values, the gradient check is something like this:

```python
def check(f, f_prime, x):
    eps = 1e-5
    g = (f(x + eps) - f(x - eps)) / (2 * eps)
    assert math.isclose(g, f_prime(x), abs_tol=1e-6, rel_tol=1e-5)

check(lambda x: x * x, lambda x: 2 * x, 5)
```

This time we went a little bit to both sides of `x`, instead of going to one side only. Now, how do we use this trick when our operator gives us a whole bunch of numbers instead of a single one?

Easy! Multiply each of those numbers by an arbitrary constant and add the results together. The result is a single number, and we even know what `out_grad` should be. It's the very same bunch of constants!

```python
def gradient_check(op, *inps):
    out = op.run(inps)
    weights = [(i + 1) / 10 for i in range(len(out.data))]
    gradients = op.grad(inps, Tensor(weights, out.shape))
    for x, dx in zip(inps, gradients, strict=True):
        assert x.shape == dx.shape
        for i, old in enumerate(x.data):
            def f(value):
                x.data[i] = value
                y = op.run(inps)
                return sum(a * b for a, b in zip(y.data, weights))

            try:
                check(f, lambda v: dx.data[i], old)
            finally:
                x.data[i] = old

gradient_check(Add(), a, b)
```

Try changing `+=` to `=` in `Add.grad` and run the code again! Use small, different input tensors for these tests, since we are changing them one element at a time, and avoid points where the derivative doesn't exist. Believe me, you don't want to run this function on a network with a billion parameters!

== Gate layers <gate-layers>

So far, the only thing our new gradient engine knows how to do is to differentiate an *_addition_*! Let's do something more useful with it.

=== The non-trivial gate, XOR <the-non-trivial-gate-xor>

Remember how we were able to switch the behavior of our gate from AND to OR by simply changing a number? Go ahead and try to find a number that makes it an XOR gate!

We would like the gate to turn on when we give it a 1 and a 0, but interestingly, giving it another 1 should turn it off! Even if we give the inputs different weights, we are still in trouble. In order for the output to change from 0 to 1 when we change the first input from 0 to 1, the weight of the first input should be positive (Assuming that the second input is 0). Now put a 1 on the second input and do the same experiment. This time the weight of the very same input should be negative!

Well, how did we solve this problem in the first chapter? We didn't insist on building an XOR gate out of a single transistor! We can have a gate which tells us if *_at least one_* of the inputs is 1, and another gate which tells us if *_both_* of them are 1. Subtract the output of the second one from the first one and see what you get!

```python
def gate(x, y, w1, w2, b):
    return int(w1 * x + w2 * y + b > 0)


for x in [0, 1]:
    for y in [0, 1]:
        a = gate(x, y, 1, 1, -0.5)
        b = gate(x, y, 1, 1, -1.5)
        print(x, y, gate(a, b, 1, -1, -0.5))
```

The two gates calculating `a` and `b` don't need to wait for each other in order to do their calculations. We can put them beside each other in a single *_layer_*. The last gate on the other hand has to wait for both of them, so we put it in the next layer. Now the interesting question is, how can we let the computer figure out all those numbers we put in the code by hand?

=== MatMul <matmul>

Let's say we have $n$ neurons in a layer, each accepting the outputs of the $m$ neurons in the previous layer. The neurons in the next layer are each calculating a weighted sum of all the outputs of the neurons in the previous layer. Looking closely, you can see that the operation is not very different from a simple matrix multiplication!

Remember how we were putting a point in a column and multiplying it by a transformation matrix in the previous chapter? This time let's put our inputs in a *_row_* and put the weights of each neuron in a column. This way we can even put all 4 lines of our truth table in a single matrix and feed them to the layer simultaneously!

$ mat(delim: "[", 0, 0; 0, 1; 1, 0; 1, 1) mat(delim: "[", 1, 1; 1, 1) = mat(delim: "[", 0, 0; 1, 1; 1, 1; 2, 2) $

Do you see the two gates? Both are calculating the same thing for now. Add `[-0.5, -1.5]` to the result (Thanks to broadcasting!) and look at the signs of the numbers in the two columns.

```python
def transpose(x):
    rows, cols = x.shape
    data = []
    for j in range(cols):
        for i in range(rows):
            data.append(x.data[i * cols + j])
    return Tensor(data, (cols, rows))


def matmul(a, b):
    m, n = a.shape
    k, p = b.shape
    assert n == k
    out = Tensor.zeros((m, p))
    for i in range(m):
        for j in range(p):
            for h in range(n):
                x = a.data[i * n + h]
                y = b.data[h * p + j]
                out.data[i * p + j] += x * y
    return out
```

Now imagine the weight of the first input of the second neuron is changed by a small amount. Which numbers in the output matrix will be affected? Only the numbers in the second column. And by how much? The amount of change in the weight multiplied by each number in the first column of the input! So, to calculate the gradient of this single weight we have to do a dot-product between the first *_column_* of the input and the second *_column_* of `out_grad`.

How can we convince our matrix multiplication function to do a dot-product between two columns instead of a row and a column? Transpose the first matrix! Try figuring out why we have to transpose the other one in case of calculating the gradient of the inputs too.

```python
class MatMul(Operator):
    def run(self, inps):
        return matmul(*inps)

    def grad(self, inps, out_grad):
        x, w = inps
        dx = matmul(out_grad, transpose(w))
        dw = matmul(transpose(x), out_grad)
        return [dx, dw]


class Sigmoid(Operator):
    def run(self, inps):
        x, = inps
        return Tensor([sigmoid(v) for v in x.data], x.shape)

    def grad(self, inps, out_grad):
        y = self.run(inps)
        data = [g * v * (1 - v) for g, v in zip(out_grad.data, y.data)]
        return [Tensor(data, y.shape)]


test = Tensor([1, 2, 3, 4, 5, 6], (2, 3))
gradient_check(MatMul(), test, Tensor.ones((3, 2)))
gradient_check(Sigmoid(), test)
```

== Computation graphs <computation-graphs>

We can now build a layer by connecting the output of a `MatMul` to an `Add` and the output of that to a `Sigmoid`. Now if I want to calculate the gradients, I have to first call `Sigmoid.grad`, then `Add.grad` and finally `MatMul.grad`. How about hiring someone to write down the name of every function we call together with its inputs and output, so that he can do the reverse part of the job himself?

```python
class Graph:
    def __init__(self):
        self.ops = []

    def apply(self, op, *inps):
        out = op.run(inps)
        self.ops.append((op, inps, out))
        return out

    def backward(self, error):
        assert error.shape == ()
        grads = {error: Tensor.ones(())}
        for op, inps, out in reversed(self.ops):
            if out not in grads:
                continue
            parts = op.grad(inps, grads[out])
            for x, dx in zip(inps, parts, strict=True):
                if x in grads:
                    grads[x] = grads[x] + dx
                else:
                    grads[x] = dx
        return grads

    def step(self, error, parameters, rate):
        grads = self.backward(error)
        for p in parameters:
            for i, g in enumerate(grads[p].data):
                p.data[i] -= rate * g
```

Why didn't we need the `build_topo` function this time? Well, how could you have passed a tensor to `apply` before it was even calculated?! The order in which you wrote your Python code is already a valid order for going through the computation graph.

Now we need a way to tell our network how stupid it is. Just like what we did with a single gate, let's subtract the expected outputs from the actual outputs, square the differences and add them together.

```python
class Error(Operator):
    def __init__(self, expected):
        self.expected = expected

    def run(self, inps):
        x, = inps
        assert x.shape == self.expected.shape
        pairs = zip(x.data, self.expected.data)
        return Tensor([sum((v - t)**2 for v, t in pairs)], ())

    def grad(self, inps, out_grad):
        x, = inps
        g = out_grad.data[0]
        pairs = zip(x.data, self.expected.data)
        return [Tensor([2 * (v - t) * g for v, t in pairs], x.shape)]
```

Enough talking. Let's teach our computer how to XOR two bits together!

```python
import random

def random_tensor(shape, scale=1):
    n = shape_size(shape)
    data = [random.uniform(-scale, scale) for i in range(n)]
    return Tensor(data, shape)

def layer(graph, x, w, b):
    y = graph.apply(MatMul(), x, w)
    y = graph.apply(Add(), y, b)
    return graph.apply(Sigmoid(), y)


random.seed(42)
inputs = Tensor([0, 0, 0, 1, 1, 0, 1, 1], (4, 2))
expected = Tensor([0, 1, 1, 0], (4, 1))
w1 = random_tensor((2, 2))
b1 = random_tensor((2,))
w2 = random_tensor((2, 1))
b2 = random_tensor((1,))

for i in range(5001):
    graph = Graph()
    hidden = layer(graph, inputs, w1, b1)
    outputs = layer(graph, hidden, w2, b2)
    error = graph.apply(Error(expected), outputs)
    if i % 2500 == 0:
        print(i, round(error.data[0], 4))
        print([round(x, 2) for x in outputs.data])
    graph.step(error, [w1, b1, w2, b2], 0.5)
```

```
0 1.0001
[0.46, 0.47, 0.52, 0.52]
2500 0.0027
[0.02, 0.98, 0.98, 0.03]
5000 0.0012
[0.02, 0.98, 0.98, 0.02]
```

Very good! But now I'm curious to know if our network has discovered the AND and OR gates too. Let's spy on the two gates in the first layer:

```python
for row in hidden.to_list():
    print([round(x) for x in row])
```

```
[1, 1]
[1, 0]
[1, 0]
[0, 0]
```

What the hell?! The first column is a NAND gate and the second one is a NOR gate! Subtract the second one from the first one and see what you get. We didn't even teach the poor guy how to NOT a bit! (Try changing the random seed. You may get a different solution, or even no satisfactory solution at all.)

Notice that in each iteration we throw away the entire computation graph, including all of the gradients, but we don't throw away those 4 tensors we randomly generated at the beginning. That's all the memory our brain has! By the way, we also calculated the gradients of the inputs. What would have happened if we had put `inputs` in the list of parameters too?

== Language <language>

Large Language Models are perhaps the most important invention of our decade (2020s). LLMs are impressive but they are still using a technology we have known and used for decades, so how come we didn't have them before? There are two important things to consider:

+ How do we encode a piece of text, and what do we ask the network to do with it?
+ How much data and hardware can we afford to use for training the network?

Let's forget about the second problem for now. We just used a whole computer to simulate 3 gates!

As discussed before, sometimes the key to building a good neural network is choosing the way data is encoded/decoded. One of our most important goals in this chapter is to build a language model. Many of the modern language models are nothing but word-predictors. (Given a list of words, predict the next word.) In case of solving the problem using neural networks, we have to somehow encode the list of words into some numbers that can be fed to the network, and then interpret the output of the network (Which is also a bunch of numbers) as a word.

Suppose that the language we are working with is a very simple one and has only 20 words, which are:

`I`, `you`, `we`, `they`, `go`, `run`, `walk`, `say`, `sing`, `jump`, `think`, `poem`, `and`, `or`, `read`, `today`, `now`, `book`, `fast`, `song`

Here are some simple sentences in this made-up language:

- `I` `run` `fast`
- `you` `read` `book`
- `we` `run` `fast` `and` `I` `sing` `song`

Now the question is, how can these sentences be fed to a neural network which can only perform numerical operations? How do we convert them into numbers?

A very naive encoding for this scenario is one-hot encoding.

== One, but hot! <one-but-hot>

Sometimes, instead of a quantity, you would like to feed a selection among options to a neural network (E.g. a neural network that predicts the longevity of a human given his information. You can clearly see that some of the properties of a human can be quantified, like his/her age, weight and height, but some simply can't). As an example, the gender of a person is not a quantity. In such situations, you can simply assign different numbers to different options and pass those numbers to the network. You can for example assign the number `0.25` to the option `man`, and the number `0.5` to the option `woman`.

But is this the best way we can encode things to be fed to a network? Imagine I tell you property X of person A is `0.25` while for person B it is `0.5`. You will probably try to interpret those numbers as a quantifiable property of a human. What does it mean for B to have twice as much of this property as A?! In case of our language, by numbering the words from 0 to 19, we have also managed to make `think` twice as much as `run`!

There is another way of feeding this kind of information to a neural network. Instead of mapping the property to a single number and passing that number through a single neuron to our network, we can have one neuron per option, each specifying the presence of that option in the sample data. In case of our example, assuming we have only those 2 options in our data, we will have two inputs, specifying man#strong[_ness_] and woman#strong[_ness_] of the data sample.

It's one-hot! One of the inputs is hot (1) and the others are cold (0). You can even feed the network `0.5` and `0.5` and see what happens (Of course this one isn't one-hot anymore!).

Ok, getting back to our example of a language model, we can use one-hot encodings to encode each word of our sentence as a vector. Assuming our model is able to predict the next word of a 10-word sentence, where each word is an option among 20 possible options, our model should accept $10 times 20$ numbers as input. That's already a big number. Now imagine we have a dictionary of 170k English words, probably without considering a lot of the slang and internet words! Imagine having to feed 170k numbers for every word you have in a sentence!

By the way, what happens when you multiply a one-hot row by a matrix? Try it! All of those stupid zeros are multiplied by numbers that will eventually have absolutely no effect on the result. The result is simply a copy of the row corresponding to that single 1!

=== Embedding <embedding>

Let's get back to our dummy solution, where we assigned a number to each word. Let's modify this method a bit: instead of feeding the number to a neuron, let's use it as the *_address_* of a row in a matrix! An embedding layer is basically an array whose elements we can access like this. It's often used for converting words/tokens into $k$-dimensional vectors of numbers. We'll only have to pass $k$ numbers per word to the next layer!

If you were to fill this table by hand, the 1st dimension could specify if the word is a verb or a name, the 2nd dimension could specify if it has a positive or a negative feeling, the 3rd could specify if it's about moving or staying still and so on. But we are going to fill the table with random numbers and let the network itself figure out what to put there! Don't expect to be able to tell what each individual number means afterwards.

```python
words = ("I you we they go run walk say sing jump think "
         "poem and or read today now book fast song").split()

def encode(sentence):
    ids = [words.index(w) for w in sentence.split()]
    return Tensor(ids, (len(ids),))


class Embedding(Operator):
    def __init__(self, ids):
        self.ids = ids.data

    def run(self, inps):
        table, = inps
        rows, k = table.shape
        data = []
        for i in self.ids:
            assert 0 <= i < rows
            data.extend(table.data[i * k : (i + 1) * k])
        return Tensor(data, (len(self.ids), k))

    def grad(self, inps, out_grad):
        table, = inps
        dt = Tensor.zeros(table.shape)
        k = table.shape[1]
        for row, i in enumerate(self.ids):
            for j in range(k):
                dt.data[i * k + j] += out_grad.data[row * k + j]
        return [dt]


ids = encode("we run and we run")
print(ids)
gradient_check(Embedding(ids), random_tensor((len(words), 3)))
```

The output is `[2, 5, 12, 2, 5]`. Notice the `+=` again! We have used the row corresponding to `we` twice. Notice also that we didn't calculate the gradient of `ids`. What the hell is the word number 2.00001 in our language?!

Our language model was getting 10 words as an input and could predict the next word as an output. Imagine we train it and it works very well. What will happen if we want to predict the next word of a 3-word sentence? For sure we can't just put those 3 words on the first three input gates of our network and expect the output to be the fourth word. It is trained to only spit out the 11th word. A GPT-style language model of n inputs has n outputs too. And each output assumes the input has a certain length:

```
Input:   we    run   fast  and   I     sing
Output:  run   fast  and   I     sing  song
```

Isn't this cheating? We are asking the network to tell us what comes after `we`, and we have already told it that it's `run`! We will have to make sure that the gate responsible for predicting `run` can't see anything but `we`, the one predicting `fast` can only see `we` and `run`, and etc.

== All you need is attention! <all-you-need-is-attention>

If you have heard of GPT style language models (E.g. the ones used in ChatGPT), the letters GPT stand for Generative Pre-trained Transformer. Here I'm going to talk about a revolutionary neural-network architecture named Transformer, which was introduced in 2017 by Ashish Vaswani and seven other researchers in a paper titled “Attention Is All You Need”.

By the way, the pieces of text a language model works with are called *_tokens_*. We have conveniently decided to use one word per token in our language, but there is no reason why we can't break a word itself into multiple pieces.

The attention mechanism which has given us humans the hope that someday we might have AGI, is nothing but a combination of neural-network layers, which happens to be very effective in learning and generating language data.

In order to make things simpler, let's just assume that our model accepts a fixed number of tokens as input and gives out the next predicted token as output. Just like how we built an XOR gate, we can take the most naive approach and build a multi-layer perceptron. But there is something really very inconvenient about this approach when trying to build something like a chatbot. Let me explain it to you with an example. Imagine the sentence you are going to process and predict its next word is something like this:

*_"I'm called Keyvan, so my name is"_*

The word "Keyvan" is a great example of a word that we most probably have not reserved an independent token for. If you take a large piece of English text and sort the words appearing in it by number of occurrences, "Keyvan" is probably not in the first 1000. Let's assume our tokenizer decomposes the word Keyvan into "Key", "v" and "an".

Now, based on this, it's obvious that the next token that should appear after *_"I'm called Keyvan, so my name is"_* should be "Key". But, think about it, is a multi-layer perceptron really able to efficiently learn to predict something like that? This is what the neural network has to do:

+ Ignore the fact that the word "Key" has a meaning on its own.
+ Find the token/tokens that are related to the name of the person.
+ Copy those tokens one by one, and keep track of tokens it has already copied.

Now put a simple "Hello!" at the beginning of the sentence. See the problem? The gate which was receiving "Key" isn't even receiving "Key" anymore!

The solution? Well, you can again try to get inspiration from how your own brain really works. When you try to recall the name of someone, your brain will start looking for very specific parts of your memory, your brain will stop caring about every other piece of your memory and will try to replicate the only parts of your knowledge that matter. In terms of a neural network that predicts the next word of a sentence, sometimes all you need is a look-up in the sentence and in that case, the neural network should be able to *dynamically* figure out the words that matter the most when predicting the next word.

Imagine you are in a room, full of people talking, and you want to ask a friend a question. Remember the party we were at in the second chapter? This time, unfortunately, you don't know which one of those people is your friend! Let's say you have never seen him in person and all you know is that his name is Keyvan.

You shout "Keyvan!" and someone says "Yes?" Now here is a silly question. Which one of these two things did you want to hear? "Keyvan" or "Yes?" You already knew the first one, you generated that sound yourself! You used it to select the person whose voice you wanted to hear.

=== A non-trivial way to search <a-non-trivial-way-to-search>

The Transformer model tries to emulate some kind of database within a neural network, but before trying to play with neurons, let's discuss the non-neural-network version of it:

```python
import math

database = [
    ([0.52, 0.78, 0.69], [0.29, 0.51, 0.17]),
    ([0.45, 0.54, 0.12], [0.63, 0.49, 0.91]),
    ([0.14, 0.59, 0.53], [0.52, 0.46, 0.25]),
    ([0.79, 0.96, 0.91], [0.32, 0.32, 0.17]),
    ([0.01, 0.73, 0.69], [0.68, 0.73, 0.75]),
]

keys = [k for k, _ in database]
values = [v for _, v in database]


def closeness(a, b):
    eps = 1e-5
    ret = 0
    for x, y in zip(a, b):
        ret += (x - y) ** 2
    return 1 / math.sqrt(ret + eps)


def softmax(inp):
    max_x = max(inp)
    e_x = [math.exp(x - max_x) for x in inp]
    sum_e_x = sum(e_x)
    return [x / sum_e_x for x in e_x]


to_find = [0.79, 0.96, 0.91]
dists = softmax([closeness(k, to_find) for k in keys])

res = [0, 0, 0]
for k, v in zip(dists, values):
    for i in range(3):
        res[i] += k * v[i]

print(res)
```

The result is `[0.32, 0.32, 0.17]`. Nothing extraordinary, right? Now change `to_find` to `[0.7, 0.8, 0.8]`. What would a regular Python dictionary do if you used tuples as keys and asked it for `database[(0.7, 0.8, 0.8)]`? It would nag that there is no such key in the dictionary! Our database on the other hand will give you a little bit of *_every_* value it has, mostly the ones whose keys resemble what you asked for. Try printing `dists` too.

The difference between this creative way of searching and a regular search is very similar to the difference between a neuron and a logic gate. One of them is differentiable, and the other is not!

In the terminology of the Transformer paper, `to_find` is the *_query_*, and the keys and values are called, well, *_keys_* and *_values_*! The interesting thing about self-attention is that all three of them are calculated from the very same sentence. Instead of the `closeness` function I made up here, we'll use a dot-product to see how much a key resembles a query.

== GPT <gpt>

GPT is a successful neural network architecture for language models. It uses the ideas discussed in the Transformer paper. There are different versions of GPT, let's see what happens inside the one we are going to implement:

Assuming the model accepts a sentence of maximum $N$ tokens:

+ The model gets `num_tokens` tokens as its input. An integer tensor of shape `[num_tokens]`.
+ The tokens are mapped to `embedding_degree`-dimensional vectors, given a lookup-table known as the embedding table. We add to each vector another vector taken from a second table, using the *_position_* of the token as its index. The output of this step is a floating-point tensor of shape `[num_tokens, embedding_degree]`.
+ The output of step two goes through `num_layers` blocks, where:
  + For each multi-head attention layer, there are `num_heads` heads, where `num_heads * head_size = embedding_degree`.
    + The input is normalized with a LayerNorm function and the result is another `[num_tokens, embedding_degree]` tensor.
    + Each head accepts that very same tensor.
    + The k, q and v vectors are calculated by multiplying the normalized input tensor with three different `[embedding_degree, head_size]` matrices for that head. The results are three `[num_tokens, head_size]` tensors.
    + Each query is dotted with all of the keys. We can do the whole thing by multiplying q (`[num_tokens, head_size]`) with the transpose of k (`[head_size, num_tokens]`) and dividing the result by the square root of `head_size`. We get a `[num_tokens, num_tokens]` tensor, telling us how related each word is to the other words.
    + We put minus infinity in all the entries above the diagonal, so that the tokens cannot cheat.
    + A softmax layer is applied to convert each row of the importance-matrix into a probability distribution. Now we have a `[num_tokens, num_tokens]` matrix where the sum of each row is 1.
    + The result is then multiplied by the v matrix, allowing the most important tokens to send their "message" to the next layers. The output is a `[num_tokens, head_size]` tensor.
  + Multiple attention-heads with different parameters are applied giving us `num_heads` different `[num_tokens, head_size]` tensors. By putting them beside each other, we'll get a `[num_tokens, embedding_degree]` tensor.
  + The `[num_tokens, embedding_degree]` tensor is projected into another `[num_tokens, embedding_degree]` tensor through a linear layer.
  + The output is added to the original input of the block, resulting in another `[num_tokens, embedding_degree]` tensor, to kind of give the next layer the opportunity to access the original data and the result of the attention at the same time. Let's call it `add_atten`.
  + We make a normalized version of `add_atten`.
  + The normalized version is mapped to a `[num_tokens, 4*embedding_degree]` tensor, passed through a non-linear function and again mapped to `[num_tokens, embedding_degree]` (This is somehow the place where the "thinking" process happens).
  + The output is added to `add_atten`, and then passed to the next block.
+ The output is normalized.
+ The `[num_tokens, embedding_degree]` tensor is mapped to a `[num_tokens, vocab_size]` tensor through a linear layer.
+ The result is softmaxed, resulting in a `[num_tokens, vocab_size]` tensor, each row telling you the probability of each token being the next token for a particular sentence-length. (There are `num_tokens` possible sentence-lengths, so we'll have `num_tokens` probability distributions.)
+ For completing our sentence we will select the last row, which will give us a `[vocab_size]` tensor. We will choose a token according to these probabilities and print it.
+ We will add the new word to the input, giving us a new input. We will go through the process all over again, getting a new token each time. The text will get completed little by little, until we run out of room!

Did you notice that we used an embedding table for the position of a word too? Let's say we received the sentence `we run and we run`. Which of the two `we`s are you referring to when you say `we`? If you look at their embeddings, even if you have the world's most intelligent brain you won't be able to tell the two apart. We are adding row number 0 of the second table to one of them, and row number 3 to the other one.

== Different layers <different-layers>

Good news! We have already implemented a good portion of this long list of stuff. Let's implement the remaining operators and then connect them together.

=== ReLU <relu>

ReLU is an activation function to provide non-linearity in a neural network. Why do we even need non-linearity? Remember how we combined multiple transformation matrices into a single matrix in the previous chapter? If we put a thousand matrix multiplications after each other, we are still doing something that a *_single_* matrix multiplication could have done!

We could use the sigmoid function again, but have a look at its derivative. When the output gets very close to either 0 or 1, the derivative gets very close to zero. ReLU on the other hand, as long as its input is positive, simply gives us back the input, with a derivative of 1. Give it a negative number and you'll get a zero (And unfortunately a zero derivative too!). Right at zero, we'll use zero as the derivative, although technically there isn't one.

```python
class ReLU(Operator):
    def run(self, inps):
        x, = inps
        return Tensor([max(v, 0) for v in x.data], x.shape)

    def grad(self, inps, out_grad):
        x, = inps
        pairs = zip(x.data, out_grad.data)
        return [Tensor([g if v > 0 else 0 for v, g in pairs], x.shape)]
```

=== LayerNorm <layernorm>

Sometimes when you put plenty of layers in a network, a slight change in the first layers will have an enormous impact on the output (The gradients may become very high, or explode), or there are times when the early layers have very little impact on the outputs (Which causes the gradients of the early layers to be very small, or vanish). Remember that we kept multiplying the derivatives together? How many times do you have to multiply 0.5 by itself to get a number very close to zero?

Layer-normalization is a technique by which you can have some control over the scale of the numbers flowing through your layers. The layer accepts a vector of floating point numbers as input and gives out a vector with the same size as output, where the outputs are the standardized version of the inputs.

Let's subtract the average of the numbers from each of them. Now the average is zero! How big are these numbers? Let's square them, calculate the average and take the square root of the result. Divide each of the numbers by this value (The standard deviation) and we are done! Well, what if all the numbers were equal? Let's add a very small number before taking the square root.

```python
def mean(row):
    return sum(row) / len(row)

def normalize(row):
    m = mean(row)
    centered = [v - m for v in row]
    s = math.sqrt(mean([v * v for v in centered]) + 1e-5)
    return [v / s for v in centered], s
```

Now imagine the average and the standard deviation were constants. To propagate the gradients backwards, all we had to do was to divide them by `s`. Unfortunately, by changing a single element we are also changing those two guys! Let's call the normalized row $y$ and the gradients we received from the next layer $g$. For a row of length $n$, the derivatives of the average and `s` with respect to the $i$th input are $1 \/ n$ and $y_i \/ n$, respectively. Applying the chain rule, we get:

$ frac(partial E, partial x_i) = frac(g_i - upright(m e a n) \( g \) - y_i upright(m e a n) \( g ⊙ y \), s) $

The multiplication inside the last `mean` is element-wise. If you don't believe me, remember that we have written a piece of software for checking my calculations!

```python
class LayerNorm(Operator):
    def run(self, inps):
        x, = inps
        data = []
        for row in x.to_list():
            y, s = normalize(row)
            data.extend(y)
        return Tensor(data, x.shape)

    def grad(self, inps, out_grad):
        x, = inps
        data = []
        for row, g in zip(x.to_list(), out_grad.to_list()):
            y, s = normalize(row)
            a = mean(g)
            b = mean([v * d for v, d in zip(y, g)])
            for v, d in zip(y, g):
                data.append((d - a - v * b) / s)
        return [Tensor(data, x.shape)]


test = Tensor([2, -1, 3, 5, 2, 1], (2, 3))
gradient_check(ReLU(), test)
gradient_check(LayerNorm(), test)
```

We normalized each row independently, which means that this operation can't pass any information from the last word to the first one. We'll also skip the extra tunable multipliers and biases usually put after normalization.

=== Softmax <softmax>

A Softmax layer is used to convert the outputs of a layer into a probability distribution (Making each output a number between 0 and 1, where the sum of all outputs is equal to 1).

$ Y_i = frac(e^(X_i), e^(X_0) + e^(X_1) + dots.h + e^(X_(k - 1))) $

Did you notice that in the `softmax` function we used to search our database, I subtracted the maximum number from all the numbers before calculating their exponentials? Why didn't I do it in the formula? Try subtracting a constant from all the $X$s. You are basically dividing both the numerator and the denominator by the same number. Nothing changes, except that now you can even give our Python function `[1000, 1001]` without making it angry at you!

In a softmax layer, each output element depends on all the inputs in the row, therefore, the derivative of a softmax layer is a matrix, known as its Jacobian! If you increase one of the inputs, the corresponding output increases, but what happens to all the other ones? They decrease, since you have increased their denominator!

- $frac(partial Y_i, partial X_i) = Y_i \( 1 - Y_i \)$
- $frac(partial Y_j, partial X_i) = - Y_j Y_i$ for $j eq.not i$

Multiply each of these by the gradient of its corresponding output and add the results together. Interestingly, you won't even have to build that matrix:

```python
class Softmax(Operator):
    def run(self, inps):
        x, = inps
        data = []
        for row in x.to_list():
            data.extend(softmax(row))
        return Tensor(data, x.shape)

    def grad(self, inps, out_grad):
        y = self.run(inps)
        data = []
        for row, g in zip(y.to_list(), out_grad.to_list()):
            total = sum(v * d for v, d in zip(row, g))
            for v, d in zip(row, g):
                data.append(v * (d - total))
        return [Tensor(data, y.shape)]


gradient_check(Softmax(), test)
```

=== Mask <mask>

Remember our cheating language model? How come we put minus infinity in part of a matrix in order to prevent it from cheating? Why not simply put zeros there? Well, try substituting a zero for $X_i$ in the numerator of our softmax formula. $e^0 = 1$! We want the probability of paying attention to a future word to be *_zero_*, so we need a number whose exponential is zero. That's why we used minus infinity.

Let's also do the division by the square root of `head_size` here. Why do we do that? Remember the dot-product is a sum. When we add up a lot of independent random numbers with an average of zero and a standard deviation of 1, the standard deviation of the sum of $n$ of them is $sqrt(n)$. We don't want our dot-products to get so big that the output of `softmax` becomes practically one-hot right at the beginning of the training process!

```python
class Mask(Operator):
    def __init__(self, head_size):
        self.scale = math.sqrt(head_size)

    def masked(self, x, fill):
        n, m = x.shape
        assert n == m
        data = []
        for i in range(n):
            for j in range(n):
                if j > i:
                    data.append(fill)
                else:
                    data.append(x.data[i * n + j] / self.scale)
        return Tensor(data, x.shape)

    def run(self, inps):
        return self.masked(inps[0], -math.inf)

    def grad(self, inps, out_grad):
        return [self.masked(out_grad, 0)]


scores = Mask(4).run([Tensor.zeros((3, 3))])
print(Softmax().run([scores]))
```

You'll see that the first guy has to pay 100% of his attention to himself. The second one is paying 50% to himself and 50% to the first one and the last guy is distributing his attention equally among all three of them. By the way, don't give `gradient_check` a bunch of infinities! We'll check the mask together with the softmax that comes after it.

=== CrossEntropy <crossentropy>

CrossEntropy is a strategy for calculating the error of a neural network. A cross-entropy layer accepts a probability distribution (A bunch of floating point numbers) and the index of the desired class, and produces a single floating point number, representing the error of the network, as its output. The error is defined as:

$ E = - log \( X \[ t \] \) $

where $t$ is the index of the desired class. When $X \[ t \]$ approaches 0, the error approaches infinity, and when $X \[ t \]$ is 1, the error is $0$. You might first think that we have to consider the outputs of other neurons too, when calculating the error of the network (E.g. we have to somehow increase the error when the elements other than the one with index $t$ are not zero), but this is not needed! Assuming that the input to a cross-entropy layer is a probability distribution, forcing the probability of the desired element to become 1 forces the probability of all other non-desired elements to become 0, _automatically_.

Such a strategy for calculating the error of the network is useful when we want the network to learn to select a single option among a set of options. Examples of such use cases are:

- Given a 2D array of pixels, decide if there is a cat, dog, or a human in the picture (An image classifier)
- Given an array of words, decide what word is the next word (A language-model)

Remember our `has_ball` function? You can even ask the program of the previous chapter to generate its own training data. Every time you add a sphere to an otherwise empty environment, you know the answer without even looking at the image! (Or do you? What if you put it behind the eye?!)

There is a little issue with calculating the softmax and then calculating the logarithm of one of its outputs. If the network is very very sure that the correct answer is the wrong one, we may end up calculating `math.log(0)`! Let's substitute the softmax formula in the error formula before writing the code. Assuming $z$ is the row of numbers *_before_* applying the softmax, we get:

$ E = - log (frac(e^(z_t), sum_j e^(z_j))) = log (sum_j e^(z_j)) - z_t $

We can still subtract the maximum from all the numbers, since we already know that it doesn't change the softmax. Now take the derivative of the last formula with respect to each of the numbers. The derivative of the first term is the softmax itself! And the second term? Subtract 1 from the element with index `t`. In other words, the gradient is the difference between our prediction and the *_one-hot_* encoding of the correct answer!

```python
class CrossEntropy(Operator):
    def __init__(self, targets):
        self.targets = targets.data

    def run(self, inps):
        x, = inps
        assert x.shape[0] == len(self.targets)
        errors = []
        for row, t in zip(x.to_list(), self.targets):
            m = max(row)
            total = sum(math.exp(v - m) for v in row)
            errors.append(math.log(total) - (row[t] - m))
        return Tensor([mean(errors)], ())

    def grad(self, inps, out_grad):
        x, = inps
        data = []
        g = out_grad.data[0] / len(self.targets)
        for row, t in zip(x.to_list(), self.targets):
            p = softmax(row)
            p[t] -= 1
            data.extend([v * g for v in p])
        return [Tensor(data, x.shape)]


gradient_check(CrossEntropy(Tensor([2, 0], (2,))), test)
```

We have a single error for each word. Remember to divide the gradients by the number of words too, since we took the average of all those errors.

== Let's teach our computer how to talk! <lets-teach-our-computer-how-to-talk>

We have two very stupid operations left. The first one is transposing a matrix (Transpose the gradient again to get it back in its original shape). The second one is putting the outputs of two attention heads beside each other (Cut each row of the gradient in half and give each guy his own half).

```python
class Transpose(Operator):
    def run(self, inps):
        return transpose(inps[0])

    def grad(self, inps, out_grad):
        return [transpose(out_grad)]


class Join(Operator):
    def run(self, inps):
        a, b = inps
        assert a.shape == b.shape
        n, k = a.shape
        data = []
        for left, right in zip(a.to_list(), b.to_list()):
            data.extend(left + right)
        return Tensor(data, (n, 2 * k))

    def grad(self, inps, out_grad):
        shape = inps[0].shape
        k = shape[1]
        left, right = [], []
        for row in out_grad.to_list():
            left.extend(row[:k])
            right.extend(row[k:])
        return [Tensor(left, shape), Tensor(right, shape)]
```

By the way, here is how you can check a combination of two operators. As far as the rest of the world is concerned, the combination is itself another operator!

```python
class MaskedSoftmax(Operator):
    def __init__(self, head_size):
        self.mask = Mask(head_size)
        self.softmax = Softmax()

    def run(self, inps):
        scores = self.mask.run(inps)
        return self.softmax.run([scores])

    def grad(self, inps, out_grad):
        scores = self.mask.run(inps)
        g, = self.softmax.grad([scores], out_grad)
        return self.mask.grad(inps, g)


gradient_check(Transpose(), test)
gradient_check(Join(), test, random_tensor(test.shape))
gradient_check(MaskedSoftmax(4), random_tensor((3, 3)))
```

Let's build a GPT with a whopping 1 block, 2 heads, 4 numbers per head, and a maximum sentence length of 6 words as input! We'll use ReLU in the middle of the block, and to make our life easier we'll skip the biases. Here are all the numbers that our GPT is allowed to change:

```python
random.seed(42)
parameters = []

def matrix(rows, cols):
    m = random_tensor((rows, cols), 1 / math.sqrt(rows))
    parameters.append(m)
    return m


N = 6
head_size = 4
k = 2 * head_size
vocab_size = len(words)

word_table = matrix(vocab_size, k)
position_table = matrix(N, k)

def new_head():
    return [matrix(k, head_size) for i in range(3)]

first = new_head()
second = new_head()
project = matrix(k, k)
expand = matrix(k, 4 * k)
shrink = matrix(4 * k, k)
predict = matrix(k, vocab_size)

print(sum(len(p.data) for p in parameters))
```

1136 numbers! Now we are going to write a function for one attention head. Let's say we have given it `we run fast and I sing`. In which element of which matrix do you think I can find out how much attention `I` is paying to `we`?

```python
def attention(graph, x, head):
    wq, wk, wv = head
    q = graph.apply(MatMul(), x, wq)
    k = graph.apply(MatMul(), x, wk)
    v = graph.apply(MatMul(), x, wv)
    kt = graph.apply(Transpose(), k)
    scores = graph.apply(MatMul(), q, kt)
    weights = graph.apply(MaskedSoftmax(head_size), scores)
    return graph.apply(MatMul(), weights, v)
```

*_Answer:_* `weights.to_list()[4][0]`. Now, how much attention is `we` paying to `I`? I can already tell you the answer to that question, even before running the code!

```python
def gpt(graph, ids):
    n = len(ids.data)
    assert 1 <= n <= N
    positions = Tensor(list(range(n)), (n,))
    w = graph.apply(Embedding(ids), word_table)
    p = graph.apply(Embedding(positions), position_table)
    x = graph.apply(Add(), w, p)

    y = graph.apply(LayerNorm(), x)
    a = attention(graph, y, first)
    b = attention(graph, y, second)
    y = graph.apply(Join(), a, b)
    y = graph.apply(MatMul(), y, project)
    x = graph.apply(Add(), x, y)

    y = graph.apply(LayerNorm(), x)
    y = graph.apply(MatMul(), y, expand)
    y = graph.apply(ReLU(), y)
    y = graph.apply(MatMul(), y, shrink)
    x = graph.apply(Add(), x, y)

    y = graph.apply(LayerNorm(), x)
    return graph.apply(MatMul(), y, predict)
```

Notice the two `x = graph.apply(Add(), x, y)`s. We are giving the numbers a shortcut to get to the other side of a bunch of layers. These are known as *_residual connections_*. Just like how we used `a` twice in our micrograd example, the gradients of `x` will get contributions from two different paths.

We have worked very hard to make sure that our language model can't cheat! Let's see if we have succeeded:

```python
short = gpt(Graph(), encode("we run"))
long = gpt(Graph(), encode("we run fast and I sing"))
assert short.to_list() == long.to_list()[:2]
```

We shouldn't be able to change the prediction of the third word by actually telling our network what the third word is!

Now let's get to the second problem. How much data can we afford to feed our language model? How about 3 sentences?!

```python
sentences = [
    "I run fast",
    "we run fast and I sing song",
    "you read book and I run fast",
]

def train(sentence):
    ids = encode(sentence).data
    n = len(ids) - 1
    x = Tensor(ids[:-1], (n,))
    targets = Tensor(ids[1:], (n,))
    graph = Graph()
    result = gpt(graph, x)
    error = graph.apply(CrossEntropy(targets), result)
    graph.step(error, parameters, 0.05)
    return error.data[0]


for i in range(301):
    errors = [train(s) for s in sentences]
    if i % 100 == 0:
        print(i, round(mean(errors), 4))
```

```
0 3.73
100 0.1188
200 0.0466
300 0.0283
```

By the way, `train` changes the parameters after each sentence. So these are the averages of 3 errors calculated on 3 slightly different brains!

#plate("attention.svg", 100%)[The two heads after training. Each row tells you how much attention the word on the left is paying to each word at the top. I have left the zeros forced by the mask empty.]

Look at the row corresponding to `I` in the second head. The poor guy is paying 61% of his attention to `fast`! Did we ever tell him to pay attention to that word? We just complained whenever he failed to predict `sing`!

Let's give the first word of a sentence to our model, ask it to complete the sentence and see if we have reached AGI or not!

```python
def complete(sentence, count):
    for i in range(count):
        result = gpt(Graph(), encode(sentence))
        probabilities = softmax(result.to_list()[-1])
        word = random.choices(words, weights=probabilities)[0]
        sentence += " " + word
    return sentence


print(complete("we", 6))
print(complete("you", 6))
```

```
we run fast and I sing song
you read book and I run fast
```

These are the results with the random seed we used. `random.choices` doesn't necessarily select the most probable word, so don't be surprised if you run the last two lines again and get a different result.

Have a look at the 5th word of the last two sentences. Both are `I`. Even the word before both of them is the same. In one case the next word should be `sing` and in the other one it should be `run`. If you remove the attention part of the code, how is the network going to tell them apart? The word is the same, the position is the same and all the remaining operations work on each row independently!

By the way, we could have achieved very similar results using a Python dictionary with 3 elements in it! We have trained a ridiculously small model and we are asking it to repeat the very same sentences it was trained on. We haven't even taught it when to shut up. How would you teach it to do that? (Hint: Add a 21st word to our language.)

== Our path towards Artificial General Intelligence <our-path-towards-artificial-general-intelligence>

Here we are going to talk about a philosophical approach to building consciousness in computers.

So we have been doing years and years of research on things called Artificial Intelligence and Machine Learning, but what I'm talking about here is Artificial General Intelligence, something more than a multilayer regression model used for classification and prediction.

Perhaps the reason we have made so much progress in the development of Machine Learning models is all about money. These things are useful in the world we live in, we can build self-driving cars, smart recommender systems and etc.

We can't just build a business out of a human-level intelligent system. (Edit: When I wrote this paragraph, LLMs were not as sophisticated as they are today! Things are very different now)

== Learning is not enough, genetics matters <learning-is-not-enough-genetics-matters>

You can try teaching Kant's philosophy or the General Theory of Relativity to your dog, but I bet it would be disappointing. The mere ability to learn is not enough, the way a brain is wired matters too.

Remember the amount of effort we put into designing a neural network that could predict a single word? Now, while training that network, did we ever give it the opportunity to decide how many layers it wanted to have? Or if it wanted to have an attention mechanism at all? We were the ones who decided all that stuff, and *_then_* we allowed the network to learn!

Who did the first part of the job for us humans? A great deal of it was done through what we call evolution.

== Biological simulation isn't the right path <biological-simulation-isnt-the-right-path>

Although research on the biological side of things could be helpful, doing it excessively could get us busy solving a lot of problems that we ourselves don't even have!

E.g. remember the amount of effort nature has put into converting the light coming from a scene into electrical impulses that can be understood by our brain? Now imagine we want to put a creature inside the 3D scene we rendered in the previous chapter. We have already calculated the RGB values of the pixels that creature is supposed to see. Do we really need to build an eye for him to look at our monitor?!

== We are so close to AGI! <we-are-so-close-to-agi>

You can hear people saying that our computers can't even simulate the brain of a bee. Well, how accurately do you want to simulate the bee?

Humans are smart, nature is dumb, the thing that makes nature superior to us in engineering self-aware creatures is its vast ability to experiment with different random things. Nature can create amazing stuff, but it doesn't have to optimize things for our computers. Think of it this way:

How many computations did we have to do in the first chapter in order to add two 8-bit numbers together? We were going through a list of transistors, asking every single one of them if it wanted to change the voltage of some wire, and we had to do the whole thing over and over until none of them wanted to do so. Now how many additions can you perform with your computer in the time it took us to simulate a single addition?

The problem is, in case of the adder, we knew what the shortcut version of that whole circuit was. In case of the bee, we are still looking for it! So, how close are we really? I'm not sure if we can even measure that distance.

== The Environment <the-environment>

You want your lovely artificial creature to learn and do amazing things by himself? The first step is to give him the opportunity to do so! How can you expect a chatbot to magically understand the concept of self-awareness without giving it the chance to explore the world and distinguish itself from others?

Humans are impressive and amazing, but the environment that was complex (yet not overly complicated) and creative enough to give organisms the opportunity to evolve to the level of the human mind is just brilliant. It's not about how to build a brain, but more about how to build an appropriate *environment* where a brain can evolve.

== Let's act like a God <lets-act-like-a-god>

The very first thing we need for the creation of our creature is a *_goal_*. The simplest form of a goal is *_survival_*, which simply means, to exist. In order to make existence a goal, we need to put things in our world which can harm the existence of that creature. We can make the creature dependent on something and intentionally take it away from him.

_Look, but don't touch. Touch, but don't taste. Taste, but don't swallow..._ (To paraphrase a line from the movie The Devil's Advocate)

Let's say we add an integer variable named `energy` to each of our creatures, and decrement it in every iteration of our simulation. When it reaches zero, we simply remove the creature from our list. Now, let's put some extra pixels on the screen, and whenever a creature reaches one of those pixels, remove the pixel and increment the `energy` of that creature by, let's say, 100.

Did you notice that we just invented *_food_*? What I find interesting is that we didn't tell the creature that those pixels were food. In fact, we didn't even tell him that he should go towards them. You and I know that there is an `if` somewhere in our code that relates the position of a pixel to the lifetime of a Python object, but how on earth is that Python object going to figure it out?!

== We can't afford infinite randomness <we-cant-afford-infinite-randomness>

The infinite monkey theorem states that a single monkey randomly hitting the keys of a keyboard for an infinite amount of time will almost surely type any given finite text, even the complete works of Shakespeare. But our computer resources are limited. So we can't build intelligence by brute-forcing simulated atoms in a simulated world!

Well, we don't have to. Let's give our creature a couple of eyes (Even a single pixel per eye will do for now!), a couple of legs and a bunch of tunable gates connecting his eyes to his legs. We can start by randomly connecting them together. Perhaps one of our creatures will go round and round in a small circle for his entire life. Another one may just keep going forward. The second one has a good chance of accidentally finding something to eat.

Now, as soon as the second one has enough energy for two creatures, let's make a copy of him, give half of his energy to the copy and slightly change one of the connections of the copy. See the difference? We didn't throw away all the work that had accidentally resulted in a creature capable of walking on a straight line, in order to experiment with a creature that can turn to the left!

== Death, a gene's weapon for survival <death-a-genes-weapon-for-survival>

There is no reason for our imaginary creature to get old and die as long as it is programmed to restore itself by consuming the materials around it (aka food). In fact we haven't even defined a variable for keeping track of his age. So why bother removing the poor guy from our list at all? Why not just let him stay there, even when he runs out of energy?

Try it! If we keep creating copies of the creatures and never remove any of them, after some time, most of the CPU time of our simulator may be spent on simulating creatures that have never been able to find a single piece of food in their entire life!

There is also something strange about the death of our second creature. If you look at the list of creatures after his death, you may find out that almost all of them have inherited the few connections that made him walk on a straight line. The creature is gone, but that little piece of information is now more alive than ever! (I'm not claiming that this explains why we humans get old and die.)

== Consciousness is a loop <consciousness-is-a-loop>

Here is an idea: what if a loop in the input/output gateways of our brain makes the "thinking of thinking" phenomenon possible?

When you talk, you also hear yourself talking. How come you don't get surprised by what you hear? Your ears don't have a separate input pin for your own voice! In fact, you can think of some of your thinking as talking without making sounds, and redirecting the result back to your brain without the need for hearing it.

One of the hypotheses about why some people with schizophrenia hear voices is that the brain has difficulty recognizing some of its own internally generated signals. It's kind of like having difficulty recognizing your own voice's echo. Whether a feedback loop is enough for making a creature conscious or not is a whole different question. Remember, even our stupidly simple counter had a feedback loop!

== How to experiment with self-awareness? <how-to-experiment-with-self-awareness>

In an experiment known as the "rouge test", a bit of rouge is put on the nose of a child, and the child is placed in front of a mirror. Now, if you see a red spot on the nose of the guy in front of you and want to remove it, where would you put your finger? On the mirror, or on *_your own nose_*? Interestingly, many children start touching their own nose in this experiment during the second year of their lives.

How would you put a mirror in our simulated world? Easy! Just draw a second copy of the creature in front of him and feed the movements of the original creature to the copy. Now after some time, disconnect the two and let the copy do whatever it wants to do. How long will it take the first creature to figure out that the guy in front of him is no longer himself?

And here is a more challenging question for you, how would *_you_* figure out that he has figured it out?!

== Last step, abstract thinking <last-step-abstract-thinking>

Let's assume your creature is now able to find food, escape from dangers, communicate with others and be self-aware. Congratulations! You just built a dog! So what's next? What makes Homo sapiens different from ordinary mammals? People say it's our ability to think about things that do not exist.

Abstract thinking isn't a MUST in our world to survive (You don't have to be able to write poems or do math in order to survive), but having it happened to be extremely helpful. Abstract thinking helped us to unite under a name, even when we had never seen each other.

Let's get back to our imaginary world. One of the creatures helps another one find food, and the other one promises to give him half of the food he finds tomorrow. Where in our 2D array of pixels is that *_promise_* stored? Nowhere! You and I, the gods of this world, didn't even consider such a thing when we were designing the data structures of our universe!

== Evolution is decentralized <evolution-is-decentralized>

Humans have always had the dream of replicating themselves by building creatures that have the intellectual abilities of a human (Or even beyond). You can see how much we fantasize about human-made intelligence in books, paintings, movies and etc.

There is something about our simulation that you might have missed. Where is the piece of code that goes through all of our creatures, sorts them according to their intelligence and decides which one of them should be replicated? There is no such piece of code! Each creature is busy doing his own stuff, and by eating a single pixel, he is also changing the environment in which all the other creatures are trying to survive.

Now if you ask me to write a function that gets two brains as its inputs and tells you which one is more intelligent, I have absolutely no idea where to start. But I can easily write a function that gets two points on a 2D plane and tells you if they coincide with each other. That's all we needed to let a creature eat a piece of food!

I'm not sure if we will ever get to the guy who made the promise by starting with such a simple function. But let's assume we did. What if tomorrow he finds the food, eats the whole thing himself and tells his friend that he couldn't find anything?!
