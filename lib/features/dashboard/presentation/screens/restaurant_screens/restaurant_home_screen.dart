import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/order_horizontal_scroll_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/reservation_horizontal_scroll_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_profile_section.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

class RestaurantHomeScreen extends ConsumerWidget {
  const RestaurantHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(dashboardProvider)
        .when(
          loading: () => const LoadingView(),
          error: (error, _) => ErrorView(
            error: error,
            message: 'We could not load your dashboard. Please try again.',
            onRetry: () => ref.invalidate(dashboardProvider),
          ),
          data: (dashboard) => RefreshIndicator(
            color: seatlyOrange,
            onRefresh: () =>
                ref.read(dashboardProvider.notifier).refreshDashboard(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                if (dashboard.user.restaurant case final restaurant?) ...[
                  RestaurantProfileSection(
                    restaurant: restaurant,
                    icon: Icons.chevron_right,
                    onTap: () => context.go(AppRoutes.partnerProfile),
                  ),
                  const SizedBox(height: 24),
                ],
                ReservationHorizontalScrollSection(
                  title: 'Reservations',
                  reservations: dashboard.reservations,
                  tab: AppRoutes.partner,
                ),
                const SizedBox(height: 24),
                OrderHorizontalScrollSection(
                  title: 'Orders',
                  order: dashboard.orders,
                  tab: AppRoutes.partner,
                ),
              ],
            ),
          ),
        );
  }
}
