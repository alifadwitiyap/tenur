import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class Milestone {
  const Milestone(this.kind, this.at);
  final String kind;
  final DateTime at;
}

class MilestoneScheduler {
  MilestoneScheduler({FlutterLocalNotificationsPlugin? notifications})
      : _notifications = notifications ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _notifications;
  bool _initialized = false;

  List<Milestone> calculate({
    required DateTime start,
    required int targetDays,
    required int breakEvenDays,
    DateTime? coolingOffUntil,
  }) =>
      <Milestone>[
        Milestone('commitment50',
            start.add(Duration(days: (targetDays / 2).round()))),
        Milestone('breakEven', start.add(Duration(days: breakEvenDays))),
        Milestone('target', start.add(Duration(days: targetDays))),
        Milestone('zonaBonus', start.add(Duration(days: targetDays + 1))),
        if (coolingOffUntil != null)
          Milestone('coolingOffExpiry', coolingOffUntil),
      ];

  Future<void> initialize() async {
    if (!Platform.isAndroid || _initialized) return;
    tz.initializeTimeZones();
    await _notifications.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    _initialized = true;
  }

  Future<void> scheduleForItem({
    required String itemId,
    required DateTime start,
    required int targetDays,
    required int breakEvenDays,
    DateTime? coolingOffUntil,
  }) async {
    if (!Platform.isAndroid) return;
    await initialize();
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'tenur_milestones',
        'Tenur milestones',
        channelDescription: 'Pengingat progres komitmen Tenur',
      ),
    );
    final milestones = calculate(
      start: start,
      targetDays: targetDays,
      breakEvenDays: breakEvenDays,
      coolingOffUntil: coolingOffUntil,
    );
    for (var index = 0; index < milestones.length; index++) {
      final milestone = milestones[index];
      if (!milestone.at.isAfter(DateTime.now())) continue;
      await _notifications.zonedSchedule(
        itemId.hashCode + index,
        'Tenur · ${milestone.kind}',
        'Saatnya melihat kembali komitmenmu.',
        tz.TZDateTime.from(milestone.at, tz.local),
        details,
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: itemId,
      );
    }
  }
}
