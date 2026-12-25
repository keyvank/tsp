#import "style.typ": plate, soundtrack, trail, finale, lab

= See! <see>

#soundtrack("Video Killed The Radio Star", "The Buggles")

Put a microphone in front of your window. Now put a light sensor right beside it. I'll give you two lists of numbers, telling you how much the air pressure and the intensity of the light changed throughout the day. You can play the first list back to me and I might even recognize the voice of a friend passing by. How the hell are you going to show me his face using the second list?!

I forgot to tell you *where* the light was coming from. Cover the window of a dark room with cardboard, leaving a tiny hole. Hold a sheet of white paper some distance behind it. Light from the top of a tree outside hits the bottom of the sheet and vice versa. Now I have to tell you how much light hit *each part* of my sheet. How many numbers do you want for each part if you want to see the color of my friend's shirt too?

I'm going to ask you to draw a ball. Then, after making you go through all the trouble of learning 3D vectors, I'll ask you to draw the very same ball again. And just like the first time, you'll be drawing a circle! So, where is the third dimension going to show up?

Start `pictures.py` at “Your first image file”. Run each example as you reach it, before replacing the part I ask you to change. To get to 3D quickly, keep `Color`, `save_ppm`, `render`, `WIDTH`, `HEIGHT`, `Vec2D`, `paper`, `black`, `white`, `import io` and `import math`. You can skip the fractals and come back to them later.

== How to fool an eye <history-of-colors>

You can think of human eyes as 2D arrays of electromagnetic receptors that can recognize electromagnetic waves inside the visible spectrum. Let's take wavelengths of roughly 380-750 nanometers, or in terms of frequency, waves with frequencies of 400-790 terahertz. Remember what Hertz did in his lab? Now imagine how fast you would have to oscillate an electric charge in order to generate red light instead of radio waves. Something like 400,000,000,000,000 times per second! Go higher in frequency and you'll eventually get to violet, after that, ultraviolet which is not visible to human eyes.

Before studying how a human eye works, let's design one for ourselves. As you may already know, external inputs need to be translated into electrical signals before they can be understood by your brain. We can use a linear mapping for this conversion. We can map the visible spectrum into a voltage between 0.0 and 1.0, where 0.0 is red and 1.0 is violet. Measuring $f$ in THz:

$ e = frac(f - 400, 390) $

Unfortunately, this mapping doesn't explain how black and white colors are represented in a brain. Well I have to tell you something. There is no such thing as the *_frequency of white_*! And what voltage are you going to put on the wire if there is no light at all? Zero? We have already used it for red!

Well I have some more bad news. A light beam doesn't necessarily have a single frequency in it. It can be a combination of multiple frequencies, and our mapping can only handle a single frequency. So we need a different representation for the color of a pixel. A very naive solution is to have a lot of sensors sensing the strength of different frequencies in the visible spectrum for each pixel. I.e. we can have a set of sensors $e_400 \, e_401 \, dots.h \, e_790$, that can measure the strength of different frequencies (And the neighboring frequencies) as a voltage between 0 and 1. In this model, when all the readings are 0, we'll call it black. When all the readings are 1, we'll call it white. The problem with this model is that it will need a lot of cells for each pixel. If our eye is an $n times n$ array, then we'll need $n times n times 391$ cells in order to perceive an image.

We can get smarter than that. Imagine there are only two sensors per pixel, one will be most sensitive to a frequency of $f_a$ and the other one to $f_b$ (Imagine $f_a = 500$ THz and $f_b = 600$ THz).

I want the response to fall as the distance from the favorite frequency increases. One trick is to take the negative of that distance and put it in an exponential. At distance zero the exponential is 1. The farther we get, the closer it gets to zero. (Or a squared difference, like in a Gaussian distribution.) For light of frequency $f$ and strength $s$:

$ e_a = s e^(- \| f - 500 \| \/ 50) quad quad e_b = s e^(- \| f - 600 \| \/ 50) $

Now let's try different frequencies in this scheme (Let's assume the strength $s$ is $1$ when the light is on):

#table(
    columns: 3,
    table.header([Light], [Sensor A], [Sensor B],),
    [Off], [0], [0],
    [500 THz], [1], [0.135],
    [550 THz], [0.368], [0.368],
    [600 THz], [0.135], [1],
)

_Wouldn't it be much easier for a brain to analyze differences between outputs, rather than memorizing different values?_

Now let's take advantage of this design and hack it! Let's say I have two light bulbs, one can emit 500 THz light and the other one 600 THz light. Is there a way I can convince the eye that it is seeing a 550 THz light? Yes! Assuming our sensors add up the contributions of different lights, turn on both bulbs with a strength of $0.368 \/ \( 1 + 0.135 \) tilde.eq 0.324$ each. This will make $e_a = e_b tilde.eq 0.368$ which are the same values needed to convince the brain it is seeing a 550 THz light!

Now the brain's algorithm can be something like this:

- If both $e_a$ and $e_b$ are zero, then there is darkness.
- If $e_a$ is much higher than $e_b$ then the color is orange.
- If $e_b$ is much higher than $e_a$ then the color is green.
- If $e_a$ and $e_b$ are almost equal and non-zero, then let's call the color yellow.

Enough imagination! These numbers, formulas and even the names I gave to the resulting colors are all invented by me to explain the concept. Let's talk about the actual design of human eyes. In the early nineteenth century Thomas Young (British polymath) proposed that we could explain color vision with only 3 kinds of receptors. Hermann von Helmholtz (German physicist) later developed this idea further.

In ordinary daylight most people's color vision depends on three kinds of cones, sensitive mainly to short, medium and long wavelengths. I'm sure you have already named them Blue, Green and Red! Have a look at the graph. The last guy doesn't even have his peak sensitivity in the red part of the spectrum! And look how much the curves overlap. We also have rods, particularly useful in dim light.

#plate("trichromacy.svg", 85%)[Relative sensitivity of the three kinds of cones. The horizontal axis is wavelength in nanometers, not frequency! Stockman & Sharpe, 2° cone fundamentals.]

Remember what I told you about yellow in the previous chapter? A suitable mixture of red and green lights can look just like a yellow light. If our brains were able to distinguish between all such combinations, it would be much much harder to build the computer screens that we have today (Might be even impossible!). That's when God says, this is a feature, not a bug! It's also kind of sad that we are actually blind to a lot of the differences between light waves, even in the visible spectrum.

Different spectra which give the same color to a particular observer under the same conditions are called *_metamers_*. With our two imaginary sensors we had to match both readings, not just their ratio. Otherwise I could show you a very dim version of your yellow and insist that nothing had changed! Notice that wavelength is the speed of light divided by frequency, so the high frequencies are now on the left of the graph.

The three kinds of cones aren't the three lights of a computer screen. The lights excite overlapping sets of cones. The colors we can make with a particular set of lights by turning each one up and down are called its *_gamut_*. There are colors you can see which your monitor can't reproduce.

== Why not see with our ears? <the-trade-off>

Light and sound are both results of disturbances that propagate through different contexts. They are both waves, the former is electromagnetic, and the latter is mechanical. So, if they are actually very similar to each other, why don't we listen through our eyes and see through our ears? Isn't that theoretically possible? Well, not only theoretically, it is even technically possible to see through hearing! You may already know that part of many bats' navigation strategy depends on producing high-frequency sounds and hearing them back (Notice how similar the generated sound is to a light source!). Humans have themselves built devices that can see through hearing. The sonography machine, which is used for taking pictures of the inside of your body, can "see" by lighting up your body with ultrasonic waves and hearing them back.

Also, light is much faster than sound, that's why when you see a mountain 3 kilometers away from you, what you see is only about a hundred-thousandth of a second old. Now, if you want to "see" that mountain by shouting and waiting for the echo, how long will you have to wait? About 17 seconds! And just like how we need light sources for seeing stuff, seeing through sound would also need "audio sources". The Sun spreads its waves everywhere for free, so why bother shouting at the mountain?!

Besides all these, there is also another big difference between an eye and an ear:

- Each eardrum receives a single combined signal, out of which we can distinguish a large range of frequencies (Roughly 20 Hz-20000 Hz for a young healthy ear).
- A human eye has a 2D array of wave-receivers but we have only three kinds of cones for distinguishing colors.

So our ears are very good at telling many frequencies apart at a single location, and our eyes are very good at telling locations apart. I won't insist that the ear is a single processor though. Different parts of the cochlea are busy with different frequencies at the very same time!

== Making light leave a trace <memento>

Niépce spread bitumen on a plate. Light made it harder to dissolve. Wash away the softer parts and the scene leaves a trace. How would you get *color*? Remember Maxwell?

He argued that if we take three photographs of the same scene, one with a red filter, one with a green filter and one with a blue filter, and then project these three photographs on top of each other using the respective colored lights, our eyes will be hacked to see a colored version of that scene. In 1861 Maxwell demonstrated this idea using photographs of a tartan ribbon taken by Thomas Sutton. The photographic materials of the time were much more sensitive to some wavelengths than others, so don't take this as a recipe for faithfully reproducing every color!

Now imagine trying to take three consecutive photographs of a running horse! Fortunately, nowadays we don't have to convince the horse to stay still for us.

== Scanners and camera sensors <digital-era>

In 1957 Russell Kirsch and his colleagues built a scanner for a computer called SEAC. One of the first pictures he scanned was of his three-month-old son Walden. How would you turn a photograph into 176 × 176 numbers?

In order to deeply understand how digital photography works, you first have to know that there exist some materials whose electrical resistance changes when they are exposed to light. We can make resistors out of them, called photoresistors. Their resistance typically decreases when they are exposed to light. So, for the same voltage, the more intense the light is, the more current will flow. Now how can we use this to measure the light intensity at a physical point? Imagine we shine light on a black surface. A black surface will reflect very little light compared to a white surface. Now imagine we have an electrical circuit that measures the electrical current in a photoresistor looking at that surface. If the current is higher than a threshold $t$, it will output 1, otherwise it will output 0.

Kirsch's scanner used a rotating drum. Let's design a different one ourselves. Imagine we have a photoresistor that can move on a 2D grid with electrical motors. It would start at the point $\( 0 \, 0 \)$ and scan a complete row, by moving little by little (In case of a 5 cm by 5 cm area, the distance between pixels is 5 cm/176, which is around 0.28 mm). Then it would move to the next row and scan another line of pixels. It would output 0 or 1 for each pixel.

Our scanner is so simple that it can't scan grayscale information. But we can do a trick. Remember there was a threshold $t$? Scan a point several times with different thresholds (E.g. $t = 0.1 \, 0.2 \, 0.3 \, dots.h$), then store the number of times you got a 1 output. This way, you can recognize how white a pixel is and store grayscale information too, without much change in the original design!

It takes a very long time to take photos by moving a photoactive device and taking samples from it. So what's the solution? Well, naively thinking, instead of a single photon sampler we can have an array of a lot of them. In our example, instead of one photoresistor moving on a 2D grid, we can have a plate of 176×176 (30976) photoresistors lying on a 2D grid. This design has a very important issue, and the issue is that we might need millions of wires coming out of such a plate, in order to get the outputs of all these resistors (Imagine we want to take a very high resolution image!). Engineering is all about giving solutions to challenging problems!

12 years after Kirsch's experiment, in 1969, two Bell Labs physicists named George Smith and Willard Boyle invented the Charge-Coupled Device (CCD). Interestingly, the problem they were trying to solve was building a better *_memory_*!

In a CCD image sensor we have a 2D array of very small cells that accumulate electrical charges when exposed to light. Instead of taking a wire out of every cell and reading the contents of the cell directly, we can make the cells pass their accumulated charges to their neighbors at each time step. We can shift an entire row into a shift register and read it out serially. Remember how we distributed the exam sheets among the students in the first chapter? This time we are collecting the answer sheets! A lot of digital cameras nowadays use another technology called CMOS, in which we can address rows of pixels instead of shifting all those charges around.

Put tiny colored filters over neighboring cells. In a common arrangement, the *_Bayer filter_*, a group of four cells has two green filters, one red and one blue. Each cell still gives us just *one* reading, over a range of wavelengths. These ranges overlap. We'll call the readings red, green and blue for short. Another design splits the light between three separate sensors, as in a 3-CCD camera.

Here is a little piece of a color filter array. Let's put it over our sensor and write the measured intensities after the letters:

