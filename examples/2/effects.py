from music import play
from synth import *

length = 3

f = Gain(Sine(440.0), 0.5)

play(f, length)

f = Speed(Sine(440.0), 2)

play(f, length)

length = 6
f = Delay(Mask(Sine(440.0), 1), 5)

play(f, length)

f = Compose([
    Delay(Mask(Sine(440), 1), 0),
    Delay(Mask(Sine(440), 1), 1.5),
    Delay(Mask(Sine(440), 1), 3),
    Delay(Mask(Sine(440), 1), 4.5),
])

play(f, length)

length = 1
f = Adsr(Sine(440), 0.1, 0.3, 0.5, 0.1, 1.0, 0.5)
# Now compare this to f = Mask(Sine(440), 0.503)

play(f, length)
