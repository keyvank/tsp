import math
from music import play
from notes import *

from twinkle import DURATION, WIDTH, TWINKLE

import sys

import re


def parse_rtttl(rtttl: str):
    NOTES = {
        "p": 0,
        "a": A * 2,
        "a#": A_SHARP * 2,
        "b": B * 2,
        "c": C,
        "c#": C_SHARP,
        "d": D,
        "d#": D_SHARP,
        "e": E,
        "f": F,
        "f#": F_SHARP,
        "g": G,
        "g#": G_SHARP,
    }
    title, settings, body = rtttl.lower().split(":")
    params = {"d": 4, "o": 6, "b": 63}
    for pair in settings.split(","):
        if pair.strip():
            key, value = pair.split("=")
            params[key.strip()] = int(value)
    if params["b"] <= 0 or params["d"] <= 0:
        raise ValueError("Bad tempo or note length")
    whole_note = 4 * 60 / params["b"]
    res = []
    for note in body.split(","):
        match = re.fullmatch(
            r"(\d*)([a-g]#?|p)(\.?)(\d?)(\.?)", note.strip()
        )
        if not match:
            raise ValueError(note)
        divisor, name, dot, octave, last_dot = match.groups()
        octave = int(octave or params["o"])
        if name not in NOTES or divisor and int(divisor) == 0:
            raise ValueError(note)
        freq = NOTES[name] * 2 ** (octave - 5)
        dur = whole_note / int(divisor or params["d"])
        if dot or last_dot:
            dur *= 1.5
        res.append((freq, dur))
    return res

notes = parse_rtttl("Test:d=4,o=5,b=120:c,e,g,p,8g,8a,2c6")

if len(sys.argv) > 1:
    with open(sys.argv[1], encoding="utf-8") as file:
        notes = parse_rtttl(file.read().strip())

length = sum(dur for freq, dur in notes)

def f(t):
    for freq, dur in notes:
        if t < dur:
            if t >= dur * WIDTH:
                return 0
            return math.sin(2 * math.pi * freq * t)
        t -= dur
    return 0

play(f, length)
