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
            throw 'No supported TeX engine found. Install TeX Live / MiKTeX (XeLaTeX) or Tectonic, then restart the terminal.'
        }
    }

    switch ($Engine) {
        'latexmk' {
            & latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
            if ($LASTEXITCODE -ne 0) { throw 'Compilation failed. See main.log.' }
        }
        'xelatex' {
            for ($pass = 1; $pass -le 3; $pass++) {
                & xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
                if ($LASTEXITCODE -ne 0) { throw "Compilation pass $pass failed. See main.log." }
            }
        }
        'tectonic' {
            & tectonic main.tex
            if ($LASTEXITCODE -ne 0) { throw 'Tectonic compilation failed.' }
        }
    }
    Write-Host "Built main.pdf using $Engine. Check references, fonts and layout warnings."
} finally {
    Pop-Location
}
