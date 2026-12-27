import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'application/providers.dart';
import 'core/contracts/clock.dart';
import 'data/local_database.dart';
import 'platform/workmanager_hook.dart';
import 'theme/tenur_theme.dart';
import 'ui/tenur_app_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDailyWidgetRefresh();
  final database = TenurDatabase(createTenurExecutor());
  runApp(
    ProviderScope(
      overrides: <Override>[
        repositoryProvider.overrideWithValue(DriftTenurRepository(database)),
        clockProvider.overrideWithValue(SystemClock()),
      ],
      child: const TenurApp(),
    ),
  );
}

class TenurApp extends ConsumerWidget {
  const TenurApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(appServiceProvider);
    final router = GoRouter(
      routes: <GoRoute>[
        GoRoute(path: '/', builder: (_, __) => TenurAppView(service: service)),
      ],
    );
    return MaterialApp.router(
      title: 'Tenur',
      debugShowCheckedModeBanner: false,
      theme: TenurTheme.light(),
      darkTheme: TenurTheme.dark(),
      themeMode: ThemeMode.system,
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
    );
  }
}
