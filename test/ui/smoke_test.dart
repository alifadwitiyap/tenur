import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tenur/application/tenur_app_service.dart';
import 'package:tenur/core/contracts/clock.dart';
import 'package:tenur/core/contracts/repository.dart';
import 'package:tenur/theme/tenur_theme.dart';
import 'package:tenur/ui/tenur_app_view.dart';

void main() {
  testWidgets('opens add item form from portfolio shell', (tester) async {
    final service = TenurAppService(
      repository: InMemoryTenurRepository(),
      clock: FixedClock(DateTime(2024, 1, 1)),
    );
    await tester.pumpWidget(MaterialApp(
        theme: TenurTheme.light(), home: TenurAppView(service: service)));
    await tester.pumpAndSettle();
    expect(find.text('Portofolio'), findsWidgets);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Aktifkan Barang'), findsOneWidget);
    expect(find.text('Nama barang'), findsOneWidget);
  });
}
