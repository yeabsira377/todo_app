import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/todo.dart';
import '../providers/todo_provider.dart';

class TaskFormScreen extends ConsumerStatefulWidget {
  final String? todoId;

  const TaskFormScreen({super.key, this.todoId});

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  Todo? existingTodo;
  DateTime? selectedDate;
  bool initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!initialized) {
      initialized = true;

      if (widget.todoId != null) {
        existingTodo = ref.read(todoProvider).where(
          (todo) => todo.id == widget.todoId,
        ).firstOrNull;

        if (existingTodo != null) {
          titleController.text = existingTodo!.title;
          descriptionController.text = existingTodo!.description;
          selectedDate = existingTodo!.dueDate;
        }
      }
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void saveTask() {
    final title = titleController.text.trim();
    if (title.isEmpty) return;

    final description = descriptionController.text.trim();

    if (existingTodo == null) {
      ref.read(todoProvider.notifier).addTodo(
        title,
        description,
        dueDate: selectedDate,
      );
    } else {
      ref.read(todoProvider.notifier).editTodo(
        existingTodo!.id,
        title,
        description,
        dueDate: selectedDate,
        clearDueDate: selectedDate == null,
      );
    }

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = existingTodo != null;

    if (widget.todoId != null && existingTodo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo Details')),
        body: const Center(
          child: Text(
            'Todo not found',
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Task' : 'Add Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: titleController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Task title *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Note (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: chooseDate,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                selectedDate == null
                    ? 'Choose due date (optional)'
                    : 'Due: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
              ),
            ),
            if (selectedDate != null)
              TextButton(
                onPressed: () {
                  setState(() {
                    selectedDate = null;
                  });
                },
                child: const Text('Remove due date'),
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: titleController.text.trim().isEmpty
                    ? null
                    : saveTask,
                child: Text(isEditing ? 'Save Changes' : 'Save'),
              ),
            ),
            if (isEditing) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ref.read(todoProvider.notifier).deleteTodo(
                      existingTodo!.id,
                    );
                    context.pop();
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
