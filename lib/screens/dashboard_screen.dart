import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../models/subject_model.dart';
import '../models/user_model.dart';
import 'course_list_screen.dart';
import 'login_screen.dart';
import 'subject_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.user});

  final AppUser user;

  static const subjects = [
    Subject(
      name: 'Mobile App Development',
      description:
          'Covers Flutter UI, navigation, validation, REST API integration, and state management for production-style mobile apps.',
      schedule: 'Monday and Wednesday, 09:00 AM - 10:30 AM',
    ),
    Subject(
      name: 'Software Re-engineering',
      description:
          'Focuses on improving existing software systems through refactoring, migration, architecture recovery, and quality measurement.',
      schedule: 'Tuesday, 11:00 AM - 01:00 PM',
    ),
    Subject(
      name: 'Management Information Systems (MIS)',
      description:
          'Introduces business information systems, decision support, enterprise data, and technology-driven management practices.',
      schedule: 'Thursday, 02:00 PM - 04:00 PM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              await context.read<AuthController>().logout();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                LoginScreen.routeName,
                (_) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 34,
                child: Icon(Icons.person, size: 38),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.fullName,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(user.email),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CourseListScreen()),
              );
            },
            icon: const Icon(Icons.cloud_sync),
            label: const Text('Open Course API Manager'),
          ),
          const SizedBox(height: 28),
          Text('Subjects', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ...subjects.map(
            (subject) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.book),
                title: Text(subject.name),
                subtitle: Text(subject.schedule),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SubjectDetailScreen(subject: subject),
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
}
