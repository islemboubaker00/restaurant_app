import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/order/presentation/widgets/order_summary_cart.dart';
import 'package:reestaurant_app/features/reservation/presentation/widgets/reservation_summary_cart.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

/// Finds a reservation or an order by number, status or date.
class RestaurantSearchScreen extends ConsumerStatefulWidget {
  const RestaurantSearchScreen({super.key});

  @override
  ConsumerState<RestaurantSearchScreen> createState() =>
      _RestaurantSearchScreenState();
}

class _RestaurantSearchScreenState
    extends ConsumerState<RestaurantSearchScreen> {
  String _query = '';

  bool _matches(int id, Enum status, DateTime date) =>
      '#$id ${status.name} ${formatDate(date)}'.toLowerCase().contains(_query);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            textInputAction: TextInputAction.search,
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
            decoration: const InputDecoration(
              hintText: 'Number, status or date',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: ref
              .watch(dashboardProvider)
              .when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  error: error,
                  message:
                      'We could not load your reservations and orders. '
                      'Please try again.',
                  onRetry: () => ref.invalidate(dashboardProvider),
                ),
                data: (dashboard) {
                  final results = <Widget>[
                    for (final r in dashboard.reservations)
                      if (_matches(
                        r.reservationId,
                        r.reservationStatus,
                        r.date,
                      ))
                        ReservationSummaryCart(
                          reservationSummary: r,
                          onTap: () => context.go(
                            AppRoutes.reservation(
                              AppRoutes.partnerSearch,
                              r.reservationId,
                            ),
                            extra: r,
                          ),
                        ),
                    for (final o in dashboard.orders)
                      if (_matches(o.orderId, o.orderStatus, o.createdAt))
                        OrderSummaryCart(
                          orderSummary: o,
                          onTap: () => context.go(
                            AppRoutes.order(AppRoutes.partnerSearch, o.orderId),
                            extra: o,
                          ),
                        ),
                  ];
                  if (results.isEmpty) {
                    return const StateMessage(
                      icon: Icons.search_off_rounded,
                      title: 'No results',
                      message: 'No reservation or order matches your search.',
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, index) => results[index],
                  );
                },
              ),
        ),
      ],
    );
  }
}
