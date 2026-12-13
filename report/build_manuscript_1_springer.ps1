# Windows PowerShell 5.1. Run from any location; paths are relative to this file.
[CmdletBinding()]
param(
    [string]$TemplateZip = '',
    [string]$Pandoc = '',
    [string]$PdfLatex = ''
)
$ErrorActionPreference = 'Stop'
$report = $PSScriptRoot
$source = Join-Path $report 'manuscript_1_full.Rmd'
$filter = Join-Path $report 'manuscript_1_springer.lua'
$assets = Join-Path $report 'manuscript_1_assets'
$out = Join-Path $report 'manuscript_1_springer'
$templateUrl = 'https://cms-resources.apps.public.k8s.springernature.io/springer-cms/rest/v1/content/18782940/data/v12'

function Resolve-Tool([string]$Explicit, [string]$Name, [string[]]$Candidates) {
    if ($Explicit) {
        if (-not (Test-Path -LiteralPath $Explicit -PathType Leaf)) {
            throw "Tool not found: $Explicit"
        }
        return (Resolve-Path -LiteralPath $Explicit).Path
    }
    $cmd = Get-Command $Name -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    foreach ($p in $Candidates) {
        if ($p -and (Test-Path -LiteralPath $p -PathType Leaf)) { return $p }
    }
    throw "Cannot find $Name. See report/manuscript_1_springer_build.md for installation and explicit path options."
}
$pandocExe = Resolve-Tool $Pandoc 'pandoc.exe' @(
    "$env:ProgramFiles\RStudio\resources\app\bin\quarto\bin\tools\pandoc.exe",
    "$env:ProgramFiles\Quarto\bin\tools\pandoc.exe"
)
$latexExe = Resolve-Tool $PdfLatex 'pdflatex.exe' @(
    "$env:APPDATA\TinyTeX\bin\windows\pdflatex.exe",
    "$env:APPDATA\TinyTeX\bin\win32\pdflatex.exe",
    "$env:LOCALAPPDATA\Programs\MiKTeX\miktex\bin\x64\pdflatex.exe",
    "$env:ProgramFiles\MiKTeX\miktex\bin\x64\pdflatex.exe"
)
Write-Host "Pandoc: $pandocExe"
Write-Host "pdfLaTeX: $latexExe"
foreach ($p in @($source, $filter)) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing $p" }
}
foreach ($n in 1..5) {
    $p = Join-Path $assets "Fig$n.pdf"
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing vector figure $p" }
}
$work = Join-Path ([System.IO.Path]::GetTempPath()) ('gothamloops-springer-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$ok = $false
try {
    $templateDir = Join-Path $work 'template'
    if (-not $TemplateZip) {
        $TemplateZip = Join-Path $work 'springer-template.zip'
        Write-Host 'Downloading the official Springer Nature journal template...'
        $oldProtocol = [Net.ServicePointManager]::SecurityProtocol
        try {
            [Net.ServicePointManager]::SecurityProtocol = $oldProtocol -bor [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri $templateUrl -OutFile $TemplateZip -UseBasicParsing
        } catch {
            throw 'Template download failed. Download the journal article template ZIP from https://www.springernature.com/gp/authors/campaigns/latex-author-support and rerun with -TemplateZip pointing to it.'
        } finally {
            [Net.ServicePointManager]::SecurityProtocol = $oldProtocol
        }
    }
    $TemplateZip = (Resolve-Path -LiteralPath $TemplateZip).Path
    $templateHash = (Get-FileHash -LiteralPath $TemplateZip -Algorithm SHA256).Hash
    Expand-Archive -LiteralPath $TemplateZip -DestinationPath $templateDir
    $class = @(Get-ChildItem -LiteralPath $templateDir -Filter 'sn-jnl.cls' -File -Recurse)
    if ($class.Count -ne 1) { throw 'Expected one official sn-jnl.cls in the template ZIP.' }
    Copy-Item -LiteralPath $class[0].FullName -Destination $work
    $bst = @(Get-ChildItem -LiteralPath $templateDir -Filter 'sn-mathphys-ay.bst' -File -Recurse)
    if ($bst.Count -ne 1) { throw 'Expected one sn-mathphys-ay.bst in the template ZIP.' }
    Copy-Item -LiteralPath $bst[0].FullName -Destination $work
    foreach ($n in 1..5) { Copy-Item -LiteralPath (Join-Path $assets "Fig$n.pdf") -Destination $work }
    $tex = Join-Path $work 'manuscript.tex'
    $reader = 'markdown+autolink_bare_uris+tex_math_single_backslash-implicit_figures'
    & $pandocExe $source '-f' $reader '-t' 'latex' '--wrap=none' "--lua-filter=$filter" '-o' $tex
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $tex)) { throw 'Pandoc conversion failed.' }
    Push-Location $work
    try {
        foreach ($pass in 1..3) {
            Write-Host "Compiling manuscript (pass $pass)..."
            & $latexExe '-interaction=nonstopmode' '-halt-on-error' '-file-line-error' 'manuscript.tex' | Out-Host
            if ($LASTEXITCODE -ne 0) { throw "pdfLaTeX failed on pass $pass. See $work\manuscript.log." }
        }
    } finally { Pop-Location }
    $log = Get-Content -LiteralPath (Join-Path $work 'manuscript.log') -Raw
    if ($log -match 'undefined citations|undefined references|Citation .+ undefined|Reference .+ undefined') {
        throw 'Unresolved citation or reference in final LaTeX log.'
    }
    $overfull = @(Select-String -LiteralPath (Join-Path $work 'manuscript.log') -Pattern '^Overfull \\[hv]box')
    if ($overfull.Count) {
        Write-Warning "Final LaTeX log contains $($overfull.Count) overfull box warnings; inspect before acceptance."
        $overfull | ForEach-Object { Write-Host $_.Line }
    } else { Write-Host 'PASS: No overfull boxes reported by final LaTeX compile.' }
    New-Item -ItemType Directory -Path $out -Force | Out-Null
    $deliver = @('manuscript.tex','manuscript.pdf','sn-jnl.cls','sn-mathphys-ay.bst')
    foreach ($n in 1..5) { $deliver += "Fig$n.pdf" }
    foreach ($p in $deliver) { Copy-Item -LiteralPath (Join-Path $work $p) -Destination $out -Force }
    $sourceHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
    @(
        "Springer template source: $templateUrl"
        "Template ZIP SHA256: $templateHash"
        "R Markdown SHA256: $sourceHash"
        "Final compile overfull boxes: $($overfull.Count)"
        'Research archive: https://doi.org/10.5281/zenodo.25159251 (version 1.0; source commit 1c566a2).'
    ) | Set-Content -LiteralPath (Join-Path $out 'build_info.txt') -Encoding UTF8
    $fontTool = Get-Command 'pdffonts.exe' -ErrorAction SilentlyContinue
    if ($fontTool) {
        foreach ($p in @('manuscript.pdf') + @(1..5 | ForEach-Object { "Fig$_.pdf" })) {
            Write-Host "Font report: $p"
            & $fontTool.Source (Join-Path $out $p) | Out-Host
        }
    } else { Write-Host 'pdffonts is unavailable; vector font inspection remains pending.' }
    Write-Host "PASS: Springer manuscript source and compiled PDF: $out"
    Write-Host 'Review the PDF before committing or submitting. No simulations or package changes.'
    $ok = $true
} finally {
    if ($ok) { Remove-Item -LiteralPath $work -Recurse -Force }
    else { Write-Warning "Build workspace retained for diagnostics: $work" }
}
