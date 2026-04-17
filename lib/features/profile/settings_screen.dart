import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingsSection(
            title: 'Account',
            items: [
              _buildSettingsItem(Icons.person_outline, 'Edit Profile'),
              _buildSettingsItem(Icons.lock_outline, 'Change Password'),
              _buildSettingsItem(Icons.notifications_outlined, 'Notification Preferences'),
            ],
          ),
          const SizedBox(height: 20),
          _buildSettingsSection(
            title: 'Business Information',
            items: [
              _buildSettingsItem(Icons.storefront_outlined, 'GST Details'),
              _buildSettingsItem(Icons.description_outlined, 'Tax Invoices'),
            ],
          ),
          const SizedBox(height: 20),
          _buildSettingsSection(
            title: 'Support & Legal',
            items: [
              _buildSettingsItem(Icons.help_outline, 'Help Center'),
              _buildSettingsItem(Icons.policy_outlined, 'Privacy Policy'),
              _buildSettingsItem(Icons.article_outlined, 'Terms of Service'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.grey),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}
