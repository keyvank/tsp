# The Super Programmer
*A colorful introduction to engineering!*

**Book version [v0.1.0](src/VERSION)** · [English](docs/index.html) · [فارسی](docs/fa/index.html)

<div dir="rtl" lang="fa">

**ابربرنامه‌نویس؛ درآمدی رنگارنگ بر مهندسی!** نوشتهٔ کیوان کامبخش

[خواندن نسخهٔ فارسی](docs/fa/index.html) · [فهرست فصل‌ها](docs/fa/toc.html) · [واژه‌نامهٔ دوزبانه](docs/fa/8-glossary.html) · [اجرای مثال‌ها](examples/README.fa.md)

[پروژه‌های همراه](docs/fa/projects.html)

برای ساختن نسخهٔ چاپی فارسی، پس از نصب Typst و GNU Make دستور `make pdf-fa` را اجرا کنید. فایل `tsp-fa.pdf` در پوشهٔ اصلی کتاب ساخته می‌شود. در نسخهٔ وب، از منوی فهرست می‌توانید به همان بخش در زبان دیگر بروید.

برای ساخت و بررسی هر دو نسخه، پس از نصب PyMuPDF دستور `make print` را اجرا کنید. فایل‌ها در `build/print/` قرار می‌گیرند. روی کاغذ A4 با اندازهٔ واقعی و به‌صورت دورو از لبهٔ بلند چاپ کنید. صحافی فارسی از راست و انگلیسی از چپ است.

</div>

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

Run `make front-cover` to preview the English and Persian covers in `build/front-cover.png` and `build/front-cover-fa.png`. `make back-cover` exports both back covers as PDFs and PNGs in `build/`, using the same `-fa` suffix for Persian.

Run `make spine` for standalone spines or `make jacket` for both spines and unfolded covers (`build/spine.pdf`, `build/jacket.pdf`, matching PNGs and `-fa` versions). The preview widths are 17 mm for English and 20 mm for Persian. Substitute your binder’s measurements in millimeters, e.g. `make jacket SPINE_MM=17.5 SPINE_FA_MM=20.5`. The jackets are at trim size without bleed.

The [Persian edition](src/fa/main.typ) has its own right-to-left layout, translated artwork and bilingual glossary. `make fa` builds `tsp-fa.pdf` and the [Persian reader](docs/fa/index.html). `make html` builds both readers, which share the same runnable examples and section IDs. See the [Persian editorial guide](notes/persian.md).

### Printing both editions

With Typst, GNU Make, Python 3.12 and PyMuPDF installed, run `make print`. It checks both editions before writing `build/print/tsp-en-v0.1.0.pdf` and `build/print/tsp-fa-v0.1.0.pdf`. The [version](src/VERSION) appears on the covers and in the PDF metadata.

Print these PDF/A-2b files at actual size, A4 portrait, double-sided, flipping on the long edge. Keep the pages in file order, including both covers. Bind English on the left and Persian on the right. These are single pages at trim size, without bleed or a separate spine.

In the web reader, use **Theme** in the contents menu to follow your system settings or choose Light, Rust, Coal, Navy or Ayu.

### Try the experiments

Open [examples/](examples/README.md) for the complete programs, run commands and expected results. The [companion projects](docs/projects.html) take the experiments further, from the Brainfuck generator and quantum search to drawing with a diffusion transformer and coordinating five motors. They are searchable in both web readers.

Each chapter has its own folder. With Python 3.12 you can start right from a checkout:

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
python3 spectrogram.py twinkle.raw
```

The second program recognizes the notes in the recording. The two repeated pairs at the start are C and G. The `None` in the middle is a rest. Can you spot it in `twinkle.pgm`? The third program draws the recording one overlapping slice at a time.

Try [compressing a postcard](docs/3-see.html#little-jpeg), [sharing a secret among five friends](docs/5-trust.html#secret-sharing) or [locating a phone with four satellites](docs/6-fly.html#gps). Each experiment includes a complete Python program in [examples/](examples/README.md).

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

- ***Compute!*** Build a programmable computer from transistors, lose a shared update, route a wire and experiment with a pair of entangled qubits.
- ***Hear!*** Make Python sing, recognize the tune from a recording and find out why a lost reply can add a note.
- ***See!*** Render the same cube twice, using ray tracing and rasterization. Then turn it into a ball and load a 3D model from a file.
- ***Think!*** Train a tiny visual filter, catch it making a mistake, then train and examine a two-head GPT in plain Python.
- ***Trust!*** Sign a letter, recover a lunch payment after a crash and check a calculation on hidden inputs.
- ***Fly!*** Meet a moving Moon, build AM and FM radios in Python, draw the Moon on a simulated CRT, control an elevator and machine a teapot.

## Support!

If you'd like to support the book, consider [Leanpub](https://leanpub.com/tsp), reporting a mistake or sending a correction.

- Ethereum (ETH): `0x372abB165e3283C4E71ce68eFBA2934FEA5bFF45`
- Bitcoin: `bc1qjvcsjt57des7j4runchxalksueqlxgadx7fwll`

Feel free to submit your shiny PRs!
