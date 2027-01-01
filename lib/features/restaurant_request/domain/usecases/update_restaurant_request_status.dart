import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/repositories/restaurant_request_repository.dart';

class UpdateRestaurantRequestStatus extends UseCase<RestaurantRequest, UpdateRestaurantRequestStatusParams>{
  final RestaurantRequestRepository repository;
  UpdateRestaurantRequestStatus({required this.repository});

  @override
  Future<Either<Failure, RestaurantRequest>> call(UpdateRestaurantRequestStatusParams params) async{
    return await repository.updateRestaurantRequestStatus(params.id, params.status);
  }
}
class UpdateRestaurantRequestStatusParams{
  final int id;
  final RestaurantRequestStatus status;

  UpdateRestaurantRequestStatusParams({
    required this.id,
    required this.status
  });
}
