$ErrorActionPreference = "Stop"

function Assert-True {
    param(
        [bool]$Condition,
        [string]$Message
    )

    if (-not $Condition) {
        throw $Message
    }
}

function Assert-FileExists {
    param([string]$Path)

    Assert-True (Test-Path -LiteralPath $Path -PathType Leaf) "Expected file to exist: $Path"
}

function Assert-DirectoryExists {
    param([string]$Path)

    Assert-True (Test-Path -LiteralPath $Path -PathType Container) "Expected directory to exist: $Path"
}

function Assert-Contains {
    param(
        [string]$Path,
        [string]$Text
    )

    $content = [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
    Assert-True ($content.Contains($Text)) "Expected $Path to contain: $Text"
}

function TextFromCodePoints {
    param([int[]]$CodePoints)

    return -join ($CodePoints | ForEach-Object { [char]$_ })
}

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$scriptPath = Join-Path $repoRoot "scripts\new-service.ps1"
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("church-ppt-test-" + [guid]::NewGuid().ToString("N"))
$serviceTitle = TextFromCodePoints @(0x4E3B, 0x65E5, 0x5D07, 0x62DC)
$traditionalChinese = TextFromCodePoints @(0x7E41, 0x9AD4, 0x4E2D, 0x6587)
$unionVersionChinese = TextFromCodePoints @(0x4E2D, 0x6587, 0x5723, 0x7ECF, 0x548C, 0x5408, 0x672C)

New-Item -ItemType Directory -Path $tempRoot | Out-Null
try {
    $templatePath = Join-Path $tempRoot "template.pptx"
    [byte[]](0x50, 0x4B, 0x03, 0x04, 0x43, 0x50, 0x50, 0x54) | Set-Content -LiteralPath $templatePath -Encoding Byte

    & $scriptPath -Date "2026-06-07" -Title $serviceTitle -Root $tempRoot | Out-Null

    $inputDir = Join-Path $tempRoot "inputs\2026-06-07"
    $rawDir = Join-Path $inputDir "raw"
    $outputDeck = Join-Path $tempRoot "outputs\2026-06-07-service.pptx"
    $factCheck = Join-Path $tempRoot "outputs\2026-06-07-fact-check.md"

    Assert-DirectoryExists $rawDir
    Assert-FileExists (Join-Path $inputDir "agenda.md")
    Assert-FileExists (Join-Path $inputDir "lyrics.md")
    Assert-FileExists (Join-Path $inputDir "notes.md")
    Assert-FileExists (Join-Path $inputDir "sources.md")
    Assert-FileExists $outputDeck
    Assert-FileExists $factCheck

    Assert-True ((Get-Item -LiteralPath $outputDeck).Length -eq (Get-Item -LiteralPath $templatePath).Length) "Expected output deck to be copied from template.pptx"
    Assert-Contains (Join-Path $inputDir "agenda.md") $serviceTitle
    Assert-Contains (Join-Path $inputDir "sources.md") "https://www.biblegateway.com/passage/"
    Assert-Contains (Join-Path $inputDir "sources.md") "http://www.christianstudy.com/lifehymns.html"
    Assert-Contains (Join-Path $inputDir "sources.md") "raw/"
    Assert-Contains $factCheck $traditionalChinese
    Assert-Contains $factCheck $unionVersionChinese
}
finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force
    }
}

Write-Host "new-service.Tests.ps1 passed"
