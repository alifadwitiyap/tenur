import '../core/contracts/clock.dart';
import '../core/contracts/models.dart';
import '../core/contracts/repository.dart';
import '../domain/valuation_engine.dart';
import '../domain/category_presets.dart';
import '../platform/backup_serializer.dart';

class TenurAppService {
  TenurAppService(
      {required this.repository,
      required this.clock,
      TenurValuationEngine? engine})
      : engine = engine ?? const TenurValuationEngine();
  final TenurRepository repository;
  final Clock clock;
  final TenurValuationEngine engine;

  Future<TenurItem> addItem(
      {required String id,
      required String name,
      required String category,
      required int purchasePrice,
      int? targetDays,
      int? benchmarkPrice,
      int? benchmarkLifespanDays,
      int financingFee = 0,
      bool simulation = false,
      int coolingOffDays = 0}) async {
    final preset = presetForPrice(category, purchasePrice);
    final item = TenurItem(
        id: id,
        name: name,
        category: category,
        purchasePrice: purchasePrice,
        purchaseDate: simulation ? null : clock.now(),
        targetDays: targetDays ?? preset.targetDays,
        benchmarkPrice: benchmarkPrice ?? preset.benchmarkPrice,
        benchmarkLifespanDays:
            benchmarkLifespanDays ?? preset.benchmarkLifespanDays,
        financingFee: financingFee,
        status: simulation ? ItemStatus.simulating : ItemStatus.active,
        coolingOffUntil: simulation && coolingOffDays > 0
            ? clock.now().add(Duration(days: coolingOffDays))
            : null,
        isBenchmarkCustom:
            benchmarkPrice != null || benchmarkLifespanDays != null);
    await repository.saveItem(item);
    return item;
  }

  Future<TenurItem> convertSimulation(String id) async {
    final item = await _required(id);
    if (item.status != ItemStatus.simulating) return item;
    final updated = TenurItem(
        id: item.id,
        name: item.name,
        category: item.category,
        purchasePrice: item.purchasePrice,
        purchaseDate: clock.now(),
        targetDays: item.targetDays,
        benchmarkPrice: item.benchmarkPrice,
        benchmarkLifespanDays: item.benchmarkLifespanDays,
        financingFee: item.financingFee,
        status: ItemStatus.active,
        coolingOffUntil: null,
        retiredAt: item.retiredAt,
        realizedResaleValue: item.realizedResaleValue,
        commitmentLossAtRetirement: item.commitmentLossAtRetirement,
        isBenchmarkCustom: item.isBenchmarkCustom);
    await repository.saveItem(updated);
    return updated;
  }

  Future<ValuationSnapshot> valuation(String id, {DateTime? asOfDate}) async {
    final item = await _required(id);
    return engine.evaluate(item,
        asOfDate: asOfDate ?? clock.now(),
        maintenance: await repository.listMaintenance(id));
  }

  Future<MaintenanceEntry> addMaintenance(
      {required String id,
      required String itemId,
      required int amount,
      String note = '',
      DateTime? date}) async {
    await _required(itemId);
    final entry = MaintenanceEntry(
        id: id,
        itemId: itemId,
        date: date ?? clock.now(),
        amount: amount,
        note: note);
    await repository.saveMaintenance(entry);
    return entry;
  }

  Future<TenurItem> retire(String id, ItemStatus status,
      {int? resaleValue, int? commitmentLoss}) async {
    if (status == ItemStatus.active || status == ItemStatus.simulating) {
      throw ArgumentError('Retirement requires a terminal status');
    }
    final item = await _required(id);
    final updated = item.copyWith(
        status: status,
        retiredAt: clock.now(),
        realizedResaleValue: resaleValue,
        commitmentLossAtRetirement:
            status == ItemStatus.retiredBrokenUpgrade ? commitmentLoss : null);
    await repository.saveItem(updated);
    return updated;
  }

  Future<double> dailyBurnRate() async {
    var total = 0.0;
    for (final item in await repository.listItems()) {
      if (item.status == ItemStatus.active) {
        total += (await valuation(item.id)).currentCostPerDay;
      }
    }
    return total;
  }

