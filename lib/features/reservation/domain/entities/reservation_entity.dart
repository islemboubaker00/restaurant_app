import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';

class Reservation extends Equatable{
  final int id;
  final int? userId;
  final String? userName;
  final int? restaurantId;
  final String? restaurantName;
  final String phoneNumber;
  final DateTime reservationDate;
  final int peopleCount;
  final ReservationStatus status;

  const Reservation({
    required this.id,
    this.userId,
    this.userName,
    this.restaurantId,
    this.restaurantName,
    required this.phoneNumber,
    required this.reservationDate,
    required this.peopleCount,
    required this.status
  });

  @override
  List<Object?> get props =>[
    id,
    userId,
    userName,
    restaurantId,
    restaurantName,
    phoneNumber,
    reservationDate,
    peopleCount,
    status
  ];
}