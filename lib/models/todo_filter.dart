import 'todo.dart';

/// Фільтр списку справ: «Усі / Активні / Виконані».
enum TodoFilter {
  all('Усі'),
  active('Активні'),
  completed('Виконані');

  const TodoFilter(this.label);

  final String label;

  bool matches(Todo todo) => switch (this) {
        TodoFilter.all => true,
        TodoFilter.active => !todo.done,
        TodoFilter.completed => todo.done,
      };
}
