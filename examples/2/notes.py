import math
from music import play

SILENCE = 0
A = 440           # La
A_SHARP = 466.16
B = 493.88        # Si
C = 523.25        # Do
C_SHARP = 554.37
D = 587.33        # Re
D_SHARP = 622.25
E = 659.26        # Mi
F = 698.46        # Fa
F_SHARP = 739.99
G = 783.99        # Sol
G_SHARP = 830.61

if __name__ == "__main__":
    # Play Do, Re, Mi, Fa, Sol, La, Si!
    def f(t):
        if t < 0.2:
            f = C
        elif t < 0.4:
            f = D
        elif t < 0.6:
            f = E
        elif t < 0.8:
            f = F
        elif t < 1.:
            f = G
        elif t < 1.2:
            f = A * 2
        elif t < 1.4:
            f = B * 2
        else:
            f = SILENCE
        return math.sin(t * 2 * math.pi * f)

    play(f, 1.4)
