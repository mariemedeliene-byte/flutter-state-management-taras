# flutter-state-management-taras

Практична робота 6.1 «Базовий State Management у Flutter» (Програмування для мобільних платформ, група alk43, Тарас Денис Миколайович).

**Номер у списку: 82; варіант 2 за циклом 1–5 - «Список справ».**

Todo-застосунок: додавання справи з назвою та необов'язковим описом, позначення «виконано», видалення свайпом (`Dismissible`) зі «Скасувати» в `SnackBar`, фільтр «Усі / Активні / Виконані», екран редагування, лічильник «виконано N з M» в `AppBar`.

Лише Flutter SDK (пакети `provider`, `flutter_bloc`, `riverpod`, `get` не використовуються).

## Запуск

```
flutter pub get
flutter analyze
flutter test
flutter run
```

## Два етапи (git-теги)

| Тег | Що зроблено |
|---|---|
| `stage-1-lifting` | Перелік справ піднято до спільного предка `TodoRoot` (`setState`); вниз передається конструкторами, зміни повертаються колбеками (`onAdd`, `onToggle`, `onUpdate`, `onRemove`, `onRestore`). |
| `stage-2-inherited` | Стан винесено в `TodoModel` (`ChangeNotifier`) і надано через `TodoScope` (`InheritedNotifier`) зі статичними `of(context)` / `read(context)`. Передавання через проміжні віджети прибрано. |

Теги створено локально: `git tag stage-1-lifting`, `git tag stage-2-inherited` (перед здачею: `git push --tags`).

## Структура `lib/`

- `models/todo.dart` - незмінна справа з `copyWith`; `models/todo_filter.dart` - фільтр списку;
- `state/todo_model.dart` (`add`, `toggle`, `update`, `remove`, `restore`), `state/todo_scope.dart` - стан застосунку (етап 2);
- `screens/todo_list_screen.dart`, `screens/edit_todo_screen.dart` (на етапі 1 також `screens/todo_root.dart`);
- `widgets/add_todo_form.dart`, `widgets/todo_list.dart`, `widgets/todo_tile.dart`, `widgets/todo_stats.dart`.

## Таблиця стану

| Дані | Де живуть | Чому саме там |
|---|---|---|
| Перелік справ | `TodoModel` (етап 1: `_TodoRootState`) | Потрібен списку, лічильнику в AppBar і екрану редагування: стан застосунку |
| Лічильник «виконано N з M» | Обчислюється з переліку (`doneCount`, `total`) | Похідні дані, не дублюються окремим полем |
| Обраний фільтр Усі / Активні / Виконані | `_TodoListScreenState._filter` (`setState`) | Стосується лише екрана списку: ефемерний стан |
| Текст у формі додавання (назва, опис) | `TextEditingController` у `_AddTodoFormState` | Тимчасове введення одного віджета; контролери звільняються в `dispose()` |
| Текст у формі редагування | `TextEditingController` у `_EditTodoScreenState` | Ефемерний стан екрана до натискання «Зберегти»; `dispose()` |
| Повідомлення «Видалено ... / Скасувати» | `ScaffoldMessenger` | Тимчасове повідомлення; для скасування достатньо справи та її індексу в замиканні |

## Журнал перебудов (етап 2)

Журнал отримано запуском `flutter test test/rebuild_test.dart` (у віджетах є `debugPrint('build: <Віджет>')`). Після позначення справи «виконано» перебудувалися лише `TodoList`, `TodoTile` і `TodoStats`; `AddTodoForm` (поле введення нової справи) і `TodoListScreen` не перебудовувалися: екран і форма не підписані на модель, а в обробниках використано `TodoScope.read(context)`.

```
--- дія: позначили справу виконаною ---
build: TodoList
build: TodoTile #1
build: TodoStats
```

Зміна фільтра перебудовує `TodoListScreen` і `TodoList`, але не `TodoStats`.

## Скриншоти

## Скриншоти

Знімки зроблено на веб-збірці застосунку в Chrome (вікно 412x915, розмір смартфона): емулятор Android і пристрій не використовувалися.

| Екран | Файл |
| --- | --- |
| Порожній список | ![Порожній список](docs/todo-empty.png) |
| Список справ після додавання | ![Список справ](docs/todo-list.png) |
| Позначено «виконано» (лічильник 1 з 3) | ![Виконано](docs/todo-done.png) |
| Фільтр «Активні» | ![Фільтр Активні](docs/filter-active.png) |
| Фільтр «Виконані» | ![Фільтр Виконані](docs/filter-done.png) |
| Видалення свайпом, SnackBar «Скасувати» | ![SnackBar Скасувати](docs/snackbar-undo.png) |
| Екран редагування справи | ![Редагування](docs/edit-screen.png) |

## Декларація використання ШІ

Відповідно до принципів академічної доброчесності зазначаю, що під час виконання роботи використовувався ШІ-асистент Claude (Anthropic) для: налагодження коду, пошуку довідкової інформації та форматування звітів і документації.

- Інструмент: Claude (Anthropic), через Claude Code.
- Мета: створення чернетки структури проєкту, коду варіанта 2 («Список справ»), тестів і цього README за вимогами практичної 6.1.
- Запит (промпт): [ДЕНИС: заповнити]
- Що увійшло до роботи: код у `lib/`, тести в `test/`, текст README.
- Власне доопрацювання: [ДЕНИС: заповнити]
