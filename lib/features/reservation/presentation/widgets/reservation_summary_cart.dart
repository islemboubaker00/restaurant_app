import 'package:flutter/material.dart';

import '../../../dashboard/domain/entities/reservation_summary.dart';

class ReservationSummaryCart extends StatelessWidget {
  final ReservationSummary reservationSummary;
  final VoidCallback? onTap;

  const ReservationSummaryCart({
    super.key,
    required this.reservationSummary,
    this.onTap,
  });

  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);

  String formatStatus(String status) {
    return status
        .replaceAll('_', ' ')
        .toLowerCase()
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? '${word[0].toUpperCase()}${word.substring(1)}'
              : word,
        )
        .join(' ');
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  Color getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'ACCEPTED':
        return Colors.green;
      case 'CANCELLED':
        return Colors.red;
      case 'PENDING':
        return Colors.orange;
      case 'REJECTED':
        return Colors.blue;
      default:
        return seatlyBrown;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = reservationSummary.reservationStatus.name;
    final statusColor = getStatusColor(status);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 240,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: seatlyBrown.withValues(alpha: 0.07)),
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
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Reservation ID
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Reservation #${reservationSummary.reservationId}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: seatlyBrown,
                      ),
                    ),
                    const Icon(
                      Icons.event_available_outlined,
                      color: seatlyOrange,
                      size: 20,
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Restaurant Name
                Text(
                  reservationSummary.restaurantName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: seatlyBrown,
                  ),
                ),

                const SizedBox(height: 12),

                // Status
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    formatStatus(status),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Date
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      color: seatlyOrange,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      formatDate(reservationSummary.date),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Time
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: seatlyOrange,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      formatTime(reservationSummary.date),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Number of people
                Row(
                  children: [
                    const Icon(
                      Icons.people_outline,
                      color: seatlyOrange,
                      size: 17,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${reservationSummary.peopleCount} people',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Bottom Action
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'View reservation',
                      style: TextStyle(
                        color: seatlyBrown,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      height: 28,
                      width: 28,
                      decoration: BoxDecoration(
                        color: seatlyOrange,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
