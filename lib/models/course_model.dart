class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
  });

  final int id;
  final String title;
  final String description;

  Course copyWith({int? id, String? title, String? description}) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': description,
    'userId': 1,
  };

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      description: json['body'] as String? ?? '',
    );
  }
}
