import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/favorite_button.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';
import 'package:reestaurant_app/features/menu/presentation/widgets/menu_category_tile.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_by_id_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/restaurant_image.dart';

/// Restaurant details and menu, with buttons to book a table or order.
class RestaurantScreen extends ConsumerWidget {
  final int restaurantId;

  const RestaurantScreen({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(restaurantByIdProvider(restaurantId))
        .when(
          loading: () => Scaffold(appBar: AppBar(), body: const LoadingView()),
          error: (error, _) => Scaffold(
            appBar: AppBar(),
            body: ErrorView(
              error: error,
              message: 'We could not load this restaurant. Please try again.',
              onRetry: () =>
                  ref.invalidate(restaurantByIdProvider(restaurantId)),
            ),
          ),
          data: (restaurant) => _RestaurantDetails(restaurant: restaurant),
        );
  }
}

class _RestaurantDetails extends ConsumerWidget {
  final Restaurant restaurant;

  const _RestaurantDetails({required this.restaurant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final path = GoRouterState.of(context).uri.path;

    return Scaffold(
      body: RefreshIndicator(
        color: seatlyOrange,
        onRefresh: () async {
          ref.invalidate(listMenuCategoryProvider(restaurant.id));
          // The menu section shows the error, if there is one.
          await ref
              .read(listMenuCategoryProvider(restaurant.id).future)
              .then((_) {}, onError: (_) {});
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 230,
              pinned: true,
              backgroundColor: seatlyBrown,
              foregroundColor: seatlyWhite,
              actions: [
                FavoriteButton(restaurantId: restaurant.id),
                const SizedBox(width: 8),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    RestaurantImage(
                      imageUrl: restaurant.imageUrl,
                      iconSize: 72,
                    ),
                    // Keeps the back button readable over any photo.
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.center,
                          colors: [Color(0xB3491305), Colors.transparent],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList.list(
                children: [
                  Text(
                    restaurant.name,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusChip(
                      label: formatRestaurantType(restaurant.restaurantType),
                      color: seatlyBrown,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppCard(
                    child: Column(
                      children: [
                        DetailRow(
                          icon: Icons.location_on_outlined,
                          label: 'Address',
                          value: restaurant.address,
                        ),
                        DetailRow(
                          icon: Icons.phone_outlined,
                          label: 'Phone number',
                          value: restaurant.phoneNumber,
                        ),
                        DetailRow(
                          icon: Icons.mail_outline,
                          label: 'Email',
                          value: restaurant.email,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const SectionTitle('Menu'),
                  const SizedBox(height: 12),
                  ...ref
                      .watch(listMenuCategoryProvider(restaurant.id))
                      .when(
                        loading: () => const [LoadingView()],
                        error: (error, _) => [
                          ErrorView(
                            error: error,
                            message:
                                'We could not load the menu. Please try again.',
                            onRetry: () =>
                                ref.invalidate(listMenuCategoryProvider(restaurant.id)),
                          ),
                        ],
                        data: (categories) => categories.isEmpty
                            ? const [
                                StateMessage(
                                  icon: Icons.menu_book_outlined,
                                  title: 'No menu yet',
                                  message: 'The menu has not been added yet.',
                                ),
                              ]
                            : [
                                for (final category in categories)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: MenuCategoryTile(category: category),
                                  ),
                              ],
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: seatlyWhite,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.go('$path/order'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    foregroundColor: seatlyBrown,
                    side: const BorderSide(color: seatlyBrown),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('Order food'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => context.go('$path/reserve'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                  ),
                  child: const Text('Book a table'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
