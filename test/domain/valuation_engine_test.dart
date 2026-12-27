import 'package:flutter_test/flutter_test.dart';

import 'package:tenur/core/contracts/models.dart';
import 'package:tenur/domain/valuation_engine.dart';

void main() {
  test('calculates both cost layers and commitment value', () {
    final item = TenurItem(
      id: 'phone',
      name: 'Phone',
      category: 'gadget',
      purchasePrice: 1000000,
      financingFee: 100,
      purchaseDate: DateTime(2024, 1, 1),
      targetDays: 100,
      benchmarkPrice: 500,
      benchmarkLifespanDays: 10,
    );
    final result = const TenurValuationEngine().evaluate(
      item,
      asOfDate: DateTime(2024, 1, 11),
      maintenance: <MaintenanceEntry>[
        MaintenanceEntry(
            id: 'm1', itemId: 'phone', date: DateTime(2024, 1, 5), amount: 50),
      ],
    );

    expect(result.effectiveTco, 1000150);
    expect(result.daysOwned, 10);
    expect(result.currentCostPerDay, closeTo(100015, .001));
    expect(result.targetCostPerDay, closeTo(10001.5, .001));
    expect(result.cheapDailyRate, 50);
    expect(result.breakEvenDays, 20003);
    expect(result.bonusSavings, 0);
    expect(result.remainingCommitmentValue, 900135);
    expect(result.realizedNetCost, isNull);
  });

  test('uses realized resale only for retired items and marks bonus zone', () {
    final item = TenurItem(
      id: 'chair',
      name: 'Chair',
      category: 'furniture',
      purchasePrice: 1000,
      purchaseDate: DateTime(2024, 1, 1),
      targetDays: 10,
      benchmarkPrice: 1000,
      benchmarkLifespanDays: 2,
      status: ItemStatus.retiredBrokenUpgrade,
      retiredAt: DateTime(2024, 1, 21),
      realizedResaleValue: 300,
    );
    final result = const TenurValuationEngine()
        .evaluate(item, asOfDate: DateTime(2024, 2, 1));

    expect(result.daysOwned, 20);
    expect(result.bonusSavings, 9000);
    expect(result.realizedNetCost, 700);
    expect(result.remainingCommitmentValue, 0);
    expect(result.phase, ItemPhase.bonusZone);
  });
}
