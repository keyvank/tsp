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

Open `tsp.pdf` in the `tsp` directory. For the web version, install Python 3.12 and run `make html`, then open `docs/index.html`. You can search offline by pressing `/`. Both editions use the same seven Typst files in `src/`, starting with [the preface](src/0-preface.typ). Edit these files rather than the generated HTML.

### Rebuilding illustrations and checking an edition

These are optional steps for contributors. `make figures` executes Python examples from the book, including ray tracing and training the tiny GPT, and can take several minutes. Only run it on a copy of the source you trust.

```sh
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r tools/requirements.txt
make figures
make check
```

`make check` rebuilds both editions, compares HTML listings with the manuscript and checks figures, headings, links, tables, equations and PDF geometry. See [the production notes](notes/production.md) for the illustration sources and the print workflow.

## About

I wrote an unusual book discussing various topics in computer science by implementing them from scratch! I wrote around two thirds of it before asking AI to help finish the book, test the examples and prepare it for print. You can read the story in the preface.

The book consists of 6 chapters:

- ***Compute!*** How can we exploit cause-and-effect chains to do computations for us? We'll build an 8-bit computer out of simulated transistors, give it programs to run and play with other ways to compute.
- ***Hear!*** From phonographs and telephones to a synthesizer, a Fourier Transform and a modem that sends data using sounds.
- ***See!*** What does the eye see? We'll write raw pixels, draw fractals and render 3D scenes twice, using ray tracing and rasterization.
- ***Think!*** We'll turn logic gates into tunable gates, implement backpropagation and train a tiny GPT in plain Python.
- ***Trust!*** Digital signatures, Bitcoin, finite fields and a small working example of proving something about a computation without giving away the inputs.
- ***Fly!*** We'll try to land on an imaginary Moon, build a circuit simulator, make two transistors blink, tune a radio, control an elevator and manufacture a sphere in two different ways!

## Support!

If you enjoy what I'm writing and would like to support my work, I would appreciate crypto donations! I attempted to distribute my work through computer programming publishers, but the consensus is that these kinds of tutorials won't sell well. Therefore, I have decided to continue TSP as an open-source hobby project!

- Bitcoin: `bc1qjvcsjt57des7j4runchxalksueqlxgadx7fwll`
- Ethereum: `0x1a34a6763f55887444ffbd8f8d4fae8197478675`

Feel free to submit your shiny PRs!
