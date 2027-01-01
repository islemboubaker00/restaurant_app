import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/favorites_provider.dart';

class FavoriteButton extends ConsumerWidget {
  final int restaurantId;

  const FavoriteButton({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(
      favoritesProvider.select((ids) => ids.contains(restaurantId)),
    );
    return IconButton(
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      style: IconButton.styleFrom(backgroundColor: seatlyWhite),
      onPressed: () {
        if (ref.read(authProvider).value == null) {
          context.go(
            Uri(
              path: AppRoutes.login,
              queryParameters: {
                'from': GoRouterState.of(context).uri.toString(),
              },
            ).toString(),
          );
          return;
        }
        ref.read(favoritesProvider.notifier).toggle(restaurantId);
      },
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: seatlyOrange,
        size: 20,
      ),
    );
  }
}
