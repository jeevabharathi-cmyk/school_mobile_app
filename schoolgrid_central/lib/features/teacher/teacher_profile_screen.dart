import 'package:flutter/material.dart';
import '../../core/theme.dart';

class TeacherProfileScreen extends StatelessWidget {
  const TeacherProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: SchoolGridTheme.primary,
              child: Text('AS', style: TextStyle(fontSize: 32, color: Colors.white)),
            ),
            const SizedBox(height: 16),
            const Text(
              'Mrs. Anita Sharma',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text('Mathematics Teacher', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            const ProfileInfoCard(),
            const SizedBox(height: 16),
            const ContactInfoCard(),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: SchoolGridTheme.error,
                  side: const BorderSide(color: SchoolGridTheme.error),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const InfoRow(label: 'School', value: 'Delhi Public School'),
            const Divider(),
            const InfoRow(label: 'Academic Year', value: '2024 - 2025'),
            const Divider(),
            const InfoRow(label: 'Last Login', value: 'Today, 08:51 PM'),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Status', style: TextStyle(color: Colors.grey)),
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(color: SchoolGridTheme.success, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 8),
                    const Text('Active', style: TextStyle(fontWeight: FontWeight.w600, color: SchoolGridTheme.success)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ContactInfoCard extends StatelessWidget {
  const ContactInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            InfoRow(label: 'Phone', value: '+91 98765 43210'),
            Divider(),
            InfoRow(label: 'Email', value: 'anita@school.edu'),
            Divider(),
            InfoRow(label: 'Classes', value: '8A, 9B, 10A'),
            Divider(),
            InfoRow(label: 'Teacher ID', value: 'TCH-2024-001'),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
