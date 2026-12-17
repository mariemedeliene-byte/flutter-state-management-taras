import 'package:flutter_state_management_taras/models/todo.dart';
import 'package:flutter_state_management_taras/state/todo_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TodoModel model;
  late int notifications;

  setUp(() {
    model = TodoModel();
    notifications = 0;
    model.addListener(() => notifications++);
  });

  test('add додає справу й сповіщає слухачів', () {
    final todo = model.add('  Купити хліб ', ' білий ');

    expect(todo.title, 'Купити хліб');
    expect(todo.description, 'білий');
    expect(model.total, 1);
    expect(notifications, 1);
  });

  test('add з порожньою назвою — помилка, стан не змінюється', () {
    expect(() => model.add('   '), throwsArgumentError);
    expect(model.total, 0);
    expect(notifications, 0);
  });

  test('toggle перемикає «виконано» й рахує doneCount', () {
    final a = model.add('a');
    model.add('b');
    model.toggle(a.id);

    expect(model.doneCount, 1);
    expect(model.total, 2);
    model.toggle(a.id);
    expect(model.doneCount, 0);
  });

  test('update замінює справу за id', () {
    final a = model.add('a');
    model.update(a.copyWith(title: 'новa', description: 'опис'));

    expect(model.todos.single.title, 'новa');
    expect(model.todos.single.description, 'опис');
  });

  test('remove + restore повертає справу на те саме місце', () {
    final a = model.add('a');
    final b = model.add('b');
    model.add('c');

    model.remove(a.id);
    expect(model.todos.map((t) => t.title), ['b', 'c']);

    model.restore(a, 0);
    expect(model.todos.map((t) => t.title), ['a', 'b', 'c']);

    // повторний restore не дублює
    model.restore(a, 0);
    expect(model.total, 3);
    expect(model.todos[1], b);
  });

  test('todos недоступний для зміни ззовні', () {
    model.add('a');
    expect(() => model.todos.add(const Todo(id: 9, title: 'x')),
        throwsUnsupportedError);
  });
}
