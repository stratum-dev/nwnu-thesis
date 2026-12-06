if not exist .tmp mkdir .tmp
latexmk -xelatex -auxdir=.tmp -interaction=nonstopmode -file-line-error main.tex
