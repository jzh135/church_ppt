[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d{4}-\d{2}-\d{2}$')]
    [string]$Date,

    [string]$Title = "Service",

    [string]$Root = "",

    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Get-RepositoryRoot {
    $scriptDir = Split-Path -Parent $PSCommandPath
    return (Resolve-Path (Join-Path $scriptDir "..")).Path
}

function Write-TextFile {
    param(
        [string]$Path,
        [string]$Content
    )

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Content, $utf8NoBom)
}

function Expand-TemplateText {
    param(
        [string]$TemplatePath,
        [hashtable]$Values
    )

    $content = [System.IO.File]::ReadAllText($TemplatePath, [System.Text.Encoding]::UTF8)
    foreach ($key in $Values.Keys) {
        $content = $content.Replace("{{" + $key + "}}", [string]$Values[$key])
    }
    return $content
}

function Copy-TemplateText {
    param(
        [string]$TemplatePath,
        [string]$DestinationPath,
        [hashtable]$Values,
        [bool]$Overwrite
    )

    if ((Test-Path -LiteralPath $DestinationPath) -and -not $Overwrite) {
        return
    }

    $content = Expand-TemplateText -TemplatePath $TemplatePath -Values $Values
    Write-TextFile -Path $DestinationPath -Content $content
}

$repositoryRoot = Get-RepositoryRoot
if ([string]::IsNullOrWhiteSpace($Root)) {
    $Root = $repositoryRoot
}

$workspaceRoot = [System.IO.Path]::GetFullPath($Root)
$templateDeck = Join-Path $workspaceRoot "template.pptx"
if (-not (Test-Path -LiteralPath $templateDeck -PathType Leaf)) {
    throw "Missing required template deck: $templateDeck"
}

$inputDir = Join-Path $workspaceRoot ("inputs\" + $Date)
$rawDir = Join-Path $inputDir "raw"
$outputDir = Join-Path $workspaceRoot "outputs"
$templateDir = Join-Path $repositoryRoot "templates"

New-Item -ItemType Directory -Path $inputDir -Force | Out-Null
New-Item -ItemType Directory -Path $rawDir -Force | Out-Null
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null

$values = @{
    DATE = $Date
    TITLE = $Title
    BIBLE_SOURCE = "https://www.biblegateway.com/passage/?search=<PASSAGE>&version=CUVMPT"
    HYMN_SOURCE = "http://www.christianstudy.com/lifehymns.html"
}

Copy-TemplateText -TemplatePath (Join-Path $templateDir "agenda.md") -DestinationPath (Join-Path $inputDir "agenda.md") -Values $values -Overwrite:$Force.IsPresent
Copy-TemplateText -TemplatePath (Join-Path $templateDir "lyrics.md") -DestinationPath (Join-Path $inputDir "lyrics.md") -Values $values -Overwrite:$Force.IsPresent
Copy-TemplateText -TemplatePath (Join-Path $templateDir "notes.md") -DestinationPath (Join-Path $inputDir "notes.md") -Values $values -Overwrite:$Force.IsPresent
Copy-TemplateText -TemplatePath (Join-Path $templateDir "sources.md") -DestinationPath (Join-Path $inputDir "sources.md") -Values $values -Overwrite:$Force.IsPresent

$outputDeck = Join-Path $outputDir ($Date + "-service.pptx")
if ((Test-Path -LiteralPath $outputDeck) -and -not $Force.IsPresent) {
    Write-Host "Deck already exists: $outputDeck"
}
else {
    Copy-Item -LiteralPath $templateDeck -Destination $outputDeck -Force
}

$factCheck = Join-Path $outputDir ($Date + "-fact-check.md")
Copy-TemplateText -TemplatePath (Join-Path $templateDir "fact-check.md") -DestinationPath $factCheck -Values $values -Overwrite:$Force.IsPresent

Write-Host "Created service workspace:"
Write-Host "  Inputs: $inputDir"
Write-Host "  Raw materials: $rawDir"
Write-Host "  Deck: $outputDeck"
Write-Host "  Fact check: $factCheck"
