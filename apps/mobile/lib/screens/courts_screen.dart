import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';

class CourtsScreen extends StatefulWidget {
  final String? type;
  
  const CourtsScreen({super.key, this.type});

  @override
  State<CourtsScreen> createState() => _CourtsScreenState();
}

class _CourtsScreenState extends State<CourtsScreen> {
  String selectedType = 'TENNIS';
  DateTime? selectedDate;
  String? selectedTime;
  
  @override
  void initState() {
    super.initState();
    if (widget.type != null) {
      selectedType = widget.type!;
    }
  }

  final List<Map<String, dynamic>> mockCourts = [
    {
      'id': '1',
      'name': 'Корт №1',
      'type': 'TENNIS',
      'description': 'Крытый корт с освещением',
      'image': null,
      'price': 2500,
      'isActive': true,
    },
    {
      'id': '2',
      'name': 'Корт №2',
      'type': 'TENNIS',
      'description': 'Крытый корт премиум класса',
      'image': null,
      'price': 3000,
      'isActive': true,
    },
    {
      'id': '3',
      'name': 'Падл корт №1',
      'type': 'PADEL',
      'description': 'Современный падл корт',
      'image': null,
      'price': 2000,
      'isActive': true,
    },
    {
      'id': '4',
      'name': 'Шкафчик №10',
      'type': 'LOCKER',
      'description': 'Комнатный шкафчик',
      'image': null,
      'price': 500,
      'isActive': true,
    },
  ];

  final List<String> timeSlots = [
    '09:00', '10:00', '11:00', '12:00', '13:00',
    '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00'
  ];

  @override
  Widget build(BuildContext context) {
    final filteredCourts = mockCourts.where((court) => 
      selectedType == 'ALL' || court['type'] == selectedType
    ).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle()),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Фильтр типов
          _buildTypeFilter(),
          
          // Календарь
          _buildDatePicker(),
          
          // Список кортов
          Expanded(
            child: AnimationLimiter(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filteredCourts.length,
                itemBuilder: (context, index) {
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 400),
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: _buildCourtCard(context, filteredCourts[index]),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getTitle() {
    switch (selectedType) {
      case 'TENNIS':
        return 'Теннисные корты';
      case 'PADEL':
        return 'Падл корты';
      case 'LOCKER':
        return 'Шкафчики';
      default:
        return 'Аренда';
    }
  }

  Widget _buildTypeFilter() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildFilterChip('ALL', 'Все', Icons.apps),
          _buildFilterChip('TENNIS', 'Теннис', Icons.sports_tennis),
          _buildFilterChip('PADEL', 'Падл', Icons.table_tennis),
          _buildFilterChip('LOCKER', 'Шкафчики', Icons.lock),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String type, String label, IconData icon) {
    final isSelected = selectedType == type;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 4),
            Text(label),
          ],
        ),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            selectedType = type;
          });
        },
        selectedColor: const Color(0xFF22C55E),
        checkmarkColor: Colors.white,
      ),
    );
  }

  Widget _buildDatePicker() {
    return Container(
      height: 110,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 14,
        itemBuilder: (context, index) {
          final date = DateTime.now().add(Duration(days: index));
          final isSelected = selectedDate?.day == date.day && 
                           selectedDate?.month == date.month;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDate = date;
                selectedTime = null;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 70,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                gradient: isSelected ? LinearGradient(
                  colors: [const Color(0xFF22C55E), const Color(0xFF16A34A)],
                ) : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? Colors.transparent : Colors.grey.shade300,
                  width: 1.5,
                ),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ] : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _getDayName(date.weekday),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _getMonthName(date.month),
                    style: TextStyle(
                      color: isSelected ? Colors.white70 : Colors.grey,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCourtCard(BuildContext context, Map<String, dynamic> court) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Изображение корта
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: 180,
              width: double.infinity,
              color: Colors.green.shade50,
              child: court['image'] != null
                  ? CachedNetworkImage(
                      imageUrl: court['image'],
                      fit: BoxFit.cover,
                    )
                  : Icon(
                      _getCourtIcon(court['type']),
                      size: 80,
                      color: Colors.green.shade300,
                    ),
            ),
          ),
          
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
                        court['name'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF22C55E).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${court['price']} ₽/час',
                        style: const TextStyle(
                          color: Color(0xFF22C55E),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  court['description'] ?? '',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                
                if (selectedDate != null) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Выберите время:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: timeSlots.map((time) {
                      final isSelected = selectedTime == time;
                      return ChoiceChip(
                        label: Text(time),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedTime = selected ? time : null;
                          });
                        },
                        selectedColor: const Color(0xFF22C55E),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                ],
                
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (selectedDate != null && selectedTime != null)
                        ? () => _showBookingDialog(context, court)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF22C55E),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Забронировать',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCourtIcon(String type) {
    switch (type) {
      case 'TENNIS':
        return Icons.sports_tennis;
      case 'PADEL':
        return Icons.table_tennis;
      case 'LOCKER':
        return Icons.lock;
      default:
        return Icons.sports_tennis;
    }
  }

  void _showBookingDialog(BuildContext context, Map<String, dynamic> court) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Бронирование ${court['name']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Дата: ${DateFormat('dd.MM.yyyy').format(selectedDate!)}'),
            const SizedBox(height: 8),
            Text('Время: $selectedTime'),
            const SizedBox(height: 8),
            Text('Цена: ${court['price']} ₽/час'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Бронирование создано!'),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF22C55E),
            ),
            child: const Text('Подтвердить'),
          ),
        ],
      ),
    );
  }

  String _getDayName(int weekday) {
    const days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    return days[weekday - 1];
  }

  String _getMonthName(int month) {
    const months = ['Янв', 'Фев', 'Мар', 'Апр', 'Май', 'Июн', 
                     'Июл', 'Авг', 'Сен', 'Окт', 'Ноя', 'Дек'];
    return months[month - 1];
  }
}


