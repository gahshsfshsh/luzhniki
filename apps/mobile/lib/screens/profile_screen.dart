import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Color(0xFF22C55E),
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Иван Иванов',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'ivan@example.com',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          
          // Menu items
          _buildMenuItem(
            context,
            Icons.book_online,
            'Мои записи',
            'Просмотр и управление бронированиями',
            () {},
          ),
          _buildMenuItem(
            context,
            Icons.card_membership,
            'Абонементы',
            'Активные и история абонементов',
            () {},
          ),
          _buildMenuItem(
            context,
            Icons.history,
            'История посещений',
            'Все ваши посещения комплекса',
            () {},
          ),
          _buildMenuItem(
            context,
            Icons.payment,
            'Платежи',
            'История и способы оплаты',
            () {},
          ),
          const Divider(height: 32),
          _buildMenuItem(
            context,
            Icons.settings,
            'Настройки',
            'Настройки приложения',
            () {},
          ),
          _buildMenuItem(
            context,
            Icons.logout,
            'Выйти',
            '',
            () {
              context.go('/login');
            },
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.red : Theme.of(context).primaryColor,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDestructive ? Colors.red : null,
          ),
        ),
        subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

