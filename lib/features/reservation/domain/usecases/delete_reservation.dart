import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

class DeleteReservation extends UseCase<void, DeleteReservationParams>{
  final ReservationRepository repository;
  DeleteReservation({required this.repository});

  @override
  Future<Either<Failure, void>> call(DeleteReservationParams params) async{
    return await repository.deleteReservation(params.id);
  }
}
class DeleteReservationParams{
  final int id;

  DeleteReservationParams({
    required this.id,
  });
}