#import "style.typ": lab, finale, edition
= Reading further <reading-further>

#set par(leading: .50em)

If you felt I stopped just when things were getting interesting, good! Here are some of the places you can pick up where we left off. I have put the names beside the links so you can find them with a paper copy too.

== Before the first experiment <before-the-first-experiment>

The preface refers to OpenAI's February 2024 #link("https://openai.com/index/video-generation-models-as-world-simulators/")[Sora research report] and the later #link("https://openai.com/index/sora-is-here/")[December release].

== Compute! · A machine that remembers <read-compute>

- *How low is a zero?* Compare the voltage ranges in #link("https://computationstructures.org/notes/digitalabstraction/notes.html")[The Digital Abstraction] with the timing requirements in #link("https://computationstructures.org/notes/sequential_logic/notes.html")[Sequential Logic]. For the difference between ordinary correlations and a Bell test, see the #link("https://www.nobelprize.org/prizes/physics/2022/popular-information/")[2022 Nobel Physics explanation].
- *Switches, memory and instructions.* MIT's #link("https://computationstructures.org/notes/cmos/notes.html")[Computation Structures] goes into the voltages and delays we ignored. Follow the notes from CMOS to sequential logic. For the original transistor see the #link("https://www.nobelprize.org/prizes/physics/1956/summary/")[1956 Nobel Prize in Physics].
- *Software.* Daniel Cristofani's #link("https://www.brainfuck.org/brainfuck.html")[Brainfuck reference] and the Arpaci-Dusseaus' #link("https://pages.cs.wisc.edu/~remzi/OSTEP/")[Operating Systems: Three Easy Pieces], especially CPU virtualization and address spaces.
- *Other machines.* Alaghi and Hayes, #link("https://homes.cs.washington.edu/~armin/ACM_TECS_2013.pdf")[Survey of Stochastic Computing]. For the envelopes and switches, see Mermin's #link("https://doi.org/10.1119/1.12594")[Bringing home the atomic world: Quantum mysteries for anybody] and #link("https://arxiv.org/abs/quant-ph/0207118")[From Cbits to Qbits].

=== Writing your own operating system <if-you-are-nerd-enough-to-write-an-os-yourself>

One of the most interesting ways to learn about a modern CPU is to write a little operating system for it. Unfortunately, writing an operating system for a popular CPU like x86-64 involves a lot of details that are not necessarily helpful for a book like this. I highly encourage you to write a simple OS yourself! Here is a good roadmap for an OS project:

- Read about cross-compilers and try to set up a C compiler targeting your CPU.
- Write a bootloader that is able to print something on the screen.
- Let it load a second program and jump to it. Now try handling a keyboard interrupt in that program.
- Write two programs, one that keeps printing `A` and one that keeps printing `B`. Use a timer interrupt to switch between them. Don't cheat by putting a single `B` in the first program!
- Give both programs a counter at the same virtual address and see if they can count independently.

== Hear! · A room as a list of numbers <read-hear>

- *The original machines.* Edison's #link("https://patents.google.com/patent/US200521A/en")[phonograph patent] and Bell's #link("https://patents.google.com/patent/US174465A/en")[Improvement in Telegraphy]. For the other end of the wire see NIDCD's #link("https://www.nidcd.nih.gov/health/how-do-we-hear")[How Do We Hear?]
- *Music.* Smit and colleagues on #link("https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0269597")[major and minor music across cultures]. The dotted ringtone and the short MML dialect are examples written for this synthesizer.
- *Signals.* Steven W. Smith, #link("https://www.dspguide.com/")[The Scientist and Engineer's Guide to Digital Signal Processing], chapters 3, 6, 8 and 12. For the difference between uncertainty and usefulness see Shannon's #link("https://doi.org/10.1002/j.1538-7305.1948.tb01338.x")[A Mathematical Theory of Communication]. For the broken wire see Hamming, #link("https://doi.org/10.1002/j.1538-7305.1950.tb00463.x")[Error Detecting and Error Correcting Codes].

== See! · The picture behind the numbers <read-see>

- *What our pictures leave out.* Compare our two circles with NASA's #link("https://science.nasa.gov/moon/moon-phases/")[Moon Phases]. For the difference between the angle of the incoming light and the angle we view the surface from, see #link("https://pbr-book.org/4ed/Reflection_Models/Diffuse_Reflection")[Diffuse Reflection] in Physically Based Rendering.
- *Recording light.* The National Science and Media Museum on #link("https://www.scienceandmediamuseum.org.uk/objects-and-stories/history-colour-photography")[color photography], #link("https://www.nist.gov/news-events/news/2007/05/fiftieth-anniversary-first-digital-image-marked")[NIST on Kirsch's scanner], and #link("https://www.nobelprize.org/prizes/physics/2009/popular-information/")[the CCD, Nobel Physics 2009]. The cone plot uses Stockman and Sharpe's 2° fundamentals at 5 nm intervals via #link("https://github.com/colour-science/colour/blob/develop/colour/colorimetry/datasets/cmfs.py")[Colour].
- *Drawing light.* The #link("https://netpbm.sourceforge.net/doc/ppm.html")[Netpbm PPM specification], #link("https://raytracing.github.io/books/RayTracingInOneWeekend.html")[Ray Tracing in One Weekend], #link("https://pbr-book.org/4ed/")[Physically Based Rendering] and #link("https://learnopengl.com/Getting-started/Coordinate-Systems")[LearnOpenGL: Coordinate Systems]. Compare the last one's perspective divide with our two camera implementations.

