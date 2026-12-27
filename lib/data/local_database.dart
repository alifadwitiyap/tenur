import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../core/contracts/models.dart' as contracts;
import '../core/contracts/repository.dart';
import 'drift_schema.dart';

part 'local_database.g.dart';

@DriftDatabase(tables: [TenurItems, TenurMaintenance])
class TenurDatabase extends _$TenurDatabase {
  TenurDatabase(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase createTenurExecutor() => LazyDatabase(() async {
      final directory = await getApplicationDocumentsDirectory();
      return NativeDatabase(File(path.join(directory.path, 'tenur.sqlite')));
    });

class DriftTenurRepository implements TenurRepository {
  DriftTenurRepository(this.database);
  final TenurDatabase database;

  @override
  Future<List<contracts.TenurItem>> listItems() async =>
      (await database.select(database.tenurItems).get()).map(_toItem).toList();

  @override
  Future<contracts.TenurItem?> getItem(String id) async {
    final row = await (database.select(database.tenurItems)
          ..where((table) => table.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toItem(row);
  }

  @override
  Future<void> saveItem(contracts.TenurItem item) => database
      .into(database.tenurItems)
      .insertOnConflictUpdate(_itemCompanion(item));

  @override
  Future<void> deleteItem(String id) async {
    await database.transaction(() async {
      await (database.delete(database.tenurMaintenance)
            ..where((table) => table.itemId.equals(id)))
          .go();
      await (database.delete(database.tenurItems)
            ..where((table) => table.id.equals(id)))
          .go();
    });
  }

  @override
  Future<List<contracts.MaintenanceEntry>> listMaintenance(
          String itemId) async =>
      (await (database.select(database.tenurMaintenance)
                ..where((table) => table.itemId.equals(itemId)))
              .get())
          .map(_toMaintenance)
          .toList();

  @override
  Future<void> saveMaintenance(contracts.MaintenanceEntry entry) => database
      .into(database.tenurMaintenance)
      .insertOnConflictUpdate(_maintenanceCompanion(entry));

  @override
  Future<void> deleteMaintenance(String id) =>
      (database.delete(database.tenurMaintenance)
            ..where((table) => table.id.equals(id)))
          .go();

  @override
  Future<void> replaceAll({
    required List<contracts.TenurItem> items,
    required List<contracts.MaintenanceEntry> maintenance,
  }) async {
    await database.transaction(() async {
      await database.delete(database.tenurMaintenance).go();
      await database.delete(database.tenurItems).go();
      for (final item in items) {
        await database.into(database.tenurItems).insert(_itemCompanion(item));
      }
      for (final entry in maintenance) {
        await database
            .into(database.tenurMaintenance)
            .insert(_maintenanceCompanion(entry));
      }
    });
  }

  contracts.TenurItem _toItem(TenurItem row) => contracts.TenurItem(
        id: row.id,
        name: row.name,
        category: row.category,
        purchasePrice: row.purchasePrice,
        purchaseDate: row.purchaseDate,
        targetDays: row.targetDays,
        benchmarkPrice: row.benchmarkPrice,
        benchmarkLifespanDays: row.benchmarkLifespanDays,
        financingFee: row.financingFee,
        status: contracts.ItemStatus.values[row.status],
        coolingOffUntil: row.coolingOffUntil,
        retiredAt: row.retiredAt,
        realizedResaleValue: row.realizedResaleValue,
        commitmentLossAtRetirement: row.commitmentLossAtRetirement,
        isBenchmarkCustom: row.isBenchmarkCustom,
      );

  contracts.MaintenanceEntry _toMaintenance(TenurMaintenanceData row) =>
      contracts.MaintenanceEntry(
        id: row.id,
        itemId: row.itemId,
        date: row.date,
        amount: row.amount,
        note: row.note,
      );
}

TenurItemsCompanion _itemCompanion(contracts.TenurItem item) =>
    TenurItemsCompanion(
      id: Value(item.id),
      name: Value(item.name),
      category: Value(item.category),
      purchasePrice: Value(item.purchasePrice),
      purchaseDate: Value(item.purchaseDate),
      targetDays: Value(item.targetDays),
      benchmarkPrice: Value(item.benchmarkPrice),
      benchmarkLifespanDays: Value(item.benchmarkLifespanDays),
      financingFee: Value(item.financingFee),
      status: Value(item.status.index),
      coolingOffUntil: Value(item.coolingOffUntil),
      retiredAt: Value(item.retiredAt),
      realizedResaleValue: Value(item.realizedResaleValue),
      commitmentLossAtRetirement: Value(item.commitmentLossAtRetirement),
      isBenchmarkCustom: Value(item.isBenchmarkCustom),
    );

TenurMaintenanceCompanion _maintenanceCompanion(
        contracts.MaintenanceEntry entry) =>
    TenurMaintenanceCompanion(
      id: Value(entry.id),
      itemId: Value(entry.itemId),
      date: Value(entry.date),
      amount: Value(entry.amount),
      note: Value(entry.note),
    );
