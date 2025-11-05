# 🚀 Быстрая настройка для разработчиков

## Шаг 1: Клонирование репозитория

```bash
git clone git@github.com:gahshsfshsh/-.git
cd luzhniki
```

## Шаг 2: Настройка Flutter

1. Установите Flutter SDK: https://flutter.dev/docs/get-started/install/windows
2. Проверьте установку:
   ```bash
   flutter doctor
   ```

## Шаг 3: Настройка Android Studio

1. Скачайте и установите Android Studio: https://developer.android.com/studio
2. Откройте Android Studio
3. Установите Android SDK через SDK Manager
4. Настройте Flutter плагин:
   - File → Settings → Plugins → Установите "Flutter"
   - File → Settings → Languages & Frameworks → Flutter
   - Укажите путь к Flutter SDK

## Шаг 4: Настройка проекта

1. Перейдите в папку мобильного приложения:
   ```bash
   cd apps/mobile
   ```

2. Создайте файл `android/local.properties`:
   ```bash
   copy android\local.properties.example android\local.properties
   ```

3. Откройте `android/local.properties` и укажите ваши пути:
   ```properties
   sdk.dir=C\:\\Users\\ВашеИмя\\AppData\\Local\\Android\\Sdk
   flutter.sdk=C\:\\путь\\к\\flutter
   ```

4. Установите зависимости:
   ```bash
   flutter pub get
   ```

## Шаг 5: Запуск в Android Studio

1. Откройте Android Studio
2. File → Open → Выберите папку `apps/mobile`
3. Дождитесь синхронизации Gradle
4. Создайте эмулятор: Tools → Device Manager → Create Device
5. Нажмите Run ▶️

## Готово! 🎉

Приложение должно запуститься с экранами:
- ✅ Главная страница
- ✅ Запись на занятия  
- ✅ Расписание
- ✅ Профиль
- ✅ Авторизация


