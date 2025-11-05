import Fastify from 'fastify';
import cors from '@fastify/cors';
import multipart from '@fastify/multipart';
import { PrismaClient } from '@prisma/client';
import 'dotenv/config';

const prisma = new PrismaClient();
const fastify = Fastify({ logger: true });

// CORS
await fastify.register(cors, {
  origin: true,
  credentials: true,
});

// Multipart для загрузки файлов
await fastify.register(multipart);

// Health check
fastify.get('/health', async (request, reply) => {
  return { status: 'ok', timestamp: new Date().toISOString() };
});

// ========== КОРТЫ ==========

// Получить все корты
fastify.get('/api/courts', async (request, reply) => {
  const { type } = request.query;
  const where = type ? { type, isActive: true } : { isActive: true };
  
  const courts = await prisma.court.findMany({
    where,
    orderBy: { name: 'asc' },
  });
  
  return courts;
});

// Получить корт по ID
fastify.get('/api/courts/:id', async (request, reply) => {
  const { id } = request.params;
  const court = await prisma.court.findUnique({ where: { id } });
  
  if (!court) {
    reply.code(404);
    return { error: 'Корт не найден' };
  }
  
  return court;
});

// Получить доступное время для корта
fastify.get('/api/courts/:id/availability', async (request, reply) => {
  const { id } = request.params;
  const { date } = request.query;
  
  const targetDate = new Date(date);
  const startOfDay = new Date(targetDate.setHours(0, 0, 0, 0));
  const endOfDay = new Date(targetDate.setHours(23, 59, 59, 999));
  
  const bookings = await prisma.booking.findMany({
    where: {
      courtId: id,
      date: {
        gte: startOfDay,
        lte: endOfDay,
      },
      status: {
        in: ['CONFIRMED', 'PENDING'],
      },
    },
  });
  
  // Генерация слотов времени (9:00 - 22:00, каждый час)
  const timeSlots = [];
  for (let hour = 9; hour < 22; hour++) {
    const slotTime = new Date(targetDate);
    slotTime.setHours(hour, 0, 0, 0);
    
    const isBooked = bookings.some(booking => {
      const bookingStart = new Date(booking.startTime);
      const bookingEnd = new Date(booking.endTime);
      return slotTime >= bookingStart && slotTime < bookingEnd;
    });
    
    timeSlots.push({
      time: slotTime.toISOString(),
      available: !isBooked,
    });
  }
  
  return { date: targetDate.toISOString(), slots: timeSlots };
});

// ========== БРОНИРОВАНИЯ ==========

// Создать бронирование корта
fastify.post('/api/bookings', async (request, reply) => {
  const { userId, courtId, date, startTime, endTime, duration, notes } = request.body;
  
  const court = await prisma.court.findUnique({ where: { id: courtId } });
  if (!court) {
    reply.code(404);
    return { error: 'Корт не найден' };
  }
  
  const totalPrice = Number(court.price) * (duration / 60);
  
  const booking = await prisma.booking.create({
    data: {
      userId,
      courtId,
      date: new Date(date),
      startTime: new Date(startTime),
      endTime: new Date(endTime),
      duration,
      totalPrice: totalPrice.toString(),
      notes,
      status: 'PENDING',
    },
    include: {
      court: true,
      user: true,
    },
  });
  
  return booking;
});

// Получить бронирования пользователя
fastify.get('/api/users/:userId/bookings', async (request, reply) => {
  const { userId } = request.params;
  const { status } = request.query;
  
  const where = { userId };
  if (status) {
    where.status = status;
  }
  
  const bookings = await prisma.booking.findMany({
    where,
    include: {
      court: true,
    },
    orderBy: { date: 'desc' },
  });
  
  return bookings;
});

// Отменить бронирование
fastify.patch('/api/bookings/:id/cancel', async (request, reply) => {
  const { id } = request.params;
  
  const booking = await prisma.booking.update({
    where: { id },
    data: { status: 'CANCELLED' },
  });
  
  return booking;
});

// ========== ТРЕНИРОВКИ ==========

// Получить всех тренеров
fastify.get('/api/coaches', async (request, reply) => {
  const coaches = await prisma.coach.findMany({
    where: { isActive: true },
    include: {
      trainings: true,
    },
  });
  
  return coaches;
});

// Получить тренировки
fastify.get('/api/trainings', async (request, reply) => {
  const trainings = await prisma.training.findMany({
    where: { isActive: true },
    include: {
      coach: true,
    },
  });
  
  return trainings;
});

