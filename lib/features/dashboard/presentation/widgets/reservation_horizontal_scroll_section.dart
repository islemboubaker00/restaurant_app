import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';
import 'package:reestaurant_app/features/reservation/presentation/widgets/reservation_summary_cart.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';

class ReservationHorizontalScrollSection extends StatelessWidget {
  final String title;
  final List<ReservationSummary> reservations;

  /// The tab this section is shown in, see [AppRoutes.reservation].
  final String tab;

  const ReservationHorizontalScrollSection({
    super.key,
    required this.title,
    required this.reservations,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SectionTitle(title),
        ),
        const SizedBox(height: 6),
        if (reservations.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('No reservations yet.'),
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                for (final summary in reservations)
                  Container(
                    width: 240,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: ReservationSummaryCart(
                      reservationSummary: summary,
                      onTap: () => context.go(
                        AppRoutes.reservation(tab, summary.reservationId),
                        extra: summary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
