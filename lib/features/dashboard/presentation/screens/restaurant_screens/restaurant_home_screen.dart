import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/order_horizontal_scroll_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/reservation_horizontal_scroll_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_profile_section.dart';

class RestaurantHomeScreen extends ConsumerWidget {
  const RestaurantHomeScreen({super.key});

  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);
  static const Color seatlyCream = Color(0xFFFFF8F3);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    logDebug('DASHBOARD SCREEN: BUILD EXECUTED');
    final dashboardAsync = ref.watch(dashboardProvider);
    return dashboardAsync.when(
      loading: () {
        logDebug('DASHBOARD: LOADING');

        return const Center(
          child: CircularProgressIndicator(color: seatlyOrange),
        );
      },

      error: (error, stackTrace) {
        logDebug('DASHBOARD SCREEN: ERROR $error');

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
        logDebug('DASHBOARD SCREEN RECEIVED');
        return RefreshIndicator(
          onRefresh: () async {
            ref.read(dashboardProvider.notifier);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RestaurantProfileSection(
                    restaurant: dashboard.user.restaurant!,
                    onTap: () {
                      //TODO: Toogle to the menu screen
                    },
                  ),

                  const SizedBox(height: 24),

                  ReservationHorizontalScrollSection(
                    title: 'Reservations',
                    reservations: dashboard.reservations,
                  ),

                  const SizedBox(height: 24),

                  OrderHorizontalScrollSection(
                    title: "Order",
                    order: dashboard.orders,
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
