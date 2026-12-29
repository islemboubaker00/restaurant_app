import 'package:equatable/equatable.dart';

import '../../../reservation/domain/entities/reservation_status.dart';

class ReservationSummary extends Equatable{
  final int reservationId;
  final int restaurantId;
  final String restaurantName;
  final DateTime date;
  final int peopleCount;
  final ReservationStatus reservationStatus;

  const ReservationSummary({
    required this.reservationId,
    required this.restaurantId,
    required this.restaurantName,
    required this.date,
    required this.peopleCount,
    required this.reservationStatus
  });

  @override
  List<Object?> get props => [
    reservationId,
    restaurantId,
    restaurantName,
    date,
    peopleCount,
    reservationStatus
  ];
}