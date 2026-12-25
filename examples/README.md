# The Super Programmer · Working examples

[راهنمای فارسی اجرای مثال‌ها](README.fa.md)

Read the [companion projects](../docs/projects.html) for the longer workshops, illustrations and references.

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
| [race.py](1/race.py) | Two programs increment the same byte. Of six schedules, four end at `9` and two at `10`. |
| [route.py](1/route.py) | Follow the numbered waves on the copper board. The first path takes eight steps; the second search returns `None`. |
| [fpga.py](1/fpga.py) | Run `python3 fpga.py`. All eight switch settings work with `J = 01`. With `J = 10` the two inputs `110` and `111` lose their carry. Trace G and H on the CLB matrix. |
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

For the Gerber experiment run `python3 wire.py > tmp.gbr`. Open the file in a Gerber viewer to see the two pads connected by [wire.py](1/wire.py).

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
| [bar.py](2/bar.py) | The first two seconds of [chords.py](2/chords.py). Change `bar[i]` to `bar[i][:1]` to hear the original melody alone. |
| [ringtone.py](2/ringtone.py) | The `Test` ringtone. Try `python3 ringtone.py steps.rtttl > music.raw` for the [dotted notes](2/steps.rtttl). |
| [synth.py](2/synth.py), [effects.py](2/effects.py) | Four wave shapes, then gain, speed, delay, composition and an envelope. The silence before the delayed note is intentional. |
| [mml.py](2/mml.py), [naive.py](2/naive.py), [siren.py](2/siren.py), [walls.py](2/walls.py) | Two musical parts, two ways to calculate a siren's phase, and early echoes. |

Now let one program recognize what the other played:

```sh
python3 twinkle.py > twinkle.raw
python3 ears.py
```

[ears.py](2/ears.py) should print `[3, 3, 10, 10, 12, 12, 10, None, 8, 8, 7, 7, 5, 5, 3]`. The numbers count semitones above A4; `None` is a rest.

Try `python3 late.py` next. [late.py](2/late.py) prepends a quarter second of silence without changing `twinkle.raw`. In a copy of `ears.py`, open `late.raw` instead. Did the rest vanish?

To see the notes, keep `twinkle.raw` and run [spectrogram.py](2/spectrogram.py):

```sh
python3 synth.py > synth.raw
python3 spectrogram.py twinkle.raw synth.raw
python3 spectrogram.py
```

Look for the rest in `twinkle.pgm`, four different harmonic patterns in `synth.pgm` and two moving bands in `vowels.pgm`. With no arguments the program makes its own vowel sound. To picture your voice, run `python3 spectrogram.py record.raw` on a short mono 44,100 Hz recording (signed 16-bit little-endian PCM). Open the images in a PGM viewer or convert one with `ffmpeg -i twinkle.pgm song.png`.

- For resampling, run `python3 music.py > record.raw`, then `python3 filter.py < record.raw > music.raw` and `python3 save.py`. [filter.py](2/filter.py) doubles the original tone's frequency; [faster.py](2/faster.py) gives the 1.5× version.
- [echo.py](2/echo.py) prints a convolution. [spectrum.py](2/spectrum.py) plots five peaks using Matplotlib. [listen.py](2/listen.py) checks the Fourier transform, sends bits, retries a packet and ends with `6 [1, 0, 1, 1]`. [modem.py](2/modem.py) also writes the modem signal to `music.raw` for `save.py`.
- On Linux, run `bash audio.sh` for the [optional shell experiments](2/audio.sh). `tone` plays through `pacat`. `record` uses `parec` until you press Ctrl+C. `fast` uses the saved `record.raw`.

Run `python3 chords.py > twinkle.raw` and `python3 ears.py`. The first four guesses change to `7, 7, 14, 14`. Restore the solo with `python3 twinkle.py > twinkle.raw`.

Run [again.py](2/again.py) with `python3 again.py`. One lost reply gives `CCC`, `C` or `CC`, depending on the check. Forget the last number and you hear `CCC` again.

## 3 · [See!](3/)

Run `python3 pictures.py`. Open `output.ppm` with a PPM viewer or convert it with `ffmpeg -i output.ppm red.png`. Check the green pixel at the top right of `four.ppm`.

