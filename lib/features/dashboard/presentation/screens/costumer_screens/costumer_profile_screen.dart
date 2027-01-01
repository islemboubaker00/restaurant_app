import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/account_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/order_horizontal_scroll_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/reservation_horizontal_scroll_section.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

import '../../providers/dashboard_provider.dart';

class CostumerProfileScreen extends ConsumerWidget {
  const CostumerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(dashboardProvider);

    return RefreshIndicator(
      color: seatlyOrange,
      onRefresh: () => ref.read(dashboardProvider.notifier).refreshDashboard(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: AccountSection(),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _PartnerCard(
              request: dashboard.value?.user.restaurantRequest,
            ),
          ),
          const SizedBox(height: 24),
          ...dashboard.when(
            loading: () => const [LoadingView()],
            error: (error, _) => [
              ErrorView(
                error: error,
                message:
                    'We could not load your reservations and orders. '
                    'Please try again.',
                onRetry: () => ref.invalidate(dashboardProvider),
              ),
            ],
            data: (data) => [
              ReservationHorizontalScrollSection(
                title: 'Reservations',
                reservations: data.reservations,
                tab: AppRoutes.profile,
              ),
              const SizedBox(height: 24),
              OrderHorizontalScrollSection(
                title: 'Orders',
                order: data.orders,
                tab: AppRoutes.profile,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Invites the user to register a restaurant, or shows their application.
class _PartnerCard extends StatelessWidget {
  final RestaurantRequest? request;

  const _PartnerCard({required this.request});

  @override
  Widget build(BuildContext context) {
    final request = this.request;
    final canApply =
        request == null || request.status == RestaurantRequestStatus.REJECTED;

    return AppCard(
      onTap: canApply ? () => context.go(AppRoutes.restaurantRequest) : null,
      child: Row(
        children: [
          const Icon(Icons.storefront_outlined, color: seatlyOrange, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request?.name ?? 'Have a restaurant or fast food?',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  request == null
                      ? 'Become a Seatly partner'
                      : 'Application: ${formatEnum(request.status)}'
                            '${canApply ? ' - tap to apply again' : ''}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          if (canApply) const Icon(Icons.chevron_right, color: seatlyBrown),
        ],
      ),
    );
  }
}
