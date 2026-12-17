import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../state/todo_scope.dart';

/// Екран редагування справи. Поля форми — ефемерний стан екрана;
/// збереження йде прямо в модель через [TodoScope.read].
class EditTodoScreen extends StatefulWidget {
  const EditTodoScreen({super.key, required this.todo});

  final Todo todo;

  @override
  State<EditTodoScreen> createState() => _EditTodoScreenState();
}

class _EditTodoScreenState extends State<EditTodoScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title =
      TextEditingController(text: widget.todo.title);
  late final TextEditingController _description =
      TextEditingController(text: widget.todo.description);

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    TodoScope.read(context).update(widget.todo.copyWith(
      title: _title.text.trim(),
      description: _description.text.trim(),
    ));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: EditTodoScreen');
    return Scaffold(
      appBar: AppBar(title: const Text('Редагування справи')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Назва'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Назва не може бути порожньою'
                    : null,
              ),
              TextFormField(
                controller: _description,
                decoration: const InputDecoration(labelText: 'Опис'),
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: _save, child: const Text('Зберегти')),
            ],
          ),
        ),
      ),
    );
  }
}
