import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [];
  }

  void addTodo(String title, String description, {DateTime? dueDate}) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
      dueDate: dueDate,
    );

    state = [...state, todo];
  }

  void toggleTodo(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(isCompleted: !todo.isCompleted);
      }
      return todo;
    }).toList();
  }

  void editTodo(
    String id,
    String title,
    String description, {
    DateTime? dueDate,
    bool clearDueDate = false,
  }) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(
          title: title,
          description: description,
          dueDate: dueDate,
          clearDueDate: clearDueDate,
        );
      }
      return todo;
    }).toList();
  }

  void deleteTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  void undoDelete(Todo todo) {
    final alreadyExists = state.any((item) => item.id == todo.id);

    if (alreadyExists) return;

    state = [...state, todo];
  }
}

final todoProvider =
    NotifierProvider<TodoNotifier, List<Todo>>(TodoNotifier.new);
