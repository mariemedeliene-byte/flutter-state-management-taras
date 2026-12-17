import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../models/todo_filter.dart';
import '../widgets/add_todo_form.dart';
import '../widgets/todo_list.dart';
import '../widgets/todo_stats.dart';

/// Екран списку. Обраний фільтр — ефемерний стан, тому живе в `setState`.
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({
    super.key,
    required this.todos,
    required this.onAdd,
    required this.onToggle,
    required this.onUpdate,
    required this.onRemove,
    required this.onRestore,
  });

  final List<Todo> todos;
  final void Function(String title, String description) onAdd;
  final ValueChanged<int> onToggle;
  final ValueChanged<Todo> onUpdate;
  final ValueChanged<int> onRemove;
  final void Function(Todo todo, int index) onRestore;

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  TodoFilter _filter = TodoFilter.all;

  @override
  Widget build(BuildContext context) {
    final done = widget.todos.where((t) => t.done).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список справ'),
        actions: [TodoStats(done: done, total: widget.todos.length)],
      ),
      body: Column(
        children: [
          AddTodoForm(onAdd: widget.onAdd),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SegmentedButton<TodoFilter>(
              segments: [
                for (final f in TodoFilter.values)
                  ButtonSegment(value: f, label: Text(f.label)),
              ],
              selected: {_filter},
              onSelectionChanged: (s) => setState(() => _filter = s.first),
            ),
          ),
          Expanded(
            child: TodoList(
              todos: widget.todos,
              filter: _filter,
              onToggle: widget.onToggle,
              onUpdate: widget.onUpdate,
              onRemove: widget.onRemove,
              onRestore: widget.onRestore,
            ),
          ),
        ],
      ),
    );
  }
}