// Создать бронирование тренировки
fastify.post('/api/training-bookings', async (request, reply) => {
  const { userId, trainingId, coachId, date, startTime, endTime, notes } = request.body;
  
  const training = await prisma.training.findUnique({ where: { id: trainingId } });
  if (!training) {
    reply.code(404);
    return { error: 'Тренировка не найдена' };
  }
  
  const booking = await prisma.bookingTraining.create({
    data: {
      userId,
      trainingId,
      coachId,
      date: new Date(date),
      startTime: new Date(startTime),
      endTime: new Date(endTime),
      totalPrice: training.price.toString(),
      notes,
      status: 'PENDING',
    },
    include: {
      training: true,
      coach: true,
    },
  });
  
  return booking;
});

// ========== АБОНЕМЕНТЫ ==========

// Получить доступные абонементы
fastify.get('/api/memberships/available', async (request, reply) => {
  const memberships = [
    {
      id: '1',
      type: 'FLEXIBLE',
      name: 'Гибкий абонемент',
      description: '10 посещений',
      price: 5000,
      visitsCount: 10,
    },
    {
      id: '2',
      type: 'MONTHLY',
      name: 'Месячный',
      description: 'Безлимит на месяц',
      price: 8000,
      visitsCount: null,
    },
    {
      id: '3',
      type: 'QUARTERLY',
      name: 'Квартальный',
      description: 'Безлимит на 3 месяца',
      price: 20000,
      visitsCount: null,
    },
    {
      id: '4',
      type: 'YEARLY',
      name: 'Годовой',
      description: 'Безлимит на год',
      price: 70000,
      visitsCount: null,
    },
  ];
  
  return memberships;
});

// Получить абонементы пользователя
fastify.get('/api/users/:userId/memberships', async (request, reply) => {
  const { userId } = request.params;
  
  const memberships = await prisma.membership.findMany({
    where: { userId, isActive: true },
    orderBy: { createdAt: 'desc' },
  });
  
  return memberships;
});

// Купить абонемент
fastify.post('/api/memberships', async (request, reply) => {
  const { userId, type, name, description, price, visitsCount, validDays } = request.body;
  
  const validFrom = new Date();
  const validTo = new Date();
  validTo.setDate(validTo.getDate() + validDays);
  
  const membership = await prisma.membership.create({
    data: {
      userId,
      type,
      name,
      description,
      price: price.toString(),
      visitsCount,
      validFrom,
      validTo,
      isActive: true,
    },
  });
  
  return membership;
});

// ========== ПЛАТЕЖИ ==========

// Создать платеж
fastify.post('/api/payments', async (request, reply) => {
  const { userId, amount, method, bookingId, bookingTrainingId, membershipId } = request.body;
  
  const payment = await prisma.payment.create({
    data: {
      userId,
      amount: amount.toString(),
      method,
      status: method === 'ONLINE' ? 'PENDING' : 'COMPLETED',
      bookingId,
      bookingTrainingId,
      membershipId,
    },
  });
  
  // Обновляем статус бронирования при оплате
  if (bookingId) {
    await prisma.booking.update({
      where: { id: bookingId },
      data: { status: 'CONFIRMED' },
    });
  }
  
  if (bookingTrainingId) {
    await prisma.bookingTraining.update({
      where: { id: bookingTrainingId },
      data: { status: 'CONFIRMED' },
    });
  }
  
  return payment;
});

// ========== ПОЛЬЗОВАТЕЛИ ==========

// Регистрация
fastify.post('/api/auth/register', async (request, reply) => {
  const { email, password, name, phone } = request.body;
  
  const existingUser = await prisma.user.findUnique({ where: { email } });
  if (existingUser) {
    reply.code(400);
    return { error: 'Пользователь с таким email уже существует' };
  }
  
  const user = await prisma.user.create({
    data: {
      email,
      password, // В продакшене нужно хешировать!
      name,
      phone,
    },
  });
  
  return { id: user.id, email: user.email, name: user.name };
});

// Вход
fastify.post('/api/auth/login', async (request, reply) => {
  const { email, password } = request.body;
  
  const user = await prisma.user.findUnique({ where: { email } });
  if (!user || user.password !== password) {
    reply.code(401);
    return { error: 'Неверный email или пароль' };
  }
  
  return { id: user.id, email: user.email, name: user.name, avatar: user.avatar };
});

// Запуск сервера
const start = async () => {
  try {
    await fastify.listen({ port: 4000, host: '0.0.0.0' });
    console.log('🚀 Server running on http://localhost:4000');
  } catch (err) {
    fastify.log.error(err);
    process.exit(1);
  }
};

start();


