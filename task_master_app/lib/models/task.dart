// CONCEPT: Data Models
// Represents the structure of data in your app
import 'package:json_annotation/json_annotation.dart';

// CONCEPT: Code Generation
// This line tells the build_runner to generate serialization code
part 'task.g.dart';

// CONCEPT: Enums
// Defines a fixed set of constants
enum TaskPriority {
  low,
  medium,
  high,
}

enum TaskCategory {
  work,
  personal,
  shopping,
  health,
  other,
}

// CONCEPT: JsonSerializable Annotation
// Automatically generates toJson and fromJson methods
@JsonSerializable()
class Task {
  // CONCEPT: Properties/Fields
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? dueDate; // Nullable type with ?
  final TaskPriority priority;
  final TaskCategory category;
  final List<String> tags;

  // CONCEPT: Constructor
  // Named parameters with required and optional fields
  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
    this.dueDate,
    this.priority = TaskPriority.medium,
    this.category = TaskCategory.other,
    this.tags = const [],
  });

  // CONCEPT: copyWith Method
  // Creates a new instance with modified fields (immutability pattern)
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? dueDate,
    TaskPriority? priority,
    TaskCategory? category,
    List<String>? tags,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      tags: tags ?? this.tags,
    );
  }

  // CONCEPT: JSON Serialization
  // Converts JSON map to Task object
  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);

  // Converts Task object to JSON map
  Map<String, dynamic> toJson() => _$TaskToJson(this);

  // CONCEPT: Getters
  // Computed properties
  bool get isOverdue {
    if (dueDate == null || isCompleted) return false;
    return DateTime.now().isAfter(dueDate!);
  }

  String get priorityLabel {
    switch (priority) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }
}
