# The Super Programmer · Working examples

These are complete programs from Keyvan Kambakhsh's *The Super Programmer*. Each folder corresponds to one chapter. Keep the files in a folder together: some programs import their neighbors. You can copy the whole folder and experiment without installing Typst or building the book.

Use **Python 3.12** and a terminal. For a first experiment, start in this directory:

```sh
cd 1
python3 cpu.py
```

Look for `Num components: 4866`, then `1`, `2`, `3`, `5`, `8`, `13`. Now try finding the line of Python that added 5 to 8!

The commands below assume you're **inside the numbered folder**. Programs write their output files there; running them again may replace those files. Only the two optional plots need Matplotlib (`python3 -m pip install matplotlib`). The shell commands use Unix syntax.

## 1 · [Compute!](1/)

| Run with `python3` | What to look for |
|---|---|
| [not.py](1/not.py), [transistors.py](1/transistors.py) | A NOT made with Python, then with two switches. Compare with the NAND implementation in [circuit.py](1/circuit.py). |
| [adder.py](1/adder.py) | All 65,536 pairs of bytes. This can take a while. A quiet exit means every sum and carry matched. |
| [stuck.py](1/stuck.py), [counter.py](1/counter.py) | The first counter **should** report that the circuit didn't stabilize. The second prints each number twice, once per half cycle. |
| [multiply.py](1/multiply.py), [memory.py](1/memory.py) | `143`, then the same nine observations from two implementations of RAM. |
| [trace.py](1/trace.py), [cpu.py](1/cpu.py) | Step through the two short programs watching PC, DP and RAM, then run Fibonacci. |
| [streams.py](1/streams.py), [quantum.py](1/quantum.py) | An estimate near 0.15; the quantum experiments end with `101` the favorite. |
| [goofy.py](1/goofy.py) | Keep `quantum.py` beside it. With output `111`, input `101` has probability 0.78125 after one round. With output `010`, inputs `001` and `110` split the probability equally. Try `011`! |

### Programs that write programs

```sh
python3 interpreter.py
python3 interpreter.py brainfuck/hello.bf
python3 interpreter.py brainfuck/add.bf --cells
python3 copy_cells.py > main.bf
python3 interpreter.py main.bf --cells
python3 generate.py > main.bf
python3 interpreter.py main.bf
```

[interpreter.py](1/interpreter.py) defaults to `Hello World!`. The [seven short programs](1/brainfuck/) include the uppercase `HELLO WORLD` and the tape exercises. Use `--cells` after a filename to see the first eight cells on stderr. `add.bf` leaves `[0, 7, …]`; [copy_cells.py](1/copy_cells.py) generates a program that leaves `[3, 3, 0, …]`. `sum.bf` starts with zeroes unless you initialize B and C first. [generate.py](1/generate.py) produces the program that prints `AAAAA`.

To try the same program in C, keep [brackets.py](1/brackets.py) beside [bf2c.py](1/bf2c.py). With GCC installed:

```sh
python3 bf2c.py < main.bf > main.c
gcc main.c
./a.out
```

For the Gerber experiment, open [pad.gbr](1/pad.gbr) in a viewer, then run `python3 wire.py > tmp.gbr` to see the two connected pads from [wire.py](1/wire.py).

## 2 · [Hear!](2/)

The tone and music programs write **binary audio** to standard output. Redirect it to a file. Start at low volume.

```sh
python3 music.py > music.raw
python3 save.py
```

Open `music.wav`. You should hear a five-second 440 Hz tone. [save.py](2/save.py) checks the WAV file against the original bytes. To hear something else, replace [music.py](2/music.py) in the first command with any entry below, then run `python3 save.py` again.

| Program | What you get |
|---|---|
| [two_tones.py](2/two_tones.py), [octaves.py](2/octaves.py) | Two frequencies together, then a separate experiment doubling the pitch. |
| [notes.py](2/notes.py), [loop.py](2/loop.py), [twinkle.py](2/twinkle.py) | Notes chosen with `if`, a list followed by the joined melody, then the melody with gaps. |
| [triads.py](2/triads.py), [scales.py](2/scales.py), [chords.py](2/chords.py) | Hear major and minor, compare the scale experiments in sequence, then play the melody in chords. |
| [ringtone.py](2/ringtone.py) | The `Test` ringtone. Try `python3 ringtone.py steps.rtttl > music.raw` for the [dotted notes](2/steps.rtttl). |
| [synth.py](2/synth.py), [effects.py](2/effects.py) | Four wave shapes, then gain, speed, delay, composition and an envelope. The silence before the delayed note is intentional. |
| [mml.py](2/mml.py), [naive.py](2/naive.py), [siren.py](2/siren.py), [walls.py](2/walls.py) | Two musical parts, two ways to calculate a siren's phase, and early echoes. |

Now let one program recognize what the other played:

```sh
python3 twinkle.py > twinkle.raw
python3 ears.py
```

[ears.py](2/ears.py) should print `[3, 3, 10, 10, 12, 12, 10, None, 8, 8, 7, 7, 5, 5, 3]`. The numbers count semitones above A4; `None` is a rest.

