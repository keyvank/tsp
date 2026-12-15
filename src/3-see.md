# See!

**Music of the chapter:** *Video Killed The Radio Star - By The Buggles*

Vision is my (Or probably a lot of people's) favorite way of sensing the world. Imagine out of the 6 human senses we listed in the previous chapter, you could only have one of them, which one would you choose?

Vision allows you to find stuff around you, even when it's so far away that you can't reach it with your hands. It guides you to things in a physical environment. It shows you the wild animal coming towards you before it's too late.

## History of colors

You can think of human eyes as 2D arrays of electromagnetic receptors that can recognize electromagnetic waves inside the visible spectrum. Let's take wavelengths of roughly 380-750 nanometers, or in terms of frequency, waves with frequencies of 400-790 terahertz. Remember what Hertz did in his lab? Now imagine how fast you would have to oscillate an electric charge in order to generate red light instead of radio waves. Something like 400,000,000,000,000 times per second! Go higher in frequency and you'll eventually get to violet, after that, ultraviolet which is not visible to human eyes.

Before studying how a human eye works, let's design one for ourselves. As you may already know, external inputs need to be translated into electrical signals before they can be understood by your brain. We can use a linear mapping for this conversion. We can map the visible spectrum into a voltage between 0.0 and 1.0, where 0.0 is red and 1.0 is violet. Measuring \\(f\\) in THz:

\\(e=\frac{f-400}{390}\\)

Unfortunately, this mapping doesn't explain how black and white colors are represented in a brain. Well I have to tell you something. There is no such thing as the ***frequency of white***! And what voltage are you going to put on the wire if there is no light at all? Zero? We have already used it for red!

Well I have some more bad news. A light beam doesn't necessarily have a single frequency in it. It can be a combination of multiple frequencies, and our mapping can only handle a single frequency. So we need a different representation for the color of a pixel. A very naive solution is to have a lot of sensors sensing the strength of different frequencies in the visible spectrum for each pixel. I.e. we can have a set of sensors \\(e_{400}, e_{401}, \dots, e_{790}\\), that can measure the strength of different frequencies (And the neighboring frequencies) as a voltage between 0 and 1. In this model, when all the readings are 0, we'll call it black. When all the readings are 1, we'll call it white. The problem with this model is that it will need a lot of cells for each pixel. If our eye is an \\(n \times n\\) array, then we'll need \\(n \times n \times 391\\) cells in order to perceive an image.

We can get smarter than that. Imagine there are only two sensors per pixel, one will be most sensitive to a frequency of \\(f_a\\) and the other one to \\(f_b\\) (Imagine \\(f_a=500\\) THz and \\(f_b=600\\) THz).

If you are ok in math, you probably know that we can build such behavior using the exponential of the negative absolute difference. (Or a squared difference, like in a Gaussian distribution.) For light of frequency \\(f\\) and strength \\(s\\):

\\[e_a = s e^{-|f-500|/50} \qquad e_b = s e^{-|f-600|/50}\\]

Now let's try different frequencies in this scheme (Let's assume the strength \\(s\\) is \\(1\\) when the light is on):

| Light | Sensor A | Sensor B |
|-------|----------|----------|
| Off   | 0        | 0        |
| 500 THz | 1     | 0.135    |
| 550 THz | 0.368 | 0.368    |
| 600 THz | 0.135 | 1        |

*Wouldn't it be much easier for a brain to analyze differences between outputs, rather than memorizing different values?*

Now let's take advantage of this design and hack it! Let's say I have two light bulbs, one can emit 500 THz light and the other one 600 THz light. Is there a way I can convince the eye that it is seeing a 550 THz light? Yes! Assuming our sensors add up the contributions of different lights, turn on both bulbs with a strength of \\(0.368/(1+0.135)\simeq 0.324\\) each. This will make \\(e_a = e_b \simeq 0.368\\) which are the same values needed to convince the brain it is seeing a 550 THz light!

Now the brain's algorithm can be something like this:

- If both \\(e_a\\) and \\(e_b\\) are zero, then there is darkness.
- If \\(e_a\\) is much higher than \\(e_b\\) then the color is orange.
- If \\(e_b\\) is much higher than \\(e_a\\) then the color is green.
- If \\(e_a\\) and \\(e_b\\) are almost equal and non-zero, then let's call the color yellow.

Enough imagination! These numbers, formulas and even the names I gave to the resulting colors are all invented by me to explain the concept. Let's talk about the actual design of human eyes. In the early 19th century Thomas Young (British polymath) proposed that we could explain color vision with only 3 kinds of receptors. Hermann von Helmholtz (German physicist) later developed this idea further.

The human eye typically has 3 kinds of cone cells, most sensitive to short, medium and long wavelengths. I'm sure you have already named them Blue, Green and Red! Well, have a look at the graph. The last guy doesn't even have his peak sensitivity in the red part of the spectrum! And look how much the curves overlap.

![Relative sensitivity of the three kinds of cones. The horizontal axis is wavelength in nanometers, not frequency!](assets/trichromacy.png){ width=390px }

Remember what I told you about yellow in the previous chapter? A suitable mixture of red and green lights can look just like a yellow light. If our brains were able to distinguish between all such combinations, it would be much much harder to build the computer screens that we have today (Might be even impossible!). That's when God says, this is a feature, not a bug! It's also kind of sad that we are actually blind to a lot of the differences between light waves, even in the visible spectrum.

## The trade-off

Light and sound are both results of disturbances that propagate through different contexts. They are both waves, the former is electromagnetic, and the latter is mechanical. So, if they are actually very similar to each other, why don't we listen through our eyes and see through our ears? Isn't that theoretically possible? Well, not only theoretically, it is even technically possible to see through hearing! You may already know that part of many bats' navigation strategy depends on producing high-frequency sounds and hearing them back (Notice how similar the generated sound is to a light source!). Humans have themselves built devices that can see through hearing. The sonography machine, which is used for taking pictures of the inside of your body, can "see" by lighting up your body with ultrasonic waves and hearing them back.

Now imagine the problems we might have had if evolution had decided to make us talk and hear through visible light:

- If that was the case, the sun (Or any other light-source) could disrupt human communications (Imagine hearing the sun!)
- Instead of vibrating a couple of vocal folds, we would need to have some kind of electromagnetic larynx!

Also, light is much faster than sound, that's why when you see a mountain 3 kilometers away from you, what you see is only about a hundred-thousandth of a second old. Now, if you want to "see" that mountain by shouting and waiting for the echo, how long will you have to wait? About 17 seconds! And just like how we need light sources for seeing stuff, seeing through sound would also need "audio sources". The Sun spreads its waves everywhere for free, so why bother shouting at the mountain?!

Besides all these, there is also another big difference between an eye and an ear:

- Each eardrum receives a single combined signal, out of which we can distinguish a large range of frequencies (Roughly 20Hz-20000Hz for a young healthy ear).
- A human eye has a 2D array of wave-receivers but we have only three kinds of cones for distinguishing colors.

A funny analogy: ears are like CPUs, each one has a single core (cochlea!) that is able to execute (hear) many kinds of instructions, whereas eyes are like GPUs, they consist of many cores (photoreceptors) that are able to execute a limited set of instructions. Strangely, one of the jobs of GPUs is calculating the very pixels that you will see with the photoreceptors of your eyes!

## Memento

In the 1820s, a French inventor named Nicéphore Niépce had the dream of recording scenes of real life. Back then people knew that there were some chemical compounds that changed when they were exposed to light. Nicéphore took advantage of this, he made a plate coated with a substance named bitumen and put it inside a camera obscura. Imagine a dark, isolated room with a small hole on one side that projects the image of the outside on the opposite wall. You can also build a small version of that room using a box and a lens.

Now, the interesting effect light had on the bitumen was that it made it harder to dissolve! So after exposing the plate to the image of the outside for a very long time, he could wash away the parts that hadn't received enough light. The view from his window is the oldest surviving photograph taken with a camera. The resulting picture wasn't perfect (What did you expect?) but the experiment was revolutionary enough to inspire other inventors to work on photography.

Remember James Clerk Maxwell from the previous chapter? Apparently he wasn't busy enough with electricity and magnetism! He was also interested in the trichromatic theory of vision. Given that we can trick the human eye using only 3 light sources, how many black and white photographs do we need in order to take a colored photograph?

He argued that if we take three photographs of the same scene, one with a red filter, one with a green filter and one with a blue filter, and then project these three photographs on top of each other using the respective colored lights, our eyes will be hacked to see a colored version of that scene. In 1861 Maxwell demonstrated this idea using photographs of a tartan ribbon taken by Thomas Sutton.

Now imagine trying to take three consecutive photographs of a running horse! Fortunately, nowadays we don't have to convince the horse to stay still for us.

## Digital era

A lot of inventions and discoveries happened in the meantime (E.g. people started to take pictures at very high speeds and record "movies"), and I would like to skip the history and advancements of the analog photography industry, because there are too many details that are unrelated to the core idea, and start talking about the digital era, the time when people started to store vision on a computer.

It's good to know that digital scanners came before digital cameras. In 1957 an American engineer named Russell Kirsch and his colleagues built a scanner for a computer named SEAC. One of the first things he scanned was a picture of his three-month-old son Walden, with a resolution of 176x176 pixels (30976 pixels, i.e. around 30 kilopixels!).

In order to deeply understand how digital photography works, you first have to know that there exist some materials whose electrical resistance changes when they are exposed to light. We can make resistors out of them, called photoresistors. Their resistance typically decreases when they are exposed to light. So, for the same voltage, the more intense the light is, the more current will flow. Now how can we use this to measure the light intensity at a physical point? Imagine we shine light on a black surface. A black surface will reflect very little light compared to a white surface. Now imagine we have an electrical circuit that measures the electrical current in a photoresistor looking at that surface. If the current is higher than a threshold \\(t\\), it will output 1, otherwise it will output 0.

Kirsch's scanner used a rotating drum. Let's design a different one ourselves. Imagine we have a photoresistor that can move on a 2D grid with electrical motors. It would start at the point \\((0,0)\\) and scan a complete row, by moving little by little (In case of a 5cm by 5cm area, the distance between pixels is 5cm/176, which is around 0.28mm). Then it would move to the next row and scan another line of pixels. It would output 0 or 1 for each pixel.

Our scanner is so simple that it can't scan grayscale information. But we can do a trick. Remember there was a threshold \\(t\\)? Scan a point several times with different thresholds (E.g. \\(t=0.1, 0.2, 0.3, \dots\\)), then store the number of times you got a 1 output. This way, you can recognize how white a pixel is and store grayscale information too, without much change in the original design!

