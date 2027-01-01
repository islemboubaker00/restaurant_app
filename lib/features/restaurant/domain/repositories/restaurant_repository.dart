import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';

import '../entities/restaurant_type.dart';

abstract class RestaurantRepository {
  Future<Either<Failure,Restaurant>> createRestaurant(
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      );
  Future<Either<Failure,Restaurant>> updateRestaurant(
      int id,
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      String? imageUrl,
      );
  Future<Either<Failure,List<Restaurant>>> getAllRestaurants();
  Future<Either<Failure,Restaurant>> getRestaurant(int id);
  Future<Either<Failure,void>> deleteRestaurant(int id);

}