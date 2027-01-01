import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/usecases/get_restaurant.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/list_restaurant_provider.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_providers.dart';

/// Uses the already loaded list when possible, which also works for guests.
final restaurantByIdProvider = FutureProvider.autoDispose
    .family<Restaurant, int>((ref, id) async {
      final getRestaurant = ref.watch(getRestaurantProvider);
      try {
        final restaurants = await ref.watch(getAllRestaurantProvider.future);
        for (final restaurant in restaurants) {
          if (restaurant.id == id) return restaurant;
        }
      } catch (_) {
        // The list failed to load: ask for this restaurant directly.
      }
      final result = await getRestaurant(GetRestaurantParams(id: id));
      return result.fold((failure) => throw failure, (value) => value);
    });