```
B20  G40  B24
G60  R90  G80
B28  G60  B32
```

We didn't measure the green channel at the middle cell. Let's ask the four green neighbors. Their average is 60. The four blue guys give us 26. So a very simple guess for the middle pixel is `(90, 60, 26)`. This is called *_demosaicing_*. Imagine what could go wrong if the edge of a red shirt passed right through this little square!

== Your first image file <anatomy-of-a-computer-image>

If you started here, open `examples/3` and run `python3 pictures.py`. Before you open `four.ppm`, guess which corner will be green from the order of the four colors below.

Knowing all this history and human anatomy, we can now describe a computer image as a 2D array of pixels, where each pixel has 3 properties, red, green and blue. Typically, each color component can have an 8-bit value (0 to 255). When the value is 0, that color component is completely off and when the value is 255, it means that color component has its highest possible intensity. When all three components are 0, we see black, and when all of them are 255, we see white (Look how many different frequencies we managed to get rid of!).

It is obvious that such a colored computer image can be stored using $W times H times 3$ bytes ($W times H$ pixels, each having three 8-bit components). In order to get comfortable with digital computer images, we are going to manipulate and generate them. Since we don't want to bother ourselves with details of computer image formats (There is so much to learn about how PNG, JPEG and other formats work), we are going to use a very simple file format named `PPM` (Portable Pixmap). PPM doesn't do any compression, that's why it's very simple to generate and manipulate these files.

Remember the header we put at the beginning of our sound file? Or the `P5` at the beginning of our #trail(2, "spectrogram")[picture of a song]? That was a PGM file, with just one byte for the shade of gray at each pixel. Change the 5 to a 6 and get ready to send three bytes instead. Here is the entire header of an example PPM file:

```
P6 800 600 255
```

A raw PPM file starts with the magic string `P6`, then comes the width (As an ASCII string), then the height and then the maximum value of a color component. The metadata values are separated using whitespace. After the metadata, there comes a newline and then we'll have the raw image data. In the example above, we are describing an 800×600 image in which each color component is between 0 and 255. Notice that the number 255 in the header occupies 3 bytes, but if you happen to have a 255 in the pixel data it will occupy a single byte! The size of the final file is:

`P6` (2 bytes) + `800`, `600` and `255` (9 bytes) + 3 spaces and a newline (4 bytes) + raw image data (1440000 bytes). A total of 1440015 bytes.

Before generating the PPM file, let's first create a Python class for storing colors.

```python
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

There is a price to pay for clipping so early. Add two whites and halve the result. You'll get gray! Halve each of them first and then add them together and you'll get white. Keep this bug in mind when we start averaging lights. We'll pretend that doubling a component doubles the light and ignore the nonlinear way many image files and displays encode brightness.

Assuming our generated image is stored as a 2D array of `Color`s, let's write a function in Python which is able to save a PPM file given the array:

```python
import io

def save_ppm(rows, name="output.ppm"):
    with io.open(name, "wb") as f:
        f.write(f"P6 {len(rows[0])} {len(rows)} 255\n".encode("ascii"))
        for row in rows:
            for col in row:
                rgb = [col.r, col.g, col.b]
                f.write(bytes(int(v * 255) for v in rgb))
```

First make a picture small enough to draw on paper. In `rows` the first list is the top row. Which corner should be green?

```python
red, green, blue = Color(1, 0, 0), Color(0, 1, 0), Color(0, 0, 1)
save_ppm([[red, green], [blue, Color(1, 1, 1)]], "four.ppm")
```

Enlarge it without smoothing. Green belongs at the top right. Now make an 800 by 600 image in which every pixel is red:

```python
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

Check `output.ppm`. Did you get 1,440,015 bytes? Use a PPM viewer or convert it with `ffmpeg -i output.ppm red.png`. Now let the color depend on the coordinates.

```python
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

#plate("waves.png", 54%)[We used to feed the output of the sine function to our ears. Now look what happens when we feed it to our eyes! On the right I've separated the red, green and blue components. Which one depends on both coordinates?]

== Changing a pixel in memory <control-over-your-screen>

Let's pretend our operating system draws all the windows in a big array and the monitor keeps reading it. There may be several buffers, a GPU putting the windows together and a display controller sending the result to the monitor. You don't have to redraw the whole desktop every time the monitor refreshes!

A *_framebuffer_* is memory holding the pixels to display. Let’s give our imaginary monitor a PPM file full of random bytes. Here’s what noise looks like:

```python
import os, shutil

shutil.copyfile("output.ppm", "noise.ppm")
with open("noise.ppm", "r+b") as screen:
    screen.readline()  # Our header fits on one line
    start = screen.tell()
    screen.write(os.urandom(WIDTH * HEIGHT * 3))
```

Tada! Open `noise.ppm` again. You should now see random noise instead of the red color. Try changing only 3 bytes at an offset of `start + 3 * (y * WIDTH + x)` from the beginning of our file. `start` is 15 for this header but try changing the width to 1024. Try `x = y = 0` first. Where does the first pixel of the second row begin?

With our original width, the first row takes up 2,400 bytes. So, still inside the `with`, try `screen.seek(start + 2400)` followed by `screen.write(bytes([0, 255, 0]))`. We painted the first pixel of the second row green. What if we miss by just one byte and start at `start + 2401` instead? Our three numbers will go into the green and blue components of one pixel and the red component of its neighbor! The file doesn't have a single comma telling us where one pixel ends and the next one starts.

== Does it matter which way we read? <locality>

Number the pixels in a 4 × 4 gray picture from 0 to 15, one row after another. I can ask memory for four pixels at a time, but only in bundles starting at 0, 4, 8 or 12. My *_cache_* has room for exactly one bundle. Ask for pixel 6, then 4. How many trips?

Both loops in `cache.py` read the same 16 pixels. Bet on the number of transfers before running them. Each trip evicts the previous bundle.

```
Rows:       0  1  2  3   4  5  6  7   8  9 10 11  12 13 14 15
Columns:    0  4  8 12   1  5  9 13   2  6 10 14   3  7 11 15
```

// program: cache.py
```python
def fetches(addresses):
    cached = None
    count = 0
    for address in addresses:
        block = address // 4
        if block != cached:
            cached = block
            count += 1
    return count

print(fetches(range(16)))
print(fetches(4*y+x for x in range(4) for y in range(4)))
```

Four trips for rows. For the first column alone we fetch blocks 0, 1, 2 and 3. By the time we need 0 again it’s gone! Sixteen trips. Using nearby addresses while their neighbors are still handy is called *_spatial locality_*. We counted transfers in our model. We didn’t time a Python list.

Cover everything except the first four numbers of each line. Write the block number below each address. Why does the second line need four trips before we’ve even drawn the first row?

== Mixing lights and mixing paint <emitters-vs-absorbers>

We are now convinced that we can make what we see and define as white out of a combination of red, green and blue lights. Try lighting a white surface with red, green and blue light sources, and adjust their intensities until what you see is white. But have you ever tried making the white color by combining red, green and blue *_paint_* colors? If you have experience in painting, you'll know that what you get is probably a very dirty dark color! So, what is happening here? What makes light sources and colored materials different?

A blue light source looks blue because it emits bluish light, whereas a blue object under white light looks blue because it reflects more of the bluish light and absorbs a lot of the rest!

When you turn on the green light, it doesn't take any of the red light away from you! You can keep *_adding_* light until you get the combination that looks white to you.

By combining red, green and blue paints, you can end up with something that absorbs most of the visible light. Remember that we implemented both addition and multiplication for colors? If you want to calculate the result of shining a red light on a blue object, which one do you think you should use?

Try `(1, 0, 0)` times `(0, 0, 1)`, component by component. Black! The light has no blue to give and our imaginary object gives back none of the red. That's how we'll shade our objects. Don't use this as a recipe for mixing actual paints. We've already seen that two lights with the same apparent color needn't contain the same frequencies!

== Drawing a straight line <having-fun-with-the-pixels>

When learning computer graphics, before jumping to complicated algorithms like 3D rendering, there is some other stuff you can do to leverage your power of manipulating pixels.

There are plenty of things you can draw on a 2D surface. Let's start with drawing a simple 2D line. A 2D line may be defined by its slope and offset:

$ y = a x + b $

Given two points with different x coordinates, you can find the corresponding $a$ and $b$ for the line that passes through them too. Assuming the points are: $P_1 = \( x_1 \, y_1 \)$ and $P_2 = \( x_2 \, y_2 \)$:

$ a = frac(y_2 - y_1, x_2 - x_1) $

$ b = - a x_2 + y_2 $

Let's have a class for working with lines!

```python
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

Well, why not exchange the x and y axes whenever the line is too steep?! Look at the line from `(0,0)` to `(2,6)`. On the left I visited every column. On the right I visited every row:

```
X..   X..
...   X..
...   .X.
.X.   .X.
...   .X.
...   ..X
..X   ..X
```

```python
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

#plate("lines.svg", 36%)[Where did those two curves come from? Follow the intersections of neighboring straight lines. Here and in the two line fractals I'll redraw the same segments with thicker strokes for printing.]

=== How does a pixel know it's half black? <supersampling>

Put a black diagonal line on a piece of white paper and look at the result with a magnifying glass. Now zoom in on the edge of one of our lines. Who put the stairs there?!

Imagine each pixel is a little square window. A line with a thickness of half a pixel can pass through that window without touching its center. What will our old trick of asking the center of the pixel tell us? That there isn't a line there at all! What if instead of asking the center I asked 16 guys distributed inside the window and took a vote?

```python
def stripe(n):
    def color_of(x, y, width, height):
        hits = 0
        for j in range(n):
            for i in range(n):
                xx = x + (i + 0.5) / n
                yy = y + (j + 0.5) / n
                if abs(yy - xx / 3 - 2) < 0.25:
                    hits += 1
        return white * (1 - hits / (n * n))
    return render(color_of, 48, 20)

save_ppm(stripe(1) + stripe(4), "stairs.ppm")
```

#plate("stairs.png", 65%)[The same narrow stripe, enlarged. One vote per pixel at the top, sixteen at the bottom. We got rid of the holes without making the line thicker in our formula!]

Notice the order. I first asked for more samples, averaged them, and *_then_* threw away the extra samples. Remember the high frequencies we should have removed before throwing away half the samples of our voice? This is a way of fighting the very same problem, called *_supersampling_*. Try doing it in our ray tracer later. How many times as many rays will you have to shoot for `n = 4`?

=== Two circles make a moon <circle>

A circle can be defined given its center and radius. Just like the `Line` class, we may also have a `Circle` class:

```python
class Circle:
    def __init__(self, center: Vec2D, radius: float):
        self.center = center
        self.radius = radius

    def contains(self, point):
        dx = point.x - self.center.x
        dy = point.y - self.center.y
        return dx**2 + dy**2 <= self.radius**2
```

If you are lazy like me, you can ask every single pixel of the image whether it's inside the circle or not. What if we draw two circles, one slightly smaller than the other one, and only paint the pixels that are inside the outer disk but not inside the second one?

```python
outer = Circle(Vec2D(300, 300), 260)
inner = Circle(Vec2D(345, 260), 210)

def color_of(x, y, width, height):
    p = Vec2D(x, y)
    if outer.contains(p) and not inner.contains(p):
        return black
    return white

