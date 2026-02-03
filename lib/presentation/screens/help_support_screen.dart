import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Contact Us', [
            _buildContactTile(
              Icons.email_outlined,
              'Email',
              'support@inventory.com',
            ),
            _buildContactTile(Icons.phone_outlined, 'Phone', '+1 234 567 8900'),
            _buildContactTile(
              Icons.chat_outlined,
              'Live Chat',
              'Available 24/7',
            ),
          ]),
          const SizedBox(height: 24),
          _buildSection('Resources', [
            _buildResourceTile(
              Icons.book_outlined,
              'User Guide',
              'Learn how to use the app',
            ),
            _buildResourceTile(
              Icons.video_library_outlined,
              'Video Tutorials',
              'Watch step-by-step guides',
            ),
            _buildResourceTile(
              Icons.question_answer_outlined,
              'FAQs',
              'Find answers to common questions',
            ),
          ]),
          const SizedBox(height: 24),
          _buildSection('Feedback', [
            _buildResourceTile(
              Icons.bug_report_outlined,
              'Report a Bug',
              'Help us improve',
            ),
            _buildResourceTile(
              Icons.star_outline,
              'Rate the App',
              'Share your experience',
            ),
            _buildResourceTile(
              Icons.feedback_outlined,
              'Send Feedback',
              'We\'d love to hear from you',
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

  Widget _buildContactTile(IconData icon, String title, String subtitle) {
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

  Widget _buildResourceTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.green, size: 20),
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
