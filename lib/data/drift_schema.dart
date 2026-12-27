import 'package:drift/drift.dart';

/// SQLite schema declarations shared by a generated Drift database in the app shell.
class TenurItems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  IntColumn get purchasePrice => integer()();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  IntColumn get targetDays => integer()();
  IntColumn get benchmarkPrice => integer()();
  IntColumn get benchmarkLifespanDays => integer()();
  IntColumn get financingFee => integer().withDefault(const Constant(0))();
  IntColumn get status => integer()();
  DateTimeColumn get coolingOffUntil => dateTime().nullable()();
  DateTimeColumn get retiredAt => dateTime().nullable()();
  IntColumn get realizedResaleValue => integer().nullable()();
  IntColumn get commitmentLossAtRetirement => integer().nullable()();
  BoolColumn get isBenchmarkCustom =>
      boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

class TenurMaintenance extends Table {
  TextColumn get id => text()();
  TextColumn get itemId => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get amount => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  @override
  Set<Column> get primaryKey => {id};
}
