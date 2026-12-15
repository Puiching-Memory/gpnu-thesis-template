#!/bin/sh
set -eu
cd "$(dirname "$0")"

ENGINE="${1:-auto}"

if [ "$ENGINE" = "auto" ]; then
    if command -v latexmk >/dev/null 2>&1; then
        ENGINE="latexmk"
    elif command -v xelatex >/dev/null 2>&1; then
        ENGINE="xelatex"
    elif command -v tectonic >/dev/null 2>&1; then
        ENGINE="tectonic"
    else
        printf '%s\n' 'No supported TeX engine found. Install TeX Live / MiKTeX (XeLaTeX) or Tectonic 0.17+.' >&2
        exit 1
    fi
fi

case "$ENGINE" in
    latexmk)
        latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
        ;;
    xelatex)
        xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
        if [ -f main.aux ] && grep -q '\\bibdata' main.aux; then
            if command -v bibtex >/dev/null 2>&1; then
                bibtex main
            else
                printf '%s\n' 'main.aux requires BibTeX, but bibtex was not found in PATH.' >&2
                exit 1
            fi
        fi
        xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
        xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
        ;;
    tectonic)
        tectonic main.tex
        ;;
    *)
        printf 'Unknown engine: %s (expected: auto, latexmk, xelatex, tectonic)\n' "$ENGINE" >&2
        exit 1
        ;;
esac

printf 'Built main.pdf using %s. Check references, fonts and layout warnings.\n' "$ENGINE"
