import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/course_controller.dart';
import '../models/app_enums.dart';
import '../models/course_model.dart';
import 'course_form_screen.dart';

class CourseListScreen extends StatelessWidget {
  const CourseListScreen({super.key});

  Future<void> _confirmDelete(BuildContext context, Course course) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete course?'),
        content: Text('This will remove "${course.title}" from the list.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && context.mounted) {
      await context.read<CourseController>().deleteCourse(course.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course API Manager')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CourseFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<CourseController>(
        builder: (context, controller, _) {
          return RefreshIndicator(
            onRefresh: controller.loadCourses,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    labelText: 'Search courses',
                  ),
                  onChanged: controller.updateSearch,
                ),
                const SizedBox(height: 16),
                if (controller.status == ViewStatus.loading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (controller.status == ViewStatus.error)
                  _StateMessage(
                    icon: Icons.error_outline,
                    title: 'Could not load courses',
                    message: controller.errorMessage ?? 'Please try again.',
                  )
                else if (controller.filteredCourses.isEmpty)
                  const _StateMessage(
                    icon: Icons.inbox,
                    title: 'No courses found',
                    message: 'Pull to refresh or add a new course.',
                  )
                else
                  ...controller.filteredCourses.map(
                    (course) => Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        title: Text(course.title),
                        subtitle: Text(
                          'ID: ${course.id}\n${course.description}',
                        ),
                        isThreeLine: true,
                        trailing: Wrap(
                          spacing: 4,
                          children: [
                            IconButton(
                              tooltip: 'Edit',
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        CourseFormScreen(course: course),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(Icons.delete),
                              onPressed: () => _confirmDelete(context, course),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StateMessage extends StatelessWidget {
  const _StateMessage({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(icon, size: 48),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
