import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

class CreateReservation extends UseCase<Reservation, CreateReservationParams>{
  final ReservationRepository repository;

  CreateReservation({required this.repository});

  @override
  Future<Either<Failure, Reservation>> call(CreateReservationParams params) async{
    return await repository.createReservation(
        params.restaurantId,
        params.phoneNumber,
        params.reservationDate,
        params.peopleCount
    );
  }

}
class CreateReservationParams{
  final int restaurantId;
  final String phoneNumber;
  final DateTime reservationDate;
  final int peopleCount;

  CreateReservationParams({
    required this.restaurantId,
    required this.phoneNumber,
    required this.reservationDate,
    required this.peopleCount
  });

}