| Program | What you get |
|---|---|
| [cache.py](3/cache.py) | Read the same 16 pixels in two orders. Count `4` and `16` block transfers. |
| [pictures.py](3/pictures.py) | Pixels, waves, noise, lines, supersampling and a crescent. |
| [fractals.py](3/fractals.py), [filtering.py](3/filtering.py) | Sierpiński, Koch and Mandelbrot images, then the filtered disk and a color gradient. |
| [postcard.py](3/postcard.py) | Encode a 13,824-byte sunset in the book's JPEG-style `SP1` format. Compare `sun20.sp1` (2,645 bytes) and `sun96.sp1` (2,016 bytes), then open `sun20.pgm` and `sun96.pgm` to see the cost of rounding. |
| [movie.py](3/movie.py) | Twenty Moon frames. With FFmpeg and libx264, `sh movie.sh` [creates the frames and encodes](3/movie.sh) a two-second `output.mp4`. |
| [sphere.py](3/sphere.py), [floor.py](3/floor.py) | Compare `skewed.ppm` with `sphere.ppm`, then add a checkerboard. |
| [reflection.py](3/reflection.py), [pi.py](3/pi.py), [shadow.py](3/shadow.py) | Reflections, a Monte Carlo estimate of π, then soft shadows. |
| [triangle.py](3/triangle.py) | Compare `filled.ppm` and `weights.ppm`: the barycentric coordinates become red, green and blue. |
| [cube.py](3/cube.py) | The camera test prints `50 50` and `25 50`. Compare `traced.ppm`, `cube.ppm` and `textured.ppm`. It calculates its own texture. |
| [meshes.py](3/meshes.py) | Keep `cube.py` and [pyramid.obj](3/pyramid.obj) alongside it. Compare `ball0.ppm`, `ball1.ppm` and `ball2.ppm` (48, 48 and 768 triangles), then `pyramid.ppm`. Try moving vertex 5 in the OBJ file. |
| [teapot.py](3/teapot.py) | Run `python3 teapot.py` beside `cube.py`, [patches.py](3/patches.py) and [teapot.json](3/teapot.json). Compare `pot3.ppm` (564 triangles) with `pot24.ppm` (36,768). Try a different camera or sample count. |

You can start at any of the 3D programs. The ray tracer and soft shadows can take minutes. For a preview, reduce the render dimensions while keeping that program's aspect ratio.

## 4 · [Think!](4/)

- [gradients.py](4/gradients.py) compares derivatives, tunes a gate and runs the scalar gradient engine.
- [xor.py](4/xor.py) builds the tensor and graph operations and trains the XOR network. [ball.py](4/ball.py) continues through the visual filter. The two `True`s are intentional: the missing center fooled it.
- Run [cnn.py](4/cnn.py) with [tensors.py](4/tensors.py) alongside it. Move the white bar, compare the private and shared weights, then see which two bars score `0.82` as a pause button.
- [lookup.py](4/lookup.py) shows the weighted lookup. [think.py](4/think.py) runs the complete chapter through GPT training. Look for `(14, 14, 0.033)` on the training data, then three new questions.
- Run `python3 dit.py` in this folder. [dit.py](4/dit.py) uses [tensors.py](4/tensors.py) and the standard library. It trains from scratch, prints three drawings, then checks 64 noise seeds twice. Look for `(21, 37, 6)` (plus, X, other) and `(3, 0, 61)` with attention silenced.
- Give the same program a caption: `python3 dit.py "draw a small cross" --seed 0`. Open `drawing.svg` and change just one word. Use `small` or `large` with `plus`, `cross` or `square`. Try `python3 dit.py "یک مربع بزرگ بکش"` in Persian. Each prompt run trains on six captions and replaces the file.

The files using Andrej Karpathy's `Value` include its MIT notice.

To verify the GPT independently, run `make check-gpt` from the repository root. It checks all 1,136 gradients, compares predictions with and without future words, retrains from six starting points and swaps the two endings after `and I`. The reported loss scores all 14 next words with the weights held fixed.

