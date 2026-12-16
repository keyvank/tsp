from music import play
from synth import *

from mml import simple_instrument

def Reverb(inp, walls):
    sounds = [inp]
    total = 1
    for distance in walls:
        delay = 2 * distance / 343
        gain = 1 / (1 + distance)
        sounds.append(Delay(Gain(inp, gain), delay))
        total += gain
    return Gain(Compose(sounds), 1 / total)


clap = simple_instrument(440, 0.05)
f = Reverb(clap, [2, 3, 5, 7, 11, 17])
length = 1

play(f, length)