- *Postcards.* Compare our file with Annexes A and F of #link("https://www.w3.org/Graphics/JPEG/itu-t81.pdf")[ITU-T T.81, the JPEG standard]. For the little code we used instead of JPEG's entropy coder, see Peter Elias, #link("https://doi.org/10.1109/TIT.1975.1055349")[Universal codeword sets and representations of the integers].

- *The Utah teapot.* Compare the ten lists in our file with the #link("https://github.com/freeglut/freeglut/blob/9306405d405e77b978e067a46b193ce524b1d6fe/src/fg_teapot_data.h")[FreeGLUT control points]. Which part did they add to Newell's model?

== Think! · Following a gradient <read-think>

- *Brains and gates.* #link("https://www.nobelprize.org/prizes/medicine/1906/summary/")[Golgi and Ramón y Cajal, Nobel Medicine 1906]; #link("https://doi.org/10.1007/BF02551274")[Cybenko on approximation with sigmoids].
- *Code and models.* Andrej Karpathy's #link("https://github.com/karpathy/micrograd")[micrograd] is the source of `Value` (MIT license reproduced with the listing). See the #link("https://numpy.org/doc/stable/user/basics.broadcasting.html")[NumPy broadcasting rules], Vaswani and colleagues' #link("https://arxiv.org/abs/1706.03762")[Attention Is All You Need] and the #link("https://github.com/openai/gpt-2/blob/master/src/model.py")[GPT-2 model code]. Our little decoder borrows the order of the normalizations and shortcuts; its sizes, vocabulary and simplifications belong to our experiment.
- *Eyes and filters.* Follow the light in the National Eye Institute's #link("https://www.nei.nih.gov/learn-about-eye-health/healthy-vision/how-eyes-work")[How the Eyes Work]. Compare the #link("https://www.nobelprize.org/prizes/medicine/1981/press-release/")[Nobel account of Hubel and Wiesel's work] with the #link("https://cs231n.github.io/convolutional-networks/")[Stanford notes on convolutional networks]. Which details did we put into the wiring ourselves?

== Trust! · What can I check for myself? <read-trust>

- *The mathematics.* Boneh and Shoup, #link("https://crypto.stanford.edu/~dabo/cryptobook/")[A Graduate Course in Applied Cryptography], on encryption, signatures and identification. The curve constants come from #link("https://www.secg.org/sec2-v2.pdf")[SEC 2, section 2.4.1]. Compare the letter with #link("https://bips.dev/340/")[BIP 340].
- *Money.* Nakamoto, #link("https://bitcoin.org/bitcoin.pdf")[Bitcoin: A Peer-to-Peer Electronic Cash System], especially sections 2–6 and 10; #link("https://eips.ethereum.org/EIPS/eip-7503")[EIP-7503]. The 2022 electricity estimate is from #link("https://www.jbs.cam.ac.uk/2023/bitcoin-electricity-consumption/")[Cambridge's 2023 methodology revision].
- *Proofs and privacy.* Buterin's #link("https://vitalik.eth.limo/general/2016/12/10/qap.html")[Quadratic Arithmetic Programs], #link("https://www.cs.au.dk/~ivan/Sigma.pdf")[Damgård on Sigma protocols], and #link("https://www.rfc-editor.org/rfc/rfc8446.html#appendix-E.3")[TLS 1.3, Appendix E.3] on what encryption can leave visible.

- *Envelopes.* Adi Shamir, #link("https://doi.org/10.1145/359168.359176")[How to share a secret] (1979). The whole paper is two pages long! Try the general rule with seven friends and a threshold of four.

== Fly! · Checking a simulation <read-fly>

