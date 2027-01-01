import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/favorites_provider.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_cart.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/list_restaurant_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

class CostumerFavoritesScreen extends ConsumerWidget {
  const CostumerFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteIds = ref.watch(favoritesProvider);

    return ref
        .watch(getAllRestaurantProvider)
        .when(
          loading: () => const LoadingView(),
          error: (error, _) => ErrorView(
            error: error,
            message: 'We could not load your favorites. Please try again.',
            onRetry: () => ref.invalidate(getAllRestaurantProvider),
          ),
          data: (restaurants) {
            final favorites = restaurants
                .where((r) => favoriteIds.contains(r.id))
                .toList();
            if (favorites.isEmpty) {
              return StateMessage(
                icon: Icons.favorite_border,
                title: 'No favorites yet',
                message:
                    'Tap the heart on a restaurant to find it here quickly.',
                actionLabel: 'Discover',
                onAction: () => context.go(AppRoutes.home),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (_, index) => RestaurantCart(
                restaurant: favorites[index],
                tab: AppRoutes.favorites,
              ),
            );
          },
        );
  }
}