The last experiment starts fresh. It teaches the model `I run and I run`, `we sing and we sing` and six similar sentences. Can it finish `I run and we`? Only the last word counts. None of the 24 prompts with two different pronouns are in this training set. Compare the results across seeds.

## 5 · [Trust!](5/)

Run `python3 crash.py` to [interrupt a lunch payment](5/crash.py). First lose three coins, then a receipt. With a transaction log, all three retries finish at `(8, 5, 2)`.

Run `python3 shares.py` for [Shamir's secret sharing](5/shares.py). The worked example gives `7`, then all ten groups of three friends recover the same locker number from fresh shares. Try changing the locker number and the expected answer together.

Run `python3 trust.py` for [the math experiments](5/trust.py), from letters and signatures to ledger rollback, Merkle paths, RSA, key agreement and the private gate. Some bytes change every run. The three final checks should all say `True`. Use the examples with imaginary money and secrets.

For the game, run [choose.py](5/choose.py) twice, once as `Alice` and once as `Bob`. Save both commitments and salts. Run [reveal.py](5/reveal.py) and enter Alice's commitment, Bob's commitment, Alice's choice and salt, then Bob's choice and salt. `P` beats `R`.

[conversation.py](5/conversation.py) runs both sides of the byte-stream experiment locally and ends in `b'Hi!'`.

## 6 · [Fly!](6/)

| Program | What to look for |
|---|---|
| [physics.py](6/physics.py) | Try the sliding book. Leave this module beside `orbit.py`, `motors.py`, `lift.py` and `landing.py` for their motion calculations. |
| [orbit.py](6/orbit.py) | Compare two integration methods, then `Landed! 0.0575`. |
| [electronics.py](6/electronics.py), [plot.py](6/plot.py) | The circuit solver through the tuned receivers; the optional Matplotlib plot shows the blinker. |
| [diode.py](6/diode.py), [radio.py](6/radio.py) | Opposite derivatives, then three errors with the smallest at 20 ms. |
| [stations.py](6/stations.py) | Run `python3 stations.py` beside [electronics.py](6/electronics.py). The solver steps four radio circuits. Check the periods `[50, 50, 50]` and `[66, 50, 40]`, then compare the matched receivers’ mean errors of `0.09` and `0.077` V. |
| [crt.py](6/crt.py) | Run `python3 crt.py`. Each line of `beam.csv` gives X, Y and brightness for one tick. Compare `tv.pgm` with `oops.pgm`. Replace `moon()` in the main program with your own rectangular list of grayscale rows (0 to 255). |
| [gps.py](6/gps.py) | Recover `[5460.0, 2730.0, 1820.0]` km and an 80 μs clock offset. A 1 μs delay on just the first signal shifts this fix by 401 m. |
| [motors.py](6/motors.py) | Keep [electronics.py](6/electronics.py) nearby too. Watch current rise from 1 to 2.5 A under braking. Try `field(n/300, True)` to exchange two AC phases. |
| [lift.py](6/lift.py) | Compare the peaks of the two motor-limited elevators: 17.8 and 11.32. |
| [landing.py](6/landing.py) | Run `python3 landing.py`. Add a 100 kg passenger, compare `PD` with `PID`, then try landing in a crosswind. Inspect `landing.csv` at 3 seconds: why are we pushing right? |
| [boxes.py](6/boxes.py) | Both imaginary machines leave the same 2,109 cubes. To regenerate the illustration from the repository root with the illustration dependencies installed, run `python3 tools/render_boxes.py`. |
| [mill.py](6/mill.py) | Run `python3 mill.py` alongside [patches.py](6/patches.py) and [teapot.json](6/teapot.json). Compare `rough.pgm` and `finish.pgm`, then the simulated five-axis moves. The last line is `32 1546 0.0006` (segments, milliseconds, maximum sampled position error in mm). |

## Editing the book

The Python examples come from the chapter listings, with class continuations joined and small drivers for running the experiments. From the repository root, `make examples` creates a disposable copy under `build/examples/`. After editing the manuscript, `make update-examples` refreshes these checked-in files. `make check-examples` checks for stale files and runs the experiments in a temporary directory.