  Future<int> disciplineScore() async {
    final items = await repository.listItems();
    return items.where((i) => i.status == ItemStatus.retiredCompleted).length;
  }

  Future<Map<String, int>> disciplineSummary() async {
    final items = await repository.listItems();
    return <String, int>{
      'completed':
          items.where((i) => i.status == ItemStatus.retiredCompleted).length,
      'brokenUpgrade': items
          .where((i) => i.status == ItemStatus.retiredBrokenUpgrade)
          .length,
      'forceMajeure':
          items.where((i) => i.status == ItemStatus.retiredForceMajeure).length,
    };
  }

  Future<String> exportBackup() async {
    final items = await repository.listItems();
    final maintenance = <MaintenanceEntry>[];
    for (final item in items) {
      maintenance.addAll(await repository.listMaintenance(item.id));
    }
    return BackupSerializer().encode(<String, dynamic>{
      'schemaVersion': 1,
      'items': items.map(_itemJson).toList(),
      'maintenance': maintenance.map(_maintenanceJson).toList()
    });
  }

  Future<void> importBackup(String source) async {
    final data = BackupSerializer().decode(source);
    if (data['items'] is! List || data['maintenance'] is! List) {
      throw const FormatException('Unsupported backup');
    }
    final items = (data['items'] as List)
        .map((e) => _itemFromJson(e as Map<String, dynamic>))
        .toList();
    final maintenance = (data['maintenance'] as List)
        .map((e) => _maintenanceFromJson(e as Map<String, dynamic>))
        .toList();
    await repository.replaceAll(items: items, maintenance: maintenance);
  }

  Future<TenurItem> _required(String id) async =>
      await repository.getItem(id) ?? (throw StateError('Unknown item: $id'));
}

Map<String, dynamic> _itemJson(TenurItem i) => <String, dynamic>{
      'id': i.id,
      'name': i.name,
      'category': i.category,
      'purchasePrice': i.purchasePrice,
      'purchaseDate': i.purchaseDate?.toIso8601String(),
      'targetDays': i.targetDays,
      'benchmarkPrice': i.benchmarkPrice,
      'benchmarkLifespanDays': i.benchmarkLifespanDays,
      'financingFee': i.financingFee,
      'status': i.status.index,
      'coolingOffUntil': i.coolingOffUntil?.toIso8601String(),
      'retiredAt': i.retiredAt?.toIso8601String(),
      'realizedResaleValue': i.realizedResaleValue,
      'commitmentLossAtRetirement': i.commitmentLossAtRetirement,
      'isBenchmarkCustom': i.isBenchmarkCustom
    };
Map<String, dynamic> _maintenanceJson(MaintenanceEntry e) => <String, dynamic>{
      'id': e.id,
      'itemId': e.itemId,
      'date': e.date.toIso8601String(),
      'amount': e.amount,
      'note': e.note
    };
DateTime? _date(dynamic value) =>
    value == null ? null : DateTime.parse(value as String);
TenurItem _itemFromJson(Map<String, dynamic> m) => TenurItem(
    id: m['id'] as String,
    name: m['name'] as String,
    category: m['category'] as String,
    purchasePrice: m['purchasePrice'] as int,
    purchaseDate: _date(m['purchaseDate']),
    targetDays: m['targetDays'] as int,
    benchmarkPrice: m['benchmarkPrice'] as int,
    benchmarkLifespanDays: m['benchmarkLifespanDays'] as int,
    financingFee: m['financingFee'] as int? ?? 0,
    status: ItemStatus.values[m['status'] as int],
    coolingOffUntil: _date(m['coolingOffUntil']),
    retiredAt: _date(m['retiredAt']),
    realizedResaleValue: m['realizedResaleValue'] as int?,
    commitmentLossAtRetirement: m['commitmentLossAtRetirement'] as int?,
    isBenchmarkCustom: m['isBenchmarkCustom'] as bool? ?? false);
MaintenanceEntry _maintenanceFromJson(Map<String, dynamic> m) =>
    MaintenanceEntry(
        id: m['id'] as String,
        itemId: m['itemId'] as String,
        date: DateTime.parse(m['date'] as String),
        amount: m['amount'] as int,
        note: m['note'] as String? ?? '');
