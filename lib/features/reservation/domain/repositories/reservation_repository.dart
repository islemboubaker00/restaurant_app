import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';

import '../entities/reservation_status.dart';

abstract class ReservationRepository {
  Future<Either<Failure, Reservation>> createReservation(
    int restaurantId,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount
  );
  Future<Either<Failure, Reservation>> updateReservation(
    int id,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  );
  Future<Either<Failure, Reservation>> updateReservationStatus(
      int id,
      ReservationStatus status
  );
  Future<Either<Failure, Reservation>> getReservation(int id);
  Future<Either<Failure, List<Reservation>>> getAllReservations();
  Future<Either<Failure, void>> deleteReservation(int id);
}
