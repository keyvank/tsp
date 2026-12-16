import math

def Sine(freq):
    def out(t):
        return math.sin(2 * math.pi * freq * t)
    return out

import math

def Square(freq):
    def out(t):
        if math.floor(2 * freq * t) % 2 == 0:
            return 1
        else:
            return -1
    return out

def Sawtooth(freq):
    def out(t):
        return 2*(t*freq - math.floor(1/2 + t*freq))
    return out

def Triangle(freq):
    def out(t):
        return 2*abs(t*freq - math.floor(1/2 + t*freq))
    return out

def Gain(inp, s):
    def out(t):
        return inp(t) * s
    return out

def Speed(inp, s):
    def out(t):
        return inp(t * s)
    return out

def Mask(inp, dur):
    def out(t):
        if 0 <= t < dur:
            return inp(t)
        else:
            return 0
    return out

def Delay(inp, delay):
    def out(t):
        if t < delay:
            return 0
        return inp(t - delay)
    return out

def Compose(samplers):
    def f(t):
        v = sum([sampler(t) for sampler in samplers])
        return v
    return f

def Adsr(sampler, a_dur, d_dur, s_dur, r_dur, a_level, s_level):
    def f(t):
        if t < 0:
            coeff = 0
        elif t < a_dur:
            coeff = (t / a_dur) * a_level
        elif t < a_dur + d_dur:
            fraction = (t - a_dur) / d_dur
            coeff = a_level - fraction * (a_level - s_level)
        elif t < a_dur + d_dur + s_dur:
            coeff = s_level
        elif t < a_dur + d_dur + s_dur + r_dur:
            elapsed = t - a_dur - d_dur - s_dur
            coeff = s_level * (1 - elapsed / r_dur)
        else:
            coeff = 0
        return sampler(t) * coeff
    return f

if __name__ == "__main__":
    from music import play

    length = 3
    f = Sine(440.0)

    play(f, length)

    for wave in [Square, Sawtooth, Triangle]:
        play(wave(440), length)
