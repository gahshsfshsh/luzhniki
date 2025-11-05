# 🔑 Создание Personal Access Token для GitHub

## ⚠️ Проблема

GitHub **не принимает обычные пароли** для Git операций. Нужен **Personal Access Token**.

---

## 📋 Пошаговая инструкция

### Шаг 1: Откройте страницу создания токена

Перейдите по ссылке:
**https://github.com/settings/tokens**

Или вручную:
1. Войдите в GitHub
2. Нажмите на ваш аватар (правый верхний угол)
3. Выберите **Settings**
4. В левом меню: **Developer settings**
5. Выберите **Personal access tokens** → **Tokens (classic)**
6. Нажмите **Generate new token** → **Generate new token (classic)**

### Шаг 2: Настройте токен

1. **Note** (название): `luzhniki-push` (или любое другое)
2. **Expiration** (срок действия): 
   - Выберите срок (например, 90 дней)
   - Или **No expiration** (без срока, но менее безопасно)
3. **Select scopes** (права доступа):
   - ✅ **repo** (все права репозитория)
     - Это включает: repo:status, repo_deployment, public_repo, repo:invite, security_events
   - Больше ничего не нужно отмечать!

### Шаг 3: Создайте токен

1. Прокрутите вниз
2. Нажмите **"Generate token"** (зеленая кнопка)
3. **⚠️ ВАЖНО**: Скопируйте токен СРАЗУ! 
   - Он выглядит примерно так: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
   - Токен показывается **только один раз**!
   - Если закроете страницу - придется создавать новый

### Шаг 4: Используйте токен

Теперь выполните:

```powershell
git push -u origin main
```

При запросе:
- **Username**: `gahshsfshsh` (или ваш GitHub username)
- **Password**: вставьте **токен** (не обычный пароль!)

---

## 🎯 Пример

```
Username for 'https://github.com': gahshsfshsh
Password for 'https://gahshsfshsh@github.com': ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

---

## ✅ После успешного push

Если все правильно, вы увидите:
```
Enumerating objects: 54, done.
Counting objects: 100% (54/54), done.
Writing objects: 100% (54/54), done.
Total 54 (delta 0), reused 0 (delta 0), pack-reused 0
To https://github.com/gahshsfshsh/luzhniki.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

---

## 🔒 Безопасность токена

- **Храните токен в секрете!** Не публикуйте его
- Можно использовать менеджер паролей для хранения
- Если токен утек - сразу отзовите его на странице токенов

---

## 🆘 Альтернатива: GitHub Desktop

Если не хотите создавать токен:

1. Скачайте: https://desktop.github.com/
2. Установите GitHub Desktop
3. Войдите в GitHub через приложение
4. File → Add Local Repository
5. Выберите: `C:\Users\User\Desktop\лужники\luzhniki`
6. Нажмите **"Publish repository"**

GitHub Desktop автоматически настроит все!

---

## 📝 Если забыли токен

Если потеряли токен:
1. Откройте: https://github.com/settings/tokens
2. Найдите токен (по названию)
3. Удалите его
4. Создайте новый

---

## ✅ Быстрая ссылка

**Создать токен**: https://github.com/settings/tokens/new

**Ваши токены**: https://github.com/settings/tokens

