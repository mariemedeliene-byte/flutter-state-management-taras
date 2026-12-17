import 'package:material_ui/material_ui.dart';

/// Лічильник «виконано N з M» в AppBar.
class TodoStats extends StatelessWidget {
  const TodoStats({super.key, required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(child: Text('виконано $done з $total')),
    );
  }
}
