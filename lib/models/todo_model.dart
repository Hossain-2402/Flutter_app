// lib/models/todo_model.dart

class Todo {
  final String id;
  String content;

  Todo({
    required this.id,
    required this.content,
  });

  // Create a copy of the todo with updated content
  Todo copyWith({String? content}) {
    return Todo(
      id: id,
      content: content ?? this.content,
    );
  }
}