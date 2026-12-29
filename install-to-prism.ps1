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
    Get-ChildItem -LiteralPath $from -Force | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $to $_.Name) -Recurse -Force
    }
    Write-Host "Скопировано: $sub -> $to"
}

$configFrom = Join-Path $src 'config'
$configTo = Join-Path $minecraft 'config'
New-Item -ItemType Directory -Path $configTo -Force | Out-Null
Get-ChildItem -LiteralPath $configFrom -Force | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $configTo $_.Name) -Recurse -Force
}
Write-Host "Скопировано: config -> $configTo"

# Датапак BCAP кладётся в каждый уже существующий мир (в новые миры его добавляют
# через экран создания мира либо копированием в saves\<мир>\datapacks после создания).
$datapacksFrom = Join-Path $src 'datapacks'
if (Test-Path -LiteralPath $datapacksFrom) {
    $packFiles = @(Get-ChildItem -LiteralPath $datapacksFrom -File -ErrorAction SilentlyContinue)
    $saves = Join-Path $minecraft 'saves'
    if (Test-Path -LiteralPath $saves) {
        $worlds = @(Get-ChildItem -LiteralPath $saves -Directory -ErrorAction SilentlyContinue)
        if ($worlds.Count -eq 0) {
            Write-Host 'Миров пока нет: датапак добавь в новый мир через кнопку Data Packs при создании.'
        } else {
            foreach ($world in $worlds) {
                $to = Join-Path $world.FullName 'datapacks'
                New-Item -ItemType Directory -Path $to -Force | Out-Null
                foreach ($file in $packFiles) {
                    Copy-Item -LiteralPath $file.FullName -Destination (Join-Path $to $file.Name) -Force
                }
                Write-Host "Датапак добавлен в мир: $($world.Name)"
            }
        }
    } else {
        Write-Host 'Папка saves ещё не создана: датапак добавь в новый мир через кнопку Data Packs при создании.'
    }
}

# Включаем русский перевод BCAP в options.txt, если файл уже есть.
$optionsPath = Join-Path $minecraft 'options.txt'
$translationPack = 'rus_BACAP_26.3.zip'
$packId = "file/$translationPack"
$translationExists = Test-Path -LiteralPath (Join-Path $minecraft "resourcepacks\$translationPack")
if ($translationExists -and (Test-Path -LiteralPath $optionsPath)) {
    $text = [System.IO.File]::ReadAllText($optionsPath, [System.Text.Encoding]::UTF8)
    $nl = "`n"
    if ($text.Contains("`r`n")) { $nl = "`r`n" }
    $hasTrailingNewline = $text.EndsWith("`n")
    $lines = New-Object 'System.Collections.Generic.List[string]'
    foreach ($part in [regex]::Split($text, "\r?\n")) { $lines.Add($part) }
    if ($hasTrailingNewline -and $lines.Count -gt 0 -and $lines[$lines.Count - 1] -eq '') {
        $lines.RemoveAt($lines.Count - 1)
    }

    $packsIndex = -1
    $incompatIndex = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^resourcePacks:') { $packsIndex = $i }
        if ($lines[$i] -match '^incompatibleResourcePacks:') { $incompatIndex = $i }
    }

    $packs = @()
    if ($packsIndex -ge 0) {
        $raw = $lines[$packsIndex].Substring('resourcePacks:'.Length)
        if ($raw.Trim()) {
            try {
                $parsed = ConvertFrom-Json -InputObject $raw
                $packs = @($parsed | ForEach-Object { [string]$_ })
            } catch { $packs = @('vanilla') }
        }
    } else {
        $packs = @('vanilla')
    }
    if ($packs -notcontains $packId) {
        $packs += $packId
    }
    $jsonItems = @($packs | ForEach-Object { ConvertTo-Json -InputObject ([string]$_) -Compress })
    $newPacksLine = 'resourcePacks:[' + ($jsonItems -join ',') + ']'
    if ($packsIndex -ge 0) {
        $lines[$packsIndex] = $newPacksLine
    } else {
        $lines.Add($newPacksLine)
    }

    if ($incompatIndex -ge 0) {
        $raw = $lines[$incompatIndex].Substring('incompatibleResourcePacks:'.Length)
        $incompat = @()
        if ($raw.Trim()) {
            try {
                $parsed = ConvertFrom-Json -InputObject $raw
                $incompat = @($parsed | ForEach-Object { [string]$_ })
            } catch { $incompat = @() }
        }
        $incompat = @($incompat | Where-Object { $_ -ne $packId })
        $jsonItems = @($incompat | ForEach-Object { ConvertTo-Json -InputObject ([string]$_) -Compress })
        $lines[$incompatIndex] = 'incompatibleResourcePacks:[' + ($jsonItems -join ',') + ']'
    }

    $out = ($lines -join $nl) + $nl
    [System.IO.File]::WriteAllText($optionsPath, $out, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "Русский перевод BCAP включён в options.txt: $packId"
} elseif ($translationExists) {
    Write-Host 'options.txt ещё нет: перевод лежит в resourcepacks, включи его после первого запуска (или запусти скрипт ещё раз).'
}

Write-Host ''
Write-Host 'Готово. Папка server-mods в клиент не копируется — она только для сервера.'
Write-Host 'Проверь Java 25 в настройках инстанса и запускай Prism.'
Write-Host 'Датапак BCAP уже добавлен в существующие миры; для нового мира выбери его в Data Packs при создании.'
