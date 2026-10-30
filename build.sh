#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v latexmk >/dev/null 2>&1; then
    latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
elif command -v xelatex >/dev/null 2>&1; then
    for pass in 1 2 3; do
        xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
    done
else
    printf '%s\n' 'XeLaTeX not found. Install TeX Live or MiKTeX with Chinese support.' >&2
    exit 1
fi
printf '%s\n' 'Built main.pdf. Check references, fonts and layout warnings.'
