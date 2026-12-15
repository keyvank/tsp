"""Rebuild the Hear! plots from the examples. Requires Matplotlib."""

import re
from pathlib import Path
from unittest.mock import patch

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Rectangle


SRC = Path(__file__).resolve().parents[1] / "src"
BLOCKS = re.findall(r"^```python=\n(.*?)^```",
                    (SRC / "2-hear.md").read_text(), re.M | re.S)
plt.rcParams.update({
    "font.size": 11,
    "axes.prop_cycle": matplotlib.cycler(color=["#1d577b", "#292929"]),
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.grid": True,
    "grid.color": "#dedede",
    "grid.linewidth": 0.6,
})


def example(start, scope):
    code = next(b for b in BLOCKS if b.startswith(start))
    exec(code, scope)


def save(name):
    plt.savefig(SRC / "assets" / (name + ".png"), dpi=360,
                bbox_inches="tight", pad_inches=0.07)
    plt.close()


def wave(name, sampler):
    t = [i / 2400 for i in range(2401)]
    fig, ax = plt.subplots(figsize=(4.3, 2.2))
    ax.plot(t, [sampler(u) for u in t])
    ax.set(xlabel="Time (s)", xlim=(0, 1))
    save(name)


def sounds():
    scope = {"sample_rate": 44100}
    for osc in ["Sine", "Square", "Sawtooth", "Triangle"]:
        example("import math\n\ndef " + osc if osc in ("Sine", "Square")
                else "def " + osc, scope)
        name = "triangular" if osc == "Triangle" else osc.lower()
        wave(name + "wave", scope[osc](3))
    wave("sine", scope["Sine"](5))
    example("def Adsr", scope)
    envelope = scope["Adsr"](lambda t: 1, 0.1, 0.3, 0.5, 0.1, 1.0, 0.5)
    wave("adsr", envelope)

    example("def siren", scope)
    rate = scope["sample_rate"]
    t, naive, integrated = [], [], []
    cycles = 0
    for n in range(rate * scope["length"] + 1):
        u = n / rate
        hz = scope["siren"](u)
        if n % 441 == 0:
            t.append(u)
            naive.append(u * hz)
            integrated.append(cycles)
        cycles += hz / rate
    fig, ax = plt.subplots(figsize=(6, 3))
    ax.plot(t, integrated, label="Adding up cycles")
    ax.plot(t, naive, "--", label="Time × current frequency")
    ax.set(xlabel="Time (s)", ylabel="Cycles", xlim=(0, 8), ylim=(0, 7400))
    ax.legend(frameon=False)
    save("fm")

    example("import cmath", scope)
    plt.figure(figsize=(6.3, 2.8))
    with patch.object(plt, "show"):
        example("def sine(freq, t)", scope)
    plt.xticks(range(0, 16001, 4000))
    save("fft")

    t = [i / 8192 for i in range(8193)]
    samples = [i / 8 for i in range(9)]
    fig, ax = plt.subplots(figsize=(6, 2.6))
    ax.plot(t, [scope["sine"](6, u) for u in t], label="6 Hz")
    ax.plot(t, [-scope["sine"](2, u) for u in t], "--", label="2 Hz")
    ax.scatter(samples, [scope["sine"](6, u) for u in samples],
               color="black", s=27, zorder=3)
    ax.set(xlabel="Time (s)", xlim=(-0.01, 1.01), ylim=(-1.12, 1.12))
    ax.legend(loc="lower center", bbox_to_anchor=(0.5, 1), ncol=2,
              frameon=False)
    save("nyquist")


def morse():
    codes = [
        ".-", "-...", "-.-.", "-..", ".", "..-.", "--.", "....", "..",
        ".---", "-.-", ".-..", "--", "-.", "---", ".--.", "--.-", ".-.",
        "...", "-", "..-", "...-", ".--", "-..-", "-.--", "--..",
        ".----", "..---", "...--", "....-", ".....", "-....", "--...",
        "---..", "----.", "-----",
    ]
    fig, ax = plt.subplots(figsize=(6.3, 4.7))
    ax.set_aspect("equal")
    ax.set_xlim(0, 78)
    ax.set_ylim(-4, 53)
    ax.axis("off")
    for i, (letter, code) in enumerate(zip(
            "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890", codes, strict=True)):
        x, y = 26 * (i // 12) + 1, 51 - 4.2 * (i % 12)
        ax.text(x, y, letter, ha="center", va="center", fontsize=12)
        x += 2.6
        for symbol in code:
            if symbol == ".":
                ax.add_patch(Circle((x + 0.5, y), 0.5, color="black"))
                x += 2
            else:
                ax.add_patch(Rectangle((x, y - 0.5), 3, 1, color="black"))
                x += 4
    save("morse")


if __name__ == "__main__":
    sounds()
    morse()
