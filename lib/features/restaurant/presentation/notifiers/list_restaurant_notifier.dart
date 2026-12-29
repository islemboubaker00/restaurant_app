import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/restaurant.dart';
import '../providers/restaurant_providers.dart';

class ListRestaurantNotifier extends AsyncNotifier<List<Restaurant>> {
  @override
  Future<List<Restaurant>> build() async {
    final getAllRestaurant = ref.read(getAllRestaurantUseCaseProvider);

    final result = await getAllRestaurant(NoParams());

    return result.fold(
      (failure) {
        throw Exception(failure.toString());
      },
      (restaurants) {
        return restaurants;
      },
    );
  }
}
