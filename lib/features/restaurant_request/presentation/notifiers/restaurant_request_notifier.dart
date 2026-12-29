import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/usecases/create_restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';
import '../../../restaurant/domain/entities/restaurant_type.dart';

class RestaurantRequestNotifier extends AsyncNotifier<RestaurantRequest?>{
  @override
  FutureOr<RestaurantRequest?> build() {
    return null;
  }
  Future<void> createRestaurantRequestNotifier (
      String name,
      String description,
      String address,
      RestaurantType restaurantType,
      String phoneNumber,
      String email)async{
    state = AsyncLoading();
    final createRestaurantRequestNotifier = ref.read(createRestaurantRequestProvider);
    final result = await createRestaurantRequestNotifier(
        CreateRestaurantRequestParams(
          name: name,
          description: description,
          address: address,
          restaurantType: restaurantType,
          phoneNumber: phoneNumber,
          email: email
    ));
    result.fold(
      (failure){
        state = AsyncError(failure, StackTrace.current);
      }, (restaurantRequest){
        state = AsyncData(restaurantRequest);
    });
  }

}