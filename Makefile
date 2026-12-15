.PHONY: pdf html figures check

pdf:
	typst compile --font-path fonts --ignore-system-fonts src/main.typ tsp.pdf

html:
	python3 tools/web.py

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
