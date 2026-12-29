import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';
import 'package:reestaurant_app/features/reservation/presentation/widgets/reservation_summary_cart.dart';

class ReservationHorizontalScrollSection extends StatelessWidget {
  final String title;
  final List<ReservationSummary> reservations;
  const ReservationHorizontalScrollSection({
    super.key,
    required this.title,
    required this.reservations,
  });

  @override
  Widget build(BuildContext context) {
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
                    );
                  },
                ),
        ),
      ],
    );
  }
}
