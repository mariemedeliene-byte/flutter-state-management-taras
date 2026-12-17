import 'package:material_ui/material_ui.dart';

import '../models/todo_filter.dart';
import '../widgets/add_todo_form.dart';
import '../widgets/todo_list.dart';
import '../widgets/todo_stats.dart';

/// Екран списку. Обраний фільтр — ефемерний стан, тому живе в `setState`.
/// Екран не підписаний на модель, тож перебудовується лише зміною фільтра.
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  TodoFilter _filter = TodoFilter.all;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoListScreen');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список справ'),
        actions: const [TodoStats()],
      ),
      body: Column(
        children: [
          const AddTodoForm(),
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
          Expanded(child: TodoList(filter: _filter)),
        ],
      ),
    );
  }
}
