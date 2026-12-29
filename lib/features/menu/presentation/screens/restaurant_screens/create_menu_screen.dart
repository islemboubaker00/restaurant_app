import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';

class CreateMenuScreen extends ConsumerStatefulWidget {
  const CreateMenuScreen({super.key});

  @override
  ConsumerState<CreateMenuScreen> createState() => _CreateMenuScreenState();
}

class _CreateMenuScreenState extends ConsumerState<CreateMenuScreen> {
  @override
  Widget build(BuildContext context) {
    final menuAsync = ref.watch(listMenuCategoryProvider);
    return menuAsync.when(
      data: (List<MenuCategory> categories) {
        return Column(
          children: [
            Row(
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
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold, color: seatlyBrown),
            ),
            ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: categories.length,
              itemBuilder: (context, int index) {
                return SliverToBoxAdapter(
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
                                      color: seatlyOrange.withValues(
                                        alpha: 0.15,
                                      ),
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
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
              ],
            ),
          ],
        );
      },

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
      loading: () {
        return const Center(
          child: CircularProgressIndicator(color: seatlyOrange),
        );
      },
    );
  }
}
