import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Расписание'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildScheduleItem(
            context,
            'Теннис',
            'Иван Петров',
            '09:00',
            '2025-01-20',
            2,
            4,
          ),
          _buildScheduleItem(
            context,
            'Фитнес',
            'Мария Сидорова',
            '10:00',
            '2025-01-20',
            5,
            15,
          ),
          _buildScheduleItem(
            context,
            'Бассейн',
            'Алексей Смирнов',
            '11:00',
            '2025-01-20',
            8,
            12,
          ),
          _buildScheduleItem(
            context,
            'Теннис',
            'Иван Петров',
            '14:00',
            '2025-01-20',
            1,
            4,
          ),
          _buildScheduleItem(
            context,
            'Персональный тренер',
            'Ольга Козлова',
            '15:00',
            '2025-01-20',
            0,
            1,
            isFull: true,
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(
    BuildContext context,
    String service,
    String coach,
    String time,
    String date,
    int available,
    int max, {
    bool isFull = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          service,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text('Тренер: $coach'),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(date),
                const SizedBox(width: 16),
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(time),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Свободно мест: $available / $max',
              style: TextStyle(
                color: isFull ? Colors.red : Colors.green,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        trailing: ElevatedButton(
          onPressed: isFull ? null : () {
            // TODO: Записаться
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Вы записаны!')),
            );
          },
          child: Text(isFull ? 'Мест нет' : 'Записаться'),
        ),
      ),
    );
  }
}

