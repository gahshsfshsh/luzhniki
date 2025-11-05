# Скрипт для пуша в git репозиторий

Write-Host "Инициализация git репозитория..." -ForegroundColor Green

# Инициализация git (если еще не инициализирован)
if (-not (Test-Path ".git")) {
    git init
}

# Добавление remote (если еще не добавлен)
$remote = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote add origin git@github.com:gahshsfshsh/-.git
    Write-Host "Remote добавлен" -ForegroundColor Green
}

# Добавление всех файлов
Write-Host "Добавление файлов..." -ForegroundColor Green
git add .

# Коммит
Write-Host "Создание коммита..." -ForegroundColor Green
git commit -m "Initial commit: Flutter mobile app for Luzhniki sports complex"

# Переименование ветки в main
git branch -M main

# Пуш в репозиторий
Write-Host "Отправка в репозиторий..." -ForegroundColor Green
git push -u origin main

Write-Host "Готово! Проект отправлен в git." -ForegroundColor Green


