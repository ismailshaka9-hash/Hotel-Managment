import 'package:flutter/material.dart';

import '../services/hotel_repository.dart';
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.repository});
  final HotelRepository repository;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const CircleAvatar(radius: 38, child: Icon(Icons.person, size: 38)),
      const SizedBox(height: 10),
      const Center(
        child: Text(
          'Hotel Administrator',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
      ),
      Center(child: Text(repository.role)),
      const SizedBox(height: 24),
      _settingTile(Icons.business_outlined, 'Hotel Profile', 'City View Hotel'),
      _settingTile(Icons.notifications_outlined, 'Notifications', 'Enabled'),
      _settingTile(
        Icons.currency_exchange_outlined,
        'Currency',
        'US Dollar (\$)',
      ),
      _settingTile(
        Icons.security_outlined,
        'Security',
        'Admin and Receptionist roles',
      ),
      const SizedBox(height: 12),
      ElevatedButton.icon(
        onPressed: () => Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => LoginScreen(repository: repository),
          ),
          (_) => false,
        ),
        icon: const Icon(Icons.logout),
        label: const Text('Logout'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
        ),
      ),
    ],
  );
  Widget _settingTile(IconData icon, String title, String subtitle) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}
