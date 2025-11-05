import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> mockBookings = [
    {
      'id': '1',
      'type': 'TENNIS',
      'courtName': 'Корт №1',
      'date': DateTime.now().add(const Duration(days: 1)),
      'time': '14:00',
      'duration': 60,
      'price': 2500,
      'status': 'CONFIRMED',
    },
    {
      'id': '2',
      'type': 'PADEL',
      'courtName': 'Падл корт №1',
      'date': DateTime.now().add(const Duration(days: 2)),
      'time': '16:00',
      'duration': 90,
      'price': 3000,
      'status': 'CONFIRMED',
    },
    {
      'id': '3',
      'type': 'TRAINING',
      'courtName': 'Тренировка с Иваном Петровым',
      'date': DateTime.now().add(const Duration(days: 3)),
      'time': '10:00',
      'duration': 60,
      'price': 3000,
      'status': 'PENDING',
    },
    {
      'id': '4',
      'type': 'TENNIS',
      'courtName': 'Корт №2',
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'time': '18:00',
      'duration': 60,
      'price': 3000,
      'status': 'COMPLETED',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои бронирования'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Предстоящие'),
            Tab(text: 'Прошедшие'),
            Tab(text: 'Отмененные'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBookingsList('upcoming'),
          _buildBookingsList('past'),
          _buildBookingsList('cancelled'),
        ],
      ),
    );
  }

  Widget _buildBookingsList(String filter) {
    List<Map<String, dynamic>> filteredBookings = [];

    switch (filter) {
      case 'upcoming':
        filteredBookings = mockBookings.where((b) => 
          b['status'] == 'CONFIRMED' || b['status'] == 'PENDING'
        ).toList();
        break;
      case 'past':
        filteredBookings = mockBookings.where((b) => 
          b['status'] == 'COMPLETED'
        ).toList();
        break;
      case 'cancelled':
        filteredBookings = mockBookings.where((b) => 
          b['status'] == 'CANCELLED'
        ).toList();
        break;
    }

    if (filteredBookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 80,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'Нет бронирований',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredBookings.length,
        itemBuilder: (context, index) {
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 400),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: _buildBookingCard(filteredBookings[index]),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBookingCard(Map<String, dynamic> booking) {
    final status = booking['status'] as String;
    final statusColor = _getStatusColor(status);
    final statusText = _getStatusText(status);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header с изображением
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: 120,
              width: double.infinity,
              color: _getTypeColor(booking['type']).withOpacity(0.1),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Icon(
                      _getTypeIcon(booking['type']),
                      size: 120,
                      color: _getTypeColor(booking['type']).withOpacity(0.2),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        statusText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        booking['courtName'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      '${booking['price']} ₽',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF22C55E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildInfoRow(
                  Icons.calendar_today,
                  DateFormat('dd.MM.yyyy').format(booking['date']),
                ),
                const SizedBox(height: 8),
                _buildInfoRow(
                  Icons.access_time,
                  '${booking['time']} (${booking['duration']} мин)',
                ),
                const SizedBox(height: 8),
                _buildInfoRow(
                  _getTypeIcon(booking['type']),
                  _getTypeName(booking['type']),
                ),
                if (status == 'CONFIRMED' || status == 'PENDING') ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _cancelBooking(context, booking),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Отменить',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF22C55E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Детали'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'CONFIRMED':
        return Colors.green;
      case 'PENDING':
        return Colors.orange;
      case 'COMPLETED':
        return Colors.blue;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'CONFIRMED':
        return 'Подтверждено';
      case 'PENDING':
        return 'Ожидает оплаты';
      case 'COMPLETED':
        return 'Завершено';
      case 'CANCELLED':
        return 'Отменено';
      default:
        return status;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'TENNIS':
        return Icons.sports_tennis;
      case 'PADEL':
        return Icons.table_tennis;
      case 'TRAINING':
        return Icons.person;
      case 'LOCKER':
        return Icons.lock;
      default:
        return Icons.sports_tennis;
    }
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'TENNIS':
        return Colors.green;
      case 'PADEL':
        return Colors.blue;
      case 'TRAINING':
        return Colors.orange;
      case 'LOCKER':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String _getTypeName(String type) {
    switch (type) {
      case 'TENNIS':
        return 'Теннисный корт';
      case 'PADEL':
        return 'Падл корт';
      case 'TRAINING':
        return 'Персональная тренировка';
      case 'LOCKER':
        return 'Шкафчик';
      default:
        return type;
    }
  }

  void _cancelBooking(BuildContext context, Map<String, dynamic> booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Отменить бронирование?'),
        content: Text('Вы уверены, что хотите отменить бронирование "${booking['courtName']}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Нет'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                booking['status'] = 'CANCELLED';
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Бронирование отменено'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Да, отменить'),
          ),
        ],
      ),
    );
  }
}