save_ppm(render(color_of, 600, 600), "moon.ppm")
```

#plate("moon.png", 34%)[A: the two circles and their centers. B: our cheap crescent! Try moving the second center. On the real Moon the curve dividing day from night is the edge of the sunlit half seen at an angle. There's no second disk in the way!]

I want the two tips of the crescent to point in a different direction. Of all the 360000 pixels in this picture, I only need to worry about one point: the center of the small circle. Rotate it around the center of the big one. The big circle won't even notice!

The second center is 45 pixels to the right and 40 pixels above the first one. Keep those two numbers somewhere. I'm going to show you a rather strange way of turning the Moon, by multiplying a number by the square root of −1!

== Rotating the crescent <mathematical-spinners>

Keep your pencil on the first center. Sketch where the second center will go after a quarter turn. We'll use a pair of numbers as we did for sound. Call the second unit $i$ and agree that $i^2 = -1$. Now keep multiplying by $i$:

$ 1 \, i \, - 1 \, - i \, 1 \, i \, - 1 \, - i \, 1 \, i \, dots.h $

#plate("imagrotate.svg", 60%)[Multiplying the imaginary number by itself reminds us of rotation!]

It seems like by multiplying a number by $- 1$ you rotate it by 180 degrees, but by multiplying it by $i$ you rotate it by 90 degrees. Think of $x + y i$ as the point $\( x \, y \)$. Multiply it by $i$ and you'll get $- y + x i$, i.e. the point $\( - y \, x \)$. Try it on a piece of paper!

What if I want to rotate it by an arbitrary angle $theta$? Just multiply it by $cos \( theta \) + i sin \( theta \)$. Remember the exponential thing in our Fourier Transform? We were rotating numbers all the time! Python uses `1j` for our imaginary number $i$.

Now try `(45 - 40j) * 1j` in Python. You get `40 + 45j`. Put the second center at `Vec2D(340, 345)` and render the Moon again. Which way did it turn? Clockwise! Our y axis points down the page. Notice that I subtracted the center of the big circle before rotating and added it back afterwards. Try multiplying `345 + 260j` by `1j` directly and see where your Moon's missing piece ends up! Put the center back at `Vec2D(345, 260)` for the movie we'll make later.

== Fractals <fractals>

What does any of this have to do with generating images? One of the most interesting things you can draw using a little bit of math is a fractal! In some fractals, if you zoom in, what you see is very similar to the whole image. Let's draw a few of them:

=== Sierpiński Triangle <sierpiński-triangle>
Draw a triangle. Now mark the middle point of each of its sides and connect those three points together. You have 4 triangles now, one of which is upside down. Throw away that one! Now do the very same thing to the remaining 3 triangles, and then to the remaining 9 triangles and so on.

How the hell do we draw something that needs an infinite amount of computation? Well, how many pixels do you have on your screen?! As soon as the triangles get small enough you can stop. Let's tell our function how many more times we want it to divide a triangle:

```python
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

#plate("sierpinski.svg", 51%)[729 little triangles. Try finding an upside down triangle that we actually drew!]

// example: koch-snowflake

For a line that grows longer with every call, try the #lab("koch-snowflake")[Koch snowflake].

=== Zooming into the Mandelbrot set <draw-mandelbrot-set-like-a-pro>

Instead of telling our program where to draw lines, give each pixel a complex number $c$, start with $z = 0$, and keep doing this:

$ z arrow.l z^2 + c $

Try it with $c = - 1$. You will keep going from 0 to −1 and back to 0 for the rest of your life! Now try 1. You'll get 1, 2, 5, 26, 677 and so on. The set of all the $c$s for which our poor $z$ doesn't run away to infinity is called the Mandelbrot set. It can be shown that as soon as the distance of $z$ from the origin exceeds 2, we can give up on it.

```python
def escape_step(c, max_iters):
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
    count = escape_step(x + y * 1j, max_iters)
    if count is None:
        return black
    return white * ((count % 20 + 1) / 20)

save_ppm(render(color_of), "mandelbrot.ppm")
```

#plate("whole-set.png", 92%)[The ring on the left marks the center of the picture on the right, not its size. At this scale our entire second picture is smaller than one pixel of the first!]

The code allows you to draw different locations (Until the differences become too small for our floating point numbers) of the Mandelbrot set. Try `center_x = -0.5`, `center_y = 0` and `size = 3.5` to see where we were. I have repeated the shades of gray every 20 iterations to make the details more visible. Does a black pixel mean the respective number definitely belongs to the set? No! It only means we ran out of patience before it ran away!

== Removing frequencies from a picture <images-as-signals>

Forget how we made all those little details for a moment. Suppose all I give you is the picture. Can you get rid of the little details without having to understand a single line of my program?

Run your finger from left to right across a picture of a zebra. Black, white, black, white, ... Does that remind you of a signal? Here, instead of asking how many times something repeats in a second, we can ask how many times it repeats in a row of pixels!

Try a picture with four vertical stripes, alternately black and white. Every row gives you the very same signal. Now turn the picture by 90 degrees. Each row has become a constant! In which direction do you have to move your finger to find the stripes now?

Apply the Fourier Transform from *Hear!* to each row. Then do it again on each column of the result. The second transform tells us how the contribution of each of the horizontal frequencies changes as we go down the picture. By the way, you can start with the columns and then do the rows and you'll get the same answer (Except for rounding errors).

Since FFTs are revertible, you can get the image back from its transformed version by applying inverse-FFT first on columns and then on the rows (Or the opposite, doesn't matter).

Copy `fft` and `ifft` from #trail(2, "fourier-transform")[the Fourier experiment], along with `import cmath` and `import math`. Both dimensions must be powers of two here. Don't try our 800 by 600 image! We can build two-dimensional `fft2` and `ifft2` using them like this:

```python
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

Remember #trail(3, "locality")[the one-block cache]? Which half of `fft2` would you worry about on a flat image? Would turning columns into rows help enough to pay for the copying?

You can transform a picture to a 2D frequency spectrum using the `fft2` function, and reconstruct it using the `ifft2` function. Why does this matter? Well, it gives us another perspective on how we can manipulate images. Instead of directly manipulating the pixels of an image, you can first transform it to another "representation", change that instead, and then reconstruct it using the manipulated representation!

What is a high frequency in an image? Imagine a row of white pixels with only a single black pixel between every two consecutive ones. This is like the highest frequency square wave we can generate! Remember that in the full output of `fft` the highest frequencies were in the *_middle_* of the list. The very last element was the pair of element number 1. Let's remove all but a small number of the lowest frequencies in each direction and see what happens. We'll use a grayscale image so that each pixel is just a number, and make both dimensions powers of two:

```python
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

#plate("filtered.png", 32%)[Before and after removing high frequencies. Look at the neighborhood of the border of the circle.]

Read `min(x, 512 - x)` as “how far from column zero if I'm allowed to go around the back?” Here is the entire shopping list for our 861 numbers. The `X`s are the rectangles we keep:

```
                 0–20       21–491       492–511
Rows   0–10       X                          X
      11–245
     246–255      X                          X
```

We still have a circle, but we lost the sharp edge and got some annoying little waves around it too. We have kept only $41 times 21 = 861$ complex numbers out of 131072. Did we just discover a compression algorithm for images? Well, if you save `result` in a PPM file, it'll take exactly as much space as `original`! You'll have to store those 861 numbers instead, and do the inverse transformation when you want to show the image.

Mark those positions on a piece of paper. They are in the four corners, not in the middle! In this ordering the neighbors of zero wrap around to the other end of each axis. At two 4-byte numbers per complex coefficient, that's 6,888 bytes plus a description of the dimensions and which coefficients we kept. We've lost detail, and that abrupt cutoff gave us little waves called *_ringing_*.

== A postcard in 2,016 bytes: borrowing from JPEG <little-jpeg>

Suppose I send you a picture of a white piece of paper with a single black dot on it. Where are the high frequencies? Practically everywhere in the spectrum! Now cut the paper into little squares. How many of the squares will need anything besides “this guy is white”?

Let's make the squares 8 pixels by 8 pixels. And this time I want an actual file. I'll give you the file, delete my picture and go home. If your program needs to ask me how big the picture was, we have a bug!

Our format is `SP1`. If you want to open the two postcards first, run `python3 postcard.py` and compare `sun20.pgm` with `sun96.pgm`. Watch the sky. Then come back for the experiment with one block.

Remember the trouble we had joining the end of a recording to its beginning? Imagine the eight numbers in a row of pixels are increasing from left to right. Repeat them. We just invented a sharp edge! Now put a mirror at the end of the row. Read the eight numbers forwards and then backwards before repeating. The two ends now fit. With the right choice of origin we can describe this even extension using just cosines.

Start `postcard.py`. Here are eight little waves, each eight samples long. The first is a constant. The second fits half a cycle into the row, the third fits a whole cycle and so on. Notice the `x + 0.5` inside `cos`. We sample in the *middle* of each pixel.

```python
import math
import struct
from pathlib import Path

waves = []
for k in range(8):
    scale = 1 / math.sqrt(8) if k == 0 else 0.5
    waves.append([scale * math.cos(math.pi * k * (x + 0.5) / 8)
                  for x in range(8)])

def transform(block, inverse=False):
    recipes = list(zip(*waves)) if inverse else waves

    def across(rows):
        return [[sum(a * b for a, b in zip(row, recipe))
                 for row in rows] for recipe in recipes]

    return across(across(block))
```

Multiply matching numbers in two waves and add up the results. Try it! I picked `scale` so you get 1 if you picked the same wave twice and, up to rounding errors, 0 otherwise. Now imagine a row made of three copies of wave number 2 plus five copies of wave number 7. Multiply by wave number 2 and add. Who survives? Only the 3! Do this for all eight waves and you have the *_discrete cosine transform_* (DCT) of the row.

Notice the order of the loops. Each result of `across` is a row of answers to *one* question, e.g. “how much of wave number 2 did I find in each row?” So the next call works down the other direction. To undo the job, pixel number 3 wants the contribution of *all* the waves at position 3. That's why `zip` exchanges rows and columns.

Subtract 128 from each pixel first. A square full of 130s becomes a square full of 2s. Its first coefficient, called the *_DC coefficient_*, is $64 times 2 \/ 8 = 16$. All 63 others are zero. Great! Except that we started with 64 bytes and ended up with 64 floating point numbers!

Let's divide each coefficient by a number, say 10, and round to the nearest integer. We'll multiply by 10 when reading it back. Our 16 will come back as 20. Both 3 and −4 will come back as zero. This is called *_quantization_*. Now I expect to get an awful lot of zeros. How many bits would you spend on a zero?

```python
def code(v):
    positive = 2 * v if v > 0 else 1 - 2 * v
    digits = bin(positive)[2:]
    return "0" * (len(digits) - 1) + digits

def numbers(bits):
    start = 0
    while start < len(bits):
        one = bits.index("1", start)
        end = one + 1 + (one - start)
        if end > len(bits):
            raise ValueError("Incomplete number")
        n = int(bits[one:end], 2)
        yield n // 2 if n % 2 == 0 else -(n // 2)
        start = end
```

We gave 0, 1, −1, 2 and −2 the positive numbers 1 through 5, then used a code called *_Elias gamma_* on those numbers. Zero costs one bit, `1`. A 1 costs three bits, `010`. A −2 costs five bits, `00101`. How would you read `101000101` without any spaces? Count the zeros before the first 1. That's how many *more* bits to read after that 1. Start over. This sort of *_entropy coding_* spends fewer bits on values we expect to see more often. Unlike the rounding, it doesn't lose us anything.

```python
header = struct.Struct("<3sHHB")

def pack(rows, step):
    w, h = len(rows[0]) if rows else 0, len(rows)
    if not w or w % 8 or h % 8 or not 1 <= step <= 255:
        raise ValueError("Check the dimensions and step")
    if any(len(row) != w for row in rows):
        raise ValueError("I need a rectangle")
    words = []
    for y in range(0, h, 8):
        for x in range(0, w, 8):
            block = [[v - 128 for v in row[x:x+8]]
                     for row in rows[y:y+8]]
            for line in transform(block):
                words.extend(code(round(c / step)) for c in line)
    bits = "".join(words)
    bits += "0" * (-len(bits) % 8)
    data = bytes(int(bits[i:i+8], 2) for i in range(0, len(bits), 8))
    return header.pack(b"SP1", w, h, step) + data
```

Our first eight bytes are `SP1`, two bytes each for width and height, and one for the step. The smaller byte of each dimension comes first. Let's stick to rectangular arrays of grayscale bytes with both dimensions positive multiples of 8. We wrote the bits as strings to keep them visible. Only the packed bytes go into the file.

// example: postcard-decoder

Use #lab("postcard-decoder")[`unpack` in `postcard.py`] to read the header and decode exactly 64 numbers per block. That’s how we can ignore the zeros padding the last byte. Undo the coding and we get the same integers. Undo the scaling and we still can’t recover what we rounded away.

```python
def sunset(x, y):
    if y >= 81 - abs(x - 65) // 2:
        return 32
    if (x - 86)**2 + (y - 47)**2 < 30**2:
        return 245
    return 65 + 2 * y

picture = [[sunset(x, y) for x in range(144)] for y in range(96)]
for step in [20, 96]:
    path = Path(f"sun{step}.sp1")
    path.write_bytes(pack(picture, step))
    copy = unpack(path.read_bytes())
    error = sum(abs(a - b) for r, s in zip(picture, copy)
                for a, b in zip(r, s))
    print(step, path.stat().st_size, round(error / (144 * 96), 2))
    pixels = bytes(v for row in copy for v in row)
    path.with_suffix(".pgm").write_bytes(b"P5 144 96 255\n" + pixels)
```

#plate("postcard.png", 96%)[From left to right: the original, step 20 and step 96. Look at the sky away from the Sun. Where the hell did those stairs come from?!]

Run `python3 postcard.py`. I got `20 2645 1.35` and `96 2016 4.9`. We went from 13,824 grayscale bytes to 2,645 and then 2,016 bytes, header and all. The last number on each line is the average absolute error per pixel. The two `PGM` files for viewing are exactly the same size! In the sky the brightness goes up by 2 per row. With the larger step, even that gradual change can get rounded away *inside* a block. But the next block still gets to pick a different average.

Let's catch the guy who made the first stair. Try `sky = [row[:8] for row in picture[:8]]`. Its rows go from 65 to 79, so the average is 72. After subtracting 128, the DC coefficient is $8 times (72 - 128) = -448$. The biggest of the other coefficients is only about 36.4 in absolute value. Divide by 96 and round. We have a −5 followed by 63 zeros!

How big is `pack(sky, 96)`? `code(-5)` gives us `0001011`. Seven bits plus 63 bits plus two bits of padding make 9 bytes. With our header that's 17. Now try `unpack(pack(sky, 96))`. All the pixels have the very same value, $128 - 5 times 96 \/ 8 = 68$. Do the same thing with `picture[8:16]`, again keeping just the first eight columns. You should get 92. Between the last row of one square and the first row of the next we used to go from 79 to 81. Now we jump from 68 to 92!

Try filling the picture with 128s. Even a completely empty sky costs us $13824 \/ 8 + 8 = 1736$ bytes! Can you think of a way to say “the rest of this square is zero” all at once?

That's one of the tricks in baseline JPEG. It also codes the *change* in the quantized DC coefficient from one block to the next in the same component, uses a table of quantization steps, visits the other coefficients in a zigzag and uses Huffman codes for categories and runs. We've borrowed the 8 by 8 DCT and the idea of quantizing before coding. Renaming `sun20.sp1` to `sun.jpg` won't fool a JPEG reader!

By the way, those ugly steps were particularly visible because I was trying to change the brightness of the sky *gradually*. How would you do that if I only gave you the colors at the two ends?

== Gradients and interpolation <gradients>

Remember how we guessed the sample at position 5.5 of a sound? Now I have a color at the left side of my picture and another color at the right side of it. What color should I put in the middle? Let's do the same linear interpolation, this time for each of the 3 components separately:

```python
def interpolate(a: Color, b: Color, x: float) -> Color:
    return Color(a.r + (b.r - a.r) * x,
                 a.g + (b.g - a.g) * x,
                 a.b + (b.b - a.b) * x)

def color_of(x, y, width, height):
    return interpolate(Color(0, 0, 0.3), Color(1, 0.8, 0),
                       x / (width - 1))

save_ppm(render(color_of, 800, 120), "gradient.ppm")
```

#plate("gradient.png", 70%)[The first pixel gets 0 as the coefficient of interpolation and the last one gets 1. That's why we subtracted 1 from the width! Use at least two columns.]

// example: adding-the-4th-dimension

What if we put the steps one after another in time? Try #lab("adding-the-4th-dimension")[a movie in twenty frames].

== Tracing rays backwards from the eye <ray-tracing>

Here's the trouble with our movie. We can slide the cutout around all day without ever telling our program where the Sun is! If we wanted the actual phases of the Moon, we'd be much better off giving the computer a ball and a light and letting *it* figure out which part of the ball should be dark.

Imagine putting a lamp, a ball and a camera in an empty room. How many rays of light are you going to have to send out of the lamp before one of them hits the ball, bounces off it and goes through the tiny opening of your camera?! And what if I want it to end up at a *particular pixel* of the picture?

Let's do the whole thing backwards! I'll start at the eye, look through that pixel and ask what I hit first. Now I can stand at that point and look at the lamp to see if anything is in the way. And if the ball is shiny, I'll have to look in yet another direction to see what's reflected on it. This is called *_ray tracing_*.

Here are the files in `examples/3` in case you get lost. Keep them together and run whichever one you like. If you're typing along, stick to `pictures.py` and run each stage before changing it:

#table(
    columns: (26%, 35%, 39%),
    table.header([Checkpoint], [Look for], [Keep for later]),
    [`sphere.py`], [A stretched ball], [The corrected camera],
    [`floor.py`], [Tiles under the ball], [The floor and sphere],
    [`reflection.py`], [Tiles on the ball], [The image as `texture`],
    [`shadow.py`], [A soft shadow], [The square lamp],
    [`triangle.py`], [Three color weights], [The pixel test],
    [`cube.py`], [One cube drawn twice], [This module for `meshes.py`],
    [`meshes.py`], [Two ways to make a ball], [`pyramid.obj`],
    [`teapot.py`], [A hole in the handle], [`patches.py` and `teapot.json`],
)

