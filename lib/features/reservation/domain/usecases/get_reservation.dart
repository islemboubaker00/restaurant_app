import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

class GetReservation extends UseCase<Reservation, GetReservationParams>{
  final ReservationRepository repository;
  GetReservation({required this.repository});

  @override
  Future<Either<Failure, Reservation>> call(GetReservationParams params) async{
    return await repository.getReservation(
        params.id
    );
  }
}

class GetReservationParams{
  final int id;

  GetReservationParams({
    required this.id
  });
}