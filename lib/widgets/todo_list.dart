import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../models/todo_filter.dart';
import '../screens/edit_todo_screen.dart';
import 'todo_tile.dart';

/// Список справ з урахуванням фільтра (ListView.builder).
class TodoList extends StatelessWidget {
  const TodoList({
    super.key,
    required this.todos,
    required this.filter,
    required this.onToggle,
    required this.onUpdate,
    required this.onRemove,
    required this.onRestore,
  });

  final List<Todo> todos;
  final TodoFilter filter;
  final ValueChanged<int> onToggle;
  final ValueChanged<Todo> onUpdate;
  final ValueChanged<int> onRemove;
  final void Function(Todo todo, int index) onRestore;

  void _dismissed(BuildContext context, Todo todo) {
    final index = todos.indexOf(todo);
    onRemove(todo.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text('Видалено: ${todo.title}'),
        action: SnackBarAction(
          label: 'Скасувати',
          onPressed: () => onRestore(todo, index),
        ),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final visible = todos.where(filter.matches).toList();
    if (visible.isEmpty) {
      return const Center(child: Text('Немає справ'));
    }
    return ListView.builder(
      itemCount: visible.length,
      itemBuilder: (context, i) {
        final todo = visible[i];
        return TodoTile(
          todo: todo,
          onToggle: () => onToggle(todo.id),
          onEdit: () => Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => EditTodoScreen(todo: todo, onSave: onUpdate),
          )),
          onDismissed: () => _dismissed(context, todo),
        );
      },
    );
  }
}