In our imaginary room the light travels along straight lines between objects. To tell you where a ray starts I'll give you three numbers. To tell you which way it goes I'll give you three more. Let's use the same class, a 3D vector, for both of these jobs.

```python
class Vec3D:
    def __init__(self, x, y, z):
        self.x = x
        self.y = y
        self.z = z
```

For `a + b`, Python will call `a.__add__(b)`. Let's insert the following methods inside `Vec3D`. Whenever you see `# ...`, keep the previous contents of the class. Don't run the new `class` line by itself! When we change a method with the same name later, replace just that method. If you rerun the file from scratch, remove earlier calls to `save_ppm` which depended on the old version.

```python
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

+ Dot-product: Calculates how aligned the vectors are. The dot-product of two vectors of fixed lengths is at its maximum when both vectors are pointing in the same direction. The dot-product of two vectors is a scalar value, which can be calculated in two ways:

  - $arrow(A) dot.op arrow(B) = A_x B_x + A_y B_y + A_z B_z$
  - $arrow(A) dot.op arrow(B) = \| arrow(A) \| thin \| arrow(B) \| cos \( theta \)$

+ Cross-product: Gives us a direction perpendicular to two nonparallel vectors. The length of the cross-product of two vectors of fixed lengths is at its maximum when the vectors are perpendicular to each other. The result of a cross-product is a vector perpendicular to both vectors, and its length is equal to the product of the lengths of the vectors multiplied by the sine of their angle. Assuming the cross-product of $arrow(A)$ and $arrow(B)$ is $arrow(C)$, the elements of $arrow(C)$ can be calculated with the following formula:

  - $C_x = A_y dot.op B_z - A_z dot.op B_y$
  - $C_y = A_z dot.op B_x - A_x dot.op B_z$
  - $C_z = A_x dot.op B_y - A_y dot.op B_x$

  Alternatively, you can calculate the length of a cross-product using this formula:

  - $\| arrow(C) \| = \| arrow(A) \| thin \| arrow(B) \| sin \( theta \)$

Let's go ahead and implement these operations as methods on our `Vec3D` class:

```python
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

Reminding you of high-school math, a 2D vector's length could be calculated by summing the square of vector elements and taking its root, the length of a 3D vector can also be calculated using a similar approach:

$ \| arrow(A) \| = sqrt(A_x^2 + A_y^2 + A_z^2) $

Alternatively, we can calculate the length of a vector by taking the square root of the vector, dotted with itself:

$ \| arrow(A) \| = sqrt(arrow(A) dot.op arrow(A)) $

```python
class Vec3D:
    # ...

    def length(self):
        return math.sqrt(self.dot(self))
```

Another useful operation is multiplication of a vector by a scalar. We are going to override the multiplication operator in order to have this operation in our `Vec3D` class:

```python
class Vec3D:
    # ...

    def __mul__(self, other):
        return Vec3D(
            self.x * other,
            self.y * other,
            self.z * other,
        )
```

The normalized version of a non-zero vector $arrow(A)$ is defined as a vector with length $1$ that has the same direction as vector $arrow(A)$. Based on the definition, we can calculate the normalized vector by dividing the elements of the vector by the length of the vector:

$ "norm" \( arrow(A) \) = frac(arrow(A), \| arrow(A) \|) $

```python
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

#plate("rtc.svg", 69%)[Shooting rays from an imaginary eye. Some of them don't hit anything!]

Assuming our imaginary eye is located at $arrow(E)$, looking at an object at $arrow(T)$, let's put a square plane in front of the eye, with its center $arrow(C)$ one unit away from the eye. Obviously, the direction of $accent(E C, ⃗)$ should be the same as the direction of $accent(E T, ⃗)$. Since the size of $accent(E C, ⃗)$ should be 1, we may conclude that $accent(E C, ⃗)$ is the normalized version of $accent(E T, ⃗)$.

Now, assuming we have the position of the left-down corner of this plane ($accent(L D, ⃗)$), and we want to render a $W times H$ resolution image, we may loop through each of the pixels on the image and calculate the corresponding 3D point located on the 3D plane (Let's name it $arrow(P_(i j))$), in order to calculate the ray that starts from $E$ and goes in the direction of $accent(E P_(i j), ⃗)$. Let's call the vectors going from the bottom-left corner to the right and to the top of our plane $arrow(R)$ and $arrow(U)$:

$ arrow(P_(i j)) = accent(L D, ⃗) + frac(i + 0.5, W) arrow(R) + (1 - frac(j + 0.5, H)) arrow(U) $

Why did I add 0.5? I want the ray to go through the center of the pixel, not its corner. And remember that we stored the *_top_* row of the picture first, so when $j$ is zero we have to go almost all the way up! Let's hold the position and direction of a ray in a separate `Ray` class. We'll always give it a normalized direction:

```python
class Ray:
    def __init__(self, pos, dir):
        self.pos = pos
        self.dir = dir
```

The rays we are generating are going to propagate through an `Environment` and hit objects. Let's assume an `Environment` is made of objects and light-sources. The `Environment` class is going to have a `trace_ray` function, which accepts a ray as input, and will return the corresponding color as its output.

```python
class Environment:
    def __init__(self, objs, lights):
        self.objs = objs
        self.lights = lights

    def trace_ray(self, ray: Ray):
        return black
```

So far we have a very useless universe. No matter where you look, you see nothing! We can use the PPM image generator we developed in the previous sections in order to calculate a ray-traced scene. We just need to reimplement the `color_of` function to calculate each pixel according to the environment:

```python
env = Environment([], [])

def color_of(x, y, width, height):
    p = ld + r * ((x + 0.5) / width)
    p = p + u * (1 - (y + 0.5) / height)
    direction = (p - e).norm()
    ray = Ray(e, direction)
    return env.trace_ray(ray)
```

We just saw that we can calculate the initial rays coming out of an imaginary eye if we have the vectors $accent(L D, ⃗)$, $arrow(U)$ and $arrow(R)$, but how can we calculate the vectors themselves?

Assuming our imaginary eye is located at $arrow(E)$ and the target object it is looking at is located at $arrow(T)$, the direction of the eye would be $"norm" \( arrow(T) - arrow(E) \)$. Adding this vector to $arrow(E)$, we'll have a new point that is 1 unit away from the eye: $arrow(C) = arrow(E) + "norm" \( arrow(T) - arrow(E) \)$.

The point $arrow(C)$ can be considered as the center of the square plane that we are going to pass our rays through.

Now, remember the definition of cross product: it's a vector that is perpendicular to both input vectors. Let's calculate the cross-product of $accent(E C, ⃗)$ and a vector that is pointing up $\( 0 \, 1 \, 0 \)$ to see what happens. The result will be a vector that is perpendicular to both $accent(E C, ⃗)$ and the up vector. It'll be pointing to the right of the camera plane (Read about the right-hand rule). Let's normalize the result and call it $arrow(R)$. Now calculate the cross-product of $arrow(R)$ with $accent(E C, ⃗)$, and you will get another vector that is pointing to the top of the camera plane, it's $arrow(U)$!

Both of the $arrow(R)$ and $arrow(U)$ vectors will be of size 1. In case we want the size of the camera plane's edges to be 1, we can calculate the bottom-left corner as $accent(L D, ⃗) = arrow(C) - arrow(U) / 2 - arrow(R) / 2$.

Finally, the resulting camera plane will be a unit square that is 1 unit away from $arrow(E)$, facing the target object at $arrow(T)$.

The vectors are visualized below, but it's better to experiment with those vectors yourself. Just don't look straight up or down for now. The first cross-product would have length zero. We'd need a different reference for “up”, e.g. the z axis.

#plate("eye.svg", 67%)[Calculation of eye-generated rays for a very high resolution picture of 6 by 6 pixels!]

Given the calculations described above, here is the final code calculating everything:

```python
e = Vec3D(0, 50, 0)  # Eye/Camera
t = Vec3D(0, 0, 100)  # Target

