# 📋 Инструкции по работе с Git

## Быстрый пуш в репозиторий

### Способ 1: Через PowerShell скрипт (Windows)

```powershell
.\push-to-git.ps1
```

### Способ 2: Вручную

1. **Инициализация git (если еще не сделано):**
   ```bash
   git init
   ```

2. **Добавление remote репозитория:**
   ```bash
   git remote add origin git@github.com:gahshsfshsh/-.git
   ```

3. **Добавление всех файлов:**
   ```bash
   git add .
   ```

4. **Создание коммита:**
   ```bash
   git commit -m "Initial commit: Flutter mobile app for Luzhniki sports complex"
   ```

5. **Переименование ветки в main:**
   ```bash
   git branch -M main
   ```

6. **Пуш в репозиторий:**
   ```bash
   git push -u origin main
   ```

## Создание архива

### Через PowerShell скрипт:

```powershell
.\create-archive.ps1
```

Архив будет создан в родительской папке: `luzhniki-mobile-app.zip`

### Вручную:

Используйте любой архиватор (7-Zip, WinRAR) для создания ZIP архива папки `luzhniki`, исключив:
- `node_modules/`
- `.git/`
- `.dart_tool/`
- `build/`
- `.idea/`
- `.vscode/`

## Настройка SSH ключа (если нужно)

Если при пуше возникает ошибка аутентификации:

1. **Проверьте наличие SSH ключа:**
   ```bash
   ls ~/.ssh
   ```

2. **Создайте новый SSH ключ (если нет):**
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

3. **Добавьте ключ в ssh-agent:**
   ```bash
   eval "$(ssh-agent -s)"
   ssh-add ~/.ssh/id_ed25519
   ```

4. **Скопируйте публичный ключ:**
   ```bash
   cat ~/.ssh/id_ed25519.pub
   ```

5. **Добавьте ключ в GitHub:**
   - Settings → SSH and GPG keys → New SSH key
   - Вставьте скопированный ключ

## Проверка подключения

```bash
ssh -T git@github.com
```

Должно показать: `Hi gahshsfshsh! You've successfully authenticated...`


