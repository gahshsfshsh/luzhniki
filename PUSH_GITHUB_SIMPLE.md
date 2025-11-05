# 🚀 Простая инструкция: Отправить проект в GitHub

## ⚠️ ВАЖНО: Сначала установите Git!

Git не установлен в вашей системе. Сначала установите его:

1. Скачайте: https://git-scm.com/download/win
2. Установите (см. INSTALL_GIT.md)
3. Перезапустите PowerShell
4. Вернитесь к этой инструкции

---

## 📋 Пошаговая инструкция

### Шаг 1: Откройте PowerShell в папке проекта

```powershell
cd C:\Users\User\Desktop\лужники\luzhniki
```

### Шаг 2: Инициализируйте git

```powershell
git init
```

### Шаг 3: Добавьте remote репозиторий

**⚠️ ВАЖНО: Используйте правильный URL!**

```powershell
git remote add origin git@github.com:gahshsfshsh/luzhniki.git
```

**НЕ используйте**: `git@github.com:gahshsfshsh/-.git` ❌

### Шаг 4: Добавьте все файлы

```powershell
git add .
```

### Шаг 5: Создайте коммит

```powershell
git commit -m "Initial commit: Flutter tennis app for Luzhniki with backend API"
```

### Шаг 6: Переименуйте ветку в main

```powershell
git branch -M main
```

### Шаг 7: Отправьте в GitHub

```powershell
git push -u origin main
```

---

## 🔐 Если возникла ошибка с SSH

### Вариант A: Используйте HTTPS вместо SSH

```powershell
git remote set-url origin https://github.com/gahshsfshsh/luzhniki.git
git push -u origin main
```

При запросе введите:
- **Username**: ваш GitHub username
- **Password**: Personal Access Token (не обычный пароль!)

### Как создать Personal Access Token:

1. Откройте: https://github.com/settings/tokens
2. Нажмите "Generate new token (classic)"
3. Название: `luzhniki-push`
4. Выберите срок действия
5. Отметьте: `repo` (все права репозитория)
6. Нажмите "Generate token"
7. **Скопируйте токен** (он показывается только один раз!)
8. Используйте этот токен как пароль при push

---

## 📝 Создайте репозиторий на GitHub (если еще не создан)

1. Откройте: https://github.com/new
2. **Repository name**: `luzhniki`
3. **Description**: "Мобильное приложение для теннисного комплекса Лужники"
4. Выберите **Private** или **Public**
5. **НЕ** отмечайте:
   - ❌ Add a README file
   - ❌ Add .gitignore
   - ❌ Choose a license
6. Нажмите **"Create repository"**

---

## ✅ Проверка успешной отправки

После успешного выполнения команд:

1. Откройте: https://github.com/gahshsfshsh/luzhniki
2. Убедитесь, что видите все файлы проекта
3. Проверьте, что есть README.md, папки apps/, packages/ и т.д.

---

## 🎯 Все команды одной строкой

После установки Git, выполните все команды подряд:

```powershell
cd C:\Users\User\Desktop\лужники\luzhniki
git init
git remote add origin https://github.com/gahshsfshsh/luzhniki.git
git add .
git commit -m "Initial commit: Flutter tennis app for Luzhniki"
git branch -M main
git push -u origin main
```

**Примечание**: Используется HTTPS для простоты. Если хотите SSH, настройте SSH ключ (см. GIT_PUSH_INSTRUCTIONS.md)

---

## 🆘 Нужна помощь?

См. подробные инструкции:
- `INSTALL_GIT.md` - Установка Git
- `GIT_PUSH_INSTRUCTIONS.md` - Подробная инструкция с решением проблем

