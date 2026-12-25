from music import play
from synth import *

def simple_instrument(pitch, dur):
    return Adsr(Sine(pitch), dur * 0.1, dur * 0.3,
                dur * 0.5, dur * 0.1, 1.0, 0.5)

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

def ComposeMML(mml, instrument):
    lines = mml.split("&")
    parts = [melody(line, instrument) for line in lines]
    sounds = [s for s, duration in parts]
    seconds = max(duration for s, duration in parts)
    return Gain(Compose(sounds), 1 / len(parts)), seconds


f, length = ComposeMML("t120 o5 l4 c c g g a a g2 & "
               "t120 o3 l2 v9 c e f c", simple_instrument)

if __name__ == "__main__":
    play(f, length)
