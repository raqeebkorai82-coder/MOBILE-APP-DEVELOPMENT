import 'package:flutter/foundation.dart';

import '../models/app_enums.dart';
import '../models/course_model.dart';
import '../repositories/course_repository.dart';

class CourseController extends ChangeNotifier {
  CourseController(this._repository);

  final CourseRepository _repository;
  ViewStatus status = ViewStatus.idle;
  List<Course> courses = [];
  String? errorMessage;
  String searchQuery = '';

  List<Course> get filteredCourses {
    if (searchQuery.trim().isEmpty) return courses;
    final query = searchQuery.toLowerCase();
    return courses
        .where(
          (course) =>
              course.title.toLowerCase().contains(query) ||
              course.description.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> loadCourses() async {
    status = ViewStatus.loading;
    errorMessage = null;
    notifyListeners();
    try {
      courses = await _repository.getCourses();
      status = courses.isEmpty ? ViewStatus.empty : ViewStatus.success;
    } catch (error) {
      errorMessage = error.toString().replaceFirst('Exception: ', '');
      status = ViewStatus.error;
    }
    notifyListeners();
  }

  void updateSearch(String value) {
    searchQuery = value;
    notifyListeners();
  }

  Future<void> addCourse(String title, String description) async {
    final temporary = Course(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: description,
    );
    final previous = List<Course>.from(courses);
    courses = [temporary, ...courses];
    status = ViewStatus.success;
    notifyListeners();

    try {
      final created = await _repository.addCourse(temporary, previous);
      courses = courses
          .map((item) => item.id == temporary.id ? created : item)
          .toList();
    } catch (error) {
      courses = previous;
      errorMessage = 'Add failed. Changes rolled back.';
    }
    notifyListeners();
  }

  Future<void> updateCourse(Course course) async {
    final previous = List<Course>.from(courses);
    courses = courses
        .map((item) => item.id == course.id ? course : item)
        .toList();
    notifyListeners();

    try {
      final updated = await _repository.updateCourse(course, previous);
      courses = courses
          .map((item) => item.id == course.id ? updated : item)
          .toList();
    } catch (error) {
      courses = previous;
      errorMessage = 'Update failed. Changes rolled back.';
    }
    notifyListeners();
  }

  Future<void> deleteCourse(int id) async {
    final previous = List<Course>.from(courses);
    courses = courses.where((course) => course.id != id).toList();
    status = courses.isEmpty ? ViewStatus.empty : ViewStatus.success;
    notifyListeners();

    try {
      await _repository.deleteCourse(id, previous);
    } catch (error) {
      courses = previous;
      status = ViewStatus.success;
      errorMessage = 'Delete failed. Changes rolled back.';
    }
    notifyListeners();
  }
}
