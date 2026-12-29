import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/presentation/notifiers/list_restaurant_notifier.dart';

final getAllRestaurantProvider =
  AsyncNotifierProvider<ListRestaurantNotifier,List<Restaurant>>(
      ListRestaurantNotifier.new
  );