It takes a very long time to take photos by moving a photoactive device and taking samples from it. So what's the solution? Well, naively thinking, instead of a single photon sampler we can have an array of a lot of them. In our example, instead of one photoresistor moving on a 2D grid, we can have a plate of 176x176 (30976) photoresistors lying on a 2D grid. This design has a very important issue, and the issue is that we might need millions of wires coming out of such a plate, in order to get the outputs of all these resistors (Imagine we want to take a very high resolution image!). Engineering is all about giving solutions to challenging problems!

12 years after Kirsch's experiment, in 1969, two Bell Labs physicists named George Smith and Willard Boyle invented the Charge-Coupled Device (CCD). They sketched the basic design on a blackboard in an hour or so. Interestingly, the problem they were trying to solve was building a better ***memory***!

In a CCD image sensor we have a 2D array of very small cells that accumulate electrical charges when exposed to light. Instead of taking a wire out of every cell and reading the contents of the cell directly, we can make the cells pass their accumulated charges to their neighbors at each time step. We can shift an entire row into a shift register and read it out serially. Remember how we distributed the exam sheets among the students in the first chapter? This time we are collecting the answer sheets! A lot of digital cameras nowadays use another technology called CMOS, in which we can address rows of pixels instead of shifting all those charges around.

Applying the trichromatic theory and Maxwell's color photography idea, we can take colored digital photos too. There exist physical filters that you can put on a sensor array, allowing the neighboring cells to independently capture redness, blueness or greenness. A popular arrangement is called the Bayer filter. Now here is a problem, if a cell is only looking at red light, how do you know the amount of green light at that point? You have to guess it by looking at the neighbors! Sometimes instead of putting a Bayer filter on a CCD array, people split the light and use 3 separate CCDs, one for each color. This method is called 3-CCD.

## Anatomy of a computer image

Knowing all this history and human anatomy, we can now describe a computer image as a 2D array of pixels, where each pixel has 3 properties, red, green and blue. Typically, each color component can have an 8-bit value (0 to 255). When the value is 0, that color component is completely off and when the value is 255, it means that color component has its highest possible intensity. When all three components are 0, we see black, and when all of them are 255, we see white (Look how many different frequencies we managed to get rid of!).

It is obvious that such a colored computer image can be stored using \\(W \times H \times 3\\) bytes (\\(W \times H\\) pixels, each having three 8-bit components). In order to get comfortable with digital computer images, we are going to manipulate and generate them. Since we don't want to bother ourselves with details of computer image formats (There is so much to learn about how PNG, JPEG and etc work), we are going to use a very simple file format named `PPM` (Portable Pixmap). PPM doesn't do any compression, that's why it's very simple to generate and manipulate these files.

Remember the header we put at the beginning of our sound file? Here is the entire header of an example PPM file:

```
P6 800 600 255
```

A raw PPM file starts with the magic string `P6`, then comes the width (As an ASCII string), then the height and then the maximum value of a color component. The metadata values are separated using whitespace. After the metadata, there comes a newline and then we'll have the raw image data. In the example above, we are describing an 800x600 image in which each color component is between 0 and 255. Notice that the number 255 in the header occupies 3 bytes, but if you happen to have a 255 in the pixel data it will occupy a single byte! The size of the final file is:

`P6` (2 bytes) + `800`, `600` and `255` (9 bytes) + 3 spaces and a newline (4 bytes) + raw image data (1440000 bytes). A total of 1440015 bytes.

Before generating the PPM file, let's first create a Python class for storing colors.

```python=
class Color:
    def __init__(self, r, g, b):
        self.r = max(min(r, 1), 0)
        self.g = max(min(g, 1), 0)
        self.b = max(min(b, 1), 0)

    def __add__(self, other):
        return Color(self.r + other.r, self.g + other.g,
                     self.b + other.b)

    def __mul__(self, other):
        if type(other) is Color:
            return Color(self.r * other.r, self.g * other.g,
                         self.b * other.b)
        else:
            return Color(self.r * other, self.g * other, self.b * other)
```

Here colors are represented as objects made of 3 components, each representing the intensity of one of the red, green and blue components as a floating point number between 0 and 1. In the constructor, we make sure that the component values will never get above 1 or below 0. We have also implemented the addition and multiplication operators for colors. We'll soon see when colors should be multiplied or added to each other in the next sections.

Assuming our generated image is stored as a 2D array of `Color`s, let's write a function in Python which is able to save a PPM file given the array:

```python=
import io

def save_ppm(rows, name="output.ppm"):
    with io.open(name, "wb") as f:
        f.write(f"P6 {len(rows[0])} {len(rows)} 255\n".encode("ascii"))
        for row in rows:
            for col in row:
                rgb = [col.r, col.g, col.b]
                f.write(bytes(int(v * 255) for v in rgb))
```

In this function, the `rows` argument should be a list of `height` rows, in which each row has `width` pixels. We'll start from the top left corner of the image. As an example of how to use this function, let's generate an 800x600 image in which all pixels are red:

```python=
def color_of(x, y, width, height):
    return Color(1, 0, 0)  # Always return red


WIDTH = 800
HEIGHT = 600
def render(color_of, width=WIDTH, height=HEIGHT):
    rows = []
    for y in range(height):
        row = []
        for x in range(width):
            row.append(color_of(x, y, width, height))
        rows.append(row)
    return rows


rows = render(color_of)
save_ppm(rows)
```

In order to make our future image generations easier, instead of calculating the color of the pixel directly in the loop, I made a function called `color_of` which returns the color of the \\((x,y)\\)th pixel in an image of size \\((width, height)\\). Currently, this function only returns red, so you may not see anything special in the output, but try this function instead:

```python=
import math


def color_of(x, y, width, height):
    xx = x / width
    yy = y / height

    r = (math.sin(xx * 100) + 1) / 2
    g = (math.cos(xx * yy * 100) + 1) / 2
    b = (math.sin(yy * 100) + 1) / 2
    return Color(r, g, b)


save_ppm(render(color_of), "waves.ppm")
```

See what it generates, try different functions and play with it a bit. Guess how shocking it was for computer scientists back then to be able to generate vision using code. That opened doors for an insane amount of creativity and the event was big enough to call it a revolution in my opinion!

![We used to feed the output of the sine function to our ears. Now look what happens when we feed it to our eyes!](assets/waves.png){ width=290px }

## Control over your screen

What your operating system does to show all of those application windows and user interfaces on your screen is simply repeatedly generating the correct RGB values that represent the current state of your screen and transferring them to your monitor.

On some Linux systems, there is even a file named `/dev/fb0` which gives you access to a ***framebuffer***, a piece of memory containing the pixels of a screen. The exact arrangement of pixels in that memory depends on your hardware. Let's experiment with an imaginary monitor which understands our PPM format instead. Remember the voice of `/dev/urandom`? Curious how it looks like?!

```python=
import os

with open("output.ppm", "r+b") as screen:
    screen.readline()  # Skip our header
    screen.write(os.urandom(WIDTH * HEIGHT * 3))
```

Tada! Open `output.ppm` again. You should now see random noise instead of the red color. Try changing only 3 bytes at an offset of `15 + 3 * (y * WIDTH + x)` from the beginning of our file. Which pixel do you think will change?

## Emitters vs Absorbers

We are now convinced that we can make what we see and define as white out of a combination of red, green and blue lights. Try lighting a white surface with red, green and blue light sources, and adjust their intensities until what you see is white. But have you ever tried making the white color by combining red, green and blue ***paint*** colors? If you have experience in painting, you'll know that what you get is probably a very dirty dark color! So, what is happening here? What makes light sources and colored materials different?

A blue light source looks blue because it emits bluish light, whereas a blue object under white light looks blue because it reflects more of the bluish light and absorbs a lot of the rest!

When you turn on the green light, it doesn't take any of the red light away from you! You can keep ***adding*** light until you get the combination that looks white to you.

By combining red, green and blue paints, you can end up with something that absorbs most of the visible light. Remember that we implemented both addition and multiplication for colors? If you want to calculate the result of shining a red light on a blue object, which one do you think you should use?

## Having fun with the pixels

When learning computer graphics, before jumping to complicated algorithms like 3D rendering, there is some other stuff you can do to leverage your power of manipulating pixels.

There are plenty of things you can draw on a 2D surface. Let's start with drawing a simple 2D line. A 2d line may be defined by its slope and offset:

\\(y = ax + b\\)

Given two points with different x coordinates, you can find the corresponding \\(a\\) and \\(b\\) for the line that passes through them too. Assuming the points are: \\(P_1 = (x_1, y_1)\\) and \\(P_2 = (x_2, y_2)\\):

\\(a = \frac{y_2 - y_1}{x_2 - x_1}\\)

\\(b = -ax_2 + y_2\\)

Let's have a class for working with lines!

```python=
class Vec2D:
    def __init__(self, x: float, y: float):
        self.x = x
        self.y = y


class Line:
    def __init__(self, slope: float, offset: float):
        self.slope = slope
        self.offset = offset
    
    def get_y(self, x: float):
        return self.slope * x + self.offset

    @staticmethod
    def from_points(a: Vec2D, b: Vec2D) -> "Line":
        slope = (b.y - a.y) / (b.x - a.x)
        offset = -slope * b.x + b.y
        return Line(slope, offset)
```

We can now go through the x coordinates, call `get_y` on each one, round the result and color the corresponding pixel. But what if for each step we take on the x axis we have to go up 10 pixels on the y axis? We'll have 9 missing pixels between every two consecutive pixels! And what if the line is completely vertical? We'll get a division by zero even before we start drawing it!

Well, why not exchange the x and y axes whenever the line is too steep?!

```python=
black = Color(0, 0, 0)
white = Color(1, 1, 1)

def paper(w, h):
    return [[white for x in range(w)] for y in range(h)]

def draw_line(rows, a, b):
    steep = abs(b.y - a.y) > abs(b.x - a.x)
    if steep:
        a = Vec2D(a.y, a.x)
        b = Vec2D(b.y, b.x)
    if a.x > b.x:
        a, b = b, a
    if a.x != b.x:
        line = Line.from_points(a, b)
    for x in range(round(a.x), round(b.x) + 1):
        y = round(line.get_y(x)) if a.x != b.x else round(a.y)
        i, j = (y, x) if steep else (x, y)
        if 0 <= j < len(rows) and 0 <= i < len(rows[0]):
            rows[j][i] = black


rows = paper(600, 600)
for i in range(0, 561, 14):
    draw_line(rows, Vec2D(20, 20 + i), Vec2D(20 + i, 580))
    draw_line(rows, Vec2D(580, 580 - i), Vec2D(580 - i, 20))
save_ppm(rows, "lines.ppm")
```

