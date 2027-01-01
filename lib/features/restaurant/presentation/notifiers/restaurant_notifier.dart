import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/usecases/create_restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/usecases/get_restaurant.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_providers.dart';

import '../../domain/entities/restaurant_type.dart';
import '../../domain/usecases/delete_restaurants.dart';
import '../../domain/usecases/update_restaurant.dart';

class RestaurantNotifier extends AsyncNotifier<Restaurant?>{
  @override
  FutureOr<Restaurant?> build() async{
    return null;
  }
  Future<void> createRestaurantNotifier(
        String name,
        RestaurantType restaurantType,
        String address,
        String phoneNumber,
        String email,
      )async{
    state = const AsyncLoading();
    final createRestaurant= ref.read(createRestaurantProvider);
    final result= await createRestaurant(
        CreateRestaurantParams(
            name: name,
            restaurantType: restaurantType,
            address: address,
            phoneNumber: phoneNumber,
            email: email
        ));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (restaurant){
        state = AsyncData(restaurant);
      }
    );
  }
  Future<void> updateRestaurantNotifier(
      int id,
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      String? imageUrl,
      )async{
    state = const AsyncLoading();
    final updateRestaurant= ref.read(updateRestaurantProvider);
    final result= await updateRestaurant(
        UpdateRestaurantParams(
            id: id,
            name: name,
            restaurantType: restaurantType,
            address: address,
            phoneNumber: phoneNumber,
            email: email,
            imageUrl: imageUrl
        ));
    result.fold(
            (failure) {
          state = AsyncError(failure, StackTrace.current);
        },
            (restaurant){
          state = AsyncData(restaurant);
        }
    );
  }
  Future<void> getRestaurantNotifier(
        int id
      )async{
    state = const AsyncLoading();
    final getRestaurant = ref.read(getRestaurantProvider);
    final result = await getRestaurant(GetRestaurantParams(id: id));
    result.fold(
        (failure){
          state = AsyncError(failure,StackTrace.current);
        },
        (restaurant){
          state = AsyncData(restaurant);
        }
    );
  }
  Future<void> deleteRestaurantNotifier(
      int id
      )async{
    state = const AsyncLoading();
    final deleteRestaurant = ref.read(deleteRestaurantProvider);
    final result = await deleteRestaurant(DeleteRestaurantParams(id: id));
    result.fold(
            (failure){
          state = AsyncError(failure,StackTrace.current);
        },
            (_){
          state = const AsyncData(null);
        }
    );
  }
}