ec = (t - e).norm()

c = e + ec  # Center of camera plane
r = ec.cross(Vec3D(0, 1, 0)).norm()
u = r.cross(ec).norm()
ld = c - r * 0.5 - u * 0.5 # Left-bottom of the plane
```

We are ready to discuss the implementation of the `trace_ray` function! Let's start with a very simple one: we would like to check if the ray intersects with a sphere. If it does, we would like to return the red color, otherwise black. Since spheres are not the only kind of objects we are going to draw in our ray tracer, it's good to implement things in an object-oriented way already. We'll have a base class `Shape` with three functions:

+ The `intersects` function will accept a `Ray` and either return the distance to the first intersection point or `None` (If the ray doesn't intersect with the object).
+ The `color_of` function will accept a point on the object (As a `Vec3D`) and return the color of the given point on the object.
+ `norm_at` will give us a unit vector perpendicular to the surface at that point. We'll find a use case for this one when we get to lighting!

```python
class Shape:
    def intersects(self, ray: Ray):
        raise NotImplementedError()

    def color_of(self, pos: Vec3D):
        raise NotImplementedError()

    def norm_at(self, pos: Vec3D):
        raise NotImplementedError()
```

Imagine you are walking on a straight line and I put a ball somewhere near your path. What's the closest you'll ever get to the center of the ball? Drop a perpendicular from the center to the line. The distance from your starting point to the foot of this perpendicular (With a minus sign if it's behind you) can be calculated using a simple dot-product, `tca` in the code below. Now you have a right triangle, so you can calculate the length of the perpendicular too!

The infinite line intersects the ball twice if that length is smaller than the radius. But both intersections may be behind you! Let's call the distance from the foot of the perpendicular to either intersection `thc`. Another right triangle gives us `thc` from the radius and the perpendicular distance. Now test `tca - thc` and `tca + thc`, in that order. We want the first positive distance. Start inside the ball and only the second one is positive!

#plate("chord.svg", 78%)[With a unit ray direction the projection gives us the distance `tca`. In this example the perpendicular has length 3, the radius is 5, so the two hits are 4 units on either side of the foot.]

```python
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

Let's send a ray from the origin along `(0, 0, 1)` and put the center of a ball of radius 5 at `(3, 0, 10)`. `tca` is 10, `d2` is $109 - 100 = 9$ and `thc` is 4. We enter the ball at 6 and leave it at 14. Now start the ray at `(0, 0, 8)`. We're inside the ball! The entrance is 2 units behind us and the exit is 6 units ahead. Returning `None` at the first negative answer would make the exit disappear.

Now we can start seeing the sphere! Replace the `trace_ray` method of `Environment` with this one. Just in case we later decide to put more than one object in our universe, let's find the closest one:

```python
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

If you render the sphere on an 800×600 image, you'll see that the sphere looks a bit skewed. That's because the imaginary camera plane we calculated is a unit square, but the aspect ratio of the final image (In this case, 4/3) does not match the aspect ratio of the camera plane. In order to solve this, you may just apply the ratio difference to the $arrow(R)$ vector. Don't forget to recalculate the bottom-left corner too!

```python
ASPECT_RATIO = WIDTH / HEIGHT
r = ec.cross(Vec3D(0, 1, 0)).norm() * ASPECT_RATIO
ld = c - r * 0.5 - u * 0.5
save_ppm(render(color_of), "sphere.ppm")
```

#plate("aspect.png", 87%)[Before and after fixing the aspect ratio. After all this trouble, we have managed to draw a circle again!]

=== The checkerboard plane! <the-checkerboard-plane>

We just rendered a 3D sphere, but the result is not impressive, since it just looks like a 2D circle. Let's put it on a checkerboard. First we need a plane. Remember the equation of a line? We can also describe a plane with a very simple equation: $arrow(P) dot.op arrow(N) + b = 0$, where $arrow(N)$ is perpendicular to the plane. E.g. if $arrow(N) = \( 0 \, 1 \, 0 \)$ and $b = 23$, then all points with $y = - 23$ are on our plane. Which is very convenient since that's exactly where the bottom of our ball is!

Substitute `ray.pos + ray.dir * t` for $arrow(P)$ and solve for $t$. Now how do we figure out the color? We'll supply a unit normal and use a horizontal floor. If we tilted the floor we'd want to tilt the two directions along which we count tiles too. Divide the x and z coordinates by the size of a tile, round down and add up the results. Moving to a neighboring tile will turn an even number into an odd one and vice versa.

```python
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

#plate("checker.png", 55%)[How many tiles did we put in our scene? An infinite number of them!]

== Lighting <lighting>

After adding the checkerboard plane, you can start to see the 3D-ness of the output, but the whole scene still looks somehow soulless. It's as if every point on our ball was emitting the same amount of light! That's why the sphere we rendered doesn't look much different from a simple 2D circle. Let's put a lamp in our scene and see how much of a difference it makes.

Just like how we abstracted away `Shape`s, we can also define a base class for every `Light` we are going to implement like this:

```python
class Light:
    def apply(self, env, ray, point, norm):
        raise NotImplementedError()
```

The `apply` function accepts a few different arguments that may come in handy when calculating the light intensity at a point. Not all kinds of light sources are going to need all of them. For example, we may have `AmbientLight`s, which will just add a constant amount of light to every point in the scene:

```python
class AmbientLight(Light):
    def __init__(self, col: Color):
        self.col = col

    def apply(self, env, ray, point, norm):
        return self.col
```

*_Point lights_*

Imagine a lamp as small as a dot, emitting light in all directions. Such a lamp doesn't exist, but it's very easy to describe with math! We call it a *_point light_*.

Shine a flashlight on a piece of paper. Now tilt the paper. The same beam has to cover a larger area! The light arriving per unit area picks up a factor of $cos \( theta \)$, where $theta$ is the angle between the surface normal and the direction towards the light. That part is geometry. The extra assumption in *_Lambertian reflectance_* is that a lit patch looks equally bright from every viewing direction on its lit side. So our calculation won't ask where the eye is. We'll also ignore the distance to the lamp for now and put it back when we build a ball out of triangles.

#plate("lambertian.svg", 77%)[The more aligned the normal vector and the vector towards the light source are, the brighter the point gets.]

So how do we find $cos \( theta \)$? Since dot-products have the cosine factor in them, we can use the dot-product of the two normalized vectors! If we get a negative number, the light is on the other side of the surface.

```python
class PointLight(Light):
    def __init__(self, pos: Vec3D, col: Color):
        self.pos = pos
        self.col = col

    def apply(self, env, ray, point, norm):
        direction = (self.pos - point).norm()
        intensity = max(norm.dot(direction), 0)
        return self.col * intensity
```

There is a very funny bug in our lamp. Put your hand between it and the checkerboard. Did the position of the lamp change? How about the normal of the checkerboard? Well, these are all the guy doing the multiplication knows about! Our lamp shines right through your hand.

== Shadows and recursive reflections <the-power-of-recursion>

What if the light coming from a point light is blocked by a second object? Then we should have a shadow. Well, we have already implemented a function that tells us what we see when we look in a certain direction. What prevents us from putting our eye on the checkerboard and looking at the lamp?! Keep `PointLight`. We'll give a subclass called `ShadowLight` the ability to ask that question.

```python
EPSILON = 0.0001

class ShadowLight(PointLight):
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

That `EPSILON` is a very dirty hack! Due to the limited precision of our floating point numbers, we might have put our eye a little bit *_inside_* the checkerboard. Now no matter where the lamp is, all we'll see is the checkerboard itself! We move the starting point a very small distance towards the lamp to avoid this. That little distance depends on the scale of the scene. Don't expect it to work if you shrink the whole universe to the size of `EPSILON`! Also, if there is an object *_behind_* the lamp, it has absolutely nothing to do with our shadow.

Now, what if the surface is a mirror? Remember the paths we didn't bother tracing when we were simulating the echo of our voice? Let's trace a few of them this time! Imagine drawing an arrow from the point of intersection back towards your eye. The part of the arrow pointing along the normal has a length of `norm.dot(towards_eye)`. Keep this part, and negate the rest. You'll get the direction we have to look in to see what's reflected in the mirror!

*Insert in* `Vec3D`:

```python
class Vec3D:
    # ...

    def reflect(self, towards_eye):
        along = self * self.dot(towards_eye)
        rest = towards_eye - along
        return along - rest
```

`self` is the unit normal here. Now the only problem is to calculate the color of a ray starting at a point and going in a given direction. Wait a minute! Isn't that the very same problem we are trying to solve in `trace_ray`?! Replace its implementation in `Environment`:

*Replace* `Environment.trace_ray`:

```python
class Environment:
    # ...

    mirror = 0.2

    def trace_ray(self, ray, depth=0):
        nearest, nearest_dist = self.nearest_hit(ray)

        if nearest:
            isect_point = ray.pos + ray.dir * nearest_dist
            norm = nearest.norm_at(isect_point)
            l = Color(0, 0, 0)

            for light in self.lights:
                l += light.apply(self, ray, isect_point, norm)

            col = nearest.color_of(isect_point) * l

            if self.mirror and depth < 3:
                refl_dir = norm.reflect(-ray.dir).norm()
                start = isect_point + refl_dir * EPSILON
                reflected = Ray(start, refl_dir)
                refl_col = self.trace_ray(reflected, depth + 1)
            else:
                refl_col = black

            return col * (1 - self.mirror) + refl_col * self.mirror
        else:
            return black


lamp = ShadowLight(Vec3D(45, 70, 40), white * 0.8)
ambient = AmbientLight(white * 0.2)
env = Environment(objects, [ambient, lamp])
texture = render(color_of)  # Keep the picture for later!
save_ppm(texture, "reflection.ppm")
```

#plate("reflection.png", 64%)[Look at the bottom of the ball. We didn't put a single tile on the ball itself!]

I assumed all of our objects are 20% mirror, including the checkerboard itself. What do you think will happen if I put two mirrors in front of each other and remove the `depth < 3` condition?!

Before the call to `render`, try `env.mirror = 0`. Run it once with `PointLight` instead of `ShadowLight` and once with `ShadowLight`. Give the ball its mirror back and keep the shadow for the next experiment. Compare the *bottom* of the ball with the floor it sits on. Which of the two changed when you turned on shadows?

== Soft shadows by random sampling <monte-carlo-method>

Although the outputs you are getting from your ray-tracer are already amazing, we still can't claim that they look photo-realistic, and an important reason is that in reality, light that is not even heading towards your object may still have some effect on it. Turn on a lamp in your room and point it at the ceiling. Can you still read this book? I'm going to leave that problem of indirect illumination for you. Here is another one we'll actually solve. How many lamps have you seen in your life that have absolutely no size?!

Since we can't take an infinite number of paths into account, a solution might simply be to sample a lot of random ones and take an average of their contributions. This is also known as the Monte Carlo method.

Imagine a square lamp on the ceiling. How much of it can I see from here? Instead of shooting one ray at the center, pick random points on the square.

```python
import random
import math

# Random number between (-1, 1)
def rand():
    return random.random() * 2 - 1
```

// example: darts

```python
class SquareLight(PointLight):
    def apply(self, env, ray, point, norm):
        result = black
        count = 12
        for i in range(count):
            offset = Vec3D(rand() * 25, 0, rand() * 25)
            light = ShadowLight(self.pos + offset, self.col)
            sample = light.apply(env, ray, point, norm)
            result += sample * (1 / count)
        return result


