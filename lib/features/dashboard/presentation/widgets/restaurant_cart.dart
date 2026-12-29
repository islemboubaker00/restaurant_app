import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';

import '../../../restaurant/presentation/providers/restaurant_providers.dart';

class RestaurantCart extends ConsumerStatefulWidget {
  final Restaurant restaurant;

  const RestaurantCart({super.key, required this.restaurant});

  @override
  ConsumerState<RestaurantCart> createState() => _RestaurantCartState();
}

class _RestaurantCartState extends ConsumerState<RestaurantCart> {
  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);
  static const Color backgroundColor = Color(0xFFFFFAF7);

  @override
  Widget build(BuildContext context) {
    final restaurantAsync = ref.watch(restaurantProvider);

    ref.listen(restaurantProvider, (previous, next) {
      next.whenOrNull(
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.red.shade700,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        data: (restaurant) {
          if (restaurant != null && previous?.isLoading == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Get Restaurant successful!'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                duration: Duration(milliseconds: 5),
              ),
            );
          }
        },
      );
    });

    return GestureDetector(
      onTap: restaurantAsync.isLoading
          ? null
          : () {
              ref
                  .read(restaurantProvider.notifier)
                  .getRestaurantNotifier(widget.restaurant.id);
            },
      child: Container(
        width: 240,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: seatlyBrown.withValues(alpha: 0.07)),
          boxShadow: [
            BoxShadow(
              color: seatlyBrown.withValues(alpha: 0.08),
              blurRadius: 14,
              spreadRadius: 1,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 130,
                width: double.infinity,
                color: backgroundColor,
                child:
                    widget.restaurant.imageUrl != null &&
                        widget.restaurant.imageUrl!.isNotEmpty
                    ? Image.network(
                        widget.restaurant.imageUrl!,
                        width: double.infinity,
                        height: 130,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.restaurant,
                              size: 42,
                              color: seatlyBrown,
                            ),
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;

                          return const Center(
                            child: CircularProgressIndicator(
                              color: seatlyOrange,
                              strokeWidth: 2,
                            ),
                          );
                        },
                      )
                    : const Center(
                        child: Icon(
                          Icons.restaurant,
                          size: 42,
                          color: seatlyBrown,
                        ),
                      ),
              ),

              // Restaurant Information
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Restaurant Name
                    Text(
                      widget.restaurant.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: seatlyBrown,
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Address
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
                            widget.restaurant.address,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Bottom Action
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'View details',
                          style: TextStyle(
                            color: seatlyBrown,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          height: 28,
                          width: 28,
                          decoration: BoxDecoration(
                            color: seatlyOrange,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
