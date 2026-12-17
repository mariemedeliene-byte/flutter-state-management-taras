import 'package:flutter_state_management_taras/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> addTodo(WidgetTester tester, String title, [String? desc]) async {
  await tester.enterText(
      find.widgetWithText(TextFormField, 'Назва').first, title);
  if (desc != null) {
    await tester.enterText(
        find.widgetWithText(TextFormField, 'Опис (необов\'язково)'), desc);
  }
  await tester.tap(find.text('Додати'));
  await tester.pump();
}

void main() {
  testWidgets('порожня назва — помилка, справа не додається', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Додати'));
    await tester.pump();

    expect(find.text('Назва не може бути порожньою'), findsOneWidget);
    expect(find.text('виконано 0 з 0'), findsOneWidget);
  });

  testWidgets('додавання з описом і позначення «виконано»', (tester) async {
    await tester.pumpWidget(const MyApp());
    await addTodo(tester, 'Купити хліб', 'білий');

    expect(find.text('Купити хліб'), findsOneWidget);
    expect(find.text('білий'), findsOneWidget);
    expect(find.text('виконано 0 з 1'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text('виконано 1 з 1'), findsOneWidget);
  });

  testWidgets('фільтр Усі / Активні / Виконані', (tester) async {
    await tester.pumpWidget(const MyApp());
    await addTodo(tester, 'Перша');
    await addTodo(tester, 'Друга');
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    await tester.tap(find.text('Активні'));
    await tester.pump();
    expect(find.text('Перша'), findsNothing);
    expect(find.text('Друга'), findsOneWidget);

    await tester.tap(find.text('Виконані'));
    await tester.pump();
    expect(find.text('Перша'), findsOneWidget);
    expect(find.text('Друга'), findsNothing);

    await tester.tap(find.text('Усі'));
    await tester.pump();
    expect(find.text('Перша'), findsOneWidget);
    expect(find.text('Друга'), findsOneWidget);
  });

  testWidgets('свайп видаляє справу, «Скасувати» повертає її', (tester) async {
    await tester.pumpWidget(const MyApp());
    await addTodo(tester, 'Перша');
    await addTodo(tester, 'Друга');

    await tester.drag(find.text('Перша'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Перша'), findsNothing);
    expect(find.text('виконано 0 з 1'), findsOneWidget);

    await tester.tap(find.text('Скасувати'));
    await tester.pumpAndSettle();
    expect(find.text('Перша'), findsOneWidget);
    expect(find.text('виконано 0 з 2'), findsOneWidget);
    // повернулась на своє місце
    expect(tester.getTopLeft(find.text('Перша')).dy,
        lessThan(tester.getTopLeft(find.text('Друга')).dy));
  });

  testWidgets('редагування одразу видно в списку', (tester) async {
    await tester.pumpWidget(const MyApp());
    await addTodo(tester, 'Стара назва');

    await tester.tap(find.text('Стара назва'));
    await tester.pumpAndSettle();
    expect(find.text('Редагування справи'), findsOneWidget);

    await tester.enterText(
        find.widgetWithText(TextFormField, 'Назва'), 'Нова назва');
    await tester.tap(find.text('Зберегти'));
    await tester.pumpAndSettle();

    expect(find.text('Нова назва'), findsOneWidget);
    expect(find.text('Стара назва'), findsNothing);
  });
}
