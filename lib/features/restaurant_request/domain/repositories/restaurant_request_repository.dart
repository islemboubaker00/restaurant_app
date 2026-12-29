import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';

import '../../../restaurant/domain/entities/restaurant_type.dart';

abstract class RestaurantRequestRepository {
  Future<Either<Failure,RestaurantRequest>> createRestaurantRequest(
        String name,
        String description,
        String address,
        RestaurantType restaurantType,
        String phoneNumber,
        String email
      );
}