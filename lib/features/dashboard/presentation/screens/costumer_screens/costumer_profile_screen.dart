import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/order/presentation/widgets/order_summary_cart.dart';

import '../../../domain/entities/reservation_summary.dart';
import '../../providers/dashboard_provider.dart';
import '../../../../reservation/presentation/widgets/reservation_summary_cart.dart';

class CostumerProfileScreen extends ConsumerWidget {
  const CostumerProfileScreen({super.key});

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
        final orderSummary = dashboard.orders;
        final reservationSummary = dashboard.reservations;
        logDebug('ORDER SUMMARY : ${orderSummary.length}');
        logDebug('RESERVATION SUMMARY : ${reservationSummary.length}');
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
                    children: [
                      GestureDetector(
                        onTap: () {
                          logDebug('CREATE RESTAURANT REQUEST SCREEN');
                          //TODO: GO TO REQUEST RESTAURANT SCREEN
                        },
                        child: Container(
                          width: 280,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: seatlyBrown.withValues(alpha: 0.07),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: seatlyBrown.withValues(alpha: 0.08),
                                blurRadius: 14,
                                spreadRadius: 1,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              color: seatlyBrown,
                              height: 40,
                              child: Padding(
                                padding: EdgeInsetsGeometry.all(10),
                                child: Text(
                                  'Have a Restaurant or FastFood ?',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: seatlyCream,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  _horizontalScrollOrderSection('Orders', orderSummary),
                  _horizontalScrollReservationSection(
                    'Reservation',
                    reservationSummary,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _horizontalScrollOrderSection(
    String title,
    List<OrderSummary> orders,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: seatlyBrown,
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 257,
          child: orders.isEmpty
              ? const Center(
                  child: Text(
                    'No orders available',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    return OrderSummaryCart(orderSummary: orders[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _horizontalScrollReservationSection(
    String title,
    List<ReservationSummary> reservations,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: seatlyBrown,
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 257,
          child: reservations.isEmpty
              ? const Center(
                  child: Text(
                    'No reservations available',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: reservations.length,
                  itemBuilder: (context, index) {
                    return ReservationSummaryCart(
                      reservationSummary: reservations[index],
                      onTap: () {},
                    );
                  },
                ),
        ),
      ],
    );
  }
}
