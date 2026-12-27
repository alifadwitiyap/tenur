import 'models.dart';

abstract class TenurRepository {
  Future<List<TenurItem>> listItems();
  Future<TenurItem?> getItem(String id);
  Future<void> saveItem(TenurItem item);
  Future<void> deleteItem(String id);
  Future<List<MaintenanceEntry>> listMaintenance(String itemId);
  Future<void> saveMaintenance(MaintenanceEntry entry);
  Future<void> deleteMaintenance(String id);
  Future<void> replaceAll({
    required List<TenurItem> items,
    required List<MaintenanceEntry> maintenance,
  });
}

class InMemoryTenurRepository implements TenurRepository {
  final Map<String, TenurItem> _items = <String, TenurItem>{};
  final Map<String, MaintenanceEntry> _maintenance =
      <String, MaintenanceEntry>{};

  @override
  Future<List<TenurItem>> listItems() async =>
      _items.values.toList(growable: false);

  @override
  Future<TenurItem?> getItem(String id) async => _items[id];

  @override
  Future<void> saveItem(TenurItem item) async => _items[item.id] = item;

  @override
  Future<void> deleteItem(String id) async {
    _items.remove(id);
    _maintenance.removeWhere((_, entry) => entry.itemId == id);
  }

  @override
  Future<List<MaintenanceEntry>> listMaintenance(String itemId) async =>
      _maintenance.values
          .where((entry) => entry.itemId == itemId)
          .toList(growable: false);

  @override
  Future<void> saveMaintenance(MaintenanceEntry entry) async =>
      _maintenance[entry.id] = entry;

  @override
  Future<void> deleteMaintenance(String id) async => _maintenance.remove(id);

  @override
  Future<void> replaceAll({
    required List<TenurItem> items,
    required List<MaintenanceEntry> maintenance,
  }) async {
    _items
      ..clear()
      ..addEntries(items.map((item) => MapEntry(item.id, item)));
    _maintenance
      ..clear()
      ..addEntries(maintenance.map((entry) => MapEntry(entry.id, entry)));
  }
}
