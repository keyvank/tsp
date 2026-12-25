.PHONY: pdf print front-cover back-cover spine jacket html figures check examples update-examples check-examples check-gpt fa pdf-fa html-fa check-fa

VERSION := $(file <src/VERSION)
PDF_FLAGS := --font-path fonts --ignore-system-fonts --pdf-standard a-2b
SPINE_MM ?= 17
SPINE_FA_MM ?= 20

pdf:
	typst compile $(PDF_FLAGS) src/main.typ tsp.pdf

print: check
	mkdir -p build/print
	cp tsp.pdf build/print/tsp-en-$(VERSION).pdf
	cp tsp-fa.pdf build/print/tsp-fa-$(VERSION).pdf

front-cover:
	mkdir -p build
	typst compile --root src --font-path fonts --ignore-system-fonts --pages 1 --ppi 144 src/main.typ build/front-cover.png
	typst compile --root src --font-path fonts --ignore-system-fonts --pages 1 --ppi 144 src/fa/main.typ build/front-cover-fa.png

back-cover:
	mkdir -p build
	typst compile --font-path fonts --ignore-system-fonts src/back-cover.typ build/back-cover.pdf
	typst compile --font-path fonts --ignore-system-fonts --ppi 144 src/back-cover.typ build/back-cover.png
	typst compile --root src --font-path fonts --ignore-system-fonts src/fa/back-cover.typ build/back-cover-fa.pdf
	typst compile --root src --font-path fonts --ignore-system-fonts --ppi 144 src/fa/back-cover.typ build/back-cover-fa.png

jacket: spine
spine jacket:
	mkdir -p build
	typst compile $(PDF_FLAGS) --input view=$@ --input width-mm=$(SPINE_MM) src/spine.typ build/$@.pdf
	typst compile $(PDF_FLAGS) --input view=$@ --input lang=fa --input width-mm=$(SPINE_FA_MM) src/spine.typ build/$@-fa.pdf
	typst compile --font-path fonts --ignore-system-fonts --ppi 144 --input view=$@ --input width-mm=$(SPINE_MM) src/spine.typ build/$@.png
	typst compile --font-path fonts --ignore-system-fonts --ppi 144 --input view=$@ --input lang=fa --input width-mm=$(SPINE_FA_MM) src/spine.typ build/$@-fa.png

html:
	python3 tools/web.py

fa: pdf-fa html-fa

pdf-fa:
	typst compile --root src $(PDF_FLAGS) src/fa/main.typ tsp-fa.pdf

html-fa:
	python3 tools/web.py --fa

check-fa: pdf-fa html
	python3 tools/audit_fa.py

examples:
	python3 tools/examples.py

update-examples:
	python3 tools/examples.py --update

check-examples:
	python3 tools/check_examples.py --full

check-gpt:
	python3 tools/check_gpt.py

figures:
	python3 tools/compute_figures.py
	python3 tools/fpga_figures.py
	python3 tools/hear_figures.py
	python3 tools/see_figures.py
	python3 tools/think_figures.py
	python3 tools/vision_figures.py
	python3 tools/trust_figures.py
	python3 tools/fly_figures.py
	python3 tools/radio_figures.py
	python3 tools/crt_figures.py
	python3 tools/motor_figures.py
	python3 tools/landing_figures.py
	python3 tools/experiment_figures.py
	python3 tools/teapot_figures.py
	python3 tools/jacket.py
	python3 tools/persian_figures.py

check: pdf pdf-fa html
	python3 tools/audit.py
	python3 tools/audit_fa.py
	python3 tools/examples.py --check