- *Motion and electronics.* OpenStax, University Physics, #link("https://openstax.org/books/university-physics-volume-1/pages/13-4-satellite-orbits-and-energy")[volume 1 on orbits and energy] and #link("https://openstax.org/books/university-physics-volume-2/pages/10-5-rc-circuits")[volume 2 on RC circuits]. See also #link("https://qucs.sourceforge.net/tech/node70.html")[Qucs on bipolar transistors]. Try checking our answers against a circuit simple enough to solve on paper.
- *Landing.* Compare our two instantaneous changes of velocity with NASA's #link("https://www.nasa.gov/missions/apollo/apollo-11/50-years-ago-one-small-step-one-giant-leap/")[account of Apollo 11's powered descent]. Where was Eagle when its landing maneuver began?
- *A returning booster.* Look at NASA's #link("https://www.nasa.gov/blogs/commercialresupply/2023/03/14/falcon-9-first-stage-lands-2/")[picture of the CRS-27 landing]. Then find the three burns in the #link("https://www.nasa.gov/blogs/spacestation/2023/11/09/nasas-spacex-crs-29-countdown-and-ascent-milestones/")[CRS-29 timeline]. Which stage was still firing when the first one landed?
- *Finding the receiver.* Look up the #link("https://www.gps.gov/space-segment")[GPS orbits]. Then compare the rows of our Jacobian with ESA's #link("https://gssc.esa.int/navipedia/index.php/Code_Based_Positioning_(SPS)")[Code Based Positioning]. What changes when you add a fifth satellite?
- *Feedback and manufacturing.* #link("https://apmonitor.com/pdc/index.php/Main/ProportionalIntegralDerivative")[APMonitor on PID control]; #link("https://www.nist.gov/additive-manufacturing")[NIST on additive manufacturing]. The commands in the sphere experiment belong only to our two imaginary machines.

_Edition and corrections._ This is the expanded Typst edition (#edition, December 2026). You can find the source, illustration credits, verification notes and the issue tracker at #link("https://github.com/keyvank/tsp")[github.com/keyvank/tsp]. The section titles are better landmarks than page numbers when reporting a mistake.

== A project to come back to <project-index>

Open the numbered folder in `examples` and keep its files together. Run `python3` followed by the filename. The guide there has the commands and expected results. For the longer routes, open the #lab("projects")[companion projects].

#table(
    columns: (15%, 39%, 46%),
    table.header([Folder], [Start with], [Try next]),
    [`1`], [`counter.py`], [`cpu.py` → `13`],
    [`2`], [`music.py > music.raw`], [`save.py` → `44100 220500`],
    [`3`], [`pictures.py`], [`teapot.py` → `pot24.ppm`],
    [`4`], [`ball.py`], [`think.py` → `(14, 14, 0.033)`],
    [`5`], [`shares.py`], [`crash.py` → `(8, 5, 2)`],
    [`6`], [`orbit.py`], [`landing.py` → `0.012`],
)

=== Which workshop should I open? <workshop-index>

The #lab("projects")[companion] lives at `keyvan.me/tsp/projects.html`. Each workshop uses the files in the corresponding numbered folder above.

- *Who does the looping?* Make #lab("generator")[`generate.py`] write a program with one dot. Ask `interpreter.py` to run it. Count the letters.
- *Which hand gets the last word?* Change one tempo in #lab("mml-parser")[`mml.py`]. Can you double the length without touching the melody?
- *Where’s the North Pole?* Compare the two 48-triangle balls in #lab("globe")[`meshes.py`]. Follow the edges.
- *Can a picture start with noise?* Run #lab("diffusion-transformer")[`dit.py`]. Give it the same 64 starting pictures with and without attention.
- *Did the whole message arrive?* In #lab("local-stream")[`conversation.py`], follow a request across two pairs of sockets without leaving your computer.
- *How fast is a degree?* Run #lab("shoulder")[`mill.py`]. After the handle test, look for the three errors on the shoulder. Which motor is holding up the others?

#finale[
== Afterword: how I built the first draft <first-draft>

When I started writing my first book, I had a very silly problem. I knew how to draw a ball. I had no idea how to put a piece of Python code, a mathematical formula and the picture of my ball on a page!

I ended up writing one Markdown file per chapter. Here’s my entire `Makefile` from November 2023:

```makefile
pdf:
	pandoc --toc --output=out.pdf *.md
	pdfunite cover.pdf out.pdf tsp.pdf
	pdftotext tsp.pdf - | wc -w
	firefox tsp.pdf
```

I'd type `make pdf`. Pandoc made a table of contents out of my headings, `pdfunite` put the cover in front, and Firefox opened the book. This edition uses Typst instead. The line I wanted to show you is the one just before Firefox.

Remember piping numbers into a speaker? Here `pdftotext` sends the book, minus the pictures, down the pipe. The `-` tells it to write to standard output. At the other end `wc -w` counts the words. That's how I used to measure my progress.

So if I changed “very very small” to “tiny”, according to my program I'd just gone backwards.
]

== Support and corrections <support>

If you'd like to support my work, here's my Ethereum (ETH) donation address: \
#raw(read("ethereum.txt").trim())

Found a mistake? Let me know at #link("https://github.com/keyvank/tsp")[github.com/keyvank/tsp]. Tell me the chapter, the experiment and what happened when you tried it. Feel free to submit your shiny PRs!
