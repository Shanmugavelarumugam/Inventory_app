import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Account', [
            _buildSettingTile(
              Icons.person_outline,
              'Profile',
              'Manage your profile',
            ),
            _buildSettingTile(
              Icons.lock_outline,
              'Change Password',
              'Update your password',
            ),
          ]),
          const SizedBox(height: 24),
          _buildSection('Preferences', [
            _buildSettingTile(
              Icons.notifications_outlined,
              'Notifications',
              'Manage notifications',
            ),
            _buildSettingTile(Icons.language_outlined, 'Language', 'English'),
            _buildSettingTile(Icons.dark_mode_outlined, 'Theme', 'Light mode'),
          ]),
          const SizedBox(height: 24),
          _buildSection('Business', [
            _buildSettingTile(
              Icons.business_outlined,
              'Company Info',
              'Update company details',
            ),
            _buildSettingTile(
              Icons.receipt_outlined,
              'Tax Settings',
              'Configure tax rates',
            ),
          ]),
          const SizedBox(height: 24),
          _buildSection('About', [
            _buildSettingTile(Icons.info_outline, 'Version', '1.0.0'),
            _buildSettingTile(
              Icons.privacy_tip_outlined,
              'Privacy Policy',
              'View privacy policy',
            ),
            _buildSettingTile(
              Icons.description_outlined,
              'Terms of Service',
              'View terms',
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSettingTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF0B47B0).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF0B47B0), size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}
