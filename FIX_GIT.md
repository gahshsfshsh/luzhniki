# 🔧 Исправление проблемы с Git

## ⚠️ Проблема

Git был инициализирован в домашней папке (`C:/Users/User/`) вместо папки проекта. Это пытается добавить все файлы пользователя.

## ✅ Решение

### Шаг 1: Удалите git из домашней папки (опционально)

```powershell
cd C:\Users\User
Remove-Item -Recurse -Force .git -ErrorAction SilentlyContinue
```

### Шаг 2: Перейдите в папку проекта

```powershell
cd C:\Users\User\Desktop\лужники\luzhniki
```

### Шаг 3: Инициализируйте git в правильной папке

```powershell
git init
```

### Шаг 4: Добавьте правильный remote

**⚠️ ВАЖНО: Используйте правильный URL репозитория!**

```powershell
git remote add origin git@github.com:gahshsfshsh/luzhniki.git
```

**НЕ используйте**: `git@github.com:gahshsfshsh/-.git` ❌

### Шаг 5: Добавьте файлы проекта

```powershell
git add .
```

### Шаг 6: Создайте коммит

```powershell
git commit -m "Initial commit: Flutter tennis app for Luzhniki with backend API"
```

### Шаг 7: Переименуйте ветку

```powershell
git branch -M main
```

### Шаг 8: Отправьте в GitHub

```powershell
git push -u origin main
```

---

## 🎯 Все команды одной строкой

Выполните в PowerShell:

```powershell
cd C:\Users\User\Desktop\лужники\luzhniki
git init
git remote add origin git@github.com:gahshsfshsh/luzhniki.git
git add .
git commit -m "Initial commit: Flutter tennis app for Luzhniki"
git branch -M main
git push -u origin main
```

---

## 🔐 Если используете HTTPS вместо SSH

```powershell
git remote set-url origin https://github.com/gahshsfshsh/luzhniki.git
```

---

## 📝 Создайте репозиторий на GitHub

Если репозиторий еще не создан:

1. Откройте: https://github.com/new
2. **Repository name**: `luzhniki`
3. **НЕ** добавляйте README, .gitignore или license
4. Нажмите "Create repository"

