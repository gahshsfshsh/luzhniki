# 🚀 Инструкция по отправке проекта в GitHub

## Способ 1: Автоматический (PowerShell скрипт)

### Шаг 1: Установите Git (если еще не установлен)

1. Скачайте Git: https://git-scm.com/download/win
2. Установите с настройками по умолчанию
3. Перезапустите PowerShell

### Шаг 2: Запустите скрипт

```powershell
cd luzhniki
.\push-to-github.ps1
```

Скрипт автоматически:
- ✅ Проверит наличие Git
- ✅ Инициализирует репозиторий (если нужно)
- ✅ Настроит remote
- ✅ Добавит все файлы
- ✅ Создаст коммит
- ✅ Отправит в GitHub

---

## Способ 2: Вручную (через командную строку)

### Шаг 1: Установите Git

Скачайте и установите: https://git-scm.com/download/win

### Шаг 2: Откройте Git Bash или PowerShell

### Шаг 3: Перейдите в папку проекта

```bash
cd C:\Users\User\Desktop\лужники\luzhniki
```

### Шаг 4: Инициализируйте git (если еще не инициализирован)

```bash
git init
```

### Шаг 5: Добавьте remote репозиторий

```bash
git remote add origin git@github.com:gahshsfshsh/luzhniki.git
```

Или если remote уже существует:

```bash
git remote set-url origin git@github.com:gahshsfshsh/luzhniki.git
```

### Шаг 6: Добавьте все файлы

```bash
git add .
```

### Шаг 7: Создайте коммит

```bash
git commit -m "Initial commit: Flutter tennis app for Luzhniki with backend API"
```

### Шаг 8: Переименуйте ветку в main

```bash
git branch -M main
```

### Шаг 9: Отправьте в GitHub

```bash
git push -u origin main
```

---

## ⚠️ Если возникли проблемы

### Проблема: "Permission denied (publickey)"

**Решение**: Настройте SSH ключ для GitHub

1. **Создайте SSH ключ** (если еще нет):
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. **Добавьте ключ в ssh-agent**:
   ```bash
   eval "$(ssh-agent -s)"
   ssh-add ~/.ssh/id_ed25519
   ```

3. **Скопируйте публичный ключ**:
   ```bash
   cat ~/.ssh/id_ed25519.pub
   ```

4. **Добавьте ключ в GitHub**:
   - Откройте: https://github.com/settings/keys
   - Нажмите "New SSH key"
   - Вставьте скопированный ключ
   - Сохраните

### Проблема: Репозиторий не существует на GitHub

**Решение**: Создайте репозиторий

1. Откройте: https://github.com/new
2. Название: `luzhniki`
3. Описание: "Мобильное приложение для теннисного комплекса Лужники"
4. Выберите: Private или Public
5. НЕ инициализируйте с README, .gitignore или лицензией
6. Нажмите "Create repository"

### Проблема: "Repository not found"

**Решение**: Проверьте:
- Правильность URL репозитория
- Наличие прав доступа к репозиторию
- Существует ли репозиторий на GitHub

---

## 🔐 Альтернатива: Использование HTTPS вместо SSH

Если SSH не работает, используйте HTTPS:

```bash
git remote set-url origin https://github.com/gahshsfshsh/luzhniki.git
git push -u origin main
```

При запросе введите:
- Username: ваш GitHub username
- Password: Personal Access Token (не пароль!)

Как создать токен:
1. https://github.com/settings/tokens
2. Generate new token
3. Выберите права: `repo`
4. Скопируйте токен и используйте как пароль

---

## ✅ Проверка успешной отправки

После успешного пуша:

1. Откройте: https://github.com/gahshsfshsh/luzhniki
2. Убедитесь, что все файлы загружены
3. Проверьте, что есть README.md и другие файлы

---

## 📝 Что будет отправлено

- ✅ Все файлы Flutter приложения
- ✅ Backend API код
- ✅ Документация
- ✅ Конфигурационные файлы

**Исключено** (благодаря .gitignore):
- node_modules/
- .dart_tool/
- build/
- .env файлы
- Другие временные файлы

---

## 🎯 Готово!

После успешной отправки проект будет доступен по адресу:
**https://github.com/gahshsfshsh/luzhniki**