![Where the hell did those two curves come from? We only drew straight lines!](assets/lines.png){ width=255px }

## Circle

A circle can be defined given its center and radius. Just like the `Line` class, we may also have a `Circle` class:

```python=
class Circle:
    def __init__(self, center: Vec2D, radius: float):
        self.center = center
        self.radius = radius

    def contains(self, point):
        dx = point.x - self.center.x
        dy = point.y - self.center.y
        return dx**2 + dy**2 <= self.radius**2
```

If you are lazy like me, you can ask every single pixel of the image whether it's inside the circle or not. What if we draw two circles, one slightly smaller than the other one, and only paint the pixels that are inside one and not the other?

```python=
outer = Circle(Vec2D(300, 300), 260)
inner = Circle(Vec2D(345, 260), 210)

def color_of(x, y, width, height):
    p = Vec2D(x, y)
    if outer.contains(p) and not inner.contains(p):
        return black
    return white

save_ppm(render(color_of, 600, 600), "moon.ppm")
```

![A very cheap way of drawing the Moon! Try moving the center of the second circle.](assets/moon.png){ width=200px }

## Beauty of symmetry

Imagine you have invented numbers merely to count stuff. You aren't aware that the same numbers could someday help us to explain the universe, and build the foundations of the technology we have today. Now what the hell would you need negative numbers for? Have you ever seen somebody with −3 sheep?!

So why would we want numbers other than \\(1, 2, 3, \dots\\)? A potential answer to that question is that ***human beings love symmetry. Symmetry is an important factor in determining how beautiful something is.*** The fact that there is an answer for \\(5-3\\) but \\(3-5\\) makes no sense in our sheep counting system is kind of annoying. It would make math more solid and beautiful if there was an answer for \\(3-5\\). So why not? Let's just assume numbers below zero exist, and call them negative numbers! (I'm not telling you the history of the invention of negative numbers, I'm trying to convince you to invent them yourself!)

Negative numbers are not the only made-up constructions that have made math and its operations more symmetrical. The symmetry we are going to talk about in this section has something to do with a new kind of number called a complex number. Remember those strange numbers we used in our quantum computer and in the FFT? Here is something beautiful that happens when we allow ourselves to use them. The Fundamental Theorem of Algebra tells us that a polynomial of degree \\(n>0\\) with complex coefficients has exactly \\(n\\) complex roots, counting repetitions.

Take this equation as an example:

\\(x^2 + 3x - 10 =0\\)

This is a degree-2 equation that obeys our assumption: it has two roots: \\(-5\\) and \\(2\\). The polynomial can be decomposed into two degree-1 polynomials: \\((x+5)(x-2)\\). More generally, a degree-n polynomial can be written as \\(a(x-\alpha_1)(x-\alpha_2)\dots(x-\alpha_n)\\), where \\(a\\) is the coefficient of \\(x^n\\). But try doing that with only real numbers. For example:

\\(x^3 + x^2 - 7 x - 15=0\\)

A valid answer to this equation is \\(3\\), but no matter how hard you try, you can never find the second and third root of the equation with the regular numbers we are used to.

\\(x^3 + x^2 - 7 x - 15=(x-3)(x-\alpha_2)(x-\alpha_3)\\)

Just like how we solved the asymmetry of the subtraction operator by inventing negative numbers, ***let's make something up to ensure our math remains symmetric***! The result is, a new kind of numbers known as complex numbers!

## Just imagine

As you know, you can extract the solutions of a quadratic equation using this magical formula: \\(\frac{-b \pm \sqrt{b^2-4ac}}{2a}\\). A quadratic equation with real coefficients will stop having real solutions when the term inside the square root becomes negative. But just imagine that the square roots of negative numbers do actually exist, but we just don't know them yet (Just like we didn't know the existence of negative numbers). All we need is a number that when multiplied by itself gives us \\(-1\\). For any positive \\(a\\), one solution to \\(x^2=-a\\) would then be:

\\(x=\sqrt{-1}\times\sqrt{a}\\)

That's right, we extracted a ***primitive unknown element*** out of a more general problem, which was calculating the square root of negative numbers. We don't need to explain what \\(\sqrt{-5}\\) is. If we successfully make sense of \\(\sqrt{-1}\\), \\(\sqrt{-5}\\) will also start making sense!

So let's just put a name on that unknown element \\(i=\sqrt{-1}\\), and pretend that it always existed!

By the way, don't go around applying \\(\sqrt{ab}=\sqrt{a}\sqrt{b}\\) to negative numbers just like you did with positive numbers. Try it with \\(a=b=-1\\) and you'll prove that \\(1=-1\\)!

Let's finish our unfinished business. Divide our polynomial by \\(x-3\\) and you'll get \\(x^2+4x+5\\). Can you see that this is nothing but \\((x+2)^2+1\\)? So all we need is for \\(x+2\\) to be either \\(i\\) or \\(-i\\). Here are our two missing answers: \\(-2+i\\) and \\(-2-i\\)!

## Mathematical spinners!

I would say, the most important and strange feature of the imaginary numbers is that they bring ***rotation*** into mathematics. Let me start with an example:

\\(1,i,-1,-i,1,i,-1,-i,1,i,\dots\\)

![Multiplying the imaginary number by itself reminds us of rotation!](assets/imagrotate.png){ width=315px }

It seems like by multiplying a number by \\(-1\\) you rotate it by 180 degrees, but by multiplying it by \\(i\\) you rotate it by 90 degrees. Think of \\(x+yi\\) as the point \\((x,y)\\). Multiply it by \\(i\\) and you'll get \\(-y+xi\\), i.e. the point \\((-y,x)\\). Try it on a piece of paper!

What if I want to rotate it by an arbitrary angle \\(\theta\\)? Just multiply it by \\(\cos(\theta)+i\sin(\theta)\\). Remember the exponential thing in our Fourier Transform? We were rotating numbers all the time! Python uses `1j` for our imaginary number \\(i\\).

## Fractals

What does any of this have to do with generating images? One of the most interesting things you can draw using a little bit of math is a fractal! In some fractals, if you zoom in, what you see is very similar to the whole image. Let's draw a few of them:

## Sierpiński Triangle

Draw a triangle. Now mark the middle point of each of its sides and connect those three points together. You have 4 triangles now, one of which is upside down. Throw away that one! Now do the very same thing to the remaining 3 triangles, and then to the remaining 9 triangles and etc.

How the hell do we draw something that needs an infinite amount of computation? Well, how many pixels do you have on your screen?! As soon as the triangles get small enough you can stop. Let's tell our function how many more times we want it to divide a triangle:

```python=
def middle(a, b):
    return Vec2D((a.x + b.x) / 2, (a.y + b.y) / 2)

def sierpinski(rows, a, b, c, n):
    if n == 0:
        draw_line(rows, a, b)
        draw_line(rows, b, c)
        draw_line(rows, c, a)
        return
    ab = middle(a, b)
    bc = middle(b, c)
    ca = middle(c, a)
    sierpinski(rows, a, ab, ca, n - 1)
    sierpinski(rows, ab, b, bc, n - 1)
    sierpinski(rows, ca, bc, c, n - 1)


rows = paper(960, 840)
sierpinski(rows, Vec2D(480, 20), Vec2D(20, 817),
           Vec2D(940, 817), 6)
save_ppm(rows, "triangle.ppm")
```

![729 little triangles. Try finding an upside down triangle that we actually drew!](assets/sierpinski.png){ width=315px }

## Koch Snowflake

This time instead of dividing a triangle, let's divide a single line into 3 equal parts. Remove the middle part and put two sides of an equilateral triangle in its place. How many lines do we have now? 4! What if we do the same thing on each one of these 4 lines?

Imagine the two ends of our line are complex numbers `a` and `b`. `b - a` is the direction and length of the trip we have to make to get from `a` to `b`. Divide it by 3, and after going one third of the way, turn 60 degrees and go the same distance. You have just found the tip of the triangle!

```python=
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

![The Koch snowflake. Try removing the minus sign from the angle!](assets/koch.png){ width=290px }

There is a very strange thing about this snowflake. Every time we repeat the operation, the length of the border gets multiplied by \\(4/3\\). If we keep doing it forever, we'll have a snowflake which easily fits inside our picture but has an infinitely long border!

## Draw Mandelbrot-Set like a pro!

In the previous two examples we were telling our program exactly where to draw lines. Now let's give each pixel a complex number \\(c\\), start with another number \\(z=0\\), and keep doing this:

\\[z \leftarrow z^2+c\\]

Try it with \\(c=-1\\). You will keep going from 0 to −1 and back to 0 for the rest of your life! Now try 1. You'll get 1, 2, 5, 26, 677 and etc. The set of all the \\(c\\)s for which our poor \\(z\\) doesn't run away to infinity is called the Mandelbrot set. It can be shown that as soon as the distance of \\(z\\) from the origin exceeds 2, we can give up on it.

```python=
def is_stable(c, max_iters):
    z = 0
    for i in range(max_iters):
        z = z ** 2 + c
        if abs(z) > 2:
            return i + 1
    return None

center_x = -0.1528
center_y = 1.0397
size = 0.000001
max_iters = 100

def color_of(x, y, width, height):
    step = size / width
    x = center_x + (x - width / 2) * step
    y = center_y - (y - height / 2) * step
    count = is_stable(x + y * 1j, max_iters)
    if count is None:
        return black
    return white * ((count % 20 + 1) / 20)

save_ppm(render(color_of), "mandelbrot.ppm")
```

![A very small neighborhood of a very strange complex number.](assets/mandelbrot.png){ width=350px }

The code allows you to draw arbitrary locations of the Mandelbrot set. Try `center_x = -0.5`, `center_y = 0` and `size = 3.5` to see where we were. I have repeated the shades of gray every 20 iterations to make the details more visible. Does a black pixel mean the respective number definitely belongs to the set? No! It only means we ran out of patience before it ran away!

## Images as signals

Remember the Fourier Transform in the previous chapter? There we were trying to inspect which sinusoids exist in a signal. The thing is, the transform can also be applied to images. You can think of a computer image as an array of 1D signals. Applying FFT on rows would tell you exactly how the rows can be decomposed into sinusoids. Here is the magic: you don’t need to stop here, after applying FFT on each row, do it again on each column. The result will help you analyze how a signal with a certain frequency varies among rows. An incredible fact is, it doesn't matter if you first apply FFT on rows and then on columns or the opposite, the result will be the same (Except for rounding errors).

Since FFTs are revertible, you can get the image back from its transformed version by applying inverse-FFT first on columns and then on the rows (Or the opposite, doesn't matter).

Copy `fft` and `ifft` from the previous chapter, along with `import cmath`. We can build two-dimensional `fft2` and `ifft2` using them like this:

```python=
from copy import deepcopy


