.PHONY: html pdf

CHAPTERS := $(notdir $(sort $(wildcard src/[0-9]-*.md)))

html:
	mdbook build --dest-dir docs

pdf:
	mkdir -p build
	cp -r src/assets build/
	cp $(addprefix src/,$(CHAPTERS)) build/
	python3 mathjax_conv.py $(addprefix build/,$(CHAPTERS))
	cd build && pandoc --toc --toc-depth=2 --top-level-division=chapter \
		--from=markdown+tex_math_double_backslash-tex_math_dollars \
		--pdf-engine=xelatex --highlight-style=monochrome \
		-V documentclass=report -V papersize=a4 -V geometry:margin=25mm \
		--output=main.pdf $(CHAPTERS)
	pdfunite cover.pdf build/main.pdf tsp.pdf
