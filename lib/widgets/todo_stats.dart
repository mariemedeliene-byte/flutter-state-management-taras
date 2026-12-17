import 'package:material_ui/material_ui.dart';

import '../state/todo_scope.dart';

/// Лічильник «виконано N з M» в AppBar; сам підписується на модель.
class TodoStats extends StatelessWidget {
  const TodoStats({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoStats');
    final model = TodoScope.of(context);
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(child: Text('виконано ${model.doneCount} з ${model.total}')),
    );
  }
}
