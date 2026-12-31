class Milestone {
  const Milestone(this.kind, this.at);
  final String kind;
  final DateTime at;
}
class MilestoneScheduler {
  List<Milestone> calculate({required DateTime start, required int targetDays, required int breakEvenDays, DateTime? coolingOffUntil}) => <Milestone>[
    Milestone('commitment50', start.add(Duration(days: (targetDays / 2).round()))), Milestone('breakEven', start.add(Duration(days: breakEvenDays))), Milestone('target', start.add(Duration(days: targetDays))), Milestone('zonaBonus', start.add(Duration(days: targetDays + 1))), if (coolingOffUntil != null) Milestone('coolingOffExpiry', coolingOffUntil),
  ];
  Future<void> scheduleForItem({required String itemId, required DateTime start, required int targetDays, required int breakEvenDays, DateTime? coolingOffUntil}) async {}
}
