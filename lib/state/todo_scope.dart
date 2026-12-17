import 'package:flutter/widgets.dart';

import 'todo_model.dart';

/// Надає [TodoModel] усьому дереву без передавання через проміжні віджети.
class TodoScope extends InheritedNotifier<TodoModel> {
  const TodoScope({
    super.key,
    required TodoModel model,
    required super.child,
  }) : super(notifier: model);

  /// З підпискою: віджет перебудовується при кожній зміні моделі.
  static TodoModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TodoScope>();
    assert(scope != null, 'TodoScope не знайдено в дереві');
    return scope!.notifier!;
  }

  /// Без підписки: для обробників подій, щоб віджет не перебудовувався.
  static TodoModel read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<TodoScope>();
    assert(scope != null, 'TodoScope не знайдено в дереві');
    return scope!.notifier!;
  }
}
