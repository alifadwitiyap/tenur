import 'package:flutter_test/flutter_test.dart';

import 'package:tenur/application/tenur_app_service.dart';
import 'package:tenur/core/contracts/clock.dart';
import 'package:tenur/core/contracts/models.dart';
import 'package:tenur/core/contracts/repository.dart';

void main() {
  late InMemoryTenurRepository repository;
  late FixedClock clock;
  late TenurAppService service;

  setUp(() {
    repository = InMemoryTenurRepository();
    clock = FixedClock(DateTime(2024, 1, 1));
    service = TenurAppService(repository: repository, clock: clock);
  });

  test('simulation converts to active on one click and clears cooling off',
      () async {
    final simulation = await service.addItem(
      id: 'sim',
      name: 'Camera',
      category: 'gadget',
      purchasePrice: 5000000,
      simulation: true,
      coolingOffDays: 7,
    );
    expect(simulation.status, ItemStatus.simulating);
    expect(simulation.purchaseDate, isNull);
    expect(simulation.coolingOffUntil, DateTime(2024, 1, 8));

    final active = await service.convertSimulation('sim');
    expect(active.status, ItemStatus.active);
    expect(active.purchaseDate, DateTime(2024, 1, 1));
    expect(active.coolingOffUntil, isNull);
  });

  test('maintenance increases TCO and shifts break even', () async {
    await service.addItem(
      id: 'laptop',
      name: 'Laptop',
      category: 'laptop',
      purchasePrice: 1000000,
      targetDays: 1000,
      benchmarkPrice: 500000,
      benchmarkLifespanDays: 100,
    );
    final before = await service.valuation('laptop');
    await service.addMaintenance(id: 'm1', itemId: 'laptop', amount: 100000);
    final after = await service.valuation('laptop');
    expect(after.effectiveTco, before.effectiveTco + 100000);
    expect(after.breakEvenDays, greaterThan(before.breakEvenDays));
  });

  test('retirement keeps three statuses and resale is terminal-only', () async {
    for (final id in <String>['done', 'upgrade', 'lost']) {
      await service.addItem(
          id: id, name: id, category: 'other', purchasePrice: 1000000);
    }
    final done = await service.retire('done', ItemStatus.retiredCompleted);
    final upgrade = await service.retire(
        'upgrade', ItemStatus.retiredBrokenUpgrade,
        resaleValue: 200000, commitmentLoss: 500000);
    final lost = await service.retire('lost', ItemStatus.retiredForceMajeure,
        resaleValue: 0, commitmentLoss: 900000);
    expect(done.status, ItemStatus.retiredCompleted);
    expect(upgrade.realizedResaleValue, 200000);
    expect(upgrade.commitmentLossAtRetirement, 500000);
    expect(lost.commitmentLossAtRetirement, isNull);
    expect((await service.valuation('upgrade')).realizedNetCost,
        lessThan(1000000));
  });

  test('daily burn rate and discipline summary include only relevant statuses',
      () async {
    await service.addItem(
        id: 'active', name: 'Active', category: 'other', purchasePrice: 365000);
    await service.addItem(
        id: 'done', name: 'Done', category: 'other', purchasePrice: 365000);
    await service.retire('done', ItemStatus.retiredCompleted);
    expect(await service.dailyBurnRate(), greaterThan(0));
    expect(await service.disciplineScore(), 1);
    expect(await service.disciplineSummary(),
        <String, int>{'completed': 1, 'brokenUpgrade': 0, 'forceMajeure': 0});
  });

  test('backup round trip restores items and maintenance', () async {
    await service.addItem(
        id: 'backup',
        name: 'Backup item',
        category: 'gadget',
        purchasePrice: 1000000);
    await service.addMaintenance(
        id: 'maintenance', itemId: 'backup', amount: 50000, note: 'Baterai');
    final source = await service.exportBackup();
    final restoredRepository = InMemoryTenurRepository();
    final restored =
        TenurAppService(repository: restoredRepository, clock: clock);
    await restored.importBackup(source);
    expect((await restoredRepository.listItems()).single.name, 'Backup item');
    expect((await restoredRepository.listMaintenance('backup')).single.amount,
        50000);
  });
}
