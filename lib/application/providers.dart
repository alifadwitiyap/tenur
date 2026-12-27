import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/contracts/clock.dart';
import '../core/contracts/repository.dart';
import 'tenur_app_service.dart';

final clockProvider = Provider<Clock>((ref) => SystemClock());
final repositoryProvider =
    Provider<TenurRepository>((ref) => InMemoryTenurRepository());
final appServiceProvider = Provider<TenurAppService>((ref) => TenurAppService(
      repository: ref.watch(repositoryProvider),
      clock: ref.watch(clockProvider),
    ));
