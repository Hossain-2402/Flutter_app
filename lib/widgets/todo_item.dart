// lib/widgets/todo_item.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/todo_model.dart';
import '../providers/todo_provider.dart';

class TodoItem extends StatefulWidget {
  final Todo todo;

  const TodoItem({super.key, required this.todo});

  @override
  State<TodoItem> createState() => _TodoItemState();
}

class _TodoItemState extends State<TodoItem> {
  bool _isEditing = false;
  late TextEditingController _editController;

  @override
  void initState() {
    super.initState();
    _editController = TextEditingController(text: widget.todo.content);
  }

  @override
  void dispose() {
    _editController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
      if (_isEditing) {
        _editController.text = widget.todo.content;
      }
    });
  }

  void _saveEdit() {
    final newContent = _editController.text;
    if (newContent.trim().isNotEmpty) {
      context.read<TodoProvider>().updateTodo(widget.todo.id, newContent);
      setState(() {
        _isEditing = false;
      });
    }
  }

  void _cancelEdit() {
    setState(() {
      _isEditing = false;
      _editController.text = widget.todo.content;
    });
  }

  void _deleteTodo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Todo'),
        content: const Text('Are you sure you want to delete this todo?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<TodoProvider>().deleteTodo(widget.todo.id);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Todo Content
          Expanded(
            child: _isEditing
                ? TextField(
                    controller: _editController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onSubmitted: (_) => _saveEdit(),
                  )
                : Text(
                    widget.todo.content,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
          ),
          const SizedBox(width: 12),

          // Action Buttons
          if (_isEditing) ...[
            // Save and Cancel buttons when editing
            IconButton(
              onPressed: _saveEdit,
              icon: const Icon(Icons.check, color: Colors.green),
              tooltip: 'Save',
            ),
            IconButton(
              onPressed: _cancelEdit,
              icon: const Icon(Icons.close, color: Colors.grey),
              tooltip: 'Cancel',
            ),
          ] else ...[
            // Update and Delete buttons when not editing
            IconButton(
              onPressed: _toggleEdit,
              icon: const Icon(Icons.edit_outlined, color: Colors.blue),
              tooltip: 'Update',
            ),
            IconButton(
              onPressed: _deleteTodo,
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              tooltip: 'Delete',
            ),
          ],
        ],
      ),
    );
  }
}