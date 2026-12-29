import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_providers.dart';

import '../../domain/usecases/get_all_restaurants.dart';

final getAllRestaurantUseCaseProvider = Provider<GetAllRestaurant>(
        (ref){
      return GetAllRestaurant(
          restaurantRepository: ref.watch(restaurantRepositoryProvider)
      );
    }
);