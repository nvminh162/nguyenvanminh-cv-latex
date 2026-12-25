$ErrorActionPreference = 'Stop'
$output = Join-Path $PSScriptRoot 'public'
$temp = [IO.Directory]::CreateTempSubdirectory()
Push-Location (Join-Path $PSScriptRoot 'base')
try {
    foreach ($pass in 1, 2) {
        pdflatex -interaction=nonstopmode -halt-on-error "-output-directory=$($temp.FullName)" main.tex
        if ($LASTEXITCODE) { throw "pdflatex failed on pass $pass" }
    }
    $pdf = Join-Path $temp.FullName 'main.pdf'
    pdfinfo $pdf
    if ($LASTEXITCODE) { throw 'Invalid CV PDF' }
    New-Item -ItemType Directory -Force -Path $output | Out-Null
    Copy-Item -LiteralPath $pdf -Destination (Join-Path $output 'NguyenVanMinh_FullStack_CV.pdf')
} finally {
    Pop-Location
    Get-ChildItem -LiteralPath $temp.FullName -File | Remove-Item
    Remove-Item -LiteralPath $temp.FullName
}
