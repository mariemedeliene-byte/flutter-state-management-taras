import 'package:material_ui/material_ui.dart';

import 'screens/todo_root.dart';

void main() => runApp(const MyApp());

/// Етап 1: спільний стан живе в [TodoRoot] (спільний предок обох екранів).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Список справ',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const TodoRoot(),
    );
  }
}
