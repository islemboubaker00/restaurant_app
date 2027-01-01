import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/favorite_button.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/restaurant_image.dart';

class RestaurantCart extends StatelessWidget {
  final Restaurant restaurant;

  /// The tab this card is shown in, see [AppRoutes.restaurant].
  final String tab;

  const RestaurantCart({
    super.key,
    required this.restaurant,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () => context.go(AppRoutes.restaurant(tab, restaurant.id)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 130,
            child: Stack(
              fit: StackFit.expand,
              children: [
                RestaurantImage(imageUrl: restaurant.imageUrl),
                Positioned(
                  top: 6,
                  right: 6,
                  child: FavoriteButton(restaurantId: restaurant.id),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  restaurant.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: seatlyOrange,
                      size: 16,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        restaurant.address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                StatusChip(
                  label: formatRestaurantType(restaurant.restaurantType),
                  color: seatlyBrown,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
