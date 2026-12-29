import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

class UpdateReservation extends UseCase<Reservation, UpdateReservationParams>{
  final ReservationRepository repository;

  UpdateReservation({required this.repository});

  @override
  Future<Either<Failure, Reservation>> call(UpdateReservationParams params) async{
    return await repository.updateReservation(
        params.id,
        params.phoneNumber,
        params.reservationDate,
        params.peopleCount
    );
  }
}
class UpdateReservationParams{
  final int id;
  final String phoneNumber;
  final DateTime reservationDate;
  final int peopleCount;

  UpdateReservationParams({
    required this.id,
    required this.phoneNumber,
    required this.reservationDate,
    required this.peopleCount
  });

}