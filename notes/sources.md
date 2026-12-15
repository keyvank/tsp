# Source and verification log

Locations refer to the first read (`e038148`). See [For Keyvan](for-author.md) for first-person questions. Report corrections here so that reading the book doesn't require following references.

## Preface

- **7, Sora.** OpenAI's [February 15, 2024 technical report](https://openai.com/index/video-generation-models-as-world-simulators/) describes generation up to a minute; [December 9, 2024](https://openai.com/index/sora-is-here/) marks the move out of research preview. The author dates his reaction, not the public rollout. Kept the diary intact.
- **17, hedonic adaptation.** Diener, Lucas and Scollon, [Beyond the Hedonic Treadmill](https://labs.psychology.illinois.edu/~ediener/Documents/Diener-Lucas-Scollon_2006.pdf), *American Psychologist* 61 (2006), 305–314, [DOI](https://doi.org/10.1037/0003-066X.61.4.305): people's responses differ and set points can change. Flagged rather than revising the author's diary.
- **71, 79, quotes.** No primary attribution established for the grandmother line; it also appears among [disputed Einstein quotations](https://en.wikiquote.org/wiki/Albert_Einstein). Retained “attributed to”. Could not verify Yegge's exact words; switched to an attributed paraphrase rather than silently correcting a quotation. Both attributions remain unconfirmed.
- **115, polymaths.** [Stanford Encyclopedia of Philosophy on Khayyam](https://plato.stanford.edu/entries/umar-khayyam/) and the University of St Andrews' MacTutor biographies of [Khayyam](https://mathshistory.st-andrews.ac.uk/Biographies/Khayyam/) and [Leonardo da Vinci](https://mathshistory.st-andrews.ac.uk/Biographies/Leonardo/). Corrected capitalization of “da”.
- **141, 157, 169–182.** Six chapters in `src/SUMMARY.md` and `README.md`. Python adoption: [Stack Overflow Developer Survey 2025, Technology](https://survey.stackoverflow.co/2025/technology/). [Pandoc manual](https://pandoc.org/MANUAL.html) for `--toc`. Disclosure reflects the author's instructions and original draft estimate.

### Execution

Extracted the original Makefile example from the revised preface into a temporary directory with `cover.pdf` and the chapter. Ran `make pdf` with Pandoc 3.6.4, pdfTeX (TeX Live 2025) and Poppler. Verified the cover, contents, `Hello World!` and both new author notes in the resulting 12-page file. This tests the historical example, not the book's print layout.

## Loose pages moved into Hear! and Think!

- **2:1184–1225, 7:72–80.** The rotor examples compare positions modulo a full turn. At exactly two observations per turn the direction is ambiguous. Removed the fixed 1/16 s model of vision. Atalanta and the dichotomy: [Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/entries/paradox-zeno/). For the rock analogy, clarified Carnot's contribution and the second law using OpenStax *University Physics*, vol. 2, [refrigerators](https://openstax.org/books/university-physics-volume-2/pages/4-3-refrigerators-and-heat-pumps), [Carnot cycle](https://openstax.org/books/university-physics-volume-2/pages/4-5-the-carnot-cycle), [entropy](https://openstax.org/books/university-physics-volume-2/pages/4-6-entropy) and [microscopic states](https://openstax.org/books/university-physics-volume-2/pages/4-7-entropy-on-a-microscopic-scale). For information from equally likely choices: Shannon, [A Mathematical Theory of Communication](https://www.princeton.edu/~wbialek/rome/refs/shannon_48.pdf), §6.
- **4:524–546, 7:1–68.** Vaswani et al., [Attention Is All You Need](https://arxiv.org/abs/1706.03762), [§§3.2.1–3.2.3](https://arxiv.org/pdf/1706.03762): corrected title, authorship, query/key multiplication, scaling, masking and row normalization. Distinguished the author's toy lookup from dot-product attention.
- **Execution.** Chapter 2's `put` wrote exactly 88,200 zero bytes for 44,100 silent samples. In chapter 4 the handwritten gate network returned 0,1,1,0 in input order 00,01,10,11. Executed both database searches: exact match `[0.32, 0.32, 0.17]`; near match `[0.3208170298344204, 0.42483016039752003, 0.19372558693546862]` with weights summing to one. Moved epsilon under the square root to keep the exact-match score differentiable.

## Think! — closing essay

- **4:614–678.** Kept the author's original LLM edit verbatim. Novel scenario is a thought experiment, not a claim about a successful simulation or a theory of biological aging. Personal queries are in [For Keyvan](for-author.md).
- **4:644, 652–657.** [The Devil's Advocate, dialogue listing](https://en.wikiquote.org/wiki/The_Devil%27s_Advocate_(1997_film)) (secondary only; wording differs). Darwin's [The Expression of the Emotions in Man and Animals, ch. VII](https://www.gutenberg.org/files/1227/1227-h/1227-h.htm) discusses grief and low spirits, not evidence for the specific claim about his lifelong question. No identifiable source for the organism in Japan.
- **4:661–667.** [NIMH, Schizophrenia](https://www.nimh.nih.gov/health/topics/schizophrenia) describes variation in symptoms. Framed the feedback idea as a hypothesis; still need a primary reference for the mechanism. Replaced an unattributed italic paragraph and strict age cutoffs with the idea of the mirror experiment; Beulah Amsterdam, [Mirror self-image reactions before age two](https://doi.org/10.1002/dev.420050403), 1972. Bibliography checked; original article body inaccessible here.
