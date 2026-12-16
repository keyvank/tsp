= Reading further <reading-further>

If you felt I stopped just when things were getting interesting, good! Here are some of the places you can pick up where we left off. I have put the names beside the links so you can find them with a paper copy too.

== Before the first experiment <before-the-first-experiment>

The opening diary refers to OpenAI's February 2024 #link("https://openai.com/index/video-generation-models-as-world-simulators/")[Sora research report] and the later #link("https://openai.com/index/sora-is-here/")[December release]. For why getting used to things is more complicated than I made it sound, see Diener, Lucas and Scollon, #link("https://doi.org/10.1037/0003-066X.61.4.305")[Beyond the Hedonic Treadmill] (2006).

== Compute! · A machine that remembers <read-compute>

- *Switches, memory and instructions.* MIT's #link("https://computationstructures.org/notes/cmos/notes.html")[Computation Structures] goes into the voltages and delays we ignored. Follow the notes from CMOS to sequential logic. For the original transistor see the #link("https://www.nobelprize.org/prizes/physics/1956/summary/")[1956 Nobel Prize in Physics].
- *Software.* Daniel Cristofani's #link("https://www.brainfuck.org/brainfuck.html")[Brainfuck reference] and the Arpaci-Dusseaus' #link("https://pages.cs.wisc.edu/~remzi/OSTEP/")[Operating Systems: Three Easy Pieces], especially CPU virtualization and address spaces.
- *Other machines.* Ucamco's #link("https://www.ucamco.com/en/gerber/downloads")[Gerber Layer Format Specification]; Alaghi and Hayes, #link("https://homes.cs.washington.edu/~armin/ACM_TECS_2013.pdf")[Survey of Stochastic Computing]. For the envelopes and switches, see Mermin's #link("https://doi.org/10.1119/1.12594")[Bringing home the atomic world: Quantum mysteries for anybody] and #link("https://arxiv.org/abs/quant-ph/0207118")[From Cbits to Qbits], then #link("https://arxiv.org/abs/quant-ph/9605043")[Grover's search algorithm].

== Hear! · A room as a list of numbers <read-hear>

- *The original machines.* Edison's #link("https://patents.google.com/patent/US200521A/en")[phonograph patent] and Bell's #link("https://patents.google.com/patent/US174465A/en")[Improvement in Telegraphy]. For the other end of the wire see NIDCD's #link("https://www.nidcd.nih.gov/health/how-do-we-hear")[How Do We Hear?]
- *Music.* #link("https://openmusictheory.github.io/triads.html")[Open Music Theory: Triads]; Smit and colleagues on #link("https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0269597")[major and minor music across cultures]. The dotted ringtone and the short MML dialect are examples written for this synthesizer.
- *Signals.* Steven W. Smith, #link("https://www.dspguide.com/")[The Scientist and Engineer's Guide to Digital Signal Processing], chapters 3, 6, 8 and 12. For the difference between uncertainty and usefulness see Shannon's #link("https://doi.org/10.1002/j.1538-7305.1948.tb01338.x")[A Mathematical Theory of Communication]. For the broken wire see Hamming, #link("https://doi.org/10.1002/j.1538-7305.1950.tb00463.x")[Error Detecting and Error Correcting Codes].

== See! · The picture behind the numbers <read-see>

- *Recording light.* The National Science and Media Museum on #link("https://www.scienceandmediamuseum.org.uk/objects-and-stories/history-colour-photography")[color photography], #link("https://www.nist.gov/news-events/news/2007/05/fiftieth-anniversary-first-digital-image-marked")[NIST on Kirsch's scanner], and #link("https://www.nobelprize.org/prizes/physics/2009/popular-information/")[the CCD, Nobel Physics 2009]. The cone plot uses Stockman and Sharpe's 2° fundamentals at 5 nm intervals via #link("https://github.com/colour-science/colour/blob/develop/colour/colorimetry/datasets/cmfs.py")[Colour].
- *Drawing light.* The #link("https://netpbm.sourceforge.net/doc/ppm.html")[Netpbm PPM specification], #link("https://raytracing.github.io/books/RayTracingInOneWeekend.html")[Ray Tracing in One Weekend], #link("https://pbr-book.org/4ed/")[Physically Based Rendering] and #link("https://learnopengl.com/Getting-started/Coordinate-Systems")[LearnOpenGL: Coordinate Systems]. Compare the last one's perspective divide with our two camera implementations.

