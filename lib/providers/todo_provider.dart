
// lib/providers/todo_provider.dart

import 'package:flutter/foundation.dart';
import '../models/todo_model.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  // Create - Add a new todo
  void addTodo(String content) {
    if (content.trim().isEmpty) return;

    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content.trim(),
    );

    _todos.add(todo);
    notifyListeners();
  }

  // Update - Modify an existing todo
  void updateTodo(String id, String newContent) {
    if (newContent.trim().isEmpty) return;

    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index] = _todos[index].copyWith(content: newContent.trim());
      notifyListeners();
    }
  }

  // Delete - Remove a todo
  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}