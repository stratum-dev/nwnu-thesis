@echo off
REM ============================================================
REM  clean.bat - Clean up LaTeX intermediate files with latexmk
REM  NOTE: This file must stay ASCII-only (no Chinese/UTF-8)
REM  or cmd.exe will misparse it under GBK codepage.
REM ============================================================
REM  latexmk -c keeps the built PDF.
REM  To also remove the PDF, replace -c with -C below.

echo Cleaning LaTeX intermediate files...
latexmk -c main.tex

echo Done.