random.seed(42)
square = SquareLight(lamp.pos, lamp.col)
env = Environment(objects, [ambient, square])
save_ppm(render(color_of, 480, 360), "soft.ppm")
```

#plate("soft.png", 51%)[Look at the edge of the shadow. We have managed to make it softer and dirtier at the same time!]

#plate("lighting.png", 100%)[The same crop five times: flat colors, diffuse lighting, shadows, reflections, then a square lamp. The sphere was already shading itself in the second picture. It wasn't stopping any light from reaching the floor yet!]

Try increasing `count` and see what happens to the dirt. We are still only averaging direct contributions of our imaginary point lights. And by the way, why didn't I divide `result` by `count` *_after_* the loop? Remember what we did to numbers bigger than 1 in the constructor of `Color`?

For a quick experiment, change `480, 360` to `120, 90` and start with one sample. Now try twelve. That's 12 shadow tests instead of one at each lit point, but our picture of the light source is getting less noisy.

== Triangle meshes and bounding volumes <beyond-spheres>

What if I wanted to render a teapot? How many spheres do I need to put beside each other to make something that looks like the handle of a teapot?! A very popular way of describing a 3D object is to cover its surface with a bunch of tiny triangles. Such a collection of triangles is known as a *_triangle mesh_*.

Fortunately we already know how to intersect a ray with a plane. Given three corners of a triangle, `a`, `b` and `c`, how do we get a vector perpendicular to its plane? Take the cross-product of two of its sides! Now there is only one little problem left, our plane extends to infinity in all directions, but our triangle doesn't!

Imagine walking on the sides of a triangle, starting from A, going to B, then C and back to A. If I stand somewhere inside the triangle, I'll always be on the same side of you, e.g. on your left. If I'm outside the triangle, at least once during your journey I'll be on the other side. Now take the cross-product of the vector pointing from A to B and the vector pointing from A to me. If I go to the other side of the line, the direction of that cross-product will reverse! We can check its direction by taking a dot-product with the normal we just calculated:

```python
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

Something doesn't add up. Imagine one of those astonishingly good renderings you see in animated movies. Say we have a billion triangles in the scene. Go back to `nearest_hit`. A billion intersection tests, per ray?! Even for a pixel where all I'm going to see is the sky?

Is it really necessary to ask all those triangles? Suppose just the teapot is made of a million of them. Here is a very stupid optimization: put the whole teapot inside an imaginary sphere. If the ray doesn't even hit the sphere, how the hell is it going to hit the teapot?!

Put a sphere around half the triangles and another around the other half. Keep splitting until each sphere holds at most two triangles. This search tree is a *_bounding volume hierarchy_* (BVH). We sort by the x coordinates of the centers before each split. Give it at least one triangle and no three collinear corners in a triangle. What happens if the spheres overlap?

```python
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

We didn't even have to change `trace_ray`! We'll try this with a much more complicated object than a teapot, a cube (!), as soon as we have a function that can generate its triangles for us!

== Rasterization: which pixels belong to me? <rasterization>

Before drawing the cube, I want to try something. Suppose a very small triangle ends up in the top left corner of an 800 by 600 picture. Why should the poor pixel in the bottom right corner even have to ask if it can see that triangle?!

So far we have been making it cheaper for a pixel to find the triangles it might see. Let's turn the whole thing upside down. I'll give each triangle the job of finding the pixels it covers. This is called *_rasterization_*. It's very popular in video games, where you don't have much time to draw the next frame.

Project the three corners of a triangle onto the screen. Which pixels are inside?

When I wrote my first rasterizer, I derived the equation of the line for each of the three edges. Then I went from the maximum y all the way down to the minimum y, one horizontal line at a time. For each of these lines, called a *_scanline_*, I calculated where it intersected the edges of the triangle and filled the pixels in between. It worked pretty well, and I came up with the whole thing myself using nothing more than common sense and high-school math!

While writing this book I found a much simpler way of doing it. Find the smallest rectangle with horizontal and vertical sides that contains the triangle. How? Just find the minimum and maximum x and y among those three points! Now visit *every* pixel in that rectangle and ask it whether it's inside the triangle or not.

Sounds like a waste of time, right? Well, the test is so cheap that we can afford to waste a bit of time! Of course, if I draw a very long, very skinny triangle diagonally across your screen, you might prefer my first rasterizer.

We already have `Vec2D`. Let's put three of them in a `Triangle2D`:

```python
class Triangle2D:
    def __init__(self, a: Vec2D, b: Vec2D, c: Vec2D):
        self.a = a
        self.b = b
        self.c = c
```

Remember the three cross-products we calculated to see if a point is inside a triangle? If you put a zero in the z component of all those points, only the z component of the cross-product will survive. Let's call it `side`. Its sign will tell us which side of a line we are on. Now if you happened to give me the vertices in the reverse order, all the signs will be reversed! So I'll divide each result by the one I get for the opposite corner of the triangle.

`side(a, b, c)` gives us twice the signed area of ABC. Draw lines from P to the corners. Call the fraction of the area opposite A (the area of PBC divided by that of ABC) `u`. Call the other two fractions `v` and `w`, opposite B and C respectively. What do the three weights add up to?

#plate("barycentric.svg", 66%)[Moving P towards A makes the triangle opposite A bigger. When P reaches A, its share becomes 100%.]

What happens to these numbers at the point A itself? We get `1, 0, 0`. Halfway between A and B? `0.5, 0.5, 0`. Just like we can locate a point on a rectangular piece of paper using x and y, we can locate a point on a triangular piece of paper using three numbers called its *_barycentric coordinates_*:

$ P = u A + v B + w C quad quad u + v + w = 1 $

Did we just invent a third dimension for a piece of paper?! Once you know `u` and `v`, you already know `w = 1 - u - v`. As long as our three corners aren't on a straight line there's exactly one such triplet for any point in the plane. If all three numbers are between 0 and 1, the point is inside the triangle or on its border. I'll calculate all three the same way, at the center of each pixel:

```python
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

Take a much smaller triangle with corners `(0, 0)`, `(4, 0)` and `(0, 4)`. Does pixel `(1, 0)` get painted? Its center is `(1.5, 0.5)`. The three calls to `side` give us 8, 6 and 2. Divide by 16 and we get `0.5, 0.375, 0.125`. Check by going the other way: only the second corner contributes anything to x, and $4 times 0.375 = 1.5$. Only the third contributes to y. Now try pixel `(3, 1)`. It passed our rectangle test. Which of the three numbers kicks it out?

Let's do something cool here. Recall that the three numbers we just calculated are all in the range 0 to 1. So are the three components of a `Color`!

```python
for x, y, u, v, w in pixels(tri, 400, 300):
    rows[y][x] = Color(u, v, w)
save_ppm(rows, "weights.ppm")
```

#plate("filled.png", 50%)[The very same pixels. On the right you can actually *see* the barycentric coordinates! A is red, B is green and C is blue.]

Follow the edge from A to B. There's no blue anywhere along it. The little triangle opposite C has flattened into a line, so its area is zero. Now look at the center of gravity. All three colors are there in equal amounts, but we have only a third of each. That's why the center looks dark gray instead of white.

By the way, if we split a 4 by 4 square along the diagonal from `(0,0)` to `(4,4)`, how many pixels will we visit? Ten for each triangle! The four centers exactly on the diagonal belong to both because of `>= 0`. Keep that in mind when we draw our cube. A common solution is to include only certain edges in a tie (Look up the top-left rule).

== Moving the world with matrices <matrices-programmable-math-objects>

If you remember, in our ray tracer we had a camera somewhere in the world and we could send a ray from it in any direction we wanted. In our rasterizer I'm going to nail the camera to the origin $\( 0 \, 0 \, 0 \)$, looking in the direction of the negative z axis.

So, how the hell do we move the camera one meter to the right? Well, we move the whole universe one meter to the left! We can even rotate the universe to make the camera feel as if it's looking in a different direction. Before passing a 3D point to the rendering function, we'll apply a *_transformation_* to put it in its new location.

These transformations are done through matrices! There are matrices that apply certain geometric changes when multiplied by vectors.

Assuming our points are represented by 4D vectors where the last element is 1, we can invent a matrix that can move a point by adding an offset vector to it when multiplied by the original vector. This matrix is known as a *_translation_* matrix. Assuming we want to move our vector $\( x \, y \, z \)$ by $\( T_x \, T_y \, T_z \)$, the translation matrix works as follows:

$ mat(delim: "[", 1, 0, 0, T_x; 0, 1, 0, T_y; 0, 0, 1, T_z; 0, 0, 0, 1) times mat(delim: "[", x; y; z; 1) = mat(delim: "[", x + T_x; y + T_y; z + T_z; 1) $

Why did we add a fourth element? Try moving the point $\( 0 \, 0 \, 0 \)$ by multiplying it by any 3 by 3 matrix you can think of. Good luck!

What if the three numbers specify a direction instead of a point? Should translating the whole world change the direction of your nose?! Put a 0 in the fourth position and the translation disappears. Our `apply` function below assumes you gave it a point.

Nothing explains the concept better than a piece of code. Since all of the transformation matrices we use in this section are 4 by 4 matrices, let's define a `Matrix4x4` class for this use and add methods for creating different transformation matrices:

```python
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

Now, here is an interesting fact about transformation matrices: because of the _Associative Property of Multiplication_ of matrices ($A times \( B times C \) = \( A times B \) times C$), they can be combined with each other, resulting in new 4×4 transformation matrices that behave as if each matrix is applied to the vector one after the other. This literally means that you can compress as many transformation matrices as you want into a single matrix. As an example, if you multiply two translation matrices which move a point by $\( T_(x_1) \, T_(y_1) \, T_(z_1) \)$ and $\( T_(x_2) \, T_(y_2) \, T_(z_2) \)$ respectively, you will get a new translation matrix that moves a point by $\( T_(x_1) + T_(x_2) \, T_(y_1) + T_(y_2) \, T_(z_1) + T_(z_2) \)$.

Transformation matrices are not limited to moving points by an offset. There are transformation matrices for rotating objects around different axes too!

$ R_x \( theta \) = mat(delim: "[", 1, 0, 0, 0; 0, cos \( theta \), - sin \( theta \), 0; 0, sin \( theta \), cos \( theta \), 0; 0, 0, 0, 1) $

$ R_y \( theta \) = mat(delim: "[", cos \( theta \), 0, sin \( theta \), 0; 0, 1, 0, 0; - sin \( theta \), 0, cos \( theta \), 0; 0, 0, 0, 1) $

$ R_z \( theta \) = mat(delim: "[", cos \( theta \), - sin \( theta \), 0, 0; sin \( theta \), cos \( theta \), 0, 0; 0, 0, 1, 0; 0, 0, 0, 1) $

Let's implement all three at once. When rotating around the x axis, we leave x alone and rotate y and z. When rotating around y, we do the same thing to z and x and so on.

```python
def rotate(axis, angle):
    a, b = {"x": (1, 2), "y": (2, 0), "z": (0, 1)}[axis]
    m = Matrix4x4.translate(Vec3D(0, 0, 0))
    m.rows[a][a] = m.rows[b][b] = math.cos(angle)
    m.rows[a][b] = -math.sin(angle)
    m.rows[b][a] = math.sin(angle)
    return m
```

By the way, if I move my chair a meter to the right and then rotate it around the center of the room, is it the same as first rotating it and *_then_* moving it a meter to the right? Don't confuse associativity with commutativity! In `A * B`, it's `B` that gets applied to our points first.

== Camera matrix <camera-matrix>

Recall that we move/rotate the world around us instead of placing a camera in an arbitrary position and orientation. There is a shortcut for transforming the world as if a camera at $arrow(P)$ is looking at a target $arrow(T)$, and its upper side is pointing roughly towards $arrow(U)$. First let's move everything by $- arrow(P)$, so that the eye ends up at the origin:

$ M = mat(delim: "[", 1, 0, 0, - P_x; 0, 1, 0, - P_y; 0, 0, 1, - P_z; 0, 0, 0, 1) $

Now calculate the very same vectors we used for generating rays in our ray tracer:

$ F = "normalize" \( T - P \) $

$ R = "normalize" \( F times U \) $

$ U' = R times F $

First subtract the eye position from the point. Now take the dot-product of that displacement with $R$ to find how far to the right of our eye it is, and with $U'$ to find how far up. The translation matrix we just wrote does the subtraction for us. Notice the minus signs in the third row of the next matrix: we want points in front of us to have negative z coordinates.

$ O = mat(delim: "[", R_x, R_y, R_z, 0; U'_x, U'_y, U'_z, 0; - F_x, - F_y, - F_z, 0; 0, 0, 0, 1) $

Then the look-at matrix $L$ can be calculated as follows:

$ L = O times M $

```python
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

