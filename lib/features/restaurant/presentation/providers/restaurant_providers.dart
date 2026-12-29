import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/restaurant/data/datasources/restaurant_remote_data_source.dart';
import 'package:reestaurant_app/features/restaurant/data/repositoriesImpl/restaurant_respository_impl.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';
import 'package:reestaurant_app/features/restaurant/domain/usecases/get_all_restaurants.dart';

import '../notifiers/restaurant_notifier.dart';
import '../../domain/usecases/create_restaurant.dart';
import '../../domain/usecases/delete_restaurants.dart';
import '../../domain/usecases/get_restaurant.dart';
import '../../domain/usecases/update_restaurant.dart';

final restaurantRemoteDataSourceProvider =
Provider<RestaurantRemoteDataSource>((ref) {
  return RestaurantRemoteDataSourceImpl(
    secureStorage: ref.watch(secureStorageProvider),
  );
});

final restaurantRepositoryProvider =
Provider<RestaurantRepository>((ref) {
  return RestaurantRepositoryImpl(
    networkInfo: ref.watch(networkInfoProvider),
    restaurantRemoteDataSource:
    ref.watch(restaurantRemoteDataSourceProvider),
  );
});

// Get all restaurants
final getAllRestaurantUseCaseProvider = Provider<GetAllRestaurant>((ref) {
  return GetAllRestaurant(
    restaurantRepository: ref.watch(restaurantRepositoryProvider),
  );
});

// Other use cases
final createRestaurantProvider = Provider<CreateRestaurant>((ref) {
  return CreateRestaurant(
    restaurantRepository: ref.watch(restaurantRepositoryProvider),
  );
});

final updateRestaurantProvider = Provider<UpdateRestaurant>((ref) {
  return UpdateRestaurant(
    restaurantRepository: ref.watch(restaurantRepositoryProvider),
  );
});

final getRestaurantProvider = Provider<GetRestaurant>((ref) {
  return GetRestaurant(
    restaurantRepository: ref.watch(restaurantRepositoryProvider),
  );
});

final deleteRestaurantProvider = Provider<DeleteRestaurant>((ref) {
  return DeleteRestaurant(
    restaurantRepository: ref.watch(restaurantRepositoryProvider),
  );
});

final restaurantProvider =
AsyncNotifierProvider<RestaurantNotifier, Restaurant?>(
  RestaurantNotifier.new,
);