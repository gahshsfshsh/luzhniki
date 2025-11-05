# Backend API для теннисного клуба Лужники

## 🚀 Быстрый старт

### 1. Установка зависимостей

```bash
cd packages/backend
npm install
```

### 2. Настройка базы данных

Создайте файл `.env` в папке `packages/backend`:

```env
DATABASE_URL="postgresql://user:password@localhost:5432/luzhniki?schema=public"
```

### 3. Настройка Prisma

```bash
# Генерация Prisma Client
npm run prisma:generate

# Создание миграций
npm run prisma:migrate

# (Опционально) Открыть Prisma Studio
npm run prisma:studio
```

### 4. Запуск сервера

```bash
# Режим разработки (с автоперезагрузкой)
npm run dev

# Продакшн режим
npm start
```

Сервер запустится на `http://localhost:4000`

---

## 📡 API Endpoints

### Health Check
- `GET /health` - Проверка работоспособности

### Корты
- `GET /api/courts` - Получить все корты
- `GET /api/courts/:id` - Получить корт по ID
- `GET /api/courts/:id/availability` - Получить доступное время

### Бронирования
- `POST /api/bookings` - Создать бронирование
- `GET /api/users/:userId/bookings` - Получить бронирования пользователя
- `PATCH /api/bookings/:id/cancel` - Отменить бронирование

### Тренировки
- `GET /api/coaches` - Получить всех тренеров
- `GET /api/trainings` - Получить тренировки
- `POST /api/training-bookings` - Создать бронирование тренировки

### Абонементы
- `GET /api/memberships/available` - Получить доступные абонементы
- `GET /api/users/:userId/memberships` - Получить абонементы пользователя
- `POST /api/memberships` - Купить абонемент

### Платежи
- `POST /api/payments` - Создать платеж

### Авторизация
- `POST /api/auth/register` - Регистрация
- `POST /api/auth/login` - Вход

---

## 🗄️ Структура базы данных

См. файл `prisma/schema.prisma` для полной схемы базы данных.

Основные модели:
- User - пользователи
- Court - корты (TENNIS, PADEL, LOCKER)
- Booking - бронирования кортов
- Training - тренировки
- Coach - тренеры
- BookingTraining - бронирования тренировок
- Membership - абонементы
- Payment - платежи
- Visit - посещения

---

## 🔧 Технологии

- **Fastify** - быстрый веб-фреймворк
- **Prisma** - современный ORM
- **PostgreSQL** - реляционная база данных
- **CORS** - для работы с мобильным приложением

---

## 📝 Примечания

- В продакшене нужно добавить хеширование паролей (bcrypt)
- Добавить JWT токены для авторизации
- Добавить валидацию данных
- Добавить обработку ошибок
- Добавить логирование

