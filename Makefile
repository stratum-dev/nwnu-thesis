# ============================================================
# Makefile for the NWNU graduate thesis template
# Builds main.tex into main.pdf with latexmk (pdfLaTeX backend):
#     latexmk -pdf main.tex
# latexmk automatically reruns pdflatex/bibtex as needed.
#
# Requires: GNU make + a TeX distribution with latexmk on PATH.
#
# Targets:
#   make           build with latexmk
#   make clean     remove intermediate files (keeps PDF)
#   make cleanall  remove intermediates and the built PDF
# ============================================================

MAIN      := main
LATEXMK   := latexmk
LATEXMKFLAGS := -pdf -synctex=1 -interaction=nonstopmode -file-line-error

# Files that should trigger a rebuild when changed
SOURCES := $(MAIN).tex \
           references.bib \
           NWNUThesis.bst \
           nwnuthesis.sty \
           $(wildcard figures/*)

.PHONY: all clean cleanall

all: $(MAIN).pdf

$(MAIN).pdf: $(SOURCES)
	$(LATEXMK) $(LATEXMKFLAGS) $(MAIN).tex
	@echo "Built: $(MAIN).pdf"

clean:
	$(LATEXMK) -c $(MAIN).tex
	@echo "Cleaned intermediate files."

cleanall:
	$(LATEXMK) -C $(MAIN).tex
	@echo "Removed intermediates and the built PDF."
