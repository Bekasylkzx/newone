import 'dart:convert';

class Task {
  final String id;
  String title;
  String description;
  DateTime? dueDate;
  String category; // e.g. Work, Study, Personal, Health
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.dueDate,
    this.isCompleted = false,
  });

  factory Task.create({
    required String title,
    required String description,
    required String category,
    DateTime? dueDate,
  }) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    return Task(
      id: id,
      title: title,
      description: description,
      category: category,
      dueDate: dueDate,
      isCompleted: false,
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dueDate,
    String? category,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate?.toIso8601String(),
      'category': category,
      'isCompleted': isCompleted,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      dueDate: map['dueDate'] != null && (map['dueDate'] as String).isNotEmpty
          ? DateTime.tryParse(map['dueDate'] as String)
          : null,
      category: map['category'] as String? ?? 'Personal',
      isCompleted: map['isCompleted'] as bool? ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory Task.fromJson(String source) =>
      Task.fromMap(json.decode(source) as Map<String, dynamic>);
}

