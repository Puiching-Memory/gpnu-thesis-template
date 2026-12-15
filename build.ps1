param(
    [ValidateSet('auto', 'latexmk', 'xelatex', 'tectonic')]
    [string]$Engine = 'auto'
)
$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $PSScriptRoot
try {
    if ($Engine -eq 'auto') {
        if (Get-Command latexmk -ErrorAction SilentlyContinue) {
            $Engine = 'latexmk'
        } elseif (Get-Command xelatex -ErrorAction SilentlyContinue) {
            $Engine = 'xelatex'
        } elseif (Get-Command tectonic -ErrorAction SilentlyContinue) {
            $Engine = 'tectonic'
        } else {
            throw 'No supported TeX engine found. Install TeX Live / MiKTeX (XeLaTeX) or Tectonic 0.17+, then restart the terminal.'
        }
    }

    switch ($Engine) {
        'latexmk' {
            & latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
            if ($LASTEXITCODE -ne 0) { throw 'Compilation failed. See main.log.' }
        }
        'xelatex' {
            & xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
            if ($LASTEXITCODE -ne 0) { throw 'Compilation pass 1 failed. See main.log.' }
            if ((Test-Path 'main.aux') -and (Select-String -Path 'main.aux' -Pattern '\\bibdata' -Quiet)) {
                if (Get-Command bibtex -ErrorAction SilentlyContinue) {
                    & bibtex main
                    if ($LASTEXITCODE -ne 0) { throw 'BibTeX failed. See main.blg.' }
                } else {
                    throw 'main.aux requires BibTeX, but bibtex was not found in PATH.'
                }
            }
            for ($pass = 2; $pass -le 3; $pass++) {
                & xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
                if ($LASTEXITCODE -ne 0) { throw "Compilation pass $pass failed. See main.log." }
            }
        }
        'tectonic' {
            $ver = (& tectonic --version 2>&1 | Out-String).Trim()
            if ($ver -match '0\.1[0-5]\.') {
                Write-Warning "Detected $ver; Tectonic <=0.15 has a known BibTeX IntEntryVar bug with gbt7714 v3. Upgrade to Tectonic 0.17+ (or use manualbib / XeLaTeX)."
            }
            & tectonic main.tex
            if ($LASTEXITCODE -ne 0) { throw 'Tectonic compilation failed.' }
        }
    }
    Write-Host "Built main.pdf using $Engine. Check references, fonts and layout warnings."
} finally {
    Pop-Location
}
