import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/todo.dart';

/// Модель застосунку: перелік справ і операції над ним.
/// Після кожної зміни повідомляє слухачів ([notifyListeners]).
class TodoModel extends ChangeNotifier {
  final List<Todo> _todos = [];
  int _nextId = 1;

  UnmodifiableListView<Todo> get todos => UnmodifiableListView(_todos);

  int get total => _todos.length;

  int get doneCount => _todos.where((t) => t.done).length;

  /// Додає справу; порожня (після trim) назва — [ArgumentError].
  Todo add(String title, [String description = '']) {
    final clean = title.trim();
    if (clean.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Назва не може бути порожньою');
    }
    final todo = Todo(
      id: _nextId++,
      title: clean,
      description: description.trim(),
    );
    _todos.add(todo);
    notifyListeners();
    return todo;
  }

  void toggle(int id) {
    final i = _todos.indexWhere((t) => t.id == id);
    if (i < 0) return;
    _todos[i] = _todos[i].copyWith(done: !_todos[i].done);
    notifyListeners();
  }

  void update(Todo todo) {
    final i = _todos.indexWhere((t) => t.id == todo.id);
    if (i < 0) return;
    _todos[i] = todo;
    notifyListeners();
  }

  void remove(int id) {
    final before = _todos.length;
    _todos.removeWhere((t) => t.id == id);
    if (_todos.length != before) notifyListeners();
  }

  /// Повертає раніше видалену справу на її місце (для «Скасувати»).
  void restore(Todo todo, int index) {
    if (_todos.any((t) => t.id == todo.id)) return;
    _todos.insert(index.clamp(0, _todos.length), todo);
    notifyListeners();
  }
}
