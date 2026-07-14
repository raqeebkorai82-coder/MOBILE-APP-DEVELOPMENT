import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/course_model.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  static const _baseUrl = 'https://jsonplaceholder.typicode.com';
  final http.Client _client;

  Future<List<Course>> fetchCourses() async {
    final response = await _client.get(Uri.parse('$_baseUrl/posts'));
    if (response.statusCode != 200) {
      throw Exception('Unable to fetch courses');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .take(20)
        .map((item) => Course.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Course> addCourse(Course course) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/posts'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(course.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Unable to add course');
    }
    return Course.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<Course> updateCourse(Course course) async {
    final response = await _client.put(
      Uri.parse('$_baseUrl/posts/${course.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(course.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Unable to update course');
    }
    return Course.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> deleteCourse(int id) async {
    final response = await _client.delete(Uri.parse('$_baseUrl/posts/$id'));
    if (response.statusCode != 200) {
      throw Exception('Unable to delete course');
    }
  }
}
