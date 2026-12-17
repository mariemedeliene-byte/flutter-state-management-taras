import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../models/todo_filter.dart';
import '../screens/edit_todo_screen.dart';
import '../state/todo_scope.dart';
import 'todo_tile.dart';

/// Список справ з урахуванням фільтра (ListView.builder);
/// сам підписується на модель, дані до нього не передаються.
class TodoList extends StatelessWidget {
  const TodoList({super.key, required this.filter});

  final TodoFilter filter;

  void _dismissed(BuildContext context, Todo todo) {
    final model = TodoScope.read(context);
    final index = model.todos.indexOf(todo);
    model.remove(todo.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text('Видалено: ${todo.title}'),
        action: SnackBarAction(
          label: 'Скасувати',
          onPressed: () => model.restore(todo, index),
        ),
      ));
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoList');
    final model = TodoScope.of(context);
    final visible = model.todos.where(filter.matches).toList();
    if (visible.isEmpty) {
      return const Center(child: Text('Немає справ'));
    }
    return ListView.builder(
      itemCount: visible.length,
      itemBuilder: (context, i) {
        final todo = visible[i];
        return TodoTile(
          todo: todo,
          onToggle: () => model.toggle(todo.id),
          onEdit: () => Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => EditTodoScreen(todo: todo),
          )),
          onDismissed: () => _dismissed(context, todo),
        );
      },
    );
  }
}
