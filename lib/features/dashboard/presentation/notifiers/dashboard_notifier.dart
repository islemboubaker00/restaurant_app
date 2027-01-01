import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/dashboard.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../providers/dashboard_dependencies.dart';

class DashboardNotifier extends AsyncNotifier<Dashboard> {
  @override
  FutureOr<Dashboard> build() async {
    // Reload when another user logs in, so nobody sees someone else's data.
    ref.watch(authProvider.select((auth) => auth.value?.id));
    final getDashboard = ref.read(getDashboardUseCaseProvider);
    final result = await getDashboard(NoParams());

    return result.fold((failure) => throw failure, (dashboard) => dashboard);
  }

  Future<void> refreshDashboard() async {
    state = await AsyncValue.guard(() async {
      final getDashboard = ref.read(getDashboardUseCaseProvider);
      final result = await getDashboard(NoParams());

      return result.fold((failure) => throw failure, (dashboard) => dashboard);
    });
  }
}
