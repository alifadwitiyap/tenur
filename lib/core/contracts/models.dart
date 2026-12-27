enum ItemStatus {
  simulating,
  active,
  retiredCompleted,
  retiredBrokenUpgrade,
  retiredForceMajeure,
}

enum ItemPhase { progress, breakEvenReached, bonusZone }

class MaintenanceEntry {
  const MaintenanceEntry({
    required this.id,
    required this.itemId,
    required this.date,
    required this.amount,
    this.note = '',
  });

  final String id;
  final String itemId;
  final DateTime date;
  final int amount;
  final String note;

  MaintenanceEntry copyWith({
    String? id,
    String? itemId,
    DateTime? date,
    int? amount,
    String? note,
  }) =>
      MaintenanceEntry(
        id: id ?? this.id,
        itemId: itemId ?? this.itemId,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        note: note ?? this.note,
      );
}

class TenurItem {
  const TenurItem({
    required this.id,
    required this.name,
    required this.category,
    required this.purchasePrice,
    required this.purchaseDate,
    required this.targetDays,
    required this.benchmarkPrice,
    required this.benchmarkLifespanDays,
    this.financingFee = 0,
    this.status = ItemStatus.active,
    this.coolingOffUntil,
    this.retiredAt,
    this.realizedResaleValue,
    this.commitmentLossAtRetirement,
    this.isBenchmarkCustom = false,
  });

  final String id;
  final String name;
  final String category;
  final int purchasePrice;
  final DateTime? purchaseDate;
  final int targetDays;
  final int benchmarkPrice;
  final int benchmarkLifespanDays;
  final int financingFee;
  final ItemStatus status;
  final DateTime? coolingOffUntil;
  final DateTime? retiredAt;
  final int? realizedResaleValue;
  final int? commitmentLossAtRetirement;
  final bool isBenchmarkCustom;

  TenurItem copyWith({
    String? id,
    String? name,
    String? category,
    int? purchasePrice,
    DateTime? purchaseDate,
    int? targetDays,
    int? benchmarkPrice,
    int? benchmarkLifespanDays,
    int? financingFee,
    ItemStatus? status,
    DateTime? coolingOffUntil,
    DateTime? retiredAt,
    int? realizedResaleValue,
    int? commitmentLossAtRetirement,
    bool? isBenchmarkCustom,
  }) =>
      TenurItem(
        id: id ?? this.id,
        name: name ?? this.name,
        category: category ?? this.category,
        purchasePrice: purchasePrice ?? this.purchasePrice,
        purchaseDate: purchaseDate ?? this.purchaseDate,
        targetDays: targetDays ?? this.targetDays,
        benchmarkPrice: benchmarkPrice ?? this.benchmarkPrice,
        benchmarkLifespanDays:
            benchmarkLifespanDays ?? this.benchmarkLifespanDays,
        financingFee: financingFee ?? this.financingFee,
        status: status ?? this.status,
        coolingOffUntil: coolingOffUntil ?? this.coolingOffUntil,
        retiredAt: retiredAt ?? this.retiredAt,
        realizedResaleValue: realizedResaleValue ?? this.realizedResaleValue,
        commitmentLossAtRetirement:
            commitmentLossAtRetirement ?? this.commitmentLossAtRetirement,
        isBenchmarkCustom: isBenchmarkCustom ?? this.isBenchmarkCustom,
      );
}

class ValuationSnapshot {
  const ValuationSnapshot({
    required this.effectiveTco,
    required this.daysOwned,
    required this.currentCostPerDay,
    required this.targetCostPerDay,
    required this.cheapDailyRate,
    required this.breakEvenDays,
    required this.bonusSavings,
    required this.remainingCommitmentValue,
    this.realizedNetCost,
    required this.phase,
  });

  final int effectiveTco;
  final int daysOwned;
  final double currentCostPerDay;
  final double targetCostPerDay;
  final double cheapDailyRate;
  final int breakEvenDays;
  final int bonusSavings;
  final int remainingCommitmentValue;
  final int? realizedNetCost;
  final ItemPhase phase;
}

class CategoryPreset {
  const CategoryPreset({
    required this.id,
    required this.label,
    required this.targetDays,
    required this.benchmarkPrice,
    required this.benchmarkLifespanDays,
  });

  final String id;
  final String label;
  final int targetDays;
  final int benchmarkPrice;
  final int benchmarkLifespanDays;
}
