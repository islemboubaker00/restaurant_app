import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';

import '../entities/restaurant_type.dart';

class CreateRestaurant extends UseCase<Restaurant,CreateRestaurantParams>{
  final RestaurantRepository restaurantRepository;
  CreateRestaurant({required this.restaurantRepository});

  @override
  Future<Either<Failure, Restaurant>> call(CreateRestaurantParams params) async{
    return await restaurantRepository.createRestaurant(
        params.name,
        params.restaurantType,
        params.address,
        params.phoneNumber,
        params.email
    );
  }
}
class CreateRestaurantParams {
  final String name;
  final RestaurantType restaurantType;
  final String address;
  final String phoneNumber;
  final String email;

  CreateRestaurantParams({
    required this.name,
    required this.restaurantType,
    required this.address,
    required this.phoneNumber,
    required this.email
  });
}