param(
    [string]$InstanceName,
    [string]$InstancePath
)

$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot

if (-not $InstancePath) {
    if (-not $InstanceName) {
        throw 'Укажи -InstanceName "Имя инстанса" или -InstancePath "полный путь к папке инстанса".'
    }
    $instancesRoot = Join-Path $env:APPDATA 'PrismLauncher\instances'
    $InstancePath = Join-Path $instancesRoot $InstanceName
}

if (-not (Test-Path -LiteralPath $InstancePath)) {
    throw "Инстанс не найден: $InstancePath"
}

$minecraft = Join-Path $InstancePath 'minecraft'
if (-not (Test-Path -LiteralPath $minecraft)) {
    throw "В папке инстанса нет папки minecraft: $minecraft"
}

foreach ($sub in 'mods', 'resourcepacks', 'shaderpacks') {
    $from = Join-Path $src $sub
    $to = Join-Path $minecraft $sub
    New-Item -ItemType Directory -Path $to -Force | Out-Null
    Copy-Item -Path (Join-Path $from '*') -Destination $to -Force
    Write-Host "Скопировано: $sub -> $to"
}

$configFrom = Join-Path $src 'config'
$configTo = Join-Path $minecraft 'config'
New-Item -ItemType Directory -Path $configTo -Force | Out-Null
Copy-Item -Path (Join-Path $configFrom '*') -Destination $configTo -Recurse -Force
Write-Host "Скопировано: config -> $configTo"

Write-Host ''
Write-Host 'Готово. Папка server-mods в клиент не копируется — она только для сервера.'
Write-Host 'Проверь Java 25 в настройках инстанса и запускай Prism.'
