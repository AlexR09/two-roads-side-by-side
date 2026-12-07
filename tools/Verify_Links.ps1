param(
    [Parameter(Mandatory=$true)][string]$Path,
    [int]$MinLinks = 50,
    [int]$ExpectLinks = 0,
    [switch]$AllowMetaNotes
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

if (-not (Test-Path -LiteralPath $Path)) { Write-Host "FAIL: file not found: $Path"; exit 1 }

$text  = Get-Content -Raw -Encoding UTF8 $Path
$lines = Get-Content -Encoding UTF8 $Path
$nonEmpty = @($lines | Where-Object { $_.Trim() -ne '' })

$links    = ([regex]::Matches($text, '\]\(https?://')).Count
$bareUrls = ([regex]::Matches($text, '(?<!\]\()https?://')).Count

$metaPatterns = @(
    'If you need',
    'I can (also )?(rewrite|convert|provide)',
    'Markdown to Word',
    'convert.{0,30}Word'
)

$patternFile = Join-Path $PSScriptRoot 'link_meta_patterns.json'
if (Test-Path -LiteralPath $patternFile) {
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    $json = [System.IO.File]::ReadAllText($patternFile, $utf8)
    $extra = ConvertFrom-Json $json
    $metaPatterns = @($metaPatterns) + @($extra)
}

$meta = 0
if (-not $AllowMetaNotes) {
    foreach ($p in $metaPatterns) {
        $meta += ([regex]::Matches($text, $p, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)).Count
    }
}

$last = if ($nonEmpty.Count -gt 0) { $nonEmpty[-1] } else { '' }

Write-Host "FILE      : $Path"
Write-Host "SIZE      : $((Get-Item -LiteralPath $Path).Length) bytes"
Write-Host "LINKS     : $links  (min $MinLinks)"
Write-Host "BARE URLS : $bareUrls  (must be 0)"
if ($AllowMetaNotes) {
    Write-Host "META NOTES: skipped (-AllowMetaNotes)"
} else {
    Write-Host "META NOTES: $meta  (must be 0)"
}
Write-Host "LAST LINE : $($last.Substring(0, [Math]::Min(120, $last.Length)))"

$fail = $false
if ($links -lt $MinLinks) { $fail = $true }
if ($bareUrls -ne 0)      { $fail = $true }
if ($meta -ne 0)          { $fail = $true }
if ($ExpectLinks -gt 0 -and $links -ne $ExpectLinks) { $fail = $true }

if ($fail) { Write-Host "RESULT    : FAIL"; exit 1 } else { Write-Host "RESULT    : OK"; exit 0 }
