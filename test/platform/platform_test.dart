import 'package:flutter_test/flutter_test.dart';
import 'package:tenur/platform/backup_serializer.dart';
import 'package:tenur/platform/milestone_scheduler.dart';

void main() {
  test('backup round trip and integrity', () {
    final s = BackupSerializer();
    final e = s.encode({
      'items': [
        {'id': 'a'}
      ]
    });
    expect(s.decode(e)['items'], isNotEmpty);
    expect(() => s.decode(e.replaceFirst('a', 'b')), throwsFormatException);
  });
  test('milestone calculations', () {
    final r = MilestoneScheduler().calculate(
        start: DateTime(2024, 1, 1), targetDays: 100, breakEvenDays: 40);
    expect(r.map((m) => m.kind),
        containsAll(['commitment50', 'breakEven', 'target', 'zonaBonus']));
    expect(r.first.at, DateTime(2024, 2, 20));
  });
}