def fft2(x, inv=False):
    res = deepcopy(x) # Better take a deepcopy to avoid overwrites
    
    func = ifft if inv else fft
    
    # FFT on rows
    for i in range(len(x)):
        res[i] = func(res[i])
    
    # FFT on columns
    for i in range(len(x[0])):
        col = [res[j][i] for j in range(len(x))]
        fft_col = func(col)
        for j in range(len(x)):
            res[j][i] = fft_col[j]

    return res

def ifft2(x):
    return fft2(x, True)
```

You can transform a picture to a 2D frequency spectrum using the `fft2` function, and reconstruct it using the `ifft2` function. Why does this matter? Well, it gives us another perspective on how we can manipulate images. Instead of directly manipulating the pixels of an image, you can first transform it to another "representation", change that instead, and then reconstruct it using the manipulated representation!

What is a high frequency in an image? Imagine a row of white pixels with only a single black pixel between every two consecutive ones. This is like the highest frequency square wave we can generate! Remember that in the full output of `fft` the highest frequencies were in the ***middle*** of the list. The very last element was the pair of element number 1. Let's remove all but a small number of the lowest frequencies in each direction and see what happens. We'll use a grayscale image so that each pixel is just a number, and make both dimensions powers of two:

```python=
def disks(x, y, width, height):
    dx, dy = x - width / 2, y - height / 2
    return white if dx**2 + dy**2 < 90**2 else black

original = render(disks, 512, 256)
image = [[col.r for col in row] for row in original]
fft_image = fft2(image)

for y in range(256):
    for x in range(512):
        if min(x, 512 - x) > 20 or min(y, 256 - y) > 10:
            fft_image[y][x] = 0

reconstructed_image = ifft2(fft_image)
result = [[white * v.real for v in row] for row in reconstructed_image]
save_ppm(original + result, "filtered.ppm")
```

![Before and after removing high frequencies. Look at the neighborhood of the border of the circle.](assets/filtered.png){ width=260px }

We still have a circle, but we lost the sharp edge and got some annoying little waves around it too. We have kept only \\(41\times21=861\\) complex numbers out of 131072. Did we just discover a compression algorithm for images? Well, if you save `result` in a PPM file, it'll take exactly as much space as `original`! You'll have to store those 861 numbers instead, and do the inverse transformation when you want to show the image.

## Gradients

Remember how we guessed the sample at position 5.5 of a sound? Now I have a color at the left side of my picture and another color at the right side of it. What color should I put in the middle? Let's do the same linear interpolation, this time for each of the 3 components separately:

```python=
def interpolate(a: Color, b: Color, x: float) -> Color:
    return Color(a.r + (b.r - a.r) * x,
                 a.g + (b.g - a.g) * x,
                 a.b + (b.b - a.b) * x)

def color_of(x, y, width, height):
    return interpolate(Color(0, 0, 0.3), Color(1, 0.8, 0),
                       x / (width - 1))

save_ppm(render(color_of, 800, 120), "gradient.ppm")
```

![The first pixel gets 0 as the coefficient of interpolation and the last one gets 1. That's why we subtracted 1 from the width!](assets/gradient.png){ width=360px }

## Adding the 4th dimension!

Now that you know how computer images are made, generating videos is not going to be much harder! Let's go back to our imaginary Moon and move the second circle a little bit before taking each picture:

```python=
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
ffmpeg -framerate 10 -i out%d.ppm -c:v libx264 -crf 25 \
-vf "scale=500:500,format=yuv420p" -movflags +faststart output.mp4
```

Based on the command above, FFmpeg will look for PPM files named `out0.ppm`, `out1.ppm` and etc for you, and will then connect them together as a 10 frame-per-second video with the specified encoding/format. You can change the parameters as you wish.

## Ray Tracing

3D computer rendering is probably the most complicated and interesting way a computer
can stimulate our vision. Our perception has evolved in a way that lets us understand our 3-dimensional
world. Being able to generate arbitrary 3D looking images with a computer brings
us infinite possibilities. Nowadays people are trying to immerse themselves into virtual worlds
by putting computer screens showing photorealistic images really close to their eyes.
There are many methods and algorithms by which we can generate 3D computer images, we are going to
implement two of the most important ones in this book. With one of those methods it'll be very
easy for us to simulate reflections, while the other method can be fast enough to generate
images in real-time, making it perfect for 3D games. (Not with our Python implementation though!)

Surprisingly (Or obviously for some!), the rendering algorithm that gives you real-looking
outputs is much simpler to implement, so let's dive in!

Ray-Tracing, as its name suggests, is an algorithm, inspired by the science of physics, that
tries to generate 3D scenes by predicting and tracking the way photons move in imaginary
3D environments. Since there are an insane number of photons coming out of a light source,
it might seem infeasible to generate images with this method. But the fact is, most of
the photons coming out of a light source end up somewhere where they don't have any impact on
our final image (They do not reach our imaginary eyes). We only care about those photons
that reach our virtual eye/camera. Given this fact we can get clever and do this simulation
in a much more efficient way! We just need to go backwards. We will generate rays from our
virtual eye and see if we can find a path back to a light source! This is the core idea behind the
Ray-Tracing algorithm!

The Ray-Tracing algorithm for generating 3D computer images is all about tracing 
the route a photon goes through when reaching our eyes. You can assume that photons 
are like particles that are emitted from light sources, as if a lamp is shooting out
a lot of ultra tiny balls. When they hit an object, some of them get absorbed and some of
them bounce off the object. Remember how a blue object is more generous with the bluish
ones? Finally some of them reach our eyes, letting us see the world around us. Since in
our imaginary world they travel on straight lines between objects, we can study their behavior
with mathematical vectors. Since we live in a 3D world, the movements of our photons
can be analyzed using 3D vectors. A 3D vector is nothing but a tuple of 3 floating-point
numbers. A 3D vector can be used for storing the position or direction of a photon.


```python=
class Vec3D:
    def __init__(self, x, y, z):
        self.x = x
        self.y = y
        self.z = z
```

The most basic operations that can be performed on two vectors are addition and subtraction. We can implement them by overriding the `__add__` and `__sub__` magic methods. Whenever you see `# ...`, keep the previous contents of the class and add the following methods to it:

```python=
class Vec3D:
    # ...

    def __add__(self, other):
        return Vec3D(self.x + other.x, self.y + other.y,
                     self.z + other.z)
    
    def __neg__(self):
        return Vec3D(-self.x, -self.y, -self.z)
    
    def __sub__(self, other):
        return self + (-other)
```

Besides addition/subtraction, there are two very special and interesting operations that can be done on 3D vectors:

1. Dot-product: Calculates how aligned the vectors are. The dot-product of two vectors of fixed lengths
   is at its maximum when both vectors are pointing in the same direction. The dot-product
   of two vectors is a scalar value, which can be calculated in two ways:
   * \\(\vec{A}\cdot\vec{B} = A_x B_x + A_y B_y + A_z B_z\\)
   * \\(\vec{A}\cdot\vec{B} = |\vec{A}|\,|\vec{B}|\cos(\theta)\\)
2. Cross-product: Calculates how perpendicular two vectors are. The length of the cross-product
   of two vectors of fixed lengths is at its maximum when the vectors are perpendicular to each other. The
   result of a cross-product is a vector perpendicular to both vectors, and its length
   is equal to the product of the lengths of the vectors multiplied by the sine of their angle.
   Assuming the cross-product of \\(\vec{A}\\) and \\(\vec{B}\\) is \\(\vec{C}\\), the elements of \\(\vec{C}\\)
   can be calculated with the following formula:

   * \\(C_x = A_y.B_z - A_z.B_y\\)
   * \\(C_y = A_z.B_x - A_x.B_z\\)
   * \\(C_z = A_x.B_y - A_y.B_x\\)

   Alternatively, you can calculate the length of a cross-product using this formula:
   * \\(|\vec{C}| = |\vec{A}|\,|\vec{B}|\sin(\theta)\\)

Let's go ahead and implement these operations as methods on our `Vec3D` class:

```python=
class Vec3D:
    # ...

    def dot(self, other):
        return self.x * other.x + self.y * other.y + self.z * other.z

    def cross(self, other):
        return Vec3D(
            self.y * other.z - self.z * other.y,
            self.z * other.x - self.x * other.z,
            self.x * other.y - self.y * other.x,
        )
```

Reminding you of high-school math, a 2D vector's length could be calculated by summing the square
of vector elements and taking its root, the length of a 3D vector can also be calculated using a
similar approach:

\\(|\vec{A}|=\sqrt{A_x^2 + A_y^2 + A_z^2}\\)

Alternatively, we can calculate the length of a vector by taking the square root of the vector, 
dotted with itself:

\\(|\vec{A}|=\sqrt{\vec{A}.\vec{A}}\\)

```python=
class Vec3D:
    # ...

    def length(self):
        return math.sqrt(self.dot(self))
```

Another useful operation is multiplication of a vector by a scalar. We are going to override the
multiplication operator in order to have this operation in our `Vec3D` class:

```python=
class Vec3D:
    # ...

    def __mul__(self, other):
        return Vec3D(
            self.x * other,
            self.y * other,
            self.z * other,
        )
```

The normalized version of a non-zero vector \\(\vec{A}\\) is defined as a vector with length \\(1\\) that has the same direction
as vector \\(\vec{A}\\). Based on the definition, we can calculate the normalized vector by dividing the
elements of the vector by the length of the vector:

\\(norm(\vec{A})=\frac{\vec{A}}{|\vec{A}|}\\)

```python=
class Vec3D:
    # ...

    def norm(self):
        length = self.length()
        if length == 0:
            raise ValueError("Which direction?!")
        len_inv = 1 / length
        return self * len_inv
```

Notice that by calculating the inverse of the length and multiplying the vector by it, we only had to do one division instead of three!

