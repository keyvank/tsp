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
