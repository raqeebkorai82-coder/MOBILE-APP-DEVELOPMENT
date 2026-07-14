import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/course_model.dart';

class LocalCourseStorage {
  static const _coursesKey = 'cached_courses';

  Future<void> saveCourses(List<Course> courses) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = courses.map((course) => course.toJson()).toList();
    await prefs.setString(_coursesKey, jsonEncode(encoded));
  }

  Future<List<Course>> loadCourses() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_coursesKey);
    if (stored == null) return [];
    final data = jsonDecode(stored) as List<dynamic>;
    return data
        .map((item) => Course.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
