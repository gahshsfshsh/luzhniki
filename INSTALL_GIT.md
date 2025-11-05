# 📥 Установка Git для Windows

## Способ 1: Скачать установщик (Рекомендуется)

### Шаг 1: Скачайте Git
1. Откройте: https://git-scm.com/download/win
2. Скачайте установщик (автоматически определит 64-bit или 32-bit)
3. Или прямая ссылка: https://github.com/git-for-windows/git/releases/latest

### Шаг 2: Установите Git
1. Запустите скачанный файл (например, `Git-2.43.0-64-bit.exe`)
2. Нажимайте "Next" на всех шагах
3. **Важно**: На шаге "Choosing the default editor" выберите редактор (или оставьте по умолчанию)
4. На шаге "Adjusting your PATH environment" выберите:
   - **"Git from the command line and also from 3rd-party software"** ✅
5. Остальные настройки оставьте по умолчанию
6. Нажмите "Install"
7. Дождитесь завершения установки
8. Нажмите "Finish"

### Шаг 3: Проверьте установку
1. Откройте **новый** PowerShell или командную строку
2. Выполните:
   ```powershell
   git --version
   ```
3. Должно показать версию, например: `git version 2.43.0.windows.1`

### Шаг 4: Настройте Git (первый раз)
```powershell
git config --global user.name "Ваше Имя"
git config --global user.email "ваш@email.com"
```

---

## Способ 2: Через winget (Windows 10/11)

Если у вас Windows 10/11 с обновлениями, можно установить через winget:

```powershell
winget install --id Git.Git -e --source winget
```

Затем перезапустите PowerShell.

---

## Способ 3: Через Chocolatey

Если у вас установлен Chocolatey:

```powershell
choco install git -y
```

---

## ✅ После установки Git

После установки Git выполните команды для отправки проекта:

```powershell
cd C:\Users\User\Desktop\лужники\luzhniki
git init
git remote add origin git@github.com:gahshsfshsh/luzhniki.git
git add .
git commit -m "Initial commit: Flutter tennis app for Luzhniki"
git branch -M main
git push -u origin main
```

**⚠️ ВАЖНО**: Используйте правильный URL репозитория:
- ✅ `git@github.com:gahshsfshsh/luzhniki.git`
- ❌ НЕ `git@github.com:gahshsfshsh/-.git`

---

## 🆘 Проблемы с установкой?

### Git не найдется после установки
1. Перезапустите PowerShell/командную строку
2. Или перезагрузите компьютер
3. Проверьте PATH: `$env:PATH` должно содержать путь к Git

### Нужна помощь?
См. официальную документацию: https://git-scm.com/book/en/v2/Getting-Started-Installing-Git

