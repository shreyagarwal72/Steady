import 'package:drift/drift.dart';

/// Drift SQLite table definitions for fully local persistence.
/// Run `dart run build_runner build` on a Flutter/Dart SDK host to generate
/// `app_database.g.dart`.
class HabitsTable extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withLength(min: 1, max: 120)();
  TextColumn get category => text()();
  TextColumn get slot => text()(); // allDay, morning, midDay, afternoon, evening
  TextColumn get type => text()(); // boolean, count, duration
  IntColumn get targetValue => integer().withDefault(const Constant(1))();
  TextColumn get unit => text().withDefault(const Constant('times'))();
  TextColumn get iconKey => text().withDefault(const Constant('check'))();
  IntColumn get tintBgArgb => integer()();
  IntColumn get tintFgArgb => integer()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class HabitLogsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get habitId =>
      text().references(HabitsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get dateKey => text()(); // YYYY-MM-DD
  IntColumn get value => integer().withDefault(const Constant(1))();
  BoolColumn get completed => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
