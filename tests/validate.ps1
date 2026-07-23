$ErrorActionPreference = 'Stop'
$htmlPath = Join-Path $PSScriptRoot '..\index.html'

if (-not (Test-Path -LiteralPath $htmlPath)) {
    throw 'index.html does not exist'
}

$html = Get-Content -LiteralPath $htmlPath -Raw -Encoding UTF8
$learningText = -join ([char[]](0x6211, 0x6B63, 0x5728, 0x5B66, 0x4E60))
$learningText += ' Git '
$learningText += [char]0x548C
$learningText += ' GitHub'
$requiredText = @(
    "Hello, I'm RexLi5",
    $learningText,
    'https://github.com/RexLi5',
    'viewport'
)

foreach ($text in $requiredText) {
    if (-not $html.Contains($text)) {
        throw "index.html is missing: $text"
    }
}

if ($html -match '<script') {
    throw 'index.html must not use JavaScript'
}

Write-Output 'Homepage validation passed.'
