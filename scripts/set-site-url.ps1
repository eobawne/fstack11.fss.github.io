param(
    [Parameter(Mandatory = $true)]
    [string]$BaseUrl
)

$ErrorActionPreference = 'Stop'

if ($BaseUrl -notmatch '^https://') {
    throw 'BaseUrl должен начинаться с https://'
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
        Write-Warning "Пропущен (не найден): $relativePath"
        continue
    }

    $content = [System.IO.File]::ReadAllText($path)
    if ($content.Contains($oldValue)) {
        $content = $content.Replace($oldValue, $BaseUrl)
        [System.IO.File]::WriteAllText($path, $content, $utf8NoBom)
        Write-Host "Обновлён: $relativePath"
        $changed++
    }
    else {
        Write-Host "Без изменений: $relativePath"
    }
}

if ($changed -eq 0) {
    Write-Warning 'Плейсхолдер не найден. Возможно, адрес уже подставлен.'
}
else {
    Write-Host "Готово. Заменено файлов: $changed. Новый адрес: $BaseUrl"
}