== Perspective and the fourth coordinate <the-magical-matrix>

Move a piece of paper twice as far away from your eye, facing you, and its image on our camera plane will be half as wide. Can we do a division with a matrix? We can at least use the last row to remember what to divide by!

Let's call the vertical field of view in radians $"FOV"$ and the aspect ratio $a$. Our camera plane is one unit away, so half its height is $tan("FOV" \/ 2)$. Let's call the reciprocal of that number $s$. Take a point in front of our eye. Its distance along the viewing direction is $d = -z$. To project it onto the plane we'll divide its x and y coordinates by $d$, and to make the top of our picture have a y of 1 we'll also multiply by $s$. The picture is $a$ times as wide as it is high, so the x coefficient should be $s \/ a$.

Now for the annoying third row. I'd like to have a number which is −1 at the nearest distance $n$ and 1 at the farthest distance $f$, where $0 < n < f$. If I put $A z + B$ in that row, after the division I'll have $-A + B \/ d$. Substitute the two distances:

$ -A + B \/ n = -1 quad quad -A + B \/ f = 1 $

Subtract the two equations to get rid of $A$, then put $B$ back in either one. We'll get:

$ A = -frac(f + n, f - n) quad quad B = -frac(2 f n, f - n) $

So here is our *_perspective matrix_*:

$ mat(delim: "[", s\/a, 0, 0, 0; 0, s, 0, 0; 0, 0, A, B; 0, 0, -1, 0) $

Assuming the output of this multiplication is $\( x \, y \, z \, w \)$, look what ended up in $w$. It's the distance along the viewing direction! Now divide the first three components by $w$. For a visible point we'll get three numbers between $- 1$ and $1$. We can map the first two to a point on a screen with resolution $W times H$:

$ P = (W frac(x \/ w + 1, 2) \, H frac(1 - y \/ w, 2)) $

```python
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

Try a square picture of 100 by 100 pixels, a 90 degree field of view (`math.pi/2`), `near=1` and `far=3`. With our eye at the origin looking down the negative z axis, the point `(1,0,-2)` becomes `(1,0,1,2)` before division, `(0.5,0,0.5)` afterwards and finally `(75,50)` on the screen. We'll keep the depth 0.5 to decide which object is hiding which, and the divisor 2 to put pictures on those objects. It's a distance along our viewing direction, not the distance from our eye!

Now turn around and look towards `(0,0,1)`. I'll put a dot two units in front of you and move it one unit in the positive x direction. Which way will it go?

```python
eye = Vec3D(0, 0, 0)
forward = Vec3D(0, 0, 1)
up = Vec3D(0, 1, 0)
camera = look_at(eye, forward, up)
lens = perspective(math.pi / 2, 1, 1, 3)
for x in [0, 1]:
    dot = Vec3D(x, 0, 2)
    screen, depth, distance = project(lens * camera, dot, 100, 100)
    print(round(screen.x), round(screen.y))
```

`50 50`, then `25 50`. To the *left*?! Remember the right-hand rule. Point your nose in the positive z direction and the top of your head in the positive y direction. Your right is `forward.cross(up)`, i.e. `(−1,0,0)`. So positive x is on your left! We turned you around. We didn't turn the x axis around with you.

Same horizontal move, same lens. Cover the last column. The screen still starts at the top left.

```
Looking      Center      One unit toward +x
  -z        (50, 50)         (75, 50)
  +z        (50, 50)         (25, 50)
```

== One cube, two renderers and a Z-buffer <d-cube>

With the tools we created in the previous sections, we are now able to render a simple 3D cube. Each side of a cube is a square, and therefore consists of two triangles. We will be coloring each side of the cube with a unique color, so that the sides are distinguishable from each other.

First, we will need a data structure for storing 3D shapes. Our data structure will be storing the 3D triangles making up that object. Let's create a Python class for this purpose and call it `Mesh`. Let's start with a simple cube-builder. Number the corners of one of the squares 0, 1, 2 and 3, going around the square. Now add 4 to each of those numbers to get the corresponding corner on the opposite side of the cube:

```
        7----------6
       /|         /|
      3----------2 |
      | 4--------|-5
      |/         |/
      0----------1
```

The three trips from 0 to 1, 3 and 4 are in the positive x, y and z directions respectively.

```python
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

```python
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

Before calling the tree faster, count the tests. In a copy of `cube.py` put `Sphere.tests = Triangle.tests = 0` after the two classes. At the very beginning of each `intersects` method insert `type(self).tests += 1`. Stop just after building `env`, before rendering.

Try `env.nearest_hit(Ray(e, ec * -1))`. Print `Sphere.tests` and `Triangle.tests`. Reset both to zero and try `env.nearest_hit(Ray(e, ec))`. How many triangles would a plain list have tested?

#table(
    columns: 4,
    table.header([Ray], [Spheres], [Triangles], [Plain list]),
    [Away from cube], [1], [0], [12],
    [Towards center], [15], [12], [12],
)

All 12 triangles, plus 15 spheres! Apparently splitting the triangles by their centers didn’t put much daylight between the spheres. A count of tests is no stopwatch either. Who said a sphere and a triangle take the same time?
As an experiment, replace `cube.trigs[0]` with `Triangle(a, c, b, face.color)` after doing `face = cube.trigs[0]` and `a, b, c = face.points`. The ray can still hit the triangle. But its normal points *into* the cube now. Look for a dark triangle on the orange face! Undo the exchange before continuing.

Now let's throw away all of our lamps, rays and bounding spheres and just draw the triangles! If we apply our magical matrix to all the corners and draw all 12 triangles, what will we get? Well, it depends on the order in which we draw them! The last triangle may be on the back of our cube and we will happily paint it on top of all the other ones!

Remember the third number we got by dividing by `w`? This number tells us how deep into our picture a point is, −1 for the nearest plane and 1 for the farthest one. Let's keep another 2D array beside our picture, and whenever we want to put a pixel on the picture, put its depth in the same location in the other array. If the guy who was there before us was closer to the camera, we'll leave him alone. This other array is known as the *_Z-buffer_*.

This depth has *already* gone through the perspective division. It varies linearly over the projected triangle, so the same area weights we used for colors work for depth too. In the loop, `w` is the third area weight, and `distances` holds the three original divisors. We only replace a pixel when `d` is strictly smaller. Who wins a tie? The first guy who got there!

```python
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

#plate("cubes.png", 84%)[The same cube seen by the same eye. On the left each pixel asked which triangle it saw (400 by 300, enlarged, with lighting). On the right each triangle asked which pixels it covered (800 by 600, flat colors on white).]

Cover one cube with a piece of paper and trace its outline. Now slide the paper over the other one. I find it amazing that we can more or less draw the same outline without sending a single ray out of our eye! Even the corner where the three visible faces meet has to end up at the same place. Can you think of a reason why comparing the *colors* of two corresponding pixels wouldn't be such a good test?

No tracing paper? Find the smallest rectangle around the pixels that differ from the top left background pixel in each file. In `traced.ppm` I get 168 by 166, in `cube.ppm` 336 by 333. Double the first pair. Close! Would this test notice a hole in the middle of a face?

Try `matrix * rotate("y", 0.3)` instead of `matrix`. Why `2 * math.atan(0.5)`? Our other camera had a plane of height 1 at distance 1. Its half angle therefore has a tangent of 0.5!

By the way, we took a shortcut here. Imagine a triangle whose three corners are at depths 0.99, 2 and 2, with `near=1` and `far=3`. Almost the entire triangle is between the planes. But one of our three calls to `project` returns `None`, and `continue` throws the *whole triangle* away! Cutting off just the little corner would leave a quadrilateral, which we could split into two triangles. This operation is called *_clipping_*. Fortunately our cube is entirely between the two planes.

== Putting a texture on the cube <barycentric-coordinates>

In the previous section, we saw how to draw a boring 3D cube with each side filled with a single color. Sometimes you'll want to use an image instead of a plain color on the sides of your object.

Putting image textures on a triangle is a straightforward process: when drawing the 2D triangle, for each of the pixels you are putting on the screen, you must somehow calculate the respective location on an image that the color should be fetched from.

Remember the three numbers we used as red, green and blue? What if I multiply the three *3D* vertices of the triangle by those very same numbers and add them up? Wouldn't that give me the exact point on the original triangle that I'm looking at?! Then I could use those numbers for anything I had stored at the corners, e.g. colors, normals or the coordinates of a point on a photograph!

If the three corners are at the same depth, this works beautifully. There is a little bug here though. Imagine one end of a stick is twice as far from us as the other one. Mark the middle of the stick and take a picture of it. Do you expect the mark to be in the middle of the picture of the stick?! No, the half closer to you will look bigger!

Let's go backwards through the projection. If I mix two world points and project the result, the division by depth turns each weight into that weight times the point's depth, divided by the mixed depth. To undo that multiplication I have to divide the *screen* weights by their respective depths and make them add up to one again. For example, if the two ends of the stick were at distances 1 and 2 along the viewing direction, the point halfway along its *_picture_* corresponds to weights proportional to $0.5 \/ 1$ and $0.5 \/ 2$ on the stick. Divide both by their sum and you'll get $2 \/ 3$ and $1 \/ 3$. That's why I insisted on keeping `distances`!

```python
def on_surface(weights, distances):
    coeffs = [a / d for a, d in zip(weights, distances)]
    total = sum(coeffs)
    return [c / total for c in coeffs]
```

Wait a minute. Should we go back and fix our Z-buffer too?! Use the same stick, with `near=1` and `far=3`. Halfway along its picture we're a third of the way along the stick, so the distance along the viewing direction is $d = 1 + 1 \/ 3 = 4 \/ 3$. The third row of the projection matrix followed by the division gives us a depth of $2 - 3 \/ d$, i.e. $-0.25$ at that point. Now do what the Z-buffer did. At the ends we get −1 and 0.5. Average them. We got −0.25 again!

Look at `total`. For our stick it's $0.5 \/ 1 + 0.5 \/ 2 = 0.75$, the *reciprocal* of the distance we just calculated. In fact, if you use the weights returned by `on_surface` to mix the three distances, each division cancels a multiplication and you're left with `1 / total`. That's why a constant plus a multiple of reciprocal distance can be mixed directly on the screen. Our photograph doesn't have that convenient property.

Let's put the corners of the square at `(0, 1)`, `(1, 1)`, `(1, 0)` and `(0, 0)` of our texture, starting from the bottom-left. We'll use the same diagonal we used in `Mesh.cube`:

```python
for i, tri in enumerate(cube.trigs):
    if i % 2 == 0:
        tri.uv = [(0, 1), (1, 1), (1, 0)]
    else:
        tri.uv = [(0, 1), (1, 0), (0, 0)]

def textured(tri, weights, distances):
    coeffs = on_surface(weights, distances)
    x = y = 0
    for coeff, (s, t) in zip(coeffs, tri.uv):
        x += s * coeff
        y += t * coeff
    row = texture[round(y * (len(texture) - 1))]
    return row[round(x * (len(row) - 1))]
```

After all the time we spent writing a ray tracer to draw one ball on a checkerboard, I'd like to get at least six pictures out of it! When we made `reflection.ppm` I kept the result of `render` in `texture`. Let's paste it on every face of the cube:

If you skipped the reflections and want to try the texture right away, set `texture = render(disks, 512, 512)` using the `disks` function from #trail(3, "images-as-signals")[the image filtering experiment]. You don't need to do an FFT. Or use a two-by-two list of colors like `four.ppm`. The lookup uses the size of the list you give it!

```python
save_ppm(rasterize(cube, matrix, textured), "textured.ppm")
```

#plate("perspective.png", 94%)[On the left we used the screen weights directly. On the right we divided by the depths first. Compare the shape of the ball on the top face.]

Try replacing `a / d` with just `a` in `on_surface`. Look at a tile near the diagonal separating the two triangles. The two halves agree on the diagonal itself, but the tiles change direction there! Put the division back. We'll need it for something completely unrelated to photographs.

