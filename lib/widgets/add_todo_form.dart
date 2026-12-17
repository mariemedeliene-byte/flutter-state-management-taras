import 'package:material_ui/material_ui.dart';

/// Форма додавання справи. Текст у полях — ефемерний стан віджета.
class AddTodoForm extends StatefulWidget {
  const AddTodoForm({super.key, required this.onAdd});

  final void Function(String title, String description) onAdd;

  @override
  State<AddTodoForm> createState() => _AddTodoFormState();
}

class _AddTodoFormState extends State<AddTodoForm> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onAdd(_title.text, _description.text);
    _formKey.currentState!.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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
              decoration:
                  const InputDecoration(labelText: 'Опис (необов\'язково)'),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(onPressed: _submit, child: const Text('Додати')),
            ),
          ],
        ),
      ),
    );
  }
}