- For resampling, run `python3 music.py > record.raw`, then `python3 filter.py < record.raw > music.raw` and `python3 save.py`. [filter.py](2/filter.py) doubles the original tone's frequency; [faster.py](2/faster.py) gives the 1.5× version.
- [echo.py](2/echo.py) prints a convolution. [spectrum.py](2/spectrum.py) plots five peaks using Matplotlib. [listen.py](2/listen.py) checks the Fourier transform, sends bits, retries a packet and ends with `6 [1, 0, 1, 1]`. [modem.py](2/modem.py) also writes the modem signal to `music.raw` for `save.py`.
- On Linux, run `bash audio.sh` for the [optional shell experiments](2/audio.sh). `tone`, `noise` and `ls` play through `pacat`; noise can be much louder than the tone. `record` uses `parec` until you press Ctrl+C. `fast` uses the saved `record.raw`.

## 3 · [See!](3/)

Run `python3 pictures.py`. Open `output.ppm` with a PPM viewer or convert it with `ffmpeg -i output.ppm red.png`. Check the green pixel at the top right of `four.ppm`.

| Program | What you get |
|---|---|
| [pictures.py](3/pictures.py) | Pixels, waves, noise, lines, supersampling and a crescent. |
| [fractals.py](3/fractals.py), [filtering.py](3/filtering.py) | Sierpiński, Koch and Mandelbrot images, then the filtered disk and a color gradient. |
| [movie.py](3/movie.py) | Twenty Moon frames. With FFmpeg and libx264, `sh movie.sh` [creates the frames and encodes](3/movie.sh) a two-second `output.mp4`. |
| [sphere.py](3/sphere.py), [floor.py](3/floor.py) | Compare `skewed.ppm` with `sphere.ppm`, then add a checkerboard. |
| [reflection.py](3/reflection.py), [pi.py](3/pi.py), [shadow.py](3/shadow.py) | Reflections, a Monte Carlo estimate of π, then soft shadows. |
| [triangle.py](3/triangle.py) | Compare `filled.ppm` and `weights.ppm`: the barycentric coordinates become red, green and blue. |
| [cube.py](3/cube.py) | The camera test prints `50 50` and `25 50`. Compare `traced.ppm`, `cube.ppm` and `textured.ppm`. It calculates its own texture. |
| [meshes.py](3/meshes.py) | Keep `cube.py` and [pyramid.obj](3/pyramid.obj) alongside it. Compare `ball0.ppm`, `ball1.ppm` and `ball2.ppm` (48, 48 and 768 triangles), then `pyramid.ppm`. Try moving vertex 5 in the OBJ file. |

You can start at any of the 3D programs. The ray tracer and soft shadows can take minutes. For a preview, reduce the render dimensions while keeping the 4:3 aspect ratio.

## 4 · [Think!](4/)

- [gradients.py](4/gradients.py) compares derivatives, tunes a gate and runs the scalar gradient engine.
- [xor.py](4/xor.py) builds the tensor and graph operations and trains the XOR network. [ball.py](4/ball.py) continues through the visual filter. The two `True`s are intentional: the missing center fooled it.
- [lookup.py](4/lookup.py) shows the weighted lookup. [think.py](4/think.py) runs the complete chapter through GPT training. Look for `(14, 14, 0.033)` on the training data, then three new questions.

The files using Andrej Karpathy's `Value` include its MIT notice.

To verify the GPT independently, run `make check-gpt` from the repository root. It checks all 1,136 gradients, compares predictions with and without future words, retrains from six starting points and swaps the two endings after `and I`. The reported loss scores all 14 next words with the weights held fixed.

The last experiment starts fresh. It teaches the model `I run and I run`, `we sing and we sing` and six similar sentences. Can it finish `I run and we`? Only the last word counts. None of the 24 prompts with two different pronouns are in this training set. Compare the results across seeds.

## 5 · [Trust!](5/)

Run `python3 trust.py` for [the math experiments](5/trust.py), from letters and signatures to ledger rollback, Merkle paths, RSA, key agreement and the private gate. Some bytes change every run. The three final checks should all say `True`. Use the examples with imaginary money and secrets.

For the game, run [choose.py](5/choose.py) twice, once as `Alice` and once as `Bob`. Save both commitments and salts. Run [reveal.py](5/reveal.py) and enter Alice's commitment, Bob's commitment, Alice's choice and salt, then Bob's choice and salt. `P` beats `R`.

[conversation.py](5/conversation.py) runs both sides of the byte-stream experiment locally and ends in `b'Hi!'`.

## 6 · [Fly!](6/)

| Program | What to look for |
|---|---|
| [orbit.py](6/orbit.py) | Compare two integration methods, then `Landed! 0.0575`. |
| [electronics.py](6/electronics.py), [plot.py](6/plot.py) | The circuit solver through the tuned receivers; the optional Matplotlib plot shows the blinker. |
| [diode.py](6/diode.py), [radio.py](6/radio.py) | Opposite derivatives, then three errors with the smallest at 20 ms. |
| [lift.py](6/lift.py) | Compare the peaks of the two motor-limited elevators: 17.8 and 11.32. |
| [boxes.py](6/boxes.py) | Both imaginary machines leave the same 2,109 cubes. The commands belong to this simulator. |

## Editing the book

The Python examples come from the chapter listings, with class continuations joined and small drivers for running the experiments. From the repository root, `make examples` creates a disposable copy under `build/examples/`. After editing the manuscript, `make update-examples` refreshes these checked-in files. `make check-examples` checks for stale files and runs the experiments in a temporary directory.
