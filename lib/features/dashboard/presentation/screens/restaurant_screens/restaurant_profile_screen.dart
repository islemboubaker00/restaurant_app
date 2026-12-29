import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';

import '../../providers/dashboard_provider.dart';

class RestaurantProfileScreen extends ConsumerWidget {
  const RestaurantProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(dashboardProvider);
    return dashboardAsync.when(
      loading: () {
        logDebug('DASHBOARD LOADING');
        return const Center(
          child: CircularProgressIndicator(color: seatlyOrange),
        );
      },
      error: (error, stacktrace) {
        logDebug('DASHBOARD ERROR');
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 40),
              const SizedBox(height: 12),
              Text('Error: $error'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(dashboardProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      },
      data: (dashboard) {
        logDebug('DASHBOARD RECEIVED');
        return RefreshIndicator(
          onRefresh: () async {
            ref.read(dashboardProvider.notifier).refreshDashboard();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsetsGeometry.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
