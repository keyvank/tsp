# The Super Programmer
*A colorful introduction to engineering!*

(For discussions around the book, join the book's Discord server: [https://discord.gg/a3WExz7Uhc](https://discord.gg/a3WExz7Uhc))

## How to read

There is an online version here: [https://keyvan.me/tsp](https://keyvan.me/tsp)

If you prefer the PDF version, consider supporting me on [Leanpub](https://leanpub.com/tsp)!

You can also compile the book yourself. Install [Typst](https://github.com/typst/typst/releases) (tested with 0.15.1) and GNU Make. The fonts and illustrations are included.

```
git clone https://github.com/keyvank/tsp
cd tsp
make pdf
```

Open `tsp.pdf` in the `tsp` directory. For the web version, install Python 3.12 and run `make html`, then open [the book](docs/index.html), [full contents](docs/toc.html) or [glossary](docs/8-glossary.html). Press `/` to search offline. Both editions use the same Typst files in `src/`, from [the preface](src/0-preface.typ) through [further reading](src/7-reading.typ), [the glossary](src/8-glossary.typ) and [the back cover](src/back-cover.typ). Edit these files rather than the generated HTML.

Run `make back-cover` to export the back cover separately as `build/back-cover.pdf` and `build/back-cover.png`.

### Try the experiments

Open [examples/](examples/README.md) for the complete programs, run commands and expected results. Each chapter has its own folder. With Python 3.12 you can start right from a checkout:

```sh
cd examples/1
python3 counter.py
python3 cpu.py
```

The counter prints each number twice. The CPU prints six Fibonacci numbers, ending with 13. Keep `circuit.py` in the same folder.

Want to start with music? From the repository root:

```sh
cd examples/2
python3 twinkle.py > twinkle.raw
python3 ears.py
```

The second program recognizes the notes in the recording. The two repeated pairs at the start are C and G. The `None` in the middle is a rest.

Want a scratch copy? `make examples` writes one to `build/examples/`. Contributors can refresh the tracked files from the manuscript with `make update-examples`.

### Rebuilding illustrations and checking an edition

These are optional steps for contributors. `make figures` executes Python examples from the book, including ray tracing and training the tiny GPT, and can take several minutes. Only run it on a copy of the source you trust.

```sh
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r tools/requirements.txt
make figures
make check
```

`make check` rebuilds both editions, compares HTML listings and `examples/` with the manuscript and checks figures, headings, links, tables, equations and PDF geometry. Separately, `make check-examples` runs a clean copy of the checked-in programs, including the slow exhaustive adder test and image renders. Only run it on a trusted checkout. See [the production notes](notes/production.md) and [review log](notes/review-passes.md).

## About

I wrote an unusual book discussing various topics in computer science by implementing them from scratch! I wrote around two thirds of it before asking AI to help finish the book, test the examples and prepare it for print. You can read the story in the preface.

The book consists of 6 chapters:

- ***Compute!*** From transistors and an adder to a programmable computer, a pair of entangled qubits and a quantum search for the input to the Goofy hash.
- ***Hear!*** Make Python sing, record the sound of a room as numbers, and teach an imaginary modem to correct a bit.
- ***See!*** Render the same cube twice, using ray tracing and rasterization. Then turn it into a ball and load a 3D model from a file.
- ***Think!*** Train a tiny visual filter, catch it making a mistake, then train and examine a two-head GPT in plain Python.
- ***Trust!*** Sign a letter, rewind a ledger and check a calculation on hidden inputs.
- ***Fly!*** Meet a moving Moon, simulate a blinker and an AM detector, control an elevator with a limited motor and manufacture a sphere two ways.

## Support!

If you'd like to support the book, consider [Leanpub](https://leanpub.com/tsp), reporting a mistake or sending a correction.

- Bitcoin: `bc1qjvcsjt57des7j4runchxalksueqlxgadx7fwll`

Feel free to submit your shiny PRs!
