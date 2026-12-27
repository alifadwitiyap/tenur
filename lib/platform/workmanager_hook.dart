import 'dart:io';

import 'package:home_widget/home_widget.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void tenurBackgroundCallback() {
  Workmanager().executeTask((_, __) async {
    await HomeWidget.updateWidget(androidName: 'TenurWidgetProvider');
    return true;
  });
}

Future<void> initializeDailyWidgetRefresh() async {
  if (!Platform.isAndroid) return;
  await Workmanager().initialize(tenurBackgroundCallback, isInDebugMode: false);
  await Workmanager().registerPeriodicTask(
    'tenur-midnight-refresh',
    'tenur_widget_refresh',
    frequency: const Duration(hours: 24),
  );
}
