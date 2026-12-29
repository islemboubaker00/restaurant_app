import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_cart.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/list_restaurant_provider.dart';

class CostumerHomeScreen extends ConsumerWidget {
  const CostumerHomeScreen({super.key});

  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);
  static const Color seatlyCream = Color(0xFFFFF8F3);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    logDebug('HOME SCREEN: BUILD EXECUTED');
    final listRestaurantAsync = ref.watch(getAllRestaurantProvider);
    return listRestaurantAsync.when(
      loading: () {
        logDebug('HOME SCREEN: LOADING');
        return const Center(
          child: CircularProgressIndicator(color: seatlyOrange),
        );
      },

      // Error
      error: (error, stackTrace) {
        logDebug('HOME SCREEN: ERROR $error');

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 40),
              const SizedBox(height: 12),
              Text('Error: $error'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(getAllRestaurantProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      },

      // Success
      data: (restaurants) {
        logDebug('HOME SCREEN: ${restaurants.length} RESTAURANTS RECEIVED');

        final fastFoodRestaurants = restaurants
            .where((r) => r.restaurantType == RestaurantType.FASTFOOD)
            .toList();

        final normalRestaurants = restaurants
            .where((r) => r.restaurantType == RestaurantType.RESTAURANT)
            .toList();

        logDebug('NORMAL RESTAURANTS: ${normalRestaurants.length}');

        logDebug('FAST FOOD RESTAURANTS: ${fastFoodRestaurants.length}');

        return RefreshIndicator(
          onRefresh: () async {
            ref.read(getAllRestaurantProvider.notifier);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _horizontalScrollSection('Restaurants', normalRestaurants),

                  const SizedBox(height: 24),

                  _horizontalScrollSection('Fast Foods', fastFoodRestaurants),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _horizontalScrollSection(String title, List<Restaurant> restaurants) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: seatlyBrown,
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 257,
          child: restaurants.isEmpty
              ? const Center(
                  child: Text(
                    'No restaurants available',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: restaurants.length,
                  itemBuilder: (context, index) {
                    return RestaurantCart(restaurant: restaurants[index]);
                  },
                ),
        ),
      ],
    );
  }
}
