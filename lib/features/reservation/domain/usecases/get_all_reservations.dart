import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

class GetAllReservation extends UseCase<List<Reservation>, NoParams>{
  final ReservationRepository repository;

  GetAllReservation({required this.repository});

  @override
  Future<Either<Failure, List<Reservation>>> call(NoParams params) async{
    return await repository.getAllReservations();
  }

}