import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/repositories/restaurant_request_repository.dart';

class GetPendingRestaurantRequests extends UseCase<List<RestaurantRequest>, NoParams>{
  final RestaurantRequestRepository repository;
  GetPendingRestaurantRequests({required this.repository});

  @override
  Future<Either<Failure, List<RestaurantRequest>>> call(NoParams params) async{
    return await repository.getPendingRestaurantRequests();
  }
}
