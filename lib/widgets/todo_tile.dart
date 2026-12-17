import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';

/// Рядок списку: чекбокс «виконано», відкриття редагування, свайп-видалення.
class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onEdit,
    required this.onDismissed,
  });

  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoTile #${todo.id}');
    return Dismissible(
      key: ValueKey(todo.id),
      background: Container(
        color: Theme.of(context).colorScheme.errorContainer,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Icon(Icons.delete),
      ),
      secondaryBackground: Container(
        color: Theme.of(context).colorScheme.errorContainer,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Icon(Icons.delete),
      ),
      onDismissed: (_) => onDismissed(),
      child: ListTile(
        leading: Checkbox(value: todo.done, onChanged: (_) => onToggle()),
        title: Text(
          todo.title,
          style: todo.done
              ? const TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        subtitle: todo.description.isEmpty ? null : Text(todo.description),
        onTap: onEdit,
      ),
    );
  }
}
