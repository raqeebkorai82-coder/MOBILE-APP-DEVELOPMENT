import '../models/course_model.dart';
import '../services/api_service.dart';
import '../services/local_course_storage.dart';

class CourseRepository {
  CourseRepository({
    required ApiService apiService,
    required LocalCourseStorage localStorage,
  }) : _apiService = apiService,
       _localStorage = localStorage;

  final ApiService _apiService;
  final LocalCourseStorage _localStorage;

  Future<List<Course>> getCourses() async {
    try {
      final courses = await _apiService.fetchCourses();
      await _localStorage.saveCourses(courses);
      return courses;
    } catch (_) {
      final cachedCourses = await _localStorage.loadCourses();
      if (cachedCourses.isNotEmpty) return cachedCourses;
      rethrow;
    }
  }

  Future<Course> addCourse(Course course, List<Course> currentCourses) async {
    final created = await _apiService.addCourse(course);
    final updated = [created, ...currentCourses];
    await _localStorage.saveCourses(updated);
    return created;
  }

  Future<Course> updateCourse(
    Course course,
    List<Course> currentCourses,
  ) async {
    final updatedCourse = await _apiService.updateCourse(course);
    final updated = currentCourses
        .map((item) => item.id == course.id ? updatedCourse : item)
        .toList();
    await _localStorage.saveCourses(updated);
    return updatedCourse;
  }

  Future<void> deleteCourse(int id, List<Course> currentCourses) async {
    await _apiService.deleteCourse(id);
    await _localStorage.saveCourses(
      currentCourses.where((course) => course.id != id).toList(),
    );
  }
}