=== Where did I put my lamp? <raster-light>

Let's put our point light back in the scene. We need the angle the normal makes with the direction towards the light. But the direction from *where* to the light? In our ray tracer we had to go through all the trouble of intersecting a ray with a triangle to find that point. Look what we can do now:

```python
bulb = Vec3D(-1, 2, 3)

def lit(tri, weights, distances):
    a, b, c = tri.points
    u, v, w = on_surface(weights, distances)
    point = a * u + b * v + c * w
    delta = bulb - point
    cosine = max(0, tri.normal.dot(delta.norm()))
    return tri.color * (0.12 + 8 * cosine / delta.dot(delta))
```

Draw an imaginary sphere around the lamp. Now double its radius. The same amount of light is going through a surface *four times* as big! That's why I divided by `delta.dot(delta)`, the square of the distance. I picked 8 for the strength of the lamp and cheated a bit by adding 0.12 everywhere so you can still see the back of the object. Try `lit` instead of `flat` in the call to `rasterize`. Don't put the lamp exactly on the surface!

== How many triangles does a ball have? <round-triangles>

Rendering a sphere was a piece of cake in our ray tracer. For a sphere centered at the origin we had $x^2 + y^2 + z^2 = r^2$ and all we had to do was find out where our ray intersected it. Now try giving that equation to `rasterize`. Where the hell are the three corners of a sphere?!

Our rasterizer only knows how to draw triangles. So let's build a sphere out of triangles. It won't be a sphere, but the smaller we make the triangles the harder it'll be to tell the difference. I'll show you two ways of doing it. You can run both of them in `meshes.py`.

```python
paint = Color(0.23, 0.8, 0.74)
```

// example: globe

The first ball below uses #lab("globe")[`globe(4)` in `meshes.py`]. To draw only the other two, omit that call from `balls`. Remember our boring cube centered at the origin? Pick a point on it. How do you put it on a sphere of radius one? Normalize it!

Wait a minute. All eight corners of our cube are at the very same distance from the origin. If I normalize all of them I'll get a smaller cube! Let's put a few more points on the surface *before* normalizing. Connect the midpoints of the three sides of each triangle. How many triangles do you have now?

```python
def round_cube(levels):
    faces = [tri.points for tri in cube.trigs]
    for _ in range(levels):
        smaller = []
        for a, b, c in faces:
            ab = (a + b) * 0.5
            bc = (b + c) * 0.5
            ca = (c + a) * 0.5
            smaller.extend([(a, ab, ca), (ab, b, bc),
                            (ca, bc, c), (ab, bc, ca)])
        faces = smaller
    return Mesh([Triangle(a.norm(), b.norm(), c.norm(), paint)
                 for a, b, c in faces])


portrait = perspective(0.45, 1, 1, 50) * view
balls = [globe(4), round_cube(1), round_cube(3)]
for i, ball in enumerate(balls):
    print(len(ball.trigs))
    rows = rasterize(ball, portrait, lit, 560, 560)
    save_ppm(rows, f"ball{i}.ppm")
```

#plate("balls.png", 98%)[48, 48 and 768 triangles. Follow the edges of the triangles towards the North Pole on the first ball. Where is the North Pole of the second one?!]

Our lamp just gave away the fact that all three balls are made of flat pieces. Try using `point.norm()` instead of `tri.normal` in `lit`. That's the direction the normal of a real sphere centered at the origin would have along that radius. The edges *inside* the ball almost disappear. What happens to the outline? Put `tri.normal` back before trying the next example!

== Can our rasterizer draw the Utah teapot? <utah-teapot>

I have a problem with our last two recipes. Where on a sphere do I put the handle?! And I'd like a spout on the other side, a lid and a little knob on the lid.

To see it first, run `python3 teapot.py` in `examples/3`. Look through the handle of `pot24.ppm`. In #trail(6, "five-axis-milling")[the machine shop] we’ll have to get a cutter in there! You can also skip the curves and #trail(3, "obj-files")[load a finished mesh].

Fortunately Martin Newell did the drawing for us in the 1970s. His *_Utah teapot_* became quite a celebrity in computer graphics. I've put the numbers from FreeGLUT's version, including a bottom, in `examples/3/teapot.json`. Open it. There are 129 *control points*. How many triangles do you see in the file? None!

Remember how we went from blue to orange? I can do exactly the same thing with two positions. Give me four positions in space, A, B, C and D. Put a little ant on each of the first three. When I say “go”, the ants walk towards B, C and D respectively. They all finish at the same time. Now put two more ants *between the moving ants*, doing the same thing, and finally one between those two!

At any instant, say a quarter of the way through the trip, do all six interpolations with the same fraction. The last ant draws a cubic *_Bézier curve_*. At the beginning he's at A, at the end he's at D. Where's he halfway through? Average the neighbors three times. You should get $\( A + 3 B + 3 C + D \) \/ 8$. Expand the same calculation for an arbitrary fraction `t`:

```python
import json
from pathlib import Path

def curve(points, t):
    a, b, c, d = points
    s = 1 - t
    return (a * s**3 + b * (3*s*s*t) +
            c * (3*s*t*t) + d * t**3)

def patch(net, u, v):
    return curve([curve(row, u) for row in net], v)
```

Start `patches.py` with `from cube import Vec3D` and the code above. What's `patch` doing? Lay out 16 control points in four rows of four. Ask each row where its last ant is at `u`. That's *four* answers. Just enough control points for another curve! Ask for the position of its last ant at `v`. Now we have two knobs. Turning both of them gives us a whole surface called a *_Bézier patch_*. Half the time doesn't necessarily mean half the distance.

```python
data = json.loads(Path(__file__).with_name("teapot.json").read_text())
points = [Vec3D(*p) for p in data["points"]]
nets = []
for k, indices in enumerate(data["patches"]):
    net = [[points[i] for i in indices[j:j+4]]
           for j in range(0, 16, 4)]
    if k < 6:
        for _ in range(4):
            nets.append(net)
            net = [[Vec3D(-p.y, p.x, p.z) for p in row]
                   for row in net]
    else:
        nets.append(net)
        nets.append([[Vec3D(p.x, -p.y, p.z) for p in reversed(row)]
                     for row in net])
```

There are only ten lists of indices. For the rim, body, lid and bottom we were given a quarter of a revolution. Rotate it by 90 degrees three times. But do you want four handles?! For the last four lists we just have to reflect the half we have in the plane where `y` is zero. A reflection turns a right hand into a left hand. Reverse each row to get the normals pointing the right way again. We now have $6 times 4 + 4 times 2 = 32$ patches.

What's keeping the tea from leaking out between two patches? Look at the last four indices of the first list in the file and the first four of the next one: `12, 13, 14, 15` both times! At `v=1` the last curve in `patch` picks its last control point. At `v=0` it picks the first one. So `patch(nets[0], u, 1)` and `patch(nets[4], u, 0)` trace the very same curve. Why 4? We put three rotated copies in between. Try `u=0.5`. You should get approximately `(1.065, -1.065, 2.4)` on both sides. Matching the edge keeps the pieces together. Could you still have a sharp fold there?

Start `teapot.py`. Chop the unit square of `u` and `v` into little squares. Find the four corners of each one *on the teapot* and draw the very same diagonal we drew on our globe:

```python
from cube import (Color, Triangle, Mesh, look_at, perspective,
                  on_surface, rasterize, save_ppm)
from patches import Vec3D, nets, patch

def teapot(n):
    faces = []
    glaze = Color(0.06, 0.62, 0.58)
    for net in nets:
        grid = [[patch(net, i/n, j/n) for i in range(n+1)]
                for j in range(n+1)]
        for upper, lower in zip(grid, grid[1:]):
            for i in range(n):
                a, b = upper[i:i+2]
                d, c = lower[i:i+2]
                for p, q, r in [(a, b, c), (a, c, d)]:
                    if (q-p).cross(r-p).length() > 1e-10:
                        faces.append(Triangle(p, q, r, glaze))
    return Mesh(faces)
```

Why the `if`? Look at the first four indices of the bottom patch. They're all 64! A whole edge of our square shrank to one point. Try asking `Triangle` to normalize the cross product of a vector with itself.

Let's make the pot shiny. Imagine a little mirror on each triangle. When would I see the lamp in it? When the normal points halfway between the directions towards the lamp and towards my eye! I'll pretend the light comes from very far away and raise the cosine of that last error angle to a ridiculously high power. Try raising 0.9 to the power of 64.

```python
eye = Vec3D(3, -11, 5)
camera = look_at(eye, Vec3D(0.2, 0, 1.5), Vec3D(0, 0, 1))
matrix = perspective(0.38, 1.6, 1, 50) * camera
light = Vec3D(-3, -4, 6).norm()

def shiny(tri, weights, distances):
    u, v, w = on_surface(weights, distances)
    a, b, c = tri.points
    point = a*u + b*v + c*w
    halfway = (light + (eye - point).norm()).norm()
    diffuse = max(0, tri.normal.dot(light))
    shine = max(0, tri.normal.dot(halfway))**64 if diffuse else 0
    return tri.color * (0.18 + diffuse) + Color(1, 1, 1) * shine

for n in [3, 24]:
    pot = teapot(n)
    print(n, len(pot.trigs))
    save_ppm(rasterize(pot, matrix, shiny, 960, 600), f"pot{n}.ppm")
```

#plate("utah.png", 100%)[Same control points, same camera, same rasterizer. Look for the reflection of the lamp on the shoulder and the white space inside the handle.]

Run `python3 teapot.py`. I got `3 564` and `24 36768`. Check the first answer: 32 patches, 9 squares per patch and two triangles per square should give us 576. We threw away three triangles on each of the four bottom patches! Try predicting the count for `n=12` before you run it.

Our teapot stands along Z, so this time I told `look_at` that Z is up. Try getting rid of the `reversed` in `patches.py` and looking at the pot from behind. Did the handle change shape or did the light go out?

Keep the file with the 129 points. In #trail(6, "five-axis-milling")[the last chapter] I'm going to give you a solid block and ask you to make that very same teapot. The fact that we can see through the handle will become a very interesting problem!

== Somebody else's triangles: OBJ files <obj-files>

We just did quite a bit of work to turn somebody else's drawing into triangles. What if the artist's program has already done that part for us? Here is a perfectly good Wavefront OBJ file. Save it as `pyramid.obj`:

```
v -0.8 -0.6  0.8
v  0.8 -0.6  0.8
v  0.8 -0.6 -0.8
v -0.8 -0.6 -0.8
v  0    1    0
f 1 2 5
f 2 3 5
f 3 4 5
f 4 1 5
f 1 3 2
f 1 4 3
```

`v` stands for vertex and `f` stands for face. That's almost the very same list we used for building a cube! There is one annoying difference though. The first vertex is numbered 1. I'll put a useless `None` at the beginning of my list.

// example: obj-reader

Run `python3 meshes.py`. Our little #lab("obj-reader")[OBJ reader] only needs those vertex numbers to build the triangles.

#finale[
Go back to `pyramid.obj` and change the fifth line to `v 0.8 1 0`. Run the program again. How many triangles did you just change by editing a single number?

#plate("pyramids.png", 65%)[The base stayed exactly where it was. All four sides moved together. Compare the brightness of the big triangular face near the tip. Did you touch the lamp?!]

Count the `f` lines with a 5 in them. That's one advantage of giving each point a number instead of writing down its three coordinates every time we need it. Imagine trying to move the tip of a pyramid and leaving one of the sides behind!

By the way, what prevents you from giving `pyramid.trigs` to `MeshEnvironment`? The artist doesn't even have to know which one of our two renderers we're using!

Now imagine I give you just one of the two pictures of the pyramid and ask you to tell me *which program* drew it. Good luck! Even if you could somehow guess all five vertices, how would you know which renderer I used?

Remember our cube with a picture of a ball on each side? We could throw away all the code for calculating reflections and still have them in the picture. Move the lamp, though, and the reflections painted on the cube will stay exactly where they were!

Actually, what prevents me from writing a function which simply keeps the entire picture in an array and looks up `rows[y][x]`? Ask for the color of any pixel and I'll get it right. Ask me to show you the other side of the ball and I'm in trouble!

So let's make the question a little easier. Forget about the lamp, the camera and even the other side of the ball. Just tell me if there's a ball in the picture.
]
