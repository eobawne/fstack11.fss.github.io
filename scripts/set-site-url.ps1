param(
    [Parameter(Mandatory = $true)]
    [string]$BaseUrl
)

$ErrorActionPreference = 'Stop'

if ($BaseUrl -notmatch '^https://') {
    throw 'BaseUrl must start with https://'
}

if (-not $BaseUrl.EndsWith('/')) {
    $BaseUrl += '/'
}

$oldValue = 'https://USERNAME.github.io/REPO/'
$root = Split-Path -Parent $PSScriptRoot
$files = @(
    'index.html',
    'amp/index.html',
    'README.md',
    'pagespeed/report.md'
)

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$changed = 0

foreach ($relativePath in $files) {
    $path = Join-Path $root $relativePath
    if (-not (Test-Path -LiteralPath $path)) {
        Write-Warning "Skipped (not found): $relativePath"
        continue
    }

    $content = [System.IO.File]::ReadAllText($path)
    if ($content.Contains($oldValue)) {
        $content = $content.Replace($oldValue, $BaseUrl)
        [System.IO.File]::WriteAllText($path, $content, $utf8NoBom)
        Write-Host "Updated: $relativePath"
        $changed++
    }
    else {
        Write-Host "No changes: $relativePath"
    }
}

if ($changed -eq 0) {
    Write-Warning 'Placeholder not found. The URL may already be set.'
}
else {
    Write-Host "Done. Files updated: $changed. New URL: $BaseUrl"
}
