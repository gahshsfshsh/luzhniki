# Скрипт для пуша в GitHub репозиторий
# git@github.com:gahshsfshsh/luzhniki.git

Write-Host "========================================" -ForegroundColor Green
Write-Host "  Пуш проекта в GitHub репозиторий" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Проверка наличия git
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git найден: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git не найден!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Установите Git:" -ForegroundColor Yellow
    Write-Host "1. Скачайте: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "2. Установите Git" -ForegroundColor Yellow
    Write-Host "3. Перезапустите этот скрипт" -ForegroundColor Yellow
    Write-Host ""
    pause
    exit 1
}

Write-Host ""
Write-Host "Переход в папку проекта..." -ForegroundColor Cyan
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Проверка инициализации git
if (-not (Test-Path ".git")) {
    Write-Host "Инициализация git репозитория..." -ForegroundColor Cyan
    git init
    Write-Host "✓ Репозиторий инициализирован" -ForegroundColor Green
}

# Проверка remote
$remoteUrl = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0 -or $remoteUrl -ne "git@github.com:gahshsfshsh/luzhniki.git") {
    Write-Host "Настройка remote репозитория..." -ForegroundColor Cyan
    
    if ($remoteUrl) {
        Write-Host "Удаление старого remote..." -ForegroundColor Yellow
        git remote remove origin 2>$null
    }
    
    git remote add origin git@github.com:gahshsfshsh/luzhniki.git
    Write-Host "✓ Remote добавлен: git@github.com:gahshsfshsh/luzhniki.git" -ForegroundColor Green
} else {
    Write-Host "✓ Remote уже настроен" -ForegroundColor Green
}

Write-Host ""
Write-Host "Добавление файлов..." -ForegroundColor Cyan
git add .

Write-Host ""
Write-Host "Создание коммита..." -ForegroundColor Cyan
$commitMessage = "Initial commit: Flutter tennis app for Luzhniki with backend API"
git commit -m $commitMessage

if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠ Коммит не создан (возможно, нет изменений)" -ForegroundColor Yellow
} else {
    Write-Host "✓ Коммит создан" -ForegroundColor Green
}

Write-Host ""
Write-Host "Переименование ветки в main..." -ForegroundColor Cyan
git branch -M main 2>$null
Write-Host "✓ Ветка переименована в main" -ForegroundColor Green

Write-Host ""
Write-Host "Отправка в GitHub..." -ForegroundColor Cyan
Write-Host "Если потребуется авторизация, введите данные GitHub" -ForegroundColor Yellow
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  ✓ Проект успешно отправлен в GitHub!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Репозиторий: https://github.com/gahshsfshsh/luzhniki" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "✗ Ошибка при отправке в GitHub" -ForegroundColor Red
    Write-Host ""
    Write-Host "Возможные причины:" -ForegroundColor Yellow
    Write-Host "1. Нет SSH ключа для GitHub" -ForegroundColor Yellow
    Write-Host "2. Репозиторий не создан на GitHub" -ForegroundColor Yellow
    Write-Host "3. Нет прав доступа к репозиторию" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Создайте репозиторий на GitHub:" -ForegroundColor Cyan
    Write-Host "https://github.com/new" -ForegroundColor Cyan
    Write-Host "Название: luzhniki" -ForegroundColor Cyan
}

Write-Host ""
pause

