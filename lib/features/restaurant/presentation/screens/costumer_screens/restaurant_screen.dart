import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';

import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';

//page el restaurant elli faha details

class RestaurantScreen extends ConsumerWidget {
  final Restaurant restaurant;

  const RestaurantScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuAsync = ref.watch(listMenuCategoryProvider);

    return menuAsync.when(
      data: (List<MenuCategory> categories) {
        return RefreshIndicator(
          onRefresh: () async {
            return await ref.refresh(listMenuCategoryProvider.future);
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Restaurant header
              SliverAppBar(
                expandedHeight: 250,
                pinned: true,
                backgroundColor: seatlyBrown,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    color: seatlyBrown,
                    child: Center(
                      child: Container(
                        height: 130,
                        width: double.infinity,
                        color: seatlyCream,
                        child:
                            restaurant.imageUrl != null &&
                                restaurant.imageUrl!.isNotEmpty
                            ? Image.network(
                                restaurant.imageUrl!,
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
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) {
                                        return child;
                                      }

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
                    ),
                  ),
                ),
              ),

              // Restaurant information
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        restaurant.name,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: seatlyBrown,
                            ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          const Icon(Icons.location_on, color: seatlyOrange),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              restaurant.address,
                              style: const TextStyle(
                                color: seatlyBrown,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      const Row(
                        children: [
                          Icon(Icons.restaurant_menu, color: seatlyOrange),
                          SizedBox(width: 8),
                          Text(
                            'Restaurant Menu',
                            style: TextStyle(color: seatlyBrown, fontSize: 16),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'Menu Categories',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: seatlyBrown,
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              // Menu categories with expandable items
              SliverToBoxAdapter(
                child: categories.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(
                          child: Text('No menu categories available'),
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: categories.map((category) {
                            return Card(
                              color: seatlyCream,
                              elevation: 2,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: ExpansionTile(
                                leading: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: seatlyOrange.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.restaurant_menu,
                                    color: seatlyOrange,
                                  ),
                                ),
                                title: Text(
                                  category.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: seatlyBrown,
                                  ),
                                ),
                                children: category.menuItems.map((item) {
                                  return Card(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    child: ListTile(
                                      title: Text(item.name),
                                      trailing: IconButton(
                                        onPressed: () {},
                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                        ),
                                        color: seatlyOrange,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
              ),

              // Bottom spacing
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        );
      },

      // Error state
      error: (error, stackTrace) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 40),
                const SizedBox(height: 12),
                Text('Error: $error', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    ref.invalidate(listMenuCategoryProvider);
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
      },

      // Loading state
      loading: () {
        return const Center(
          child: CircularProgressIndicator(color: seatlyOrange),
        );
      },
    );
  }
}
