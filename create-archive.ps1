# Скрипт для создания архива проекта

Write-Host "Создание архива проекта..." -ForegroundColor Green

# Путь к архиву (на уровень выше)
$archivePath = Join-Path (Split-Path $PSScriptRoot -Parent) "luzhniki-mobile-app.zip"

# Исключаем ненужные папки и файлы
$excludePaths = @(
    "node_modules",
    ".git",
    ".dart_tool",
    ".flutter-plugins",
    ".flutter-plugins-dependencies",
    "build",
    ".idea",
    ".vscode"
)

Write-Host "Архив создается: $archivePath" -ForegroundColor Yellow

# Создание временной папки
$tempFolder = Join-Path $env:TEMP "luzhniki-temp"
if (Test-Path $tempFolder) {
    Remove-Item -Recurse -Force $tempFolder
}
New-Item -ItemType Directory -Path $tempFolder | Out-Null

# Копирование файлов (исключая ненужные)
Get-ChildItem -Path $PSScriptRoot -Recurse | Where-Object {
    $relativePath = $_.FullName.Substring($PSScriptRoot.Length + 1)
    $shouldExclude = $false
    foreach ($exclude in $excludePaths) {
        if ($relativePath -like "$exclude*") {
            $shouldExclude = $true
            break
        }
    }
    -not $shouldExclude
} | Copy-Item -Destination {
    $destPath = $_.FullName.Replace($PSScriptRoot, $tempFolder)
    $destDir = Split-Path $destPath -Parent
    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir | Out-Null
    }
    $destPath
} -Recurse -Force

# Создание архива
if (Test-Path $archivePath) {
    Remove-Item -Force $archivePath
}
Compress-Archive -Path "$tempFolder\*" -DestinationPath $archivePath -Force

# Удаление временной папки
Remove-Item -Recurse -Force $tempFolder

Write-Host "Архив создан: $archivePath" -ForegroundColor Green
Write-Host "Размер архива: $((Get-Item $archivePath).Length / 1MB) MB" -ForegroundColor Yellow


