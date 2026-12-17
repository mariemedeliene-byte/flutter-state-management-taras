import 'package:flutter_state_management_taras/models/todo.dart';
import 'package:flutter_state_management_taras/models/todo_filter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('copyWith змінює лише вказані поля й не мутує оригінал', () {
    const todo = Todo(id: 1, title: 'Купити хліб', description: 'білий');
    final done = todo.copyWith(done: true);

    expect(done.done, isTrue);
    expect(done.id, 1);
    expect(done.title, 'Купити хліб');
    expect(done.description, 'білий');
    expect(todo.done, isFalse);
  });

  test('рівність за значенням', () {
    expect(const Todo(id: 1, title: 'a'), const Todo(id: 1, title: 'a'));
    expect(const Todo(id: 1, title: 'a') == const Todo(id: 2, title: 'a'),
        isFalse);
  });

  test('фільтр відбирає справи', () {
    const open = Todo(id: 1, title: 'a');
    const closed = Todo(id: 2, title: 'b', done: true);

    expect(TodoFilter.all.matches(open) && TodoFilter.all.matches(closed),
        isTrue);
    expect(TodoFilter.active.matches(open), isTrue);
    expect(TodoFilter.active.matches(closed), isFalse);
    expect(TodoFilter.completed.matches(closed), isTrue);
    expect(TodoFilter.completed.matches(open), isFalse);
  });
}
