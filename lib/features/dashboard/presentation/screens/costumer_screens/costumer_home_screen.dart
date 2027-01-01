import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_cart.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/list_restaurant_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

class CostumerHomeScreen extends ConsumerWidget {
  const CostumerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(authProvider.select((auth) => auth.value?.name));

    return ref
        .watch(getAllRestaurantProvider)
        .when(
          loading: () => const LoadingView(),
          error: (error, _) => ErrorView(
            error: error,
            message: 'We could not load the restaurants. Please try again.',
            onRetry: () => ref.invalidate(getAllRestaurantProvider),
          ),
          data: (restaurants) {
            List<Restaurant> ofType(RestaurantType type) =>
                restaurants.where((r) => r.restaurantType == type).toList();

            return RefreshIndicator(
              color: seatlyOrange,
              onRefresh: () => ref.refresh(getAllRestaurantProvider.future),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: HeaderBanner(
                      icon: Icons.restaurant_rounded,
                      title: userName == null
                          ? 'Welcome to Seatly'
                          : 'Hello, $userName',
                      subtitle: 'Book a table or order your favorite meal.',
                    ),
                  ),
                  const SizedBox(height: 24),
                  _RestaurantSection(
                    title: 'Restaurants',
                    restaurants: ofType(RestaurantType.RESTAURANT),
                  ),
                  const SizedBox(height: 24),
                  _RestaurantSection(
                    title: 'Fast Foods',
                    restaurants: ofType(RestaurantType.FASTFOOD),
                  ),
                ],
              ),
            );
          },
        );
  }
}

class _RestaurantSection extends StatelessWidget {
  final String title;
  final List<Restaurant> restaurants;

  const _RestaurantSection({required this.title, required this.restaurants});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SectionTitle(title),
        ),
        const SizedBox(height: 6),
        if (restaurants.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Nothing here yet.'),
          )
        else
          // Sized by its content, so large system fonts don't overflow.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                for (final restaurant in restaurants)
                  Container(
                    width: 240,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: RestaurantCart(
                      restaurant: restaurant,
                      tab: AppRoutes.home,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
