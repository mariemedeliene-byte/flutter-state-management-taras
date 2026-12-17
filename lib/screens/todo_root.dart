import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import 'todo_list_screen.dart';

/// Етап 1: спільний предок. Тут живе перелік справ (стан застосунку);
/// вниз він іде конструкторами, вгору зміни повертаються колбеками.
class TodoRoot extends StatefulWidget {
  const TodoRoot({super.key});

  @override
  State<TodoRoot> createState() => _TodoRootState();
}

class _TodoRootState extends State<TodoRoot> {
  final List<Todo> _todos = [];
  int _nextId = 1;

  void _add(String title, String description) {
    setState(() {
      _todos.add(Todo(
        id: _nextId++,
        title: title.trim(),
        description: description.trim(),
      ));
    });
  }

  void _toggle(int id) {
    setState(() {
      final i = _todos.indexWhere((t) => t.id == id);
      _todos[i] = _todos[i].copyWith(done: !_todos[i].done);
    });
  }

  void _update(Todo todo) {
    setState(() {
      final i = _todos.indexWhere((t) => t.id == todo.id);
      _todos[i] = todo;
    });
  }

  void _remove(int id) {
    setState(() => _todos.removeWhere((t) => t.id == id));
  }

  void _restore(Todo todo, int index) {
    setState(() => _todos.insert(index.clamp(0, _todos.length), todo));
  }

  @override
  Widget build(BuildContext context) {
    return TodoListScreen(
      todos: List.unmodifiable(_todos),
      onAdd: _add,
      onToggle: _toggle,
      onUpdate: _update,
      onRemove: _remove,
      onRestore: _restore,
    );
  }
}
