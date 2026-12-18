import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/todo.dart';
import '../providers/todo_provider.dart';

class TodoCard extends ConsumerWidget {
  final Todo todo;

  const TodoCard({super.key, required this.todo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subtitleParts = <String>[];

    if (todo.description.isNotEmpty) {
      subtitleParts.add(todo.description);
    }

    if (todo.dueDate != null) {
      final date = todo.dueDate!;
      subtitleParts.add(
        'Due: ${date.day}/${date.month}/${date.year}',
      );
    }

    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: Checkbox(
            value: todo.isCompleted,
            onChanged: (_) {
              ref.read(todoProvider.notifier).toggleTodo(todo.id);
            },
          ),
          title: Text(
            todo.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              decoration: todo.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          subtitle: subtitleParts.isEmpty
              ? null
              : Text(subtitleParts.join('\n')),
          isThreeLine: subtitleParts.length > 1,
          onTap: () {
            context.push('/todo/${todo.id}');
          },
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete task',
            onPressed: () {
              final notifier = ref.read(todoProvider.notifier);
              final messenger = ScaffoldMessenger.of(context);

              messenger.hideCurrentSnackBar();
              notifier.deleteTodo(todo.id);

              late final Timer timer;

              final controller = messenger.showSnackBar(
                SnackBar(
                  content: const Text('Task deleted'),
                  behavior: SnackBarBehavior.floating,
                  action: SnackBarAction(
                    label: 'UNDO',
                    onPressed: () {
                      timer.cancel();
                      notifier.undoDelete(todo);
                    },
                  ),
                ),
              );

              timer = Timer(
                const Duration(seconds: 3),
                () {
                  controller.close();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
