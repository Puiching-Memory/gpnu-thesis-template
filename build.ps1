param()
$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $PSScriptRoot
try {
    if (Get-Command latexmk -ErrorAction SilentlyContinue) {
        & latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
        if ($LASTEXITCODE -ne 0) { throw 'Compilation failed. See main.log.' }
    } elseif (Get-Command xelatex -ErrorAction SilentlyContinue) {
        for ($pass = 1; $pass -le 3; $pass++) {
            & xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
            if ($LASTEXITCODE -ne 0) { throw "Compilation pass $pass failed. See main.log." }
        }
    } else {
        throw 'XeLaTeX not found. Install TeX Live or MiKTeX with Chinese support, then restart the terminal.'
    }
    Write-Host 'Built main.pdf. Check references, fonts and layout warnings.'
} finally {
    Pop-Location
}