== Think! · Following a gradient <read-think>

- *Brains and gates.* #link("https://www.nobelprize.org/prizes/medicine/1906/summary/")[Golgi and Ramón y Cajal, Nobel Medicine 1906]; #link("https://doi.org/10.1007/BF02551274")[Cybenko on approximation with sigmoids]. The closing essay is a thought experiment. The #link("https://doi.org/10.1002/dev.420050403")[mirror study by Beulah Amsterdam] concerns children, not machines.
- *Code and models.* Andrej Karpathy's #link("https://github.com/karpathy/micrograd")[micrograd] is the source of `Value` (MIT license reproduced with the listing). See the #link("https://numpy.org/doc/stable/user/basics.broadcasting.html")[NumPy broadcasting rules], Vaswani and colleagues' #link("https://arxiv.org/abs/1706.03762")[Attention Is All You Need] and the #link("https://github.com/openai/gpt-2/blob/master/src/model.py")[GPT-2 model code]. Our little decoder borrows the order of the normalizations and shortcuts; its sizes, vocabulary and simplifications belong to our experiment.

== Trust! · What can I check for myself? <read-trust>

- *The mathematics.* Boneh and Shoup, #link("https://crypto.stanford.edu/~dabo/cryptobook/")[A Graduate Course in Applied Cryptography], on encryption, signatures and identification. The curve constants come from #link("https://www.secg.org/sec2-v2.pdf")[SEC 2, section 2.4.1]. Compare the letter with #link("https://bips.dev/340/")[BIP 340] and the mailbox with #link("https://www.rfc-editor.org/rfc/rfc8017")[RFC 8017].
- *Money.* Nakamoto, #link("https://bitcoin.org/bitcoin.pdf")[Bitcoin: A Peer-to-Peer Electronic Cash System], especially sections 2–6 and 10; the #link("https://lightning.network/lightning-network-paper.pdf")[Lightning paper]; Ethereum's #link("https://ethereum.org/en/developers/docs/gas/")[gas documentation] and #link("https://eips.ethereum.org/EIPS/eip-7503")[EIP-7503]. The 2022 electricity estimate is from #link("https://www.jbs.cam.ac.uk/2023/bitcoin-electricity-consumption/")[Cambridge's 2023 methodology revision].
- *Proofs and privacy.* Buterin's #link("https://vitalik.eth.limo/general/2016/12/10/qap.html")[Quadratic Arithmetic Programs], #link("https://www.cs.au.dk/~ivan/Sigma.pdf")[Damgård on Sigma protocols], and #link("https://www.rfc-editor.org/rfc/rfc8446.html#appendix-E.3")[TLS 1.3, Appendix E.3] on what encryption can leave visible.

== Fly! · Checking a simulation <read-fly>

- *Motion and electronics.* OpenStax, University Physics, #link("https://openstax.org/books/university-physics-volume-1/pages/13-4-satellite-orbits-and-energy")[volume 1 on orbits and energy] and #link("https://openstax.org/books/university-physics-volume-2/pages/10-5-rc-circuits")[volume 2 on RC circuits]. See also #link("https://qucs.sourceforge.net/tech/node70.html")[Qucs on bipolar transistors]. Try checking our answers against a circuit simple enough to solve on paper.
- *Feedback and manufacturing.* #link("https://apmonitor.com/pdc/index.php/Main/ProportionalIntegralDerivative")[APMonitor on PID control]; #link("https://www.nist.gov/additive-manufacturing")[NIST on additive manufacturing]. The commands in the sphere experiment belong only to our two imaginary machines.

_Edition and corrections._ This is the expanded Typst edition, December 2026. You can find the source, illustration credits, verification notes and the issue tracker at #link("https://github.com/keyvank/tsp")[github.com/keyvank/tsp]. The section titles are better landmarks than page numbers when reporting a mistake.
