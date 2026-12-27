import '../core/contracts/models.dart';

class TenurValuationEngine {
  const TenurValuationEngine();

  ValuationSnapshot evaluate(TenurItem item,
      {required DateTime asOfDate,
      List<MaintenanceEntry> maintenance = const []}) {
    final maintenanceTotal =
        maintenance.fold<int>(0, (sum, entry) => sum + entry.amount);
    final effectiveTco =
        item.purchasePrice + item.financingFee + maintenanceTotal;
    final end = item.retiredAt ?? asOfDate;
    final daysOwned = item.purchaseDate == null
        ? 1
        : DateTime(end.year, end.month, end.day)
            .difference(DateTime(item.purchaseDate!.year,
                item.purchaseDate!.month, item.purchaseDate!.day))
            .inDays
            .clamp(1, 1 << 30);
    final targetDays = item.targetDays < 1 ? 1 : item.targetDays;
    final lifespan =
        item.benchmarkLifespanDays < 1 ? 1 : item.benchmarkLifespanDays;
    final cheapDailyRate = item.benchmarkPrice / lifespan;
    final breakEvenDays =
        cheapDailyRate <= 0 ? 1 << 30 : (effectiveTco / cheapDailyRate).ceil();
    final bonusSavings =
        ((daysOwned * cheapDailyRate) - effectiveTco).floor().clamp(0, 1 << 62);
    final remaining = item.status == ItemStatus.active
        ? (effectiveTco - (daysOwned * (effectiveTco / targetDays)))
            .ceil()
            .clamp(0, 1 << 62)
        : 0;
    final retired = item.status == ItemStatus.retiredCompleted ||
        item.status == ItemStatus.retiredBrokenUpgrade ||
        item.status == ItemStatus.retiredForceMajeure;
    final realized = retired && item.realizedResaleValue != null
        ? (effectiveTco - item.realizedResaleValue!).clamp(0, 1 << 62)
        : null;
    final phase = daysOwned >= targetDays || daysOwned >= breakEvenDays
        ? (daysOwned >= targetDays
            ? ItemPhase.bonusZone
            : ItemPhase.breakEvenReached)
        : ItemPhase.progress;
    return ValuationSnapshot(
      effectiveTco: effectiveTco,
      daysOwned: daysOwned,
      currentCostPerDay: effectiveTco / daysOwned,
      targetCostPerDay: effectiveTco / targetDays,
      cheapDailyRate: cheapDailyRate,
      breakEvenDays: breakEvenDays,
      bonusSavings: bonusSavings,
      remainingCommitmentValue: remaining,
      realizedNetCost: realized,
      phase: phase,
    );
  }
}
