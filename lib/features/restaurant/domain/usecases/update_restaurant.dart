import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';

import '../entities/restaurant_type.dart';

class UpdateRestaurant extends UseCase<Restaurant,UpdateRestaurantParams>{
  final RestaurantRepository restaurantRepository;

  UpdateRestaurant({required this.restaurantRepository});

  @override
  Future<Either<Failure, Restaurant>> call(UpdateRestaurantParams params) async{
    return await restaurantRepository.updateRestaurant(
        params.id,
        params.name,
        params.restaurantType,
        params.address,
        params.phoneNumber,
        params.email,
        params.imageUrl
    );
  }
}
class UpdateRestaurantParams {
  final int id;
  final String name;
  final RestaurantType restaurantType;
  final String address;
  final String phoneNumber;
  final String email;
  final String? imageUrl;

  UpdateRestaurantParams({
    required this.id,
    required this.name,
    required this.restaurantType,
    required this.address,
    required this.phoneNumber,
    required this.email,
    this.imageUrl
  });

}