import 'package:home_widget/home_widget.dart';

class WidgetSnapshotSync {
  Future<void> sync(String title, String detail) async {
    await HomeWidget.saveWidgetData('title', title);
    await HomeWidget.saveWidgetData('detail', detail);
    await HomeWidget.updateWidget(androidName: 'TenurWidgetProvider');
  }
}
