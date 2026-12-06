# ============================================================
# Makefile for the NWNU graduate thesis template
# Builds main.tex into main.pdf with latexmk (XeLaTeX backend):
#     latexmk -xelatex -auxdir=.tmp main.tex
# latexmk automatically reruns pdflatex/bibtex as needed.
# Auxiliary files live in .tmp; the final PDF stays in the repo root.
#
# Requires: GNU make + a TeX distribution with latexmk on PATH.
#
# Targets:
#   make           build with latexmk
#   make clean     remove .tmp (keeps PDF)
#   make cleanall  remove .tmp and the built PDF
# ============================================================

MAIN         := main
LATEXMK      := latexmk
AUXDIR       := .tmp
LATEXMKFLAGS := -xelatex -auxdir=$(AUXDIR) -interaction=nonstopmode -file-line-error

# Files that should trigger a rebuild when changed
SOURCES := $(MAIN).tex \
           references.bib \
           NWNUThesis.bst \
           nwnuthesis.cls \
           $(wildcard abstracts/*.tex) \
           $(wildcard chapters/*.tex) \
           $(wildcard appendix/*.tex) \
           $(wildcard backmatter/*.tex) \
           $(wildcard figures/*) \
           $(wildcard assets/*) \
           $(wildcard assets/fonts/*)

.PHONY: all clean cleanall

all: $(MAIN).pdf

$(MAIN).pdf: $(SOURCES)
	@mkdir -p $(AUXDIR)
	$(LATEXMK) $(LATEXMKFLAGS) $(MAIN).tex
	@echo "Built: $(MAIN).pdf"

clean:
	-$(LATEXMK) -c -auxdir=$(AUXDIR) $(MAIN).tex
	@rm -rf $(AUXDIR)
	@rm -f $(MAIN).synctex.gz
	@echo "Cleaned intermediate files."

cleanall:
	-$(LATEXMK) -C -auxdir=$(AUXDIR) $(MAIN).tex
	@rm -rf $(AUXDIR)
	@rm -f $(MAIN).synctex.gz
	@echo "Removed intermediates and the built PDF."
