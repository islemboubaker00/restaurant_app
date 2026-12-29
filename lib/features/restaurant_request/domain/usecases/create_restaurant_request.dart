import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/repositories/restaurant_request_repository.dart';

import '../../../restaurant/domain/entities/restaurant_type.dart';

class CreateRestaurantRequest extends UseCase<RestaurantRequest,CreateRestaurantRequestParams>{
  final RestaurantRequestRepository repository;
  CreateRestaurantRequest({required this.repository});

  @override
  Future<Either<Failure, RestaurantRequest>> call(CreateRestaurantRequestParams params) async{
    return await repository
        .createRestaurantRequest(
        params.name,
        params.description,
        params.address,
        params.restaurantType,
        params.phoneNumber,
        params.email
    );
  }
}
class CreateRestaurantRequestParams {
  final String name;
  final String description;
  final String address;
  final RestaurantType restaurantType;
  final String phoneNumber;
  final String email;

  CreateRestaurantRequestParams({
    required this.name,
    required this.description,
    required this.address,
    required this.restaurantType,
    required this.phoneNumber,
    required this.email
  });

}