import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'application/providers.dart';
import 'core/contracts/clock.dart';
import 'core/contracts/repository.dart';
import 'theme/tenur_theme.dart';
import 'ui/tenur_app_view.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(overrides: <Override>[repositoryProvider.overrideWithValue(InMemoryTenurRepository()), clockProvider.overrideWithValue(SystemClock())], child: const TenurWebApp()));
}
class TenurWebApp extends ConsumerWidget {
  const TenurWebApp({super.key});
  @override Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(appServiceProvider);
    final router = GoRouter(routes: <GoRoute>[GoRoute(path: '/', builder: (_, __) => TenurAppView(service: service))]);
    return MaterialApp.router(title: 'Tenur', debugShowCheckedModeBanner: false, theme: TenurTheme.light(), darkTheme: TenurTheme.dark(), themeMode: ThemeMode.system, routerDelegate: router.routerDelegate, routeInformationParser: router.routeInformationParser);
  }
}