![Shooting rays from an imaginary eye. Some of them don't hit anything!](assets/rtc.png){ width=255px }

Assuming our imaginary eye is located at \\(\vec{E}\\), looking at an object at
\\(\vec{T}\\), let's put a square plane in front of the eye, with its center
\\(\vec{C}\\) one unit away from the eye. Obviously, the direction of
\\(\vec{EC}\\) should be the same as the direction of \\(\vec{ET}\\). Since the size of \\(\vec{EC}\\) should be 1, we may
conclude that \\(\vec{EC}\\) is the normalized version of \\(\vec{ET}\\).

Now, assuming we have the position of the left-down corner of this plane (\\(\vec{LD}\\)), and we 
want to render a \\(W \times H\\) resolution image, we may loop through each of the pixels on the 
image and calculate the corresponding 3D point located on the 3D plane (Let's name it 
\\(\vec{P_{ij}}\\)), in order to calculate the ray that starts from \\(E\\) and goes in the direction
of \\(\vec{EP_{ij}}\\). Let's call the vectors going from the bottom-left corner to the right and to the top of our plane \\(\vec{R}\\) and \\(\vec{U}\\):

\\[\vec{P_{ij}}=\vec{LD}+\frac{i+0.5}{W}\vec{R}+\left(1-\frac{j+0.5}{H}\right)\vec{U}\\]

Why did I add 0.5? I want the ray to go through the center of the pixel, not its corner. And remember that we stored the ***top*** row of the picture first, so when \\(j\\) is zero we have to go almost all the way up! Let's hold the position and direction of a ray in a separate `Ray` class. We'll always give it a normalized direction:

```python=
class Ray:
    def __init__(self, pos, dir):
        self.pos = pos
        self.dir = dir
```

The rays we are generating are going to propagate through an `Environment` and hit objects. Let's assume an `Environment` is made of objects and light-sources. The `Environment` class is going to have a `trace_ray` function, which accepts a ray as input, and will return the corresponding color as its output.

```python=
class Environment:
    def __init__(self, objs, lights):
        self.objs = objs
        self.lights = lights
    
    def trace_ray(self, ray: Ray):
        return black
```

So far we have a very useless universe. No matter where you look, you see nothing! We can use the PPM image generator we developed in the previous sections in order to calculate a ray-traced scene. We just need to reimplement the `color_of` function to calculate each pixel according to the environment:

```python=
env = Environment([], [])

def color_of(x, y, width, height):
    p = ld + r * ((x + 0.5) / width)
    p = p + u * (1 - (y + 0.5) / height)
    direction = (p - e).norm()
    ray = Ray(e, direction)
    return env.trace_ray(ray)
```

We just saw that we can calculate the initial rays coming out of an imaginary eye if we have the vectors \\(\vec{LD}\\), \\(\vec{U}\\) and \\(\vec{R}\\), but how can we calculate the vectors themselves?

Assuming our imaginary eye is located at \\(\vec{E}\\) and the target object it is looking at is located at \\(\vec{T}\\), the direction of the eye would be \\(norm(\vec{T} - \vec{E})\\). Adding this vector to \\(\vec{E}\\), we'll have a new point that is 1 unit away from the eye: \\(\vec{C} = \vec{E} + norm(\vec{T} - \vec{E})\\).

The point \\(\vec{C}\\) can be considered as the center of the square plane that we are going to pass our rays through.

Now, remember the definition of cross product: it's a vector that is perpendicular to both input vectors. Let's calculate the cross-product of \\(\vec{EC}\\) and a vector that is pointing up \\((0,1,0)\\) to see what happens. The result will be a vector that is perpendicular to both \\(\vec{EC}\\) and the up vector. It'll be pointing to the right of the camera plane (Read about the right-hand rule). Let's normalize the result and call it \\(\vec{R}\\). Now calculate the cross-product of \\(\vec{R}\\) with \\(\vec{EC}\\), and you will get another vector that is pointing to the top of the camera plane, it's \\(\vec{U}\\)!

Both of the \\(\vec{R}\\) and \\(\vec{U}\\) vectors will be of size 1. In case we want the size of the camera plane's edges to be 1, we can calculate the bottom-left corner as \\(\vec{LD} = \vec{C} - \frac{\vec{U}}{2} - \frac{\vec{R}}{2}\\).

Finally, the resulting camera plane will be a unit square that is 1 unit away from \\(\vec{E}\\), facing the target object at \\(\vec{T}\\).

The vectors are visualized below, but it's better to experiment with those vectors yourself. Just don't look straight up or down for now. What will happen to our first cross-product in that case?

![Calculation of eye-generated rays for a very high resolution picture of 6 by 6 pixels!](assets/eye.png){ width=255px }

Given the calculations described above, here is the final code calculating everything:

```python=
e = Vec3D(0, 50, 0)  # Eye/Camera
t = Vec3D(0, 0, 100)  # Target

ec = (t - e).norm()

c = e + ec  # Center of camera plane
r = ec.cross(Vec3D(0, 1, 0)).norm()
u = r.cross(ec).norm()
ld = c - r * 0.5 - u * 0.5 # Left-bottom of the plane
```

We are ready to discuss the implementation of the `trace_ray` function! Let's start with a very simple one: we would like to check if the ray intersects with a sphere. If it does, we would like to return the red color, otherwise black. Since spheres are not the only kind of objects we are going to draw in our ray tracer, it's good to implement things in an object-oriented way already. We'll have a base class `Shape` with three functions:

1. The `intersects` function will accept a `Ray` and either return the distance to the first intersection point or `None` (If the ray doesn't intersect with the object).
2. The `color_of` function will accept a point on the object (As a `Vec3D`) and return the color of the given point on the object.
3. `norm_at` will give us a unit vector perpendicular to the surface at that point. We'll find a use case for this one when we get to lighting!

```python=
class Shape:
    def intersects(self, ray: Ray):
        raise NotImplementedError()

    def color_of(self, pos: Vec3D):
        raise NotImplementedError()

    def norm_at(self, pos: Vec3D):
        raise NotImplementedError()
```

Imagine you are walking on a straight line and I put a ball somewhere near your path. What's the closest you'll ever get to the center of the ball? Drop a perpendicular from the center to the line. The distance from your starting point to the foot of this perpendicular (With a minus sign if it's behind you) can be calculated using a simple dot-product, `tca` in the code below. Now you have a right triangle, so you can calculate the length of the perpendicular too!

If that length is smaller than the radius, you'll hit the ball twice, once on your way in and once on your way out. By the way, what if you started your journey ***inside*** the ball?

```python=
class Sphere(Shape):
    def __init__(self, pos: Vec3D, radius, color):
        self.pos = pos
        self.radius = radius
        self.color = color

    def color_of(self, pos):
        return self.color

    def norm_at(self, pos):
        return (pos - self.pos).norm()

    def intersects(self, ray: Ray):
        delta = self.pos - ray.pos
        tca = delta.dot(ray.dir)
        d2 = delta.dot(delta) - tca * tca
        if d2 > self.radius**2:
            return None
        thc = math.sqrt(self.radius**2 - d2)
        for dist in [tca - thc, tca + thc]:
            if dist > 0:
                return dist
        return None
```

Now we can start seeing the sphere! Replace the `trace_ray` method of `Environment` with this one. Just in case we later decide to put more than one object in our universe, let's find the closest one:

```python=
class Environment:
    # ...

    def nearest_hit(self, ray):
        nearest = None
        nearest_dist = float("inf")
        for obj in self.objs:
            dist = obj.intersects(ray)
            if dist is not None and 0 < dist < nearest_dist:
                nearest = obj
                nearest_dist = dist
        return nearest, nearest_dist

    def trace_ray(self, ray):
        obj, dist = self.nearest_hit(ray)
        if obj is None:
            return black
        return obj.color_of(ray.pos + ray.dir * dist)


sphere = Sphere(Vec3D(0, 0, 100), 23, Color(1, 0, 0))
env = Environment([sphere], [])
save_ppm(render(color_of), "skewed.ppm")
```

If you render the sphere on an 800x600 image, you'll see that the sphere looks a bit skewed. That's because the imaginary camera plane we calculated is a unit square, but the aspect ratio of the final image (In this case, 4/3) does not match the aspect ratio of the camera plane. In order to solve this, you may just apply the ratio difference to the \\(\vec{R}\\) vector. Don't forget to recalculate the bottom-left corner too!

```python=
ASPECT_RATIO = WIDTH / HEIGHT
r = ec.cross(Vec3D(0, 1, 0)).norm() * ASPECT_RATIO
ld = c - r * 0.5 - u * 0.5
save_ppm(render(color_of), "sphere.ppm")
```

![Before and after fixing the aspect ratio. After all this trouble, we have managed to draw a circle again!](assets/aspect.png){ width=430px }

## The checkerboard plane!

We just rendered a 3D sphere, but the result is not impressive, since it just looks like a 2D circle. Let's put it on a checkerboard. First we need a plane. Remember the equation of a line? We can also describe a plane with a very simple equation: \\(\vec{P}\cdot\vec{N}+b=0\\), where \\(\vec{N}\\) is perpendicular to the plane. E.g. if \\(\vec{N}=(0,1,0)\\) and \\(b=23\\), then all points with \\(y=-23\\) are on our plane. Which is very convenient since that's exactly where the bottom of our ball is!

Substitute `ray.pos + ray.dir * t` for \\(\vec{P}\\) and solve for \\(t\\). Now how do we figure out the color? Divide the x and z coordinates by the size of a tile, round down and add up the results. Moving to a neighboring tile will turn an even number into an odd one and vice versa.

```python=
class Checkerboard(Shape):
    def __init__(self, normal, intercept, col1, col2, size):
        self.normal = normal
        self.intercept = intercept
        self.col1 = col1
        self.col2 = col2
        self.size = size

    def norm_at(self, pos):
        return self.normal

    def color_of(self, pos):
        x = math.floor(pos.x / self.size)
        z = math.floor(pos.z / self.size)
        if (x + z) % 2:
            return self.col1
        else:
            return self.col2

    def intersects(self, ray: Ray):
        div = ray.dir.dot(self.normal)
        if div == 0:  # Plane and ray are parallel!
            return None
        t = -(ray.pos.dot(self.normal) + self.intercept) / div
        if t > 0:
            return t
        else:
            return None


floor = Checkerboard(Vec3D(0, 1, 0), 23, white, white * 0.25, 16)
objects = [sphere, floor]
env = Environment(objects, [])
save_ppm(render(color_of), "checker.ppm")
```

![How many tiles did we put in our scene? An infinite number of them!](assets/checker.png){ width=320px }

## Lighting

After adding the checkerboard plane, you can start to see the 3D-ness of the outputs, but the results are far from being natural yet. The most obvious reason that the outputs look ugly is that we don't have lighting yet. Every point of every object looks as lit as all other points. That's why the sphere we rendered doesn't look much different from a simple 2D circle. In this section, we are going to apply a few types of light sources to our scenes.

Just like how we abstracted away `Shape`s, we can also define a base class for every `Light` we are going to implement like this:

```python=
class Light:
    def apply(self, env, ray, point, norm):
        raise NotImplementedError()
```

The `apply` function accepts a few different arguments that may come in handy when calculating the light intensity at a point. Not all kinds of light sources are going to need all of them. For example, we may have `AmbientLight`s, which will just add a constant amount of light to every point in the scene:

```python=
class AmbientLight(Light):
    def __init__(self, col: Color):
        self.col = col
    
    def apply(self, env, ray, point, norm):
        return self.col
```

***Point lights***

Point lights are light sources that emit light in all directions from a fixed point. Before implementing a point light, it's important to understand the ***Lambertian Reflectance*** model. Imagine shining a flashlight on a piece of paper. Now tilt the paper. The same amount of light has to cover a larger area! For a perfectly diffuse surface, we'll multiply the incoming light by the cosine of the angle between the normal at that point and the vector looking from that point towards the light source. We'll ignore the effect of distance on the intensity of our light for now.

![The more aligned the normal vector and the vector towards the light source are, the brighter the point gets.](assets/lambertian.png){ width=365px }

So how do we find \\(\cos(\theta)\\)? Since dot-products have the cosine factor in them, we can use the dot-product of the two normalized vectors! If we get a negative number, the light is on the other side of the surface.

```python=
class PointLight(Light):
    def __init__(self, pos: Vec3D, col: Color):
        self.pos = pos
        self.col = col

    def apply(self, env, ray, point, norm):
        direction = (self.pos - point).norm()
        intensity = max(norm.dot(direction), 0)
        return self.col * intensity
```


## The power of recursion

What if the light coming from a point light is blocked by a second object? Then we should have a shadow. Well, we have already implemented a function that tells us what we see when we look in a certain direction. What prevents us from putting our eye on the checkerboard and looking at the lamp?!

```python=
EPSILON = 0.0001

class PointLight(Light):
    # ...

    def apply(self, env, ray, point, norm):
        delta = self.pos - point
        direction = delta.norm()
        intensity = max(norm.dot(direction), 0)
        if intensity == 0:
            return black
        ray_to_light = Ray(point + direction * EPSILON, direction)
        obj, dist = env.nearest_hit(ray_to_light)
        if dist < delta.length() - EPSILON:
            return black
        return self.col * intensity
```

That `EPSILON` is a very dirty hack! Due to the limited precision of our floating point numbers, we might have put our eye a little bit ***inside*** the checkerboard. Now no matter where the lamp is, all we'll see is the checkerboard itself! We move the starting point a very small distance towards the lamp to avoid this. Also, if there is an object ***behind*** the lamp, it has absolutely nothing to do with our shadow.

Now, what if the surface is a mirror? Remember the paths we didn't bother tracing when we were simulating the echo of our voice? Let's trace a few of them this time! Imagine drawing an arrow from the point of intersection back towards your eye. The part of the arrow pointing along the normal has a length of `norm.dot(towards_eye)`. Keep this part, and negate the rest. You'll get the direction we have to look in to see what's reflected in the mirror!

```python=
class Vec3D:
    # ...

    def reflect(self, towards_eye):
        along = self * self.dot(towards_eye)
        rest = towards_eye - along
        return along - rest
```

`self` is the unit normal here. Now the only problem is to calculate the color of a ray starting at a point and going in a given direction. Wait a minute! Isn't that the very same problem we are trying to solve in `trace_ray`?! Replace its implementation in `Environment`:

```python=
class Environment:
    # ...

    def trace_ray(self, ray, depth=0):
        nearest, nearest_dist = self.nearest_hit(ray)

        if nearest:
            isect_point = ray.pos + ray.dir * nearest_dist
            norm = nearest.norm_at(isect_point)
            l = Color(0, 0, 0)

            for light in self.lights:
                l += light.apply(self, ray, isect_point, norm)

            col = nearest.color_of(isect_point) * l

            if depth < 3:
                refl_dir = norm.reflect(-ray.dir).norm()
                start = isect_point + refl_dir * EPSILON
                reflected = Ray(start, refl_dir)
                refl_col = self.trace_ray(reflected, depth + 1)
            else:
                refl_col = black

            return col * 0.8 + refl_col * 0.2
        else:
            return black


lamp = PointLight(Vec3D(45, 70, 40), white * 0.8)
ambient = AmbientLight(white * 0.2)
env = Environment(objects, [ambient, lamp])
texture = render(color_of)  # Keep the picture for later!
save_ppm(texture, "reflection.ppm")
```

![Look at the bottom of the ball. We didn't put a single tile on the ball itself!](assets/reflection.png){ width=370px }

I assumed all of our objects are 20% mirror, including the checkerboard itself. What do you think will happen if I put two mirrors in front of each other and remove the `depth < 3` condition?!

## Monte-Carlo method

Although the outputs you are getting from your ray-tracer are already amazing, we still can't claim that they look photo-realistic, and an important reason is that in reality, light that is not even heading towards your object may still have some effect on it. Turn on a lamp in your room and point it at the ceiling. Can you still read this book? Also, how many lamps have you seen in your life that have absolutely no size?!

Since we can't take an infinite number of paths into account, a solution might simply be to sample a lot of random ones and take an average of their contributions. This is also known as the Monte Carlo method.

Let's explore the Monte Carlo approximation in a simpler example: approximating the number \\(\pi\\) by shooting a lot of random points inside a square, and counting how many of them are inside a circle. If the random points we are generating are uniformly distributed, about \\(\frac{\pi}{4}\\) of them are going to be inside the circle (Let's assume we have a square with width \\(2\\), and a circle with radius 1 inside it. The area of the circle would be \\(1^2\pi=\pi\\) and the area of the square would be \\(2 \times 2=4\\), so the circle would be taking \\(\frac{\pi}{4}\\) of the area of the square).

```python=
import random
import math


def is_in_circle(x, y):
    return math.sqrt(x**2 + y**2) <= 1


# Random number between (-1, 1)
def rand():
    return random.random() * 2 - 1


cnt = 0
total = 10000000
for _ in range(total):
    x, y = (rand(), rand())
    if is_in_circle(x, y):
        cnt += 1

print(cnt / total * 4)
```

This will output a number very close to \\(\pi\\).

What would the Monte Carlo approximation mean in the context of ray tracing? Imagine we are calculating the light intensity of a point on a plane. In our current ray-tracer, what we are doing is casting a ray directly from that point to the light source. Now imagine the lamp is a large square on the ceiling. How much of that square can I see from where I'm standing? Just like what we did with the circle, let's pick a few random points on that square and see how many of them are visible!

```python=
class SquareLight(PointLight):
    def apply(self, env, ray, point, norm):
        result = black
        count = 12
        for i in range(count):
            offset = Vec3D(rand() * 25, 0, rand() * 25)
            light = PointLight(self.pos + offset, self.col)
            sample = light.apply(env, ray, point, norm)
            result += sample * (1 / count)
        return result


random.seed(42)
square = SquareLight(lamp.pos, lamp.col)
env = Environment(objects, [ambient, square])
save_ppm(render(color_of, 480, 360), "soft.ppm")
```

![Look at the edge of the shadow. We have managed to make it softer and dirtier at the same time!](assets/soft.png){ width=255px }

Try increasing `count` and see what happens to the dirt. We are still only averaging direct contributions of our imaginary point lights. And by the way, why didn't I divide `result` by `count` ***after*** the loop? Remember what we did to numbers bigger than 1 in the constructor of `Color`?

## Beyond spheres

What if I wanted to render a teapot? How many spheres do I need to put beside each other to make something that looks like the handle of a teapot?! A very popular way of describing a 3D object is to cover its surface with a bunch of tiny triangles. Such a collection of triangles is known as a ***triangle mesh***.

Fortunately we already know how to intersect a ray with a plane. Given three corners of a triangle, `a`, `b` and `c`, how do we get a vector perpendicular to its plane? Take the cross-product of two of its sides! Now there is only one little problem left, our plane extends to infinity in all directions, but our triangle doesn't!

Imagine walking on the sides of a triangle, starting from A, going to B, then C and back to A. If I stand somewhere inside the triangle, I'll always be on the same side of you, e.g. on your left. If I'm outside the triangle, at least once during your journey I'll be on the other side. Now take the cross-product of the vector pointing from A to B and the vector pointing from A to me. If I go to the other side of the line, the direction of that cross-product will reverse! We can check its direction by taking a dot-product with the normal we just calculated:

```python=
class Triangle(Shape):
    def __init__(self, a, b, c, color):
        self.points = [a, b, c]
        self.normal = (b - a).cross(c - a).norm()
        self.color = color

    def color_of(self, pos):
        return self.color

    def norm_at(self, pos):
        return self.normal

    def intersects(self, ray):
        a, b, c = self.points
        div = ray.dir.dot(self.normal)
        if div == 0:
            return None
        t = (a - ray.pos).dot(self.normal) / div
        if t <= 0:
            return None
        p = ray.pos + ray.dir * t
        for start, end in [(a, b), (b, c), (c, a)]:
            cross = (end - start).cross(p - start)
            if cross.dot(self.normal) < 0:
                return None
        return t
```

Now imagine the teapot is made of a million triangles. We have to ask every single one of them if it intersects with our ray or not. Even for a pixel where you won't see a single part of the teapot! Here is a very stupid optimization: put the whole teapot inside an imaginary sphere. If the ray doesn't even hit the sphere, how the hell is it going to hit the teapot?!

Why stop there? Put the triangles of the handle in another sphere, and the rest of the triangles in yet another one. We can keep dividing the list of triangles into two smaller lists and put each one inside its own sphere. This structure is known as a Bounding Volume Hierarchy (BVH). Since we have no idea which triangles make up the handle, we'll simply sort the triangles according to the x coordinates of their centers and split the list in half. Here is a version of our `Environment` specialized for triangles:

```python=
class MeshEnvironment(Environment):
    def __init__(self, triangles, lights):
        super().__init__(triangles, lights)
        points = [p for tri in triangles for p in tri.points]
        center = Vec3D(0, 0, 0)
        for p in points:
            center += p
        center = center * (1 / len(points))
        radius = max((p - center).length() for p in points)
        self.bound = Sphere(center, radius + EPSILON, black)

        if len(triangles) > 2:
            def center_x(tri):
                return sum(p.x for p in tri.points) / 3

            ordered = sorted(triangles, key=center_x)
            mid = len(ordered) // 2
            self.left = MeshEnvironment(ordered[:mid], lights)
            self.right = MeshEnvironment(ordered[mid:], lights)

    def nearest_hit(self, ray):
        if self.bound.intersects(ray) is None:
            return None, float("inf")
        if len(self.objs) <= 2:
            return super().nearest_hit(ray)
        a = self.left.nearest_hit(ray)
        b = self.right.nearest_hit(ray)
        return a if a[1] <= b[1] else b
```

We didn't even have to change `trace_ray`! We'll try this with a much more complicated object than a teapot, a cube, as soon as we have a function that can generate its triangles for us!

## Rasterization

Rasterization is another effective technique in rendering 3D scenes and it can be much faster than ray tracing. It is a very popular technique in real-time rendering applications (E.g. video games). You don't have much time to render the next frame in a game! (Although, games are using ray tracing in some parts nowadays, as our hardware becomes faster.)

In the rasterization algorithm, instead of emitting a ray and finding the object that it intersects with and calculating its color, we will try to map the 3D points of an object into 2D points on your computer screen through a mathematical formula. In other words, when rendering each frame, we loop through the objects in our scene, and the 3D points that describe those objects, and we apply a function which converts a triplet \\((x, y, z)\\) to a pair of floats \\((x,y)\\). We then fill those pixels on the screen!

Since it is impractical to represent a 3D object by all its points (A 3D object is made of an infinite number of points), we can use the triangle meshes we just discussed. Looping through the triangles of an object, using the same 3D-to-2D point conversion formula, we can convert a 3D triangle to a 2D one. We just have to apply the function to all three 3D vertices of the triangle in order to get the respective 2D ones.

Filling a 2D triangle on an image is a straightforward process. Before getting into the more complicated parts, let's first draw a triangle on a PPM image, given the 2D positions of its vertices. We already have `Vec2D`. Let's create another class named `Triangle2D` for storing three `Vec2D`s. Our PPM triangle renderer should accept a `Triangle2D` and fill the pixels within that triangle.

```python=
class Triangle2D:
    def __init__(self, a: Vec2D, b: Vec2D, c: Vec2D):
        self.a = a
        self.b = b
        self.c = c
```

Remember the three cross-products we calculated to see if a point is inside a triangle? If you put a zero in the z component of all those points, only the z component of the cross-product will survive. Let's call it `side`. Its sign will tell us which side of a line we are on. Now if you happened to give me the vertices in the reverse order, all the signs will be reversed! So I'll divide each result by the one I get for the opposite corner of the triangle.

```python=
def side(a, b, p):
    return ((b.x - a.x) * (p.y - a.y)
            - (b.y - a.y) * (p.x - a.x))

def pixels(tri, width, height):
    a, b, c = tri.a, tri.b, tri.c
    area = side(a, b, c)
    if area == 0:
        return
    left = max(0, math.floor(min(a.x, b.x, c.x)))
    right = min(width, math.ceil(max(a.x, b.x, c.x)))
    top = max(0, math.floor(min(a.y, b.y, c.y)))
    bottom = min(height, math.ceil(max(a.y, b.y, c.y)))
    for y in range(top, bottom):
        for x in range(left, right):
            p = Vec2D(x + 0.5, y + 0.5)
            u = side(b, c, p) / area
            v = side(c, a, p) / area
            w = side(a, b, p) / area
            if min(u, v, w) >= 0:
                yield x, y, u, v, w


rows = paper(400, 300)
tri = Triangle2D(Vec2D(30, 30), Vec2D(370, 175), Vec2D(70, 265))
for x, y, u, v, w in pixels(tri, 400, 300):
    rows[y][x] = Color(0.1, 0.4, 0.8)
save_ppm(rows, "filled.ppm")
```

![A triangle filled with a single color. We didn't even have to visit the pixels outside the rectangle containing our triangle.](assets/filled.png){ width=175px }

Why did I bother returning `u`, `v` and `w` too? Well, you can get a much more interesting image if you replace `Color(0.1, 0.4, 0.8)` with `Color(u, v, w)`. Try it! We'll get back to these numbers at the end of the chapter.

## Matrices, programmable math objects!

When doing ray tracing, we knew exactly where our imaginary eye/camera was, but so far in the rasterization algorithm we haven't even talked about a camera! Let's assume that the eye is placed at the origin \\((0,0,0)\\), looking in the direction of the negative z axis. So, how could we move in this 3D scene and see it from different perspectives? The solution is a bit different compared to what we were doing in a ray tracer. Here, instead of moving/rotating the camera around the world, we move/rotate all of the objects in that world, in order to make it feel like the camera is placed in a different location! Since we are working with 3D points, before passing the points to the rendering function, we have to apply a ***transformation*** function to put the point in a different location.

These transformations are done through matrices! There are matrices that apply certain geometric changes when multiplied by vectors.

Assuming our points are represented by 4D vectors where the last element is 1, we can invent a matrix that can move a point by adding an offset vector to it when multiplied by the original vector. This matrix is known as a ***translation*** matrix. Assuming we want to move our vector \\((x, y, z)\\) by \\((T_x, T_y, T_z)\\), the translation matrix works as follows:

\\[\begin{bmatrix} 1 & 0 & 0 & T_x \\\\ 0 & 1 & 0 & T_y \\\\ 0 & 0 & 1 & T_z \\\\ 0 & 0 & 0 & 1 \end{bmatrix} \times \begin{bmatrix} x \\\\ y \\\\ z \\\\ 1 \end{bmatrix} = \begin{bmatrix} x + T_x \\\\ y + T_y \\\\ z + T_z \\\\ 1 \end{bmatrix}\\]

Why did we add a fourth element? Try moving the point \\((0,0,0)\\) by multiplying it by any 3 by 3 matrix you can think of. Good luck!

Nothing explains the concept better than a piece of code. Since all of the transformation matrices we use in this section are 4 by 4 matrices, let's define a `Matrix4x4` class for this use and add methods for creating different transformation matrices:

```python=
class Matrix4x4:
    def __init__(self, rows):
        self.rows = rows

    @staticmethod
    def translate(offset: Vec3D):
        return Matrix4x4([
            [1, 0, 0, offset.x],
            [0, 1, 0, offset.y],
            [0, 0, 1, offset.z],
            [0, 0, 0, 1]
        ])

    def apply(self, vec: Vec3D):
        values = [vec.x, vec.y, vec.z, 1]
        result = []
        for row in self.rows:
            result.append(sum(row[i] * values[i] for i in range(4)))
        return result

    def __mul__(self, other):
        rows = []
        for i in range(4):
            row = []
            for j in range(4):
                v = 0
                for k in range(4):
                    v += self.rows[i][k] * other.rows[k][j]
                row.append(v)
            rows.append(row)
        return Matrix4x4(rows)
```

Now, here is an interesting fact about transformation matrices: because of the *Associative Property of Multiplication* of matrices (\\(A \times (B \times C)=(A \times B) \times C\\)), they can be combined with each other, resulting in new 4x4 transformation matrices that behave as if each matrix is applied to the vector one after the other. This literally means that you can compress as many transformation matrices as you want into a single matrix. As an example, if you multiply two translation matrices which move a point by \\((T_{x_1},T_{y_1},T_{z_1})\\) and \\((T_{x_2},T_{y_2},T_{z_2})\\) respectively, you will get a new translation matrix that moves a point by \\((T_{x_1} + T_{x_2},T_{y_1} + T_{y_2},T_{z_1} + T_{z_2})\\).

Transformation matrices are not limited to moving points by an offset. There are transformation matrices for rotating objects around different axes too!

\\[R_x(\theta) = \begin{bmatrix}
1 & 0 & 0 & 0 \\\\
0 & \cos(\theta) & -\sin(\theta) & 0 \\\\
0 & \sin(\theta) & \cos(\theta) & 0 \\\\
0 & 0 & 0 & 1
\end{bmatrix}\\]

\\[R_y(\theta) = \begin{bmatrix}
\cos(\theta) & 0 & \sin(\theta) & 0 \\\\
0 & 1 & 0 & 0 \\\\
-\sin(\theta) & 0 & \cos(\theta) & 0 \\\\
0 & 0 & 0 & 1
\end{bmatrix}\\]

\\[R_z(\theta) = \begin{bmatrix}
\cos(\theta) & -\sin(\theta) & 0 & 0 \\\\
\sin(\theta) & \cos(\theta) & 0 & 0 \\\\
0 & 0 & 1 & 0 \\\\
0 & 0 & 0 & 1
\end{bmatrix}\\]

Let's implement all three at once. When rotating around the x axis, we leave x alone and rotate y and z. When rotating around y, we do the same thing to z and x and etc.

```python=
def rotate(axis, angle):
    a, b = {"x": (1, 2), "y": (2, 0), "z": (0, 1)}[axis]
    m = Matrix4x4.translate(Vec3D(0, 0, 0))
    m.rows[a][a] = m.rows[b][b] = math.cos(angle)
    m.rows[a][b] = -math.sin(angle)
    m.rows[b][a] = math.sin(angle)
    return m
```

By the way, if I move my chair a meter to the right and then rotate it around the center of the room, is it the same as first rotating it and ***then*** moving it a meter to the right? Don't confuse associativity with commutativity! In `A * B`, it's `B` that gets applied to our points first.

## Camera matrix

Recall that we move/rotate the world around us instead of placing a camera in an arbitrary position and orientation. There is a shortcut for transforming the world as if a camera at \\(\vec{P}\\) is looking at a target \\(\vec{T}\\), and its upper side is pointing roughly towards \\(\vec{U}\\). First let's move everything by \\(-\vec{P}\\), so that the eye ends up at the origin:

\\[M = \begin{bmatrix}
1 & 0 & 0 & -P_x \\\\
0 & 1 & 0 & -P_y \\\\
0 & 0 & 1 & -P_z \\\\
0 & 0 & 0 & 1
\end{bmatrix}\\]

Now calculate the very same vectors we used for generating rays in our ray tracer:

\\(F = normalize(T - P)\\)

\\(R = normalize(F \times U)\\)

\\(U' = R \times F\\)

Given a point, how far to the right of our eye is it? Take its dot-product with \\(R\\). How far up? Take its dot-product with \\(U'\\). Three dot-products, sounds like a matrix multiplication, right?! Notice the minus signs in the third row, since we want the points in front of us to have negative z coordinates.

\\[O = \begin{bmatrix}
R_x & R_y & R_z & 0 \\\\
U'_x & U'_y & U'_z & 0 \\\\
-F_x & -F_y & -F_z & 0 \\\\
0 & 0 & 0 & 1
\end{bmatrix}\\]

Then the look-at matrix \\(L\\) can be calculated as follows:

\\(L = O \times M\\)

```python=
def look_at(pos, target, up):
    f = (target - pos).norm()
    r = f.cross(up).norm()
    u = r.cross(f)
    orientation = Matrix4x4([
        [r.x, r.y, r.z, 0],
        [u.x, u.y, u.z, 0],
        [-f.x, -f.y, -f.z, 0],
        [0, 0, 0, 1]
    ])
    return orientation * Matrix4x4.translate(-pos)
```

## The magical matrix

Move a piece of paper twice as far away from your eye, and it will look half as wide. There is a magical transformation matrix, called the ***perspective*** transformation matrix, which helps us apply this effect:

\\[\begin{bmatrix}
\frac{1}{a\tan(FOV/2)} & 0 & 0 & 0 \\\\
0 & \frac{1}{\tan(FOV/2)} & 0 & 0 \\\\
0 & 0 & \frac{-(Z_{far} + Z_{near})}{Z_{far} - Z_{near}} & \frac{-2 Z_{far} Z_{near}}{Z_{far} - Z_{near}} \\\\
0 & 0 & -1 & 0
\end{bmatrix}\\]

Where \\(FOV\\) is the vertical field of view in radians, \\(a\\) is the aspect ratio (Your screen width divided by height), and \\(Z_{near}\\) and \\(Z_{far}\\) are the distances of the closest and farthest planes we want to see. You can actually figure out the first two rows yourself. Our camera plane is one unit away from our eye, so half of its height is \\(\tan(FOV/2)\\). What should we multiply that number by to get 1?

Assuming the output of this multiplication is \\((x,y,z,w)\\), look what ended up in \\(w\\). It's the distance along the viewing direction! Now divide the first three components by \\(w\\). For a visible point we'll get three numbers between \\(-1\\) and \\(1\\). We can map the first two to a point on a screen with resolution \\(W \times H\\):

\\[P=\left(W\frac{x/w+1}{2},H\frac{1-y/w}{2}\right)\\]

```python=
def perspective(fov, aspect, near, far):
    scale = 1 / math.tan(fov / 2)
    a = -(far + near) / (far - near)
    b = -2 * far * near / (far - near)
    return Matrix4x4([
        [scale / aspect, 0, 0, 0],
        [0, scale, 0, 0],
        [0, 0, a, b],
        [0, 0, -1, 0]
    ])

def project(matrix, p, width, height):
    x, y, z, w = matrix.apply(p)
    if w <= 0 or not -w <= z <= w:
        return None
    screen = Vec2D(width * (1 + x / w) / 2,
                   height * (1 - y / w) / 2)
    return screen, z / w, w
```

Why do I also return the other two numbers? Be patient!

## 3D Cube

With the tools we created in the previous sections, we are now able to render a simple 3D cube. Each side of a cube is a square, and therefore consists of two triangles. We will be coloring each side of the cube with a unique color, so that the sides are distinguishable from each other.

First, we will need a data structure for storing 3D shapes. Our data structure will be storing the 3D triangles making up that object. Let's create a Python class for this purpose and call it `Mesh`. Let's start with a simple cube-builder. Number the corners of one of the squares 0, 1, 2 and 3, going around the square. Now add 4 to each of those numbers to get the corresponding corner on the opposite side of the cube:

```python=
class Mesh:
    def __init__(self, trigs):
        self.trigs = trigs

    @staticmethod
    def cube(pos: Vec3D, size: Vec3D):
        x = Vec3D(size.x, 0, 0)
        y = Vec3D(0, size.y, 0)
        z = Vec3D(0, 0, size.z)
        corners = [pos, pos + x, pos + x + y, pos + y]
        corners += [p + z for p in corners]

        faces = [
            (4, 5, 6, 7, Color(1, 0.3, 0.1)),
            (1, 0, 3, 2, Color(0.1, 0.7, 0.4)),
            (0, 4, 7, 3, Color(0.7, 0.1, 0.6)),
            (5, 1, 2, 6, Color(0.1, 0.2, 0.5)),
            (7, 6, 2, 3, Color(1, 0.9, 0.4)),
            (0, 1, 5, 4, Color(0.5, 0.2, 0.1))
        ]
        trigs = []
        for i, j, k, l, color in faces:
            a, b, c, d = [corners[n] for n in (i, j, k, l)]
            trigs.append(Triangle(a, b, c, color))
            trigs.append(Triangle(a, c, d, color))
        return Mesh(trigs)


cube = Mesh.cube(Vec3D(-1, -1, -1), Vec3D(2, 2, 2))
```

Now, we can even give `cube.trigs` to our ray tracer. Let's do it before we forget about it! Check the order in which I have picked the corners of each face. What would happen to the lighting if I exchanged two corners of a triangle?

```python=
e = Vec3D(3, 2, 4)
t = Vec3D(0, 0, 0)
up = Vec3D(0, 1, 0)
ec = (t - e).norm()
r = ec.cross(up).norm()
u = r.cross(ec)
r = r * ASPECT_RATIO
ld = e + ec - r * 0.5 - u * 0.5
env = MeshEnvironment(cube.trigs, [ambient, lamp])
save_ppm(render(color_of, 400, 300), "traced.ppm")
```

Now let's throw away all of our lamps, rays and bounding spheres and just draw the triangles! If we apply our magical matrix to all the corners and draw all 12 triangles, what will we get? Well, it depends on the order in which we draw them! The last triangle may be on the back of our cube and we will happily paint it on top of all the other ones!

Remember the third number we got by dividing by `w`? This number tells us how deep into our picture a point is, −1 for the nearest plane and 1 for the farthest one. Let's keep another 2D array beside our picture, and whenever we want to put a pixel on the picture, put its depth in the same location in the other array. If the guy who was there before us was closer to the camera, we'll leave him alone. This other array is known as the ***Z-buffer***.

```python=
def rasterize(mesh, matrix, paint, width=800, height=600):
    rows = paper(width, height)
    depth = [[float("inf")] * width for _ in range(height)]
    for tri in mesh.trigs:
        corners = [project(matrix, p, width, height)
                   for p in tri.points]
        if None in corners:
            continue
        screen = Triangle2D(*[p[0] for p in corners])
        z = [p[1] for p in corners]
        distances = [p[2] for p in corners]
        for x, y, u, v, w in pixels(screen, width, height):
            d = u * z[0] + v * z[1] + w * z[2]
            if d < depth[y][x]:
                depth[y][x] = d
                rows[y][x] = paint(tri, [u, v, w], distances)
    return rows

def flat(tri, weights, distances):
    return tri.color


view = look_at(e, t, up)
projection = perspective(2 * math.atan(0.5), ASPECT_RATIO, 1, 50)
matrix = projection * view
save_ppm(rasterize(cube, matrix, flat), "cube.ppm")
```

![The same cube seen by the same eye. On the left we asked each pixel which triangle it saw, on the right we asked each triangle which pixels it covered!](assets/cubes.png){ width=475px }

Try `matrix * rotate("y", 0.3)` instead of `matrix`. By the way, we took a shortcut here. If even one corner of a triangle goes behind our near plane or beyond the far plane, we'll throw away the entire triangle. A better idea is to cut out only the part that we can't see. Fortunately our cube is entirely between the two planes.

## Barycentric coordinates

In the previous section, we saw how to draw a boring 3D cube with each side filled with a single color. Sometimes you'll want to use an image instead of a plain color on the sides of your object.

Putting image textures on a triangle is a straightforward process: when drawing the 2D triangle, for each of the pixels you are putting on the screen, you must somehow calculate the respective location on an image that the color should be fetched from.

Remember `u`, `v` and `w`? What does `side(a, b, c)` calculate besides telling us which side of the line C is on? It's twice the area of the triangle ABC, with a sign! So if I draw a line from each corner to a point P inside the triangle, our three numbers are telling us what fraction of the area of the original triangle belongs to each of the three little triangles. No wonder they add up to 1!

![Moving P towards A makes the triangle opposite A bigger. When P reaches A, its share becomes 100%.](assets/barycentric.png){ width=320px }

What happens to these numbers at the point A itself? We get `1, 0, 0`. Halfway between A and B? `0.5, 0.5, 0`. We have discovered a way of addressing a point using three numbers instead of two. These numbers are called the ***barycentric coordinates*** of the point. In fact:

\\[P=uA+vB+wC\\]

Now we can put a different color on each corner, multiply each color by its respective coefficient and add them up. That's how we calculated the depth in the previous section too. And we can do the same thing with the coordinates of a point on an image! Let's put the corners of the square at `(0, 1)`, `(1, 1)`, `(1, 0)` and `(0, 0)` of our texture, starting from the bottom-left. We'll use the same diagonal we used in `Mesh.cube`.

There is a little bug here though. Imagine one end of a stick is twice as far from us as the other one. Mark the middle of the stick and take a picture of it. Do you expect the mark to be in the middle of the picture of the stick?! No, the half closer to you will look bigger!

We have to somehow undo the effect of dividing by that fourth number our magical matrix gave us. For example, if the two ends of the stick were at distances 1 and 2 along the viewing direction, the point halfway along its ***picture*** corresponds to weights proportional to \\(0.5/1\\) and \\(0.5/2\\) on the stick. Divide both by their sum and you'll get \\(2/3\\) and \\(1/3\\). That's why I insisted on keeping `distances`!

```python=
for i, tri in enumerate(cube.trigs):
    if i % 2 == 0:
        tri.uv = [(0, 1), (1, 1), (1, 0)]
    else:
        tri.uv = [(0, 1), (1, 0), (0, 0)]

def textured(tri, weights, distances):
    coeffs = [a / d for a, d in zip(weights, distances)]
    total = sum(coeffs)
    x = y = 0
    for coeff, (s, t) in zip(coeffs, tri.uv):
        x += s * coeff / total
        y += t * coeff / total
    row = texture[round(y * (len(texture) - 1))]
    return row[round(x * (len(row) - 1))]
```

Now what should we put on the sides of our cube? Remember the time we spent writing a whole ray tracer just to draw a ball on a checkerboard? Let's use that! That's why I kept the result of `render` in a variable named `texture` when generating `reflection.ppm`:

```python=
save_ppm(rasterize(cube, matrix, textured), "textured.ppm")
```

![A cube made of pictures of a ball. How many times did we have to trace the rays for the ball?](assets/textured.png){ width=375px }

The interesting thing is that when you rotate this cube, the reflections on the balls won't change at all! We can even throw away all the code we wrote for calculating reflections and still have them in our picture. Now go back to the very first function we wrote that returned a red color regardless of what the values of `x` and `y` were. If I give you a picture and ask you to figure out which function generated it, where would you start?!

This is more or less what we are going to do in the next chapter. Well, maybe we should start with something simpler than a picture!
