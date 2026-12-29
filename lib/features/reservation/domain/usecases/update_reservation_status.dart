import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

import '../entities/reservation_status.dart';

class UpdateReservationStatus extends UseCase<Reservation, UpdateReservationStatusParams>{
  final ReservationRepository repository;

  UpdateReservationStatus({required this.repository});

  @override
  Future<Either<Failure, Reservation>> call(UpdateReservationStatusParams params) async{
    return await repository.updateReservationStatus(params.id, params.status);
  }

}
class UpdateReservationStatusParams{
  final int id;
  final ReservationStatus status;

  UpdateReservationStatusParams({
    required this.id,
    required this.status
  });

}