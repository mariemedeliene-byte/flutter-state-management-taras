import 'package:material_ui/material_ui.dart';

import 'screens/todo_list_screen.dart';
import 'state/todo_model.dart';
import 'state/todo_scope.dart';

void main() => runApp(const MyApp());

/// Етап 2: стан у [TodoModel] (ChangeNotifier), доступний через [TodoScope]
/// (InheritedNotifier) над MaterialApp, тож його бачать і екрани-маршрути.
/// Модель живе в State і звільняється в dispose().
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TodoModel _model = TodoModel();

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TodoScope(
      model: _model,
      child: MaterialApp(
        title: 'Список справ',
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        home: const TodoListScreen(),
      ),
    );
  }
}
