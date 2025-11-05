import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class MembershipsScreen extends StatefulWidget {
  const MembershipsScreen({super.key});

  @override
  State<MembershipsScreen> createState() => _MembershipsScreenState();
}

class _MembershipsScreenState extends State<MembershipsScreen> {
  int? selectedIndex;

  final List<Map<String, dynamic>> memberships = [
    {
      'id': '1',
      'type': 'FLEXIBLE',
      'name': 'Гибкий',
      'description': '10 посещений',
      'price': 5000,
      'oldPrice': 6000,
      'visitsCount': 10,
      'validDays': 60,
      'features': [
        '10 посещений теннисных кортов',
        'Действует 60 дней',
        'Безлимит на падл корты в выходные',
        'Скидка 10% на тренировки',
      ],
      'color': Colors.blue,
      'popular': false,
    },
    {
      'id': '2',
      'type': 'MONTHLY',
      'name': 'Месячный',
      'description': 'Безлимит на месяц',
      'price': 8000,
      'oldPrice': 10000,
      'visitsCount': null,
      'validDays': 30,
      'features': [
        'Безлимит посещений теннисных кортов',
        'Действует 30 дней',
        'Бесплатные шкафчики',
        'Скидка 20% на тренировки',
        'Приоритетное бронирование',
      ],
      'color': Colors.green,
      'popular': true,
    },
    {
      'id': '3',
      'type': 'QUARTERLY',
      'name': 'Квартальный',
      'description': 'Безлимит на 3 месяца',
      'price': 20000,
      'oldPrice': 24000,
      'visitsCount': null,
      'validDays': 90,
      'features': [
        'Безлимит посещений на 3 месяца',
        'Бесплатные шкафчики',
        'Скидка 30% на тренировки',
        'Приоритетное бронирование',
        'Бесплатные падл корты',
        'Персональный менеджер',
      ],
      'color': Colors.orange,
      'popular': false,
    },
    {
      'id': '4',
      'type': 'YEARLY',
      'name': 'Годовой',
      'description': 'Безлимит на год',
      'price': 70000,
      'oldPrice': 96000,
      'visitsCount': null,
      'validDays': 365,
      'features': [
        'Безлимит посещений на год',
        'Все бесплатно: корты, шкафчики, падл',
        'Скидка 50% на тренировки',
        'Приоритетное бронирование',
        'Персональный менеджер',
        'Приглашения на турниры',
        'Эксклюзивные мероприятия',
      ],
      'color': Colors.purple,
      'popular': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Абонементы'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AnimationLimiter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Выберите подходящий тариф',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Специальные предложения и скидки',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 24),
              ...memberships.asMap().entries.map((entry) {
                final index = entry.key;
                final membership = entry.value;
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 400),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child: _buildMembershipCard(context, membership, index),
                    ),
                  ),
                );
              }).toList(),
              const SizedBox(height: 24),
              _buildPaymentMethods(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMembershipCard(
    BuildContext context,
    Map<String, dynamic> membership,
    int index,
  ) {
    final isSelected = selectedIndex == index;
    final isPopular = membership['popular'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: isSelected
            ? LinearGradient(
                colors: [
                  const Color(0xFF22C55E),
                  const Color(0xFF16A34A),
                ],
              )
            : null,
        color: isSelected ? null : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected
              ? Colors.transparent
              : isPopular
                  ? const Color(0xFF22C55E)
                  : Colors.grey.shade300,
          width: isPopular ? 3 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? Colors.green.withOpacity(0.3)
                : Colors.black.withOpacity(0.08),
            blurRadius: isSelected ? 20 : 15,
            offset: Offset(0, isSelected ? 8 : 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (isPopular)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'ПОПУЛЯРНЫЙ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            membership['name'],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            membership['description'],
                            style: TextStyle(
                              color: isSelected ? Colors.white70 : Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (membership['oldPrice'] != null)
                          Text(
                            '${membership['oldPrice']} ₽',
                            style: TextStyle(
                              color: isSelected ? Colors.white70 : Colors.grey,
                              fontSize: 14,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        Text(
                          '${membership['price']} ₽',
                          style: TextStyle(
                            color: isSelected ? Colors.white : const Color(0xFF22C55E),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ...(membership['features'] as List<String>).map((feature) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: isSelected ? Colors.white : const Color(0xFF22C55E),
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            feature,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected
                          ? Colors.white
                          : const Color(0xFF22C55E),
                      foregroundColor: isSelected
                          ? const Color(0xFF22C55E)
                          : Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      isSelected ? 'Выбрано' : 'Выбрать',
                      style: const TextStyle(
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

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Способы оплаты',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildPaymentMethod('Банковская карта', Icons.credit_card, Colors.blue),
            const SizedBox(width: 12),
            _buildPaymentMethod('Онлайн', Icons.payment, Colors.green),
            const SizedBox(width: 12),
            _buildPaymentMethod('Наличные', Icons.money, Colors.orange),
          ],
        ),
        if (selectedIndex != null) ...[
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                _showPaymentDialog(context, memberships[selectedIndex!]);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF22C55E),
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Оформить абонемент',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPaymentMethod(String name, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPaymentDialog(BuildContext context, Map<String, dynamic> membership) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Оформление ${membership['name']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Стоимость: ${membership['price']} ₽'),
            if (membership['oldPrice'] != null)
              Text(
                'Старая цена: ${membership['oldPrice']} ₽',
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
            const SizedBox(height: 16),
            const Text('Выберите способ оплаты:'),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.credit_card, color: Colors.blue),
              title: const Text('Банковская карта'),
              onTap: () {
                Navigator.pop(context);
                _processPayment(context, membership, 'CARD');
              },
            ),
            ListTile(
              leading: const Icon(Icons.payment, color: Colors.green),
              title: const Text('Онлайн оплата'),
              onTap: () {
                Navigator.pop(context);
                _processPayment(context, membership, 'ONLINE');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
        ],
      ),
    );
  }

  void _processPayment(BuildContext context, Map<String, dynamic> membership, String method) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Абонемент "${membership['name']}" успешно оформлен!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

