@echo off
REM ============================================================
REM  clean.bat - Clean LaTeX intermediate files with latexmk
REM  NOTE: This file must stay ASCII-only (no Chinese/UTF-8)
REM  or cmd.exe will misparse it under GBK codepage.
REM ============================================================
REM  Auxiliary files live in .tmp; the built PDF is kept.
REM  To also remove the PDF, replace -c with -C below.

echo Cleaning LaTeX intermediate files...
if not exist .tmp mkdir .tmp
latexmk -c -auxdir=.tmp main.tex
if exist .tmp rmdir /s /q .tmp

echo Done.
