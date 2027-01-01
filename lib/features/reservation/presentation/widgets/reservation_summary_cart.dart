import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';

Color reservationStatusColor(ReservationStatus status) => switch (status) {
  ReservationStatus.PENDING => Colors.orange.shade800,
  ReservationStatus.ACCEPTED => Colors.green.shade700,
  ReservationStatus.REJECTED => Colors.red.shade700,
  ReservationStatus.CANCELLED => Colors.grey.shade700,
};

class ReservationSummaryCart extends StatelessWidget {
  final ReservationSummary reservationSummary;
  final VoidCallback? onTap;

  const ReservationSummaryCart({super.key, required this.reservationSummary, this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(icon, color: seatlyOrange, size: 17),
          const SizedBox(width: 6),
          Expanded(child: Text(text, style: textTheme.bodyMedium)),
        ],
      ),
    );

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Reservation #${reservationSummary.reservationId}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium,
                ),
              ),
              StatusChip(
                label: formatEnum(reservationSummary.reservationStatus),
                color: reservationStatusColor(reservationSummary.reservationStatus),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            reservationSummary.restaurantName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          line(
            Icons.calendar_today_outlined,
            formatDate(reservationSummary.date),
          ),
          line(Icons.access_time, formatTime(reservationSummary.date)),
          line(
            Icons.people_outline,
            formatGuests(reservationSummary.peopleCount),
          ),
        ],
      ),
    );
  }
}
