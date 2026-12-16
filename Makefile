.PHONY: pdf back-cover html figures check examples update-examples check-examples check-gpt

pdf:
	typst compile --font-path fonts --ignore-system-fonts src/main.typ tsp.pdf

back-cover:
	mkdir -p build
	typst compile --font-path fonts --ignore-system-fonts src/back-cover.typ build/back-cover.pdf
	typst compile --font-path fonts --ignore-system-fonts --ppi 144 src/back-cover.typ build/back-cover.png

html:
	python3 tools/web.py

examples:
	python3 tools/examples.py

update-examples:
	python3 tools/examples.py --update

check-examples:
	python3 tools/check_examples.py --full

check-gpt:
	python3 tools/check_gpt.py

figures:
	python3 tools/jacket.py
	python3 tools/compute_figures.py
	python3 tools/hear_figures.py
	python3 tools/see_figures.py
	python3 tools/think_figures.py
	python3 tools/trust_figures.py
	python3 tools/fly_figures.py

check: pdf html
	python3 tools/audit.py
	python3 tools/examples.py --check
