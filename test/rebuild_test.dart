import 'package:flutter_state_management_taras/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('позначення справи не перебудовує форму додавання',
      (tester) async {
    final original = debugPrint;
    final log = <String>[];
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) log.add(message);
    };
    addTearDown(() => debugPrint = original);

    await tester.pumpWidget(const MyApp());
    await tester.enterText(
        find.widgetWithText(TextFormField, 'Назва'), 'Купити хліб');
    await tester.tap(find.text('Додати'));
    await tester.pump();

    log.clear();
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // Журнал для README: що перебудувалося після «виконано».
    original('--- журнал: позначили справу виконаною ---');
    for (final line in log) {
      original(line);
    }

    expect(log, contains('build: TodoStats'));
    expect(log, contains('build: TodoList'));
    expect(log, contains('build: TodoTile #1'));
    expect(log, isNot(contains('build: AddTodoForm')));
    expect(log, isNot(contains('build: TodoListScreen')));
  });

  testWidgets('зміна фільтра перебудовує екран і список, але не лічильник',
      (tester) async {
    final original = debugPrint;
    final log = <String>[];
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) log.add(message);
    };
    addTearDown(() => debugPrint = original);

    await tester.pumpWidget(const MyApp());
    log.clear();
    await tester.tap(find.text('Активні'));
    await tester.pump();

    expect(log, contains('build: TodoListScreen'));
    expect(log, contains('build: TodoList'));
    expect(log, isNot(contains('build: TodoStats')));
  });
}
