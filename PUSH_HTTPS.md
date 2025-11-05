# ✅ Отправка через HTTPS (решение проблемы SSH)

## Проблема
Ошибка `Permission denied (publickey)` означает, что SSH ключ не настроен.

## Решение: Использовать HTTPS

### Шаг 1: Измените remote на HTTPS

```powershell
git remote set-url origin https://github.com/gahshsfshsh/luzhniki.git
```

### Шаг 2: Проверьте remote

```powershell
git remote -v
```

Должно показать:
```
origin  https://github.com/gahshsfshsh/luzhniki.git (fetch)
origin  https://github.com/gahshsfshsh/luzhniki.git (push)
```

### Шаг 3: Отправьте в GitHub

```powershell
git push -u origin main
```

### Шаг 4: При запросе авторизации

GitHub попросит:
- **Username**: ваш GitHub username (`gahshsfshsh`)
- **Password**: **НЕ обычный пароль!** Используйте **Personal Access Token**

---

## 🔑 Как создать Personal Access Token

1. Откройте: https://github.com/settings/tokens
2. Нажмите **"Generate new token"** → **"Generate new token (classic)"**
3. **Note**: `luzhniki-push`
4. **Expiration**: выберите срок (например, 90 дней)
5. **Select scopes**: отметьте **`repo`** (все права репозитория)
6. Нажмите **"Generate token"** внизу
7. **⚠️ ВАЖНО**: Скопируйте токен сразу! Он показывается только один раз.
8. Используйте этот токен как пароль при `git push`

---

## 📝 Альтернатива: Использовать GitHub Desktop

Если не хотите настраивать токены:

1. Скачайте: https://desktop.github.com/
2. Установите GitHub Desktop
3. File → Add Local Repository
4. Выберите папку: `C:\Users\User\Desktop\лужники\luzhniki`
5. Нажмите "Publish repository"

---

## ✅ Все команды одной строкой

```powershell
git remote set-url origin https://github.com/gahshsfshsh/luzhniki.git
git push -u origin main
```

При запросе введите:
- Username: `gahshsfshsh`
- Password: Personal Access Token (см. выше)

---

## 🎯 После успешного push

Откройте: https://github.com/gahshsfshsh/luzhniki

Вы должны увидеть все файлы проекта